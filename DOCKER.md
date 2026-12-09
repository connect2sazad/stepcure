# Run StepCure with Docker

Install Docker Engine with Compose (or Docker Desktop using Linux containers).
From the project directory in Bash (Linux, macOS, WSL or Git Bash):

```bash
bash setup-env.sh
docker compose up -d
docker compose ps
```

The setup script securely generates independent database passwords, an admin
password and APP_KEY in `.env`. It preserves existing values and replaces empty
values or the example placeholders, so rerunning it does not rotate credentials.
It does not print secrets. Read ADMIN_USERNAME and ADMIN_PASSWORD in `.env` to log in.
Keep this file private. Later restarts only need `docker compose up -d`.
Open http://localhost:8080/ and sign in at http://localhost:8080/admin/login/
using ADMIN_USERNAME and ADMIN_PASSWORD. The administrator is created only when
the users table is empty; changing these variables later does not reset accounts.

Set APP_URL to the full public URL (including its trailing slash). If changing
HTTP_PORT, also change APP_URL. For public hosting, terminate HTTPS at a reverse
proxy and set APP_URL to the HTTPS URL. Configure contact details, footer, products,
payment options and other business settings in the admin panel before going live.
Google login needs its own OAuth credentials and callback configuration.

The database is private to the Compose network. Named volumes retain the database,
uploads, generated documents and sessions across rebuilds and restarts. The source
code is baked into the image; rebuild after code changes. XAMPP config is not used
or modified. Runtime errors go to container logs.

```powershell
docker compose logs --tail=100 web db
docker compose up -d --build
docker compose down
```

Do not use `docker compose down -v` unless intentionally deleting all stored data.
The SQL initialization runs only for an empty database volume. It includes schema,
permissions and state reference data, without patient records, existing accounts,
orders or secrets. New containers therefore start with an empty catalog.

## Back up or migrate an existing installation

Back up your existing database and both uploads and system_generated directories
before migrating. Existing databases must include the project's current migrations.
Use a dedicated database user with access only to the StepCure database.

To back up the container database without PowerShell output-encoding changes:

```powershell
docker compose exec db sh -c 'mariadb-dump -uroot -p"$MARIADB_ROOT_PASSWORD" --single-transaction "$MARIADB_DATABASE" > /tmp/stepcure.sql'
docker compose cp db:/tmp/stepcure.sql ./stepcure-backup.sql
```

To replace the container database with an existing StepCure SQL export, first stop
web traffic and make a backup. The import replaces data as specified in that export:

```powershell
docker compose stop web
docker compose cp ./existing-stepcure.sql db:/tmp/import.sql
docker compose exec db sh -c 'mariadb -uroot -p"$MARIADB_ROOT_PASSWORD" "$MARIADB_DATABASE" < /tmp/import.sql'
docker compose cp ./uploads/. web:/var/www/html/uploads/
docker compose cp ./system_generated/. web:/var/www/html/system_generated/
docker compose run --rm --no-deps --entrypoint sh web -c 'chown -R www-data:www-data uploads system_generated'
docker compose start web
```

Import only trusted exports. On startup APP_URL updates the stored site URLs;
existing users and their passwords are retained. Back up named volumes separately
for uploaded files and documents. Keep SQL exports and .env out of source control.

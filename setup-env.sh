#!/usr/bin/env bash
# Run once before `docker compose up -d`. Existing credentials are preserved.
set -euo pipefail
umask 077
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

random_secret() {
    if command -v openssl >/dev/null 2>&1; then
        openssl rand -hex 32
    elif [[ -r /dev/urandom ]] && command -v od >/dev/null 2>&1; then
        od -An -N32 -tx1 /dev/urandom | tr -d ' \n\r'
    else
        echo 'Secure randomness unavailable. Install OpenSSL and run again.' >&2
        return 1
    fi
}

if [[ -L .env ]]; then
    echo 'Refusing to replace a symbolic link at .env.' >&2
    exit 1
fi

temporary_env=$(mktemp .env.setup.XXXXXX)
trap 'rm -f -- "$temporary_env"' EXIT
if [[ -f .env ]]; then
    tr -d '\r' < .env > "$temporary_env"
else
    tr -d '\r' < .env.example > "$temporary_env"
fi

for key in DB_PASSWORD DB_ROOT_PASSWORD APP_KEY ADMIN_PASSWORD; do
    current_value=$(awk -v key="$key" 'index($0,key "=")==1 { print substr($0,length(key)+2); exit }' "$temporary_env")
    if [[ -z "$current_value" || "$current_value" == '""' || "$current_value" == "''" || "$current_value" == replace-with-* ]]; then
        value=$(random_secret)
        [[ "$value" =~ ^[0-9a-f]{64}$ ]] || { echo 'Secret generation failed.' >&2; exit 1; }
        # Generated hexadecimal values are safe for both dotenv and Compose.
        updated=$(awk -v key="$key" -v value="$value" '
            index($0,key "=")==1 { if (!found++) print key "=" value; next }
            { print }
            END { if (!found) print key "=" value }
        ' "$temporary_env")
        printf '%s\n' "$updated" > "$temporary_env"
    fi
done

chmod 600 "$temporary_env"
mv -- "$temporary_env" .env
trap - EXIT
echo 'Environment ready. Existing credentials and site settings were preserved.'
echo 'Start the app: docker compose up -d'
echo 'Admin username and generated password are stored in .env.'

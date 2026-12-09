#!/bin/sh
set -eu
mkdir -p uploads system_generated /var/lib/php/sessions
chown www-data:www-data uploads system_generated /var/lib/php/sessions
php docker/bootstrap.php
exec docker-php-entrypoint "$@"

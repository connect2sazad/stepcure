<?php
// Container configuration; the local XAMPP configuration is excluded from the image.
define('DB_HOST', getenv('DB_HOST') ?: 'db');
define('DB', getenv('DB_DATABASE') ?: 'stepcure');
define('DB_USER', getenv('DB_USERNAME') ?: 'stepcure');
define('DB_PASSWORD', getenv('DB_PASSWORD'));
define('API_KEY', getenv('APP_KEY'));
define('SITE_HOME', rtrim(getenv('APP_URL') ?: 'http://localhost:8080/', '/') . '/');
define('SITE_DIR', SITE_HOME);
define('ACTIVE_THEME', 'LT-367');
define('USER_AUTH', 'stepcure_user');
define('USER_PERMISSIONS', 'stepcure_user_permissions');
define('CLIENT_USER_AUTH', 'stepcure_online_user');
define('UPLOAD_FILE_SIZE', 1048576);
define('__ROOT__', dirname(__DIR__));
define('FILE_UPLOAD_DIR', __ROOT__ . '/uploads/');
date_default_timezone_set('Asia/Kolkata');

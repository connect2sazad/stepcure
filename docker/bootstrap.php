<?php
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
try {
    require __DIR__ . '/config.php';
    if (strlen(getenv('ADMIN_PASSWORD') ?: '') < 12 || strlen(API_KEY ?: '') < 32) {
        throw new RuntimeException('Use an ADMIN_PASSWORD of at least 12 characters and APP_KEY of at least 32 characters.');
    }
    $db = new mysqli(DB_HOST, DB_USER, DB_PASSWORD, DB);
    $db->set_charset('utf8mb4');
    $db->query('SET FOREIGN_KEY_CHECKS=0');
    $db->begin_transaction();
    if ((int)$db->query('SELECT COUNT(*) FROM users')->fetch_row()[0] === 0) {
        $db->query("INSERT INTO user_groups (id,group_name,is_super_admin,created_by,updated_by) VALUES (1,'Administrator',1,1,1)");
        $db->query("INSERT INTO user_designations (id,designation_name,default_honorifics,default_user_group,remarks,created_by,updated_by) VALUES (1,'Administrator','',1,'',1,1)");
        $state = (int)$db->query('SELECT MIN(id) FROM address_states')->fetch_row()[0];
        $db->query("INSERT INTO sites (id,site_id,site_name,address_state,address_city,address_pin,created_by,updated_by) VALUES (1,'SC-001','StepCure',$state,'','000000',1,1)");
        $stmt = $db->prepare("INSERT INTO users (id,user_group,treatment_site,user_designation,userid,first_name,last_name,email,phone,address_city,address_pin,password,remarks,created_by,updated_by,def_pass) VALUES (1,1,1,1,?,'StepCure','Admin',?,'','','000000',?,'',1,1,'')");
        $username = getenv('ADMIN_USERNAME') ?: 'admin';
        $email = getenv('ADMIN_EMAIL') ?: 'admin@example.com';
        $hash = password_hash(getenv('ADMIN_PASSWORD'), PASSWORD_DEFAULT);
        $stmt->bind_param('sss', $username, $email, $hash);
        $stmt->execute();
        $db->query('UPDATE address_states SET created_by=1,updated_by=1');
        echo "Initial administrator created.\n";
    }
    $defaults = [
        'SITE_NAME'=>'StepCure', 'SITE_LOGO'=>'logo.png', 'SITE_ICON'=>'',
        'meta_keywords_limit'=>'10', 'default_featured_image'=>'',
        'default_site_color'=>'#566B30', 'default_user_group_color'=>'#566B30',
        'default_user_designation_color'=>'#566B30', 'default_user_group'=>'1',
        'default_site_id'=>'1', 'consent_form_text'=>'', 'background_image'=>'',
        'bank_name'=>'', 'bank_account_name'=>'', 'bank_account_number'=>'',
        'bank_ifsc_code'=>'', 'bank_branch'=>'', 'company_gstin'=>'',
        'company_address'=>'', 'company_city'=>'', 'company_state'=>'',
        'company_pin'=>'', 'company_phone'=>'', 'company_email'=>'', 'swift_code'=>'',
        'GOOGLE_CLIENT_ID'=>'', 'GOOGLE_CLIENT_SECRET'=>''
    ];
    $stmt = $db->prepare('INSERT INTO systemv (variable,value) SELECT ?,? WHERE NOT EXISTS (SELECT 1 FROM systemv WHERE variable=?)');
    foreach ($defaults as $key=>$value) {
        $stmt->bind_param('sss', $key, $value, $key);
        $stmt->execute();
    }
    // Existing code also reads URLs directly from systemv.
    foreach (['SITE_HOME','SITE_DIR'] as $key) {
        $value = SITE_HOME;
        $stmt->bind_param('sss', $key, $value, $key);
        $stmt->execute();
        $update = $db->prepare('UPDATE systemv SET value=? WHERE variable=?');
        $update->bind_param('ss', $value, $key);
        $update->execute();
    }
    $db->commit();
    $db->query('SET FOREIGN_KEY_CHECKS=1');
    if (!is_file(__DIR__.'/../uploads/logo.png')) {
        copy(__DIR__.'/../themes/LT-367/assets/img/logo.png', __DIR__.'/../uploads/logo.png');
        chown(__DIR__.'/../uploads/logo.png', 'www-data');
    }
    echo "Database setup ready.\n";
} catch (Throwable $e) {
    // Do not log database credentials or submitted account values.
    fwrite(STDERR, "Database setup failed (" . get_class($e) . "). Check database health, schema and environment configuration.\n");
    exit(1);
}

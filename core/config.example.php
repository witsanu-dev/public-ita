<?php
declare(strict_types=1);

/**
 * Open Source ITA System - Database Configuration Template
 * Copy this file to: core/config.local.php
 * Update the credentials below to match your hospital/agency MySQL server.
 * Note: core/ is blocked from direct web access via .htaccess.
 */
return [
    'host'     => '127.0.0.1',
    'port'     => '3306',
    'dbname'   => 'db_ita',
    'username' => 'your_db_user',
    'password' => 'your_db_password',
];


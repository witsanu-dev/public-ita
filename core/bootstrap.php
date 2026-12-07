<?php
declare(strict_types=1);

/**
 * ITA Kamalasai Hospital - Central Modular Bootstrap
 * Timezone: Asia/Bangkok | Security Headers | Hardened Session | WAF | PDO
 */

if (defined('ITA_BOOTSTRAPPED')) {
    return;
}
define('ITA_BOOTSTRAPPED', true);
define('ITA_APP_VERSION', '2.0.0');
define('ITA_ROOT_DIR', dirname(__DIR__));

// 1. Timezone: Bangkok / Thailand
date_default_timezone_set('Asia/Bangkok');

// 2. Secure Error Handling (prevent source/path leaks in browser)
ini_set('display_errors', '0');
ini_set('display_startup_errors', '0');
ini_set('log_errors', '1');
$logDir = ITA_ROOT_DIR . DIRECTORY_SEPARATOR . 'storage' . DIRECTORY_SEPARATOR . 'logs';
if (!is_dir($logDir)) {
    @mkdir($logDir, 0755, true);
}
ini_set('error_log', $logDir . DIRECTORY_SEPARATOR . 'php_errors.log');

// 3. Load Core Modules
require_once __DIR__ . '/Database.php';
require_once __DIR__ . '/ThaiDate.php';
require_once __DIR__ . '/NaturalSorter.php';
require_once __DIR__ . '/AppConfig.php';
require_once __DIR__ . '/LicenseGuard.php';
require_once __DIR__ . '/Helpers.php';
require_once __DIR__ . '/Csrf.php';
require_once __DIR__ . '/AuditLogger.php';
require_once __DIR__ . '/WafGuard.php';
require_once __DIR__ . '/Rbac.php';
require_once __DIR__ . '/Auth.php';
require_once __DIR__ . '/FileUploader.php';
require_once __DIR__ . '/MigrationRunner.php';

// 4. Send Security Headers
WafGuard::sendSecurityHeaders();

// 5. Hardened Session Initialization
if (session_status() === PHP_SESSION_NONE && PHP_SAPI !== 'cli') {
    $isHttps = Helpers::isHttps();

    session_name('ITA_KMLH_SESSID');
    session_set_cookie_params([
        'lifetime' => 0,
        'path'     => '/',
        'domain'   => '',
        'secure'   => $isHttps,
        'httponly' => true,
        'samesite' => 'Lax',
    ]);
    ini_set('session.use_strict_mode', '1');
    ini_set('session.use_only_cookies', '1');
    session_start();
}

// 6. Initialize Database Connection (global $conn for backward compatibility)
$conn = Database::getConnection();

// 7. Run WAF Inspection & Silent Backend License Integrity Verification
if (!defined('ITA_SKIP_WAF')) {
    WafGuard::inspect($conn);
}
LicenseGuard::verifyIntegrity($conn);


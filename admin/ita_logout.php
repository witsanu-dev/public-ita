<?php
declare(strict_types=1);

require_once dirname(__DIR__) . '/core/bootstrap.php';
Auth::logout($conn);

// Start clean session just for flash toast
if (session_status() === PHP_SESSION_NONE && PHP_SAPI !== 'cli') {
    session_start();
}
Helpers::setFlash('info', 'ออกจากระบบเรียบร้อยแล้ว');
Helpers::redirect('../index.php');

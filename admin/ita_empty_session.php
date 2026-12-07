<?php
declare(strict_types=1);

/**
 * Admin Session & RBAC Authentication Guard
 */
require_once dirname(__DIR__) . '/core/bootstrap.php';
Auth::requireLogin(false, '../ita_login.php');

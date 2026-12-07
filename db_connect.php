<?php
declare(strict_types=1);

/**
 * Backward-Compatible Database & Core Entry Point
 * Exposes global PDO $conn for all legacy & modular pages
 */
require_once __DIR__ . '/core/bootstrap.php';
$conn = Database::getConnection();

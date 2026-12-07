-- ============================================================================
-- ITA Kamalasai Hospital - Full-Stack Modular Upgrade Migration (Non-Destructive)
-- Target: MySQL 8.0+ (db_ita) | Safe to run alongside existing data
-- Note: For automated idempotent execution on MySQL 8.0, run via PHP:
--       php -r "require 'core/bootstrap.php'; print_r(MigrationRunner::run(\$conn));"
-- ============================================================================

SET NAMES utf8mb4;
SET time_zone = '+07:00';

-- 1. RBAC Roles
CREATE TABLE IF NOT EXISTS `ita_roles` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `code` VARCHAR(50) NOT NULL,
  `name_th` VARCHAR(120) NOT NULL,
  `name_en` VARCHAR(120) NOT NULL,
  `description` VARCHAR(255) NULL DEFAULT NULL,
  `level` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `is_system` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ita_roles_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 2. RBAC Permissions
CREATE TABLE IF NOT EXISTS `ita_permissions` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `perm_key` VARCHAR(80) NOT NULL,
  `module` VARCHAR(50) NOT NULL,
  `label_th` VARCHAR(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ita_permissions_key` (`perm_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 3. RBAC Role-Permission Mapping
CREATE TABLE IF NOT EXISTS `ita_role_permissions` (
  `role_id` INT NOT NULL,
  `permission_id` INT NOT NULL,
  PRIMARY KEY (`role_id`, `permission_id`),
  KEY `idx_rp_perm` (`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 4. Hospital Departments Master
CREATE TABLE IF NOT EXISTS `ita_departments` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(200) NOT NULL,
  `code` VARCHAR(30) NULL DEFAULT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ita_departments_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 5. Standardized Audit Logs
CREATE TABLE IF NOT EXISTS `ita_audit_logs` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` INT NULL DEFAULT NULL,
  `username` VARCHAR(120) NOT NULL DEFAULT 'guest',
  `role_code` VARCHAR(50) NOT NULL DEFAULT 'guest',
  `action` VARCHAR(50) NOT NULL,
  `module` VARCHAR(50) NOT NULL,
  `record_id` VARCHAR(64) NULL DEFAULT NULL,
  `summary` VARCHAR(500) NULL DEFAULT NULL,
  `old_values` LONGTEXT NULL,
  `new_values` LONGTEXT NULL,
  `ip_address` VARCHAR(45) NOT NULL DEFAULT '127.0.0.1',
  `user_agent` VARCHAR(500) NULL DEFAULT NULL,
  `request_method` VARCHAR(10) NOT NULL DEFAULT 'GET',
  `request_uri` VARCHAR(500) NULL DEFAULT NULL,
  `status` VARCHAR(20) NOT NULL DEFAULT 'SUCCESS',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_audit_created` (`created_at`),
  KEY `idx_audit_user` (`user_id`),
  KEY `idx_audit_action` (`action`),
  KEY `idx_audit_module` (`module`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 6. WAF Security Threat Logs
CREATE TABLE IF NOT EXISTS `ita_waf_logs` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `ip_address` VARCHAR(45) NOT NULL,
  `rule_triggered` VARCHAR(80) NOT NULL,
  `severity` VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
  `request_method` VARCHAR(10) NOT NULL DEFAULT 'GET',
  `request_uri` VARCHAR(500) NULL DEFAULT NULL,
  `payload_snippet` VARCHAR(500) NULL DEFAULT NULL,
  `user_agent` VARCHAR(500) NULL DEFAULT NULL,
  `blocked` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_waf_created` (`created_at`),
  KEY `idx_waf_ip` (`ip_address`),
  KEY `idx_waf_rule` (`rule_triggered`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


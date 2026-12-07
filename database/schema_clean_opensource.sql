-- ============================================================================
-- Open Source MOPH ITA Management System - Clean Database Schema (Zero Mockup)
-- Compatible with MySQL 5.7+ / MySQL 8.0+ / MariaDB 10.4+
-- Charset: utf8mb4_general_ci | Timezone: +07:00 (Asia/Bangkok)
-- ============================================================================

SET NAMES utf8mb4;
SET time_zone = '+07:00';
SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE IF NOT EXISTS `ita_years` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `year` VARCHAR(50) NULL DEFAULT NULL,
  `year_th` VARCHAR(50) NULL DEFAULT NULL,
  `date_start` VARCHAR(25) NOT NULL DEFAULT '',
  `date_end` VARCHAR(25) NULL DEFAULT NULL,
  `status` VARCHAR(10) NULL DEFAULT 'Y',
  `manual_url` VARCHAR(500) NULL DEFAULT NULL,
  `is_default` TINYINT(1) NOT NULL DEFAULT 0,
  `description` VARCHAR(255) NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `ita_kpi` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `kpi` TEXT NULL,
  `year` VARCHAR(10) NULL DEFAULT NULL,
  `status` VARCHAR(10) NULL DEFAULT 'Y',
  `main_dep` VARCHAR(255) NULL DEFAULT NULL,
  `moit_ref` VARCHAR(255) NULL DEFAULT NULL,
  `show` VARCHAR(10) NULL DEFAULT NULL,
  `collapsed` VARCHAR(10) NULL DEFAULT NULL,
  `sort_order` INT NOT NULL DEFAULT 0,
  `created_by` INT NULL DEFAULT NULL,
  `updated_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_kpi_year` (`year`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `ita_moit` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `moit` TEXT NULL,
  `kpi` VARCHAR(50) NULL DEFAULT NULL,
  `year` VARCHAR(10) NULL DEFAULT NULL,
  `sort_order` INT NOT NULL DEFAULT 0,
  `created_by` INT NULL DEFAULT NULL,
  `updated_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_moit_kpi_year` (`kpi`, `year`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `ita` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `sort_ita` DOUBLE UNSIGNED NULL DEFAULT 0,
  `sort_code` VARCHAR(32) NULL DEFAULT NULL,
  `topic` TEXT NULL,
  `heading` VARCHAR(1) NULL DEFAULT 'N',
  `moit` INT NULL DEFAULT NULL,
  `fileita` TEXT NULL,
  `filename` TEXT NULL,
  `filetype` VARCHAR(255) NULL DEFAULT NULL,
  `file_size` BIGINT UNSIGNED NULL DEFAULT NULL,
  `download_count` INT UNSIGNED NOT NULL DEFAULT 0,
  `status` VARCHAR(100) NULL DEFAULT NULL,
  `year` VARCHAR(10) NULL DEFAULT NULL,
  `sort` INT NULL DEFAULT NULL,
  `stamp` VARCHAR(20) NOT NULL DEFAULT '',
  `filelink` TEXT NULL,
  `uploaded_by` INT NULL DEFAULT NULL,
  `updated_by` INT NULL DEFAULT NULL,
  `updated_at` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_ita_year_moit_sort` (`year`, `moit`, `sort_ita`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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

CREATE TABLE IF NOT EXISTS `ita_permissions` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `perm_key` VARCHAR(80) NOT NULL,
  `module` VARCHAR(50) NOT NULL,
  `label_th` VARCHAR(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ita_permissions_key` (`perm_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `ita_role_permissions` (
  `role_id` INT NOT NULL,
  `permission_id` INT NOT NULL,
  PRIMARY KEY (`role_id`, `permission_id`),
  KEY `idx_rp_perm` (`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `ita_user` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(255) NULL DEFAULT NULL,
  `password` VARCHAR(255) NULL DEFAULT NULL,
  `name` VARCHAR(255) NULL DEFAULT NULL,
  `surname` VARCHAR(255) NULL DEFAULT NULL,
  `fullname` VARCHAR(255) NULL DEFAULT NULL,
  `display` VARCHAR(255) NULL DEFAULT NULL,
  `role` VARCHAR(20) NULL DEFAULT '2',
  `role_id` INT NULL DEFAULT NULL,
  `department` VARCHAR(255) NULL DEFAULT NULL,
  `email` VARCHAR(150) NULL DEFAULT NULL,
  `phone` VARCHAR(50) NULL DEFAULT NULL,
  `position` VARCHAR(150) NULL DEFAULT NULL,
  `status` VARCHAR(10) NULL DEFAULT 'Y',
  `last_login_at` DATETIME NULL DEFAULT NULL,
  `failed_attempts` INT NOT NULL DEFAULT 0,
  `locked_until` DATETIME NULL DEFAULT NULL,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `ita_departments` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(200) NOT NULL,
  `code` VARCHAR(30) NULL DEFAULT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ita_departments_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `ita_positions` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(200) NOT NULL,
  `sort_order` INT NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_ita_positions_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE IF NOT EXISTS `ita_settings` (
  `setting_key` VARCHAR(80) NOT NULL,
  `setting_value` TEXT NULL,
  `updated_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` INT NULL DEFAULT NULL,
  PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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

SET FOREIGN_KEY_CHECKS = 1;


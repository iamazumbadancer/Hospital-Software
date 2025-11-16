-- Flyway migration: add isDeleted boolean columns to tables and set defaults
-- This migration:
-- 1) Adds an `isDeleted` TINYINT(1) column with default 0 if it does not already exist (MySQL-compatible approach)
-- 2) Sets NULL values to 0
-- 3) Makes the column NOT NULL with DEFAULT 0

SET @OLD_SQL_MODE=@@SQL_MODE;
SET SQL_MODE='ALLOW_INVALID_DATES';

-- Helper pattern: for MySQL versions that don't support ALTER ... ADD COLUMN IF NOT EXISTS,
-- check information_schema and conditionally execute ALTER via prepared statements.

-- patients
SET @cnt = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='patients' AND COLUMN_NAME='isDeleted');
SET @sql = IF(@cnt=0, 'ALTER TABLE patients ADD COLUMN isDeleted TINYINT(1) DEFAULT 0', 'SELECT 0');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
UPDATE patients SET isDeleted = 0 WHERE isDeleted IS NULL;
SET @sql = 'ALTER TABLE patients MODIFY isDeleted TINYINT(1) NOT NULL DEFAULT 0'; PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- patient_appointments
SET @cnt = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='patient_appointments' AND COLUMN_NAME='isDeleted');
SET @sql = IF(@cnt=0, 'ALTER TABLE patient_appointments ADD COLUMN isDeleted TINYINT(1) DEFAULT 0', 'SELECT 0');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
UPDATE patient_appointments SET isDeleted = 0 WHERE isDeleted IS NULL;
SET @sql = 'ALTER TABLE patient_appointments MODIFY isDeleted TINYINT(1) NOT NULL DEFAULT 0'; PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

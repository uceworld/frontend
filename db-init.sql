/* =========================================================
   Database initialization script
   Application: 2-tier web app
   Safe to re-run (idempotent)
   ========================================================= */

-- Ensure correct database
CREATE DATABASE IF NOT EXISTS appdb;
USE appdb;

-- -------------------------------
-- Core application table
-- -------------------------------
CREATE TABLE IF NOT EXISTS visitors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    visitor_ip VARCHAR(45) NOT NULL,
    user_agent TEXT,
    visited_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------------
-- Health-check table
-- -------------------------------
CREATE TABLE IF NOT EXISTS app_health (
    id INT PRIMARY KEY,
    status VARCHAR(20) NOT NULL,
    last_checked TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO app_health (id, status)
VALUES (1, 'OK')
ON DUPLICATE KEY UPDATE
    status = 'OK',
    last_checked = CURRENT_TIMESTAMP;

-- -------------------------------
-- Sample seed data (optional)
-- -------------------------------
INSERT INTO visitors (visitor_ip, user_agent)
SELECT '127.0.0.1', 'bootstrap'
WHERE NOT EXISTS (
    SELECT 1 FROM visitors WHERE user_agent = 'bootstrap'
);

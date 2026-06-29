-- ============================================
-- naira-fx-forecast: MySQL Schema
-- Database: naira_fx
-- Author: Adewale Adegunwa
-- ============================================

-- Database setup
CREATE DATABASE IF NOT EXISTS naira_fx;
USE naira_fx;

-- Raw table: preserves all rows including revision duplicates
-- Primary key is composite (date, revision_order) because
-- 4 dates have two conflicting rate entries from CBN source
CREATE TABLE IF NOT EXISTS raw_rates (
    date           DATE          NOT NULL,
    buying_rate    DECIMAL(10,4) NOT NULL,
    central_rate   DECIMAL(10,4) NOT NULL,
    selling_rate   DECIMAL(10,4) NOT NULL,
    revision_order TINYINT       NOT NULL,
    PRIMARY KEY (date, revision_order)
);

-- View: one clean row per date for forecasting queries
-- Keeps only revision_order = 1 (first-scraped entry per date)
-- Excludes the 4 conflicting-rate duplicate rows
CREATE OR REPLACE VIEW clean_rates AS
SELECT 
    date,
    buying_rate,
    central_rate,
    selling_rate
FROM raw_rates
WHERE revision_order = 1;

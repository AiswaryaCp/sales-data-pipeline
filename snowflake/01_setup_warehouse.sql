-- --------------------------------------------------------
-- PURPOSE: Create Snowflake warehouse environment
-- --------------------------------------------------------

CREATE WAREHOUSE IF NOT EXISTS apple_sales_wh
WITH
WAREHOUSE_SIZE = 'XSMALL'
AUTO_SUSPEND = 60
AUTO_RESUME = TRUE;

CREATE DATABASE IF NOT EXISTS apple_sales_db;

USE DATABASE apple_sales_db;

CREATE SCHEMA IF NOT EXISTS analytics;

USE SCHEMA analytics;
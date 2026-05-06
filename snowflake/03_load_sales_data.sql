-- =========================================================
-- PURPOSE: Create raw warehouse table and load parquet data
-- =========================================================

CREATE OR REPLACE TABLE sales_data (
    sale_id STRING,
    sale_date DATE,
    year NUMBER,
    quarter STRING,
    month STRING,
    country STRING,
    region STRING,
    city STRING,
    product_name STRING,
    category STRING,
    storage STRING,
    color STRING,
    unit_price_usd FLOAT,
    discount_pct NUMBER,
    units_sold NUMBER,
    discounted_price_usd FLOAT,
    revenue_usd FLOAT,
    currency STRING,
    fx_rate_to_usd FLOAT,
    revenue_local_currency FLOAT
);

COPY INTO sales_data
FROM @apple_sales_stage
MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;

SELECT COUNT(*) AS total_records
FROM sales_data;
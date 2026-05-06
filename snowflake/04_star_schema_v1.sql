-- =========================================================
-- PURPOSE: Create simple star schema warehouse model
-- VERSION: V1 (without surrogate keys)
-- =========================================================

-- =========================================================
-- PRODUCT DIMENSION
-- =========================================================

CREATE OR REPLACE TABLE dim_product AS
SELECT DISTINCT
    product_name,
    category,
    storage,
    color
FROM sales_data;

-- =========================================================
-- LOCATION DIMENSION
-- =========================================================

CREATE OR REPLACE TABLE dim_location AS
SELECT DISTINCT
    country,
    region,
    city
FROM sales_data;

-- =========================================================
-- DATE DIMENSION
-- =========================================================

CREATE OR REPLACE TABLE dim_date AS
SELECT DISTINCT
    sale_date,
    year,
    quarter,
    month
FROM sales_data;

-- =========================================================
-- FACT TABLE
-- =========================================================

CREATE OR REPLACE TABLE fact_sales AS
SELECT
    sale_id,
    sale_date,
    country,
    region,
    city,
    product_name,
    revenue_usd,
    units_sold,
    discounted_price_usd,
    unit_price_usd,
    discount_pct
FROM sales_data;
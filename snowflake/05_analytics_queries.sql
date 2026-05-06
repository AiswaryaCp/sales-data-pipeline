-- =========================================================
-- PURPOSE: Business analytics queries
-- =========================================================

-- =========================================================
-- TOTAL REVENUE BY COUNTRY
-- =========================================================

SELECT
    country,
    SUM(revenue_usd) AS total_revenue
FROM fact_sales
GROUP BY country
ORDER BY total_revenue DESC;

-- =========================================================
-- TOP SELLING PRODUCTS
-- =========================================================

SELECT
    product_name,
    SUM(units_sold) AS total_units_sold
FROM fact_sales
GROUP BY product_name
ORDER BY total_units_sold DESC
LIMIT 10;

-- =========================================================
-- MONTHLY SALES TREND
-- =========================================================

SELECT
    year,
    month,
    SUM(revenue_usd) AS monthly_revenue
FROM dim_date d
JOIN fact_sales f
ON d.sale_date = f.sale_date
GROUP BY year, month
ORDER BY year, month;

-- =========================================================
-- CATEGORY PERFORMANCE
-- =========================================================

SELECT
    p.category,
    SUM(f.revenue_usd) AS category_revenue
FROM fact_sales f
JOIN dim_product p
ON f.product_name = p.product_name
GROUP BY p.category
ORDER BY category_revenue DESC;

-- =========================================================
-- AVERAGE DISCOUNT BY PRODUCT
-- =========================================================

SELECT
    product_name,
    AVG(discount_pct) AS avg_discount
FROM fact_sales
GROUP BY product_name
ORDER BY avg_discount DESC;

-- =========================================================
-- TOP REVENUE GENERATING CITIES
-- =========================================================

SELECT
    city,
    SUM(revenue_usd) AS city_revenue
FROM fact_sales
GROUP BY city
ORDER BY city_revenue DESC
LIMIT 10;
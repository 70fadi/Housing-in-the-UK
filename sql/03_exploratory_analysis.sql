-- Project: England and Wales Housing Market Analysis
-- Section 3: Exploratory Analysis
-- 1. Overall market performance by year
SELECT EXTRACT(
        YEAR
        FROM date_of_transfer
    ) AS year,
    COUNT(*) AS total_transactions,
    ROUND(AVG(price), 2) AS average_price,
    PERCENTILE_CONT(0.5) WITHIN GROUP (
        ORDER BY price
    ) AS median_price
FROM ppd_analysis
GROUP BY year
ORDER BY year;
-- 2. Property type performance by year
SELECT EXTRACT(
        YEAR
        FROM date_of_transfer
    ) AS year,
    property_type,
    COUNT(*) AS total_transactions,
    ROUND(AVG(price), 2) AS average_price,
    PERCENTILE_CONT(0.5) WITHIN GROUP (
        ORDER BY price
    ) AS median_price
FROM ppd_analysis
GROUP BY year,
    property_type
ORDER BY year,
    median_price DESC;
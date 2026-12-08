-- Project: England and Wales Housing Market Analysis
-- Section 1: Data Quality Checks
-- 1. Total records
SELECT COUNT(*) AS total_records
FROM ppd_clean;
-- 2. Check missing values
SELECT COUNT(*) FILTER (
        WHERE transaction_id IS NULL
    ) AS missing_transaction_ids,
    COUNT(*) FILTER (
        WHERE price IS NULL
    ) AS missing_prices,
    COUNT(*) FILTER (
        WHERE date_of_transfer IS NULL
    ) AS missing_dates,
    COUNT(*) FILTER (
        WHERE postcode IS NULL
    ) AS missing_postcodes,
    COUNT(*) FILTER (
        WHERE property_type IS NULL
    ) AS missing_property_types,
    COUNT(*) FILTER (
        WHERE county IS NULL
    ) AS missing_counties
FROM ppd_clean;
-- 3. Check duplicate transaction IDs
SELECT COUNT(*) - COUNT(DISTINCT transaction_id) AS duplicate_transaction_ids
FROM ppd_clean;
-- 4. Check unusually low and high prices
SELECT MIN(price) AS minimum_price,
    MAX(price) AS maximum_price,
    ROUND(AVG(price), 2) AS average_price,
    PERCENTILE_CONT(0.5) WITHIN GROUP (
        ORDER BY price
    ) AS median_price,
    COUNT(*) FILTER (
        WHERE price <= 1000
    ) AS transactions_under_1000,
    COUNT(*) FILTER (
        WHERE price >= 10000000
    ) AS transactions_over_10m
FROM ppd_clean;
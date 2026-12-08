-- Project: England and Wales Housing Market Analysis
-- This was executed in the PgAdmin / to avoid doing again and it will create another table.
-- Section 2: Data Cleaning
-- 1. Create cleaned table from raw data
CREATE TABLE ppd_clean AS
SELECT transaction_id,
    price::NUMERIC AS price,
    date_of_transfer::TIMESTAMP AS date_of_transfer,
    postcode,
    property_type,
    old_new,
    duration,
    paon,
    saon,
    street,
    locality,
    town_city,
    district,
    county,
    ppd_category_type,
    record_status
FROM ppd_raw;
-- 2. Create analysis table using Category A transactions
CREATE TABLE ppd_analysis AS
SELECT *
FROM ppd_clean
WHERE ppd_category_type = 'A';
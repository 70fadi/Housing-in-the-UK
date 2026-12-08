-- Project: England and Wales Housing Market Analysis
-- Section 4: Business Questions
/* Q1: How has the housing market changed between 2024 and 2026? */
select EXTRACT(
        YEAR
        FROM date_of_transfer
    ) as year,
    round(avg(price), 2) as avg_price,
    count(*) as total_transactions,
    PERCENTILE_CONT(0.5) within group (
        order by price
    ) as median_price
from ppd_analysis
where EXTRACT(
        MONTH
        FROM date_of_transfer
    ) <= 10
    and EXTRACT(
        YEAR
        FROM date_of_transfer
    ) in (2024, 2026)
group by EXTRACT(
        YEAR
        FROM date_of_transfer
    )
ORDER BY year
    /*Q2: Which property types have the highest median sale prices?*/
select property_type,
    EXTRACT(
        year
        from date_of_transfer
    ) as year,
    count(*) as total_transactions,
    ROUND(avg(price), 2) as avg_price,
    PERCENTILE_CONT (0.5) within group (
        order by price
    ) as median_price
from ppd_analysis
WHERE EXTRACT(
        YEAR
        FROM date_of_transfer
    ) IN (2024, 2026)
    AND EXTRACT(
        MONTH
        FROM date_of_transfer
    ) <= 10
group by property_type,
    year
    /* - GROUP BY year = one median per year.
     - GROUP BY year, property_type = one median per property type per year.*/
order by YEAR,
    median_price DESC
    /*Q3: Which counties are the most and least expensive? */
select county,
    EXTRACT(
        year
        from date_of_transfer
    ) as year,
    count(*) as total_transactions,
    ROUND(avg(price), 2) as avg_price,
    PERCENTILE_CONT (0.5) within group (
        order by price
    ) as median_price
FROM ppd_analysis
where EXTRACT(
        YEAR
        FROM date_of_transfer
    ) IN (2024, 2026)
    AND EXTRACT(
        MONTH
        FROM date_of_transfer
    ) <= 10
    and county IS NOT NULL
    AND TRIM(county) <> ''
group by year,
    county
HAVING COUNT(*) >= 100
order by median_price DESC
    /* Q4: How do median house prices change throughout the year? */
select count(*) as total_transactions,
    EXTRACT(
        month
        from date_of_transfer
    ) as month,
    EXTRACT(
        year
        from date_of_transfer
    ) as year,
    ROUND(AVG(price), 2) AS average_price,
    PERCENTILE_CONT (0.5) within group (
        order by price
    ) as median_price
from ppd_analysis
where EXTRACT(
        YEAR
        FROM date_of_transfer
    ) IN (2024, 2026)
    AND EXTRACT(
        MONTH
        FROM date_of_transfer
    ) <= 10
group by year,
    MONTH
order by year,
    MONTH
# England & Wales Housing Market Analysis: 2024 vs 2026

<video controls src="20261208-1146-05.2123527.mp4" title="Title"></video>

## Project Overview

This project analyses residential property transactions in England and Wales, comparing January–October 2024 with January–October 2026.

The aim was to explore changes in house prices, identify differences between property types, compare regional price levels and examine monthly housing market trends.

The analysis was completed using PostgreSQL for data exploration and analysis, and Power BI to build an interactive dashboard.

## Tools & Technologies

- PostgreSQL – Data cleaning, querying and analysis
- SQL – Aggregations, filtering, grouping and statistical calculations
- Power BI – Data visualisation and interactive dashboard
- Visual Studio Code – SQL development environment

## Business Questions

The project focuses on four key business questions:

1. **How has the housing market changed between 2024 and 2026?**
   - Compared average and median sale prices and transaction volumes.

2. **Which property types have the highest median sale prices?**
   - Compared detached, semi-detached, terraced and flat properties.

3. **Which areas are the most and least expensive?**
   - Identified the five most and least expensive areas using median sale prices.

4. **How do median house prices change throughout the year?**
   - Compared monthly median sale prices between 2024 and 2026.

## Key Findings

### Overall Housing Market

- Average sale price decreased from approximately £371,100 in 2024 to £359,771 in 2026.
- This represents a decrease of approximately 3.06%.
- Median sale price remained unchanged at £290,000 across both comparison periods.

### Regional Analysis

- Greater London recorded some of the highest median sale prices.
- Blaenau Gwent and other areas in Wales and northern England appeared among the least expensive areas.
- Lancashire's median sale price increased from £195,000 in 2024 to £200,000 in 2026.

### Monthly Trends

- August recorded the highest monthly median sale price in both years, at £300,000.
- The 2024 monthly median generally increased towards the end of the comparison period.
- The 2026 monthly median was relatively stable, ranging from £287,000 to £300,000.

## Data Source

The data was obtained from the official HM Land Registry Price Paid Data yearly files.

**Source:** [HM Land Registry – Price Paid Data](https://www.gov.uk/government/statistical-data-sets/price-paid-data-yearly-file)

The analysis uses the 2024 and 2026 datasets, focusing on transactions with a transfer date between January and October in each year.

## Data Preparation & Analysis

- Imported the yearly property transaction datasets into PostgreSQL.
- Combined the selected yearly datasets for analysis.
- Created an analysis table using standard residential property transactions (Category A).
- Explored the dataset and checked transaction records.
- Used SQL aggregate functions to calculate average prices, median prices and transaction counts.
- Used `PERCENTILE_CONT(0.5)` to calculate median sale prices.
- Grouped results by year, month, property type and area.
- Exported aggregated query results for Power BI visualisation.

## Dashboard

The Power BI dashboard presents:

- Overall housing market performance.
- Average and median sale price comparisons.
- Property prices by property type.
- The five most and least expensive areas.
- Monthly median sale price trends.
- An interactive year slicer for exploring yearly figures.

## Limitations

- The comparison covers January–October in both years to maintain a consistent period.
- The 2026 dataset is incomplete and may be affected by Land Registry registration delays, particularly for recent transactions.
- Transaction volumes should not be interpreted as a direct measure of market activity without considering data completeness.
- Changes in median prices do not necessarily represent changes in the value of the same properties. They can also reflect differences in the types of properties sold.
- The analysis covers England and Wales, not the entire United Kingdom.

## Data Attribution

Contains HM Land Registry data. Crown copyright and database rights apply. See the [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/).

## Author

Created as a portfolio project to demonstrate practical SQL analysis, data preparation and Power BI visualisation skills.

/*
===============================================================================
Date Range Exploration 
===============================================================================
Purpose:
    - To determine the temporal boundaries of key data points.
    - Finds the earliest and latest order_date from the fact_sales table. Calculates the total duration in months between them using PostgreSQL’s AGE() function (which gives a year–month–day interval).
    - To understand the range of historical data.

SQL Functions Used:
    - MIN(), MAX(), AGE(), EXTRACT()
===============================================================================
*/

-- ✅ Determine the first and last order date and the total duration in months
SELECT 
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date,
    EXTRACT(YEAR FROM AGE(MAX(order_date), MIN(order_date))) * 12 +
    EXTRACT(MONTH FROM AGE(MAX(order_date), MIN(order_date))) AS order_range_months
FROM gold.fact_sales;

-- ✅ Find the youngest and oldest customer based on birthdate
SELECT
    MIN(birthdate) AS oldest_birthdate,
    EXTRACT(YEAR FROM AGE(MIN(birthdate))) AS oldest_age,
    MAX(birthdate) AS youngest_birthdate,
    EXTRACT(YEAR FROM AGE(MAX(birthdate))) AS youngest_age
FROM gold.dim_customers;

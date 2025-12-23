/*
=============================================================
Date Range Exploration
=============================================================
Purpose:
    -To determine the temporal boundaries of key data points.
    -To understand the range of historical data

SQL function Used:
    -MIN(), MAX(), EXTRACT()
==============================================================
*/

-- Determine the first and last order date and the total duration in month

SELECT
    MIN(order_date)AS first_order_date,
    MAX(order_date)AS last_order_date,
    (EXTRACT(YEAR FROM AGE(MAX(order_date),MIN(order_date)))*12)+
    EXTRACT(MONTH FROM AGE(MAX(order_date),MIN(order_date)))AS order_range_month
FROM
    fact_sales;

-- Find the youngest and olderst customer based on birthdate(year)

SELECT
    MIN(birthdate)AS olderst_birthdate,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, MIN(birthdate)))AS oldest_age,
    MAX(birthdate) AS youngest_birthdate,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, MAX(birthdate))) AS youngest_age
FROM
    dim_customers;

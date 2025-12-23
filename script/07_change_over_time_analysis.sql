/*
======================================================================
Change Over Time Analysis
======================================================================
Purpose:
    -To track trends, growth, and changes in key metrics over time.
    -For time-series analysis and identifying seasonality.
    -To measure growth or decline over specific periods.
SQL Functions used:
    -Date functions (e.g., DATEPART, YEAR, MONTH)
    -Aggregate functions (e.g., SUM, COUNT)
======================================================================
*/

-- Analyse sales performance over time
-- Quick Date Functions

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(sales_amount) AS total_sales,
    COUNT(DISTINCT customer_key) AS total_customers,
    SUM(quantity) AS total_quantity_sold
FROM
    fact_sales
WHERE
    order_date IS NOT NULL
GROUP BY
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date);

-- using Date_trunc() function
SELECT
    DATE_TRUNC('MONTH',order_date)::date AS order_months,
    SUM(sales_amount) AS total_sales,
    COUNT(DISTINCT customer_key) AS total_customers,
    SUM(quantity) AS total_quantity_sold
FROM
    fact_sales
WHERE
    order_date IS NOT NULL
GROUP BY
    DATE_TRUNC('MONTH',order_date)::date
ORDER BY
    DATE_TRUNC('MONTH',order_date)::date;

-- using to_char() function
SELECT
    TO_CHAR(order_date, 'YYYY-MM')AS order_months,
    SUM(sales_amount) AS total_sales,
    COUNT(DISTINCT customer_key) AS total_customers,
    SUM(quantity) AS total_quantity_sold
FROM
    fact_sales
WHERE
    order_date IS NOT NULL
GROUP BY
    TO_CHAR(order_date, 'YYYY-MM')
ORDER BY
    TO_CHAR(order_date, 'YYYY-MM');

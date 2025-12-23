/*
====================================================================================
Cumuliative Analysis 
====================================================================================
Purpose: 
       -To calculate running totals or moving averages for key metrics.
       -To track performance over time cumulatively.
       -Useful for growth analysis or identifying long-term trends.

SQL Functions Used:
        -Windows Functions: SUM(), AVG() OVER()
====================================================================================
*/

-- Calculate the total sales per month
-- and the running total of sales over time
SELECT
    order_date,
    total_sales,
    average_price,
    SUM(total_sales) OVER(ORDER BY order_date)AS running_total_sales,
    ROUND(AVG(average_price) OVER(ORDER BY order_date),2)AS running_average_price
FROM(
SELECT
    DATE_TRUNC('YEAR', order_date)::DATE AS order_date,
    SUM(sales_amount) AS total_sales,
    ROUND(AVG(price),2) AS average_price
FROM
    fact_sales
WHERE
    order_date IS NOT NULL
GROUP BY
    DATE_TRUNC('YEAR', order_date)
ORDER BY
    DATE_TRUNC('YEAR', order_date)
) AS t
ORDER BY
    order_date;
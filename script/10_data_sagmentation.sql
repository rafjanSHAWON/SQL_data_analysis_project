/*
===============================================================================
Data Segmentation Analysis
==============================================================================
Purpose:
    -To group data into meaningful categories for targeted insights.
    -For customer segmentation, product categorization, or regional analysis.
SQL Function used:
    -CASE: Defines custom segmentation logic.
    -GROUP BY: Groups data into segments.
==============================================================================
*/

/*
Segment products into cost ranges and count how many products fall into each segment
*/

WITH product_segment AS(
SELECT
    product_key,
    product_name,
    cost,
    CASE
        WHEN cost < 100 THEN 'Below 100'
        WHEN cost BETWEEN 100 AND 500 THEN '100-500'
        WHEN cost BETWEEN 500 AND 1000 THEN '500-1000'
        ELSE 'Above 1000'
    END AS cost_range
FROM
    dim_products
)
SELECT
    cost_range,
    COUNT(product_key) AS total_products
FROM
    product_segment
GROUP BY
    cost_range
ORDER BY
     COUNT(product_key) DESC;

/*
Group customers into three segments based on their spending behavior:
    -VIP: Customer with at least 12 month of history and spending more than 5,000.
    -Regular: Customer with at least 12 month of history but sepnding 5,000 or less.
    -New: Customer with a lifespan less than 12 month.
And find the total number of customer by each group 
*/

WITH customer_spanding AS(
SELECT
    c.customer_key,
    SUM(f.sales_amount)AS total_spending,
    MIN(order_date)AS first_order,
    MAX(order_date)AS last_order,
    (EXTRACT(YEAR FROM AGE(MAX(order_date),MIN(order_date)))*12)+
    EXTRACT(MONTH FROM AGE(MAX(order_date),MIN(order_date)))AS lifespans
FROM
    fact_sales AS f
LEFT JOIN
    dim_customers AS c
ON
    f.customer_key = c.customer_key
GROUP BY
    c.customer_key
)
SELECT
    customer_sagment,
   COUNt(customer_key)AS total_customer
FROM(
SELECT
    customer_key,
    CASE 
        WHEN lifespans >=12 AND total_spending > 5000 THEN 'VIP'
        WHEN lifespans >=12 AND total_spending <= 5000 THEN 'Regular'
        ELSE 'New'
    END AS customer_sagment
FROM
    customer_spanding
)
GROUP BY 
    customer_sagment
ORDER BY 
    COUNt(customer_key)DESC;
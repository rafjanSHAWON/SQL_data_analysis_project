/*
=======================================================================
Rankig Analysis
=======================================================================
Purpose:
    -To rank items (e.g., products, customers) based one performance or ohter metraics.
    -To identify  top performers and laggards.
=======================================================================
SQL Function used:
    -Windows Ranking Functions: RANK(), DENSE_RANK(), ROW_NUMBER()
    -Clauses: GROUP BY, ORDER BY.
=======================================================================
*/

-- Which 5 product generating the highest Revenvue?
-- Simple Ranking
SELECT
    p.product_name,
    SUM(f.sales_amount) AS total_revenvue
FROM
    fact_sales f
LEFT JOIN
    dim_products p 
ON
    f.product_key = p.product_key
GROUP BY
    p.product_name
ORDER BY
     SUM(f.sales_amount) DESC
LIMIT 5;

-- Complex but Flexible Ranking using windows functions with Subquery.
SELECT
    *
FROM(
SELECT
    p.product_name,
    SUM(f.sales_amount) AS total_revenvue,
    RANK() OVER(ORDER BY  SUM(f.sales_amount) DESC) AS revenvue_rank
FROM
    fact_sales AS f
LEFT JOIN
    dim_products AS p
ON
    f.product_key = p.product_key
GROUP BY
    p.product_name) AS ranked_b
WHERE
    revenvue_rank<=5;

-- What are the 5 worst-performing products in terms of sales?
SELECT
    p.product_name,
    SUM(f.sales_amount) AS total_revenvue
FROM
    fact_sales f
LEFT JOIN
    dim_products p 
ON
    f.product_key = p.product_key
GROUP BY
    p.product_name
ORDER BY
     SUM(f.sales_amount)
LIMIT 5;
-- Find the top 10 customers who have generated the highest revenue.
SELECT
    c.customer_key,
    c.first_name,
    c.last_name,
    SUM(f.sales_amount)AS total_revenue
FROM
    fact_sales f
LEFT JOIN
    dim_customers c
ON
    f.customer_key = c.customer_key
GROUP BY
    c.customer_key,
    c.first_name,
    c.last_name
ORDER BY
     SUM(f.sales_amount) DESC
LIMIT 10;

-- The 3 customers with the fewest orders placed.
SELECT
    c.customer_key,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT f.order_number)AS total_orders_placed
FROM
    fact_sales f
LEFT JOIN
    dim_customers c
ON
    f.customer_key = c.customer_key
GROUP BY
    c.customer_key,
    c.first_name,
    c.last_name
ORDER BY
     COUNT(DISTINCT f.order_number) ASC
LIMIT 3;
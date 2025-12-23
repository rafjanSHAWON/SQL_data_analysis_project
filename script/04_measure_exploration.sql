/*
=============================================================================

Mesures Exploration(key metrics)
=============================================================================
Purpose:
    -To calculate aggregated metrics(e.g., total averages) for quick insights
    -To identify overall trends or spot anomlies.
SQL Functions Used:
    -COUNT(), SUM(), AVG()
=============================================================================
*/

--Find the Total Sales
SELECT
    SUM(sales_amount)AS total_sales
FROM
    fact_sales;

--Find how many items are sold
SELECT
    SUM(quantity)AS total_quantity
FROM
    fact_sales;

-- Find the average selling price
SELECT
    AVG(price)AS avg_price
FROM
    fact_sales;

--Find the total number of order
SELECT
    COUNT(order_number)AS total_order
FROM
    fact_sales;

SELECT
    COUNT(DISTINCT order_number)AS total_order
FROM
    fact_sales;

-- Find the total number of product
SELECT
    COUNT(product_name)AS total_product
FROM
    dim_products;

-- Find the total number of customers
SELECT
    COUNT(customer_key)AS total_customer
FROM
    dim_customers;

-- Find the total number of customers that has placed an order
SELECT
    COUNT(DISTINCT customer_key)AS total_customers
FROM
    dim_customers;

-- Generate a Report that shows all key metrics of the business

SELECT
    'total_sales' AS measure_name,
    SUM(sales_amount)AS measure_value
FROM    
    fact_sales
UNION ALL
SELECT
    'total_quantity',
    SUM(quantity)
FROM
    fact_sales
UNION ALL
SELECT
    'average_price',
    ROUND(AVG(price),3)
FROM
    fact_sales
UNION ALL
SELECT
    'total_order',
    COUNT(DISTINCT order_number)
FROM
    fact_sales
UNION ALL
SELECT
    'total_product',
    COUNT(DISTINCT product_name)
FROM
    dim_products
UNION ALL
SELECT
    'total_customers',
    COUNT(customer_key)
FROM
    dim_customers;
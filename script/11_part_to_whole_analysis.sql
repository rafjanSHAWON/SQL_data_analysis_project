/*
================================================================================
Part - to -whole analysis
================================================================================
Purpose:
    -To compare performance or metrics across dimensions or time periods.
    -To evaluate difference between categories.


SQL Function Used:
    -SUM(), AVG(): Aggreagates values for comparions
    -Window functions: SUM() OVER() for total calculation
================================================================================
*/

-- Which category contributre the most to overall sales?

WITH category_sales AS(
SELECT
    SUM(f.sales_amount)AS total_sales,
    p.category
FROM
    fact_sales AS f
LEFT JOIN
    dim_products AS p
ON
    f.product_key = p.product_key
GROUP BY
    p.category
)
SELECT
    category,
    SUM(total_sales) OVER()AS overall_sales,
    ROUND((total_sales ::numeric / SUM(total_sales) OVER() *100),2)AS per_of_total
FROM
    category_sales
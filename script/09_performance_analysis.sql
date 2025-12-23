/*
==========================================================================
Performance Analysis(Year-over-year, Month-over-month)
==========================================================================
Purpose:
    -To measure the performance of pruducts, customers, or regions over time.
    -For benchmarking and identifying high-performiing entities.
    -To track yearly trends and growth .
SQL Function Used:
    -LAG(): Accesses data from previous rows.
    -AVG() OVER(): Computes average values within partitions.
    -CASE:Defines conditional logic for trend analysis.
==========================================================================
*/

/*
Analyze the yearly performance of products by comparing their sales 
to both the average sales performance of the product and the previouse year's sales */

WITH yearly_product_sales AS (
    SELECT
        EXTRACT(YEAR FROM f.order_date) AS order_year,
        p.product_name,
        SUM(f.sales_amount) AS current_sales
    FROM
        fact_sales AS f
    LEFT JOIN
        dim_products AS p
    ON
        f.product_key = p.product_key
    WHERE
        f.order_date IS NOT NULL
    GROUP BY
        EXTRACT(YEAR FROM f.order_date),
        p.product_name
)
SELECT
    order_year,
    product_name,
    current_sales,
    ROUND(AVG(current_sales) OVER(PARTITION BY product_name),2) AS avg_product_sales,
    current_sales - ROUND(AVG(current_sales) OVER(PARTITION BY product_name),2) AS diff_avg,
    CASE
        WHEN current_sales > ROUND(AVG(current_sales) OVER(PARTITION BY product_name),2) THEN 'Above Avg'
        WHEN current_sales < ROUND (AVG(current_sales) OVER(PARTITION BY product_name),2) THEN 'Below Avg'
        ELSE 'avg'
    END AS avg_change,
-- year over year change
    LAG(current_sales) OVER(PARTITION BY product_name ORDER BY order_year)AS py_sale ,
    current_sales - LAG(current_sales) OVER(PARTITION BY product_name ORDER BY order_year)AS dif_py,
    CASE
        WHEN current_sales - LAG(current_sales) OVER(PARTITION BY product_name ORDER BY order_year) > 0 THEN 'Increase'
        WHEN current_sales - LAG(current_sales) OVER(PARTITION BY product_name ORDER BY order_year) < 0 THEN 'Decrease'
        ELSE 'No Change'
    END AS previour_year_change
FROM    
    yearly_product_sales
ORDER BY 
    product_name,
    order_year;


/*
=======================================================================================
Dimensions Exploration
=======================================================================================

Purpose:
- To explore the structure of diemnsio tables

SQL function used;
    -DISTINCT
    -ORDER BY
=======================================================================================
*/

-- Retrives a list of unique countries form which customers originate

SELECT DISTINCT
    country
FROM 
    dim_customers
ORDER BY
    country;


-- Retrieve a list of unique categories, and product

SELECT DISTINCT
    category,
    subcategory,
    product_name
FROM
    dim_products
ORDER BY
    category,
    subcategory,
    product_name;
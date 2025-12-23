/*
===============================================================================
database exploration
===============================================================================
*/
-- List all tables in the current database

SELECT
    table_schema,
    table_name,
    table_type
FROM
    information_schema.tables 
WHERE
    table_schema NOT IN('pg_catalog','information_schema');


-- get column details for dim_customers

SELECT
    column_name,
    data_type,
    is_nullable,
    character_maximum_length
FROM
    information_schema.columns
WHERE 
    table_name ='dim_customers'
AND
    table_schema = 'public';




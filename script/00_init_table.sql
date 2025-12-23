/*
==================================================================================================
PostgreSQL Data Warehouse Setup
==================================================================================================
Purpose: Create and Load data in database
*/

-- Create Dimension Table: customers

CREATE TABLE dim_customers(
    customer_key SERIAL PRIMARY KEY,
    cusomer_id INT,
    customer_number VARCHAR(50),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    country VARCHAR(50),
    marital_status VARCHAR(50),
    gender varchar(50),
    birthdate DATE,
    create_date DATE
);

SELECT * FROM dim_customers;

CREATE TABLE dim_products(
    product_key INT,
    product_id INT,
    product_number VARCHAR(50),
    product_name VARCHAR(50),
    category_id VARCHAR(50),
    category VARCHAR(50),
    subcategory VARCHAR(50),
    maintenance VARCHAR(50),
    cost INT,
    product_line VARCHAR(50),
    start_date DATE
);

SELECT * FROM dim_products;

CREATE TABLE fact_sales(
    order_number VARCHAR(50),
    product_key INT,
    customer_key INT,
    order_date DATE,
    shipping_date DATE,
    due_date DATE,
    sales_amount INT,
    quantity INT,
    price INT
);

SELECT * FROM fact_sales;

/*
==============================================================================
insert data in that table
==============================================================================
*/

COPY dim_customers
FROM 'F:\first_git_project\dataset\CSV file\gold.dim_customers.csv'
DELIMITER ',' CSV HEADER;

SELECT * FROM dim_customers;


COPY dim_products 
FROM 'F:\first_git_project\dataset\CSV file\gold.dim_products.csv'
DELIMITER ',' CSV HEADER;

SELECT * FROM dim_products;

COPY fact_sales
FROM 'F:\first_git_project\dataset\CSV file\gold.fact_sales.csv'
DELIMITER ',' CSV HEADER;

SELECT * FROM fact_sales;
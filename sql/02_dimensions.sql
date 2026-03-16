CREATE TABLE dim_customers (
custom_id VARCHAR(10) PRIMARY KEY,
custom_name VARCHAR(100),
custom_country VARCHAR(50),
custom_segment VARCHAR(50),
custom_createdAt DATE
);
INSERT INTO dim_customers
SELECT * FROM stg_customers;

CREATE TABLE dim_products (
product_sku VARCHAR(20) PRIMARY KEY,
product_category VARCHAR(50),
product_cost DECIMAL(10,2)
);
INSERT INTO dim_products
SELECT * FROM stg_products;
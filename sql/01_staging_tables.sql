CREATE TABLE stg_customers AS
SELECT DISTINCT
    custom_id,
    custom_name,
    custom_country,
    custom_segment,
    custom_createdAt
FROM customers
WHERE custom_id IS NOT NULL;

CREATE TABLE stg_products AS
SELECT
    product_sku,
    product_category,
    product_cost
FROM products
WHERE product_status = "True";

CREATE TABLE stg_orders AS
SELECT DISTINCT
    order_id,
    customer_id,
    product_sku,
    order_quantity,
    order_unitPrice,
    DATE(order_date) AS order_date,
    order_channel
FROM orders
WHERE order_quantity > 0
AND order_unitPrice >= 0
AND order_id IS NOT NULL;
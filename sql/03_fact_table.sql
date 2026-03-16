CREATE TABLE fact_orders AS
SELECT
    o.order_id,
    o.customer_id,
    o.product_sku,
    o.order_quantity,
    o.order_unitPrice,
    (o.order_quantity * o.order_unitPrice) AS revenue,
    (o.order_quantity * (o.order_unitPrice - p.product_cost)) AS margin,
    o.order_date,
    o.order_channel
FROM stg_orders o
JOIN dim_products p
ON o.product_sku = p.product_sku;

ALTER TABLE fact_orders
ADD CONSTRAINT fk_customer
FOREIGN KEY (customer_id)
REFERENCES dim_customers(custom_id);

ALTER TABLE fact_orders
ADD CONSTRAINT fk_product
FOREIGN KEY (prodcut_sku)
REFERENCES dim_products(product_sku);
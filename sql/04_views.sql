CREATE VIEW vw_sales AS
SELECT
f.order_id,
f.product_sku,
f.order_date,
f.order_channel,
c.custom_id,
c.custom_name AS customer_name,
c.custom_country,
c.custom_segment,
p.product_category,
f.order_quantity,
f.order_unitPrice,
f.revenue,
f.margin
FROM fact_orders f
JOIN dim_customers c
ON f.customer_id = c.custom_id
JOIN dim_products p
ON f.product_sku = p.product_sku;
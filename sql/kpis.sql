/* VENTAS TOTALES */
SELECT SUM(revenue) AS total_sales
FROM fact_orders;

/* MARGEN TOTAL */
SELECT SUM(margin) AS total_margin
FROM fact_orders;

/* NUMERO DE PEDIDOS */
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM fact_orders;

/* TICKET PROMEDIO */
SELECT
SUM(revenue) / COUNT(DISTINCT order_id) AS avg_ticket
FROM fact_orders;

/* VENTAS POR MES */
SELECT 
DATE_FORMAT(order_date,'%Y-%m') AS month, 
SUM(revenue) AS sales 
FROM fact_orders 
GROUP BY month
ORDER BY month;

/* VENTAS POR CANAL */
SELECT
order_channel,
SUM(revenue) AS sales
FROM fact_orders
GROUP BY order_channel;

/* MARGEN POR CATEGORIA */
SELECT
p.product_category,
SUM(f.margin) AS margin
FROM fact_orders f
JOIN dim_products p
ON f.product_sku = p.product_sku
GROUP BY p.product_category;

/* TOP 10 CLIENTES */
SELECT
c.custom_name,
SUM(f.revenue) AS revenue
FROM fact_orders f
JOIN dim_customers c
ON f.customer_id = c.custom_id
GROUP BY c.custom_name
ORDER BY revenue DESC
LIMIT 10;

/* TOP 10 PRODUCTOS */
SELECT
product_sku,
SUM(order_quantity) AS qty
FROM fact_orders
GROUP BY product_sku
ORDER BY qty DESC
LIMIT 10;
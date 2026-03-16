# RoseAmor – Prueba Técnica de Ingeniería de Datos

## Descripción

En este proyecto se implementa una solución completa **end-to-end de ingeniería de datos**, utilizando los archivos CSV proporcionados en la prueba técnica.

El objetivo es transformar datos crudos en un dataset analítico confiable, construir un dashboard de inteligencia de negocios y desarrollar una aplicación web simple para registrar nuevos pedidos.

Tecnologías utilizadas:

* MySQL y MySQL Workbench (almacenamiento y transformación de datos)
* Power BI (visualización y análisis)
* Python + Flask (aplicación web)
* GitHub (control de versiones)

---

# Arquitectura de la solución

La solución sigue una arquitectura por capas común en pipelines de datos.

CSV (Datos crudos)
↓
Tablas Staging (stg_)
↓
Tablas de Dimensión (dim_)
↓
Tabla de Hechos (fact_orders)
↓
Vista Analítica (vw_sales)
↓
Dashboard en Power BI

---

# Explicación de las capas

## Capa Raw

Contiene los archivos CSV originales proporcionados en la prueba:

* customers.csv
* orders.csv
* products.csv

---

## Capa Staging

En esta capa se cargan los datos directamente desde los CSV antes de realizar transformaciones.

Tablas:

* stg_customers
* stg_orders
* stg_products

Esta capa permite validar la calidad de los datos antes de moverlos al modelo analítico.

---

## Capa de Transformación

Los datos se limpian y normalizan antes de insertarlos en tablas de dimensión.

Tablas:

* dim_customers
* dim_products

Estas tablas contienen información descriptiva utilizada para análisis.

---

## Capa de Hechos

Los datos transaccionales de ventas se almacenan en la tabla:

fact_orders

Esta tabla contiene métricas clave como:

* revenue (ingresos)
* margin (margen)

---

## Capa de Consumo

Se creó una vista para facilitar el acceso desde herramientas de BI.

Vista:

vw_sales

Esta vista une:

* clientes
* productos
* pedidos

y es utilizada directamente por el dashboard.

---

# Limpieza y validación de datos

Durante el proceso de transformación se consideraron posibles problemas de calidad de datos.

### Eliminación de duplicados

Clientes y productos se cargan utilizando `SELECT DISTINCT` para evitar duplicados.

### Valores nulos

Registros con identificadores clave faltantes (como `customer_id` o `product_sku`) son descartados.

### Validaciones adicionales

Para mejorar la calidad de los datos se aplicaron las siguientes reglas:

* **Cantidades positivas:** registros con `order_quantity <= 0` fueron descartados.
* **Precios positivos:** se validó que `order_unitPrice > 0`.
* **Claves obligatorias:** se descartan registros sin cliente o producto válido.

### Formato de fechas

Las fechas fueron normalizadas a tipos DATE o DATETIME compatibles con MySQL.

---

# Modelo de datos

El proyecto utiliza un **modelo Star Schema (Esquema Estrella)**.

Tablas de dimensión:

* dim_customers
* dim_products

Tabla de hechos:

* fact_orders

Relaciones:

fact_orders.customer_id → dim_customers.custom_id
fact_orders.product_sku → dim_products.product_sku

Este modelo permite realizar análisis de ventas de manera eficiente.

---

# Scripts SQL

Todos los scripts SQL se encuentran en la carpeta **sql/**.

01_staging_tables.sql
Crea las tablas de staging.

02_dimensions.sql
Crea y carga las tablas de dimensión.

03_fact_table.sql
Crea la tabla de hechos y calcula métricas de negocio.

04_views.sql
Crea la vista vw_sales utilizada por el dashboard.

kpis.sql
Contiene consultas analíticas para generar métricas.

---

# Dashboard de BI

El dashboard fue desarrollado utilizando Power BI.

Archivo:

dashboard/RoseAmor_Dashboard.pbix

## KPIs principales

El dashboard incluye los siguientes indicadores:

* Ventas Totales (Total Sales)
* Margen Total (Total Margin)
* Número de Pedidos (Total Orders)
* Ticket Promedio (Average Ticket)

## Métricas analíticas adicionales

También se agregaron métricas derivadas para enriquecer el análisis.

### Margin %

Porcentaje de margen obtenido sobre las ventas totales.

DAX:

Margin % = DIVIDE([Total Margin],[Total Sales])

### Sales per Customer

Promedio de ventas por cliente.

DAX:

Sales per Customer = DIVIDE([Total Sales], DISTINCTCOUNT(vw_sales[customer_id]))

---

# Visualizaciones del dashboard

El dashboard incluye:

* Ventas por mes
* Ventas por canal
* Margen por categoría
* Top 10 clientes por ingresos
* Top 10 productos más vendidos

### Filtros

* Rango de fechas
* Canal de venta
* Categoría de producto
* País del cliente

---

# Aplicación web

Se desarrolló una aplicación web simple para registrar nuevos pedidos.

Tecnología:

Python + Flask

Ubicación del código:

webapp/

La aplicación incluye un formulario con los siguientes campos:

* order_id
* customer_id
* sku
* quantity
* unit_price
* order_date
* channel

## Validaciones implementadas

* campos obligatorios
* cantidad mayor a cero
* precio no negativo
* formato de fecha válido

Los pedidos se almacenan directamente en la tabla `orders` de MySQL.

---

# Cómo ejecutar el proyecto

## 1. Crear base de datos

Ejemplo:

CREATE DATABASE roseamor_test;

---

## 2. Ejecutar scripts SQL

Ejecutar los scripts en este orden:

1. 01_staging_tables.sql
2. 02_dimensions.sql
3. 03_fact_table.sql
4. 04_views.sql

---

## 3. Importar archivos CSV

Importar los archivos en las tablas staging:

customers.csv → stg_customers
orders.csv → stg_orders
products.csv → stg_products

---

## 4. Abrir el dashboard

Abrir el archivo:

dashboard/RoseAmor_Dashboard.pbix

Actualizar la conexión de datos.

---

## 5. Ejecutar la aplicación web

Ir a la carpeta webapp:

cd webapp

Ingresar sus credenciales a la base de datos en el archivo app.py en la sección:

db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="12345678",
    database="roseamor_test"
)

Instalar dependencias:

pip install -r requirements.txt

Ejecutar la aplicación:

python app.py

Abrir en navegador:

http://127.0.0.1:5000

---

# Actualización de datos

Si llegan nuevos archivos CSV:

1. Cargar los datos en las tablas staging.
2. Ejecutar nuevamente los scripts de transformación.
3. Actualizar el dashboard en Power BI.

Esto mantiene actualizado el dataset analítico.

---

# Autor

Solución desarrollada para la prueba técnica de **Full Stack Data Engineer en RoseAmor**.

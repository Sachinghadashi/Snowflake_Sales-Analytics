CREATE WAREHOUSE sales_wh
WITH WAREHOUSE_SIZE = 'XSMALL'
AUTO_SUSPEND = 60
AUTO_RESUME = TRUE;

USE WAREHOUSE sales_wh;

CREATE DATABASE sales_db;
USE DATABASE sales_db;

CREATE SCHEMA analytics;
USE SCHEMA analytics;

CREATE TABLE customers (
  customer_id INT,
  name STRING,
  city STRING
);

CREATE TABLE products (
  product_id INT,
  product_name STRING,
  price INT
);

CREATE TABLE orders (
  order_id INT,
  customer_id INT,
  product_id INT,
  quantity INT,
  order_date DATE
);

SALES_DB.ANALYTICS.CUSTOMERSSALES_DB.ANALYTICS.CUSTOMERS


SELECT
  c.name,
  p.product_name,
  o.quantity,
  o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

SELECT * FROM orders;
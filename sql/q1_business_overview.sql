-- Q1. Загальний обсяг бізнесу
-- Кількість замовлень, унікальних клієнтів та період даних.

-- Усього замовлень
SELECT COUNT(*) AS total_orders
FROM olist_orders_dataset;

-- Унікальні customer_id (увага: унікальні на рівні замовлення, не людини)
SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM olist_orders_dataset;

-- Період даних: найраніша і найпізніша дата замовлення
SELECT
    MIN(order_purchase_timestamp) AS first_order,
    MAX(order_purchase_timestamp) AS last_order
FROM olist_orders_dataset;

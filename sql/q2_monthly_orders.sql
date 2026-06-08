-- Q2. Динаміка замовлень по місяцях
-- Кількість замовлень за кожен місяць (тренд і сезонність).

SELECT
    strftime('%Y-%m', order_purchase_timestamp) AS order_month,
    COUNT(*) AS orders_count
FROM olist_orders_dataset
GROUP BY order_month
ORDER BY order_month;
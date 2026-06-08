-- Q4. Середній чек і розподіл сум замовлень

-- Базова статистика чека через підзапит
SELECT
    ROUND(AVG(order_total), 2) AS avg_order_value,
    ROUND(MIN(order_total), 2) AS min_order_value,
    ROUND(MAX(order_total), 2) AS max_order_value
FROM (
    SELECT order_id, SUM(price) AS order_total
    FROM olist_order_items_dataset
    GROUP BY order_id
);

-- Сегментація замовлень за ціновими діапазонами (CASE WHEN)
SELECT
    CASE
        WHEN order_total < 50  THEN '1. до R$50'
        WHEN order_total < 100 THEN '2. R$50-100'
        WHEN order_total < 200 THEN '3. R$100-200'
        WHEN order_total < 500 THEN '4. R$200-500'
        ELSE '5. R$500+'
    END AS price_segment,
    COUNT(*) AS orders_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS pct_of_orders
FROM (
    SELECT order_id, SUM(price) AS order_total
    FROM olist_order_items_dataset
    GROUP BY order_id
)
GROUP BY price_segment
ORDER BY price_segment;
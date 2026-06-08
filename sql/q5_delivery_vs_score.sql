-- Q5. Вплив швидкості доставки на оцінку клієнта
-- Час доставки (julianday) + JOIN з відгуками.

SELECT
    CASE
        WHEN delivery_days <= 7  THEN '1. 0-7 днів (швидко)'
        WHEN delivery_days <= 15 THEN '2. 8-15 днів (норма)'
        WHEN delivery_days <= 30 THEN '3. 16-30 днів (повільно)'
        ELSE '4. 30+ днів (дуже довго)'
    END AS delivery_speed,
    COUNT(*) AS orders_count,
    ROUND(AVG(review_score), 2) AS avg_score
FROM (
    SELECT
        o.order_id,
        julianday(o.order_delivered_customer_date) - julianday(o.order_purchase_timestamp) AS delivery_days,
        r.review_score
    FROM olist_orders_dataset AS o
    JOIN olist_order_reviews_dataset AS r
        ON o.order_id = r.order_id
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
)
GROUP BY delivery_speed
ORDER BY delivery_speed;
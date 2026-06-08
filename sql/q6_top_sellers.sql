-- Q6. Топ-продавці та частка ринку
-- Віконні функції: RANK, частка ринку, наростаючий підсумок.

SELECT
    seller_id,
    total_revenue,
    RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank,
    ROUND(total_revenue * 100.0 / SUM(total_revenue) OVER (), 2) AS pct_of_total,
    ROUND(
        SUM(total_revenue) OVER (ORDER BY total_revenue DESC) * 100.0
        / SUM(total_revenue) OVER (),
        2
    ) AS cumulative_pct
FROM (
    SELECT seller_id, SUM(price) AS total_revenue
    FROM olist_order_items_dataset
    GROUP BY seller_id
)
ORDER BY total_revenue DESC
LIMIT 10;
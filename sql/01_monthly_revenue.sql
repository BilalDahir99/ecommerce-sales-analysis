-- Q1: How do orders and revenue evolve month by month?
-- Only delivered orders count as revenue.
SELECT
    strftime('%Y-%m', o.order_purchase_timestamp)   AS month,
    COUNT(DISTINCT o.order_id)                      AS orders,
    ROUND(SUM(oi.price), 2)                         AS revenue,
    ROUND(SUM(oi.price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY month
ORDER BY month;

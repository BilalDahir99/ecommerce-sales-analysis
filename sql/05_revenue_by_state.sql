-- Q5: Where are the customers, and how much does shipping cost them?
SELECT
    c.customer_state                         AS state,
    COUNT(DISTINCT o.order_id)               AS orders,
    ROUND(SUM(oi.price), 2)                  AS revenue,
    ROUND(AVG(oi.freight_value), 2)          AS avg_freight,
    ROUND(100.0 * SUM(oi.freight_value) / SUM(oi.price), 1) AS freight_pct_of_price
FROM orders o
JOIN customers c    ON c.customer_id = o.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY state
ORDER BY revenue DESC
LIMIT 10;

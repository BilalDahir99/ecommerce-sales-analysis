-- Q4: How many customers come back for a second order?
-- customer_unique_id identifies a person; customer_id is per order.
WITH orders_per_customer AS (
    SELECT c.customer_unique_id, COUNT(DISTINCT o.order_id) AS n_orders
    FROM orders o
    JOIN customers c ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT
    COUNT(*)                                     AS customers,
    SUM(n_orders > 1)                            AS repeat_customers,
    ROUND(100.0 * SUM(n_orders > 1) / COUNT(*), 2) AS repeat_rate_pct
FROM orders_per_customer;

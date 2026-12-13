-- Q6: RFM scoring. How recently, how often and how much does each customer buy?
-- Recency and Monetary are split into quintiles (1 = worst, 5 = best) with NTILE.
-- Frequency is not scored in quintiles: ~97% of customers have exactly 1 order.
WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        MAX(o.order_purchase_timestamp) AS last_order,
        COUNT(DISTINCT o.order_id)      AS frequency,
        SUM(oi.price)                   AS monetary
    FROM orders o
    JOIN customers c    ON c.customer_id = o.customer_id
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
),
rfm AS (
    SELECT
        *,
        CAST(julianday((SELECT MAX(last_order) FROM customer_orders))
             - julianday(last_order) AS INTEGER) AS recency_days
    FROM customer_orders
),
scored AS (
    SELECT
        *,
        NTILE(5) OVER (ORDER BY recency_days DESC) AS r_score,
        NTILE(5) OVER (ORDER BY monetary)          AS m_score
    FROM rfm
)
SELECT
    r_score,
    m_score,
    COUNT(*)                          AS customers,
    SUM(frequency > 1)                AS repeat_customers,
    ROUND(AVG(recency_days))          AS avg_recency_days,
    ROUND(AVG(monetary), 2)           AS avg_monetary
FROM scored
GROUP BY r_score, m_score
ORDER BY r_score DESC, m_score DESC;

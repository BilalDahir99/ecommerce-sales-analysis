-- Q3: Does late delivery hurt customer review scores?
WITH delivered AS (
    SELECT
        o.order_id,
        CASE
            WHEN julianday(o.order_delivered_customer_date)
               > julianday(o.order_estimated_delivery_date) THEN 'late'
            ELSE 'on_time'
        END AS delivery_status
    FROM orders o
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
)
SELECT
    d.delivery_status,
    COUNT(*)                                   AS orders,
    ROUND(AVG(r.review_score), 2)              AS avg_review_score,
    ROUND(100.0 * AVG(r.review_score <= 2), 1) AS pct_bad_reviews
FROM delivered d
JOIN order_reviews r ON r.order_id = d.order_id
GROUP BY d.delivery_status;

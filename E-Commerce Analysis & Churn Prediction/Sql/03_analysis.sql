-- Monthly revenue, orders, and customers
SELECT
    DATE_TRUNC('month', invoice_date)::date AS month,
    ROUND(SUM(revenue), 2) AS revenue,
    COUNT(DISTINCT invoice_no) AS orders,
    COUNT(DISTINCT customer_id) AS customers
FROM analytics.online_retail
GROUP BY 1
ORDER BY 1;

-- Top countries by revenue

SELECT
    country,
    ROUND(SUM(revenue), 2) AS revenue,
    COUNT(DISTINCT customer_id) AS customers
FROM analytics.online_retail
GROUP BY country
ORDER BY revenue DESC
LIMIT 10;

-- Top products by revenue
SELECT
    description,
    ROUND(SUM(revenue), 2) AS revenue,
    SUM(quantity) AS units_sold
FROM analytics.online_retail
GROUP BY description
ORDER BY revenue DESC
LIMIT 10;

-- Highest-value customers
SELECT
    customer_id,
    ROUND(SUM(revenue), 2) AS customer_revenue,
    COUNT(DISTINCT invoice_no) AS orders
FROM analytics.online_retail
GROUP BY customer_id
ORDER BY customer_revenue DESC
LIMIT 10;

-- Repeat-purchase rate
WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT invoice_no) AS orders
    FROM analytics.online_retail
    GROUP BY customer_id
)
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE orders > 1) AS repeat_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE orders > 1) / COUNT(*),
        2
    ) AS repeat_customer_rate_pct
FROM customer_orders;
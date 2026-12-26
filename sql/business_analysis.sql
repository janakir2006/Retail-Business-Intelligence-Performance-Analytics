-- 1. Monthly Revenue, Orders, AOV & MoM Growth (delivered/non-canceled orders)
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', o.order_purchase_timestamp)::DATE AS month_start,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(oi.price) AS merchandise_revenue,
        SUM(oi.freight_value) AS freight_revenue,
        SUM(oi.item_total_value) AS gross_order_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status NOT IN ('canceled', 'unavailable')
      AND o.order_purchase_timestamp IS NOT NULL
    GROUP BY 1
)
SELECT
    month_start,
    total_orders,
    ROUND(merchandise_revenue, 2) AS merchandise_revenue,
    ROUND(gross_order_value / NULLIF(total_orders, 0), 2) AS avg_order_value,
    ROUND(
        100.0 * (merchandise_revenue - LAG(merchandise_revenue) OVER (ORDER BY month_start))
        / NULLIF(LAG(merchandise_revenue) OVER (ORDER BY month_start), 0),
        2
    ) AS mom_revenue_growth_pct
FROM monthly_sales
ORDER BY month_start;

-- 2. Top & Bottom Categories by Revenue and Freight Ratio
SELECT
    p.product_category_name_english AS category,
    COUNT(DISTINCT oi.order_id) AS orders_count,
    ROUND(SUM(oi.price), 2) AS revenue,
    ROUND(SUM(oi.freight_value), 2) AS freight_total,
    ROUND(100.0 * SUM(oi.freight_value) / NULLIF(SUM(oi.price), 0), 2) AS freight_to_price_pct,
    RANK() OVER (ORDER BY SUM(oi.price) DESC) AS revenue_rank
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY 1
ORDER BY revenue DESC
LIMIT 15;

-- 3. Regional Performance (Customer State) + Late Delivery Rate
SELECT
    c.customer_state AS state,
    COUNT(DISTINCT o.order_id) AS orders_count,
    COUNT(DISTINCT c.customer_unique_id) AS unique_customers,
    ROUND(SUM(oi.item_total_value), 2) AS total_revenue,
    ROUND(AVG(o.delivery_days), 2) AS avg_delivery_days,
    ROUND(100.0 * AVG(COALESCE(o.is_late_delivery, 0)::NUMERIC), 2) AS late_delivery_pct
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY 1
ORDER BY total_revenue DESC;

-- 4. Repeat vs One-Time Customers (using customer_unique_id)
WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS order_count,
        SUM(oi.item_total_value) AS total_spend
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY 1
)
SELECT
    CASE WHEN order_count > 1 THEN 'Repeat' ELSE 'One-Time' END AS customer_type,
    COUNT(*) AS customer_cnt,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_customers,
    ROUND(AVG(total_spend), 2) AS avg_spend
FROM customer_orders
GROUP BY 1;

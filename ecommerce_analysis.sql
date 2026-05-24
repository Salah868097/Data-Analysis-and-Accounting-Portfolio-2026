
-- Project: E-commerce Sales Analysis
-- Description: Analyzing sales performance by category and customer demographics

-- 1. Total Revenue by Category
SELECT 
    p.category, 
    SUM(od.quantity * p.price) as total_revenue,
    COUNT(DISTINCT o.order_id) as total_orders
FROM order_details od
JOIN products p ON od.product_id = p.product_id
JOIN orders o ON od.order_id = o.order_id
WHERE o.status = 'Completed'
GROUP BY p.category
ORDER BY total_revenue DESC;

-- 2. Top 5 Customers by Spending
SELECT 
    c.customer_name, 
    SUM(od.quantity * p.price) as total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 5;

-- 3. Monthly Sales Trend
SELECT 
    strftime('%Y-%m', o.order_date) as month,
    SUM(od.quantity * p.price) as monthly_revenue
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY month
ORDER BY month;

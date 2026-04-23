SELECT
    o.order_id,
    o.customer_id,
    c.customer_name,
    o.product_id,
    p.product_name,
    p.category,
    o.order_date,
    o.quantity,
    o.order_value
FROM dbo.orders o
JOIN dbo.customers c 
    ON o.customer_id = c.customer_id
JOIN dbo.products p 
    ON o.product_id = p.product_id
WHERE o.order_date >= '2025-01-01'
ORDER BY o.order_date;

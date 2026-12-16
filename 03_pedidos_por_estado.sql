SELECT TOP 10
    c.customer_state AS estado,
    COUNT(DISTINCT o.order_id) AS pedidos,
    SUM(oi.price) AS receita
FROM olist.dbo.orders o
JOIN olist.dbo.customers c ON o.customer_id = c.customer_id
JOIN olist.dbo.vw_order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY pedidos DESC;
SELECT
    FORMAT(TRY_CAST(o.order_purchase_timestamp AS datetime2), 'yyyy-MM') AS mes,
    COUNT(DISTINCT o.order_id) AS pedidos,
    SUM(oi.price) AS receita
FROM olist.dbo.orders o
JOIN olist.dbo.vw_order_items oi ON o.order_id = oi.order_id
WHERE TRY_CAST(o.order_purchase_timestamp AS datetime2) IS NOT NULL
GROUP BY FORMAT(TRY_CAST(o.order_purchase_timestamp AS datetime2), 'yyyy-MM')
ORDER BY mes;
SELECT TOP 10
    t.Column2 AS categoria,
    COUNT(*) AS itens_vendidos,
    SUM(oi.price) AS receita
FROM olist.dbo.vw_order_items oi
JOIN olist.dbo.products p ON oi.product_id = p.product_id
JOIN olist.dbo.category_translation t ON p.product_category_name = t.Column1
GROUP BY t.Column2
ORDER BY receita DESC;
SELECT
    COUNT(*) AS pedidos_entregues,
    ROUND(AVG(CAST(DATEDIFF(day,
        TRY_CAST(order_purchase_timestamp AS datetime2),
        TRY_CAST(order_delivered_customer_date AS datetime2)) AS float)), 1) AS dias_medios_entrega,
    ROUND(100.0 * SUM(CASE
        WHEN TRY_CAST(order_delivered_customer_date AS datetime2)
           > TRY_CAST(order_estimated_delivery_date AS datetime2)
        THEN 1 ELSE 0 END) / COUNT(*), 1) AS percentual_atrasados
FROM olist.dbo.orders
WHERE order_status = 'delivered'
  AND TRY_CAST(order_delivered_customer_date AS datetime2) IS NOT NULL;
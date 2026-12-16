SELECT
    payment_type AS forma_pagamento,
    COUNT(DISTINCT order_id) AS pedidos,
    ROUND(AVG(payment_value), 2) AS ticket_medio,
    SUM(payment_value) AS total_pago
FROM olist.dbo.vw_order_payments
GROUP BY payment_type
ORDER BY pedidos DESC;
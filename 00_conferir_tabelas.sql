SELECT 'orders' AS tabela, COUNT(*) AS linhas FROM olist.dbo.orders
UNION ALL SELECT 'customers', COUNT(*) FROM olist.dbo.customers
UNION ALL SELECT 'order_items', COUNT(*) FROM olist.dbo.order_items
UNION ALL SELECT 'order_payments', COUNT(*) FROM olist.dbo.order_payments
UNION ALL SELECT 'products', COUNT(*) FROM olist.dbo.products
UNION ALL SELECT 'category_translation', COUNT(*) FROM olist.dbo.category_translation;
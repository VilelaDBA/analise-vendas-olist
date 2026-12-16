USE olist;
GO

CREATE OR ALTER VIEW dbo.vw_order_items AS
SELECT
    order_id,
    order_item_id,
    product_id,
    seller_id,
    shipping_limit_date,
    CAST(TRY_CAST(price AS float) / 100 AS decimal(12,2)) AS price,
    CAST(TRY_CAST(freight_value AS float) / 100 AS decimal(12,2)) AS freight_value
FROM dbo.order_items;
GO

CREATE OR ALTER VIEW dbo.vw_order_payments AS
SELECT
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    CAST(TRY_CAST(payment_value AS float) / 100 AS decimal(12,2)) AS payment_value
FROM dbo.order_payments;
GO
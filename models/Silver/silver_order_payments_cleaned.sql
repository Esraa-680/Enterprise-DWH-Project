
-- models/Silver/silver_order_payments.sql
{{ config(
    materialized='table'
) }}

WITH base AS (
    SELECT
        TRIM(ORDER_ID) AS ORDER_ID,
        PAYMENT_SEQUENTIAL,
        TRIM(UPPER(PAYMENT_TYPE)) AS PAYMENT_TYPE,
        PAYMENT_INSTALLMENTS,
        PAYMENT_VALUE
    FROM {{ source('bronze', 'order_payments') }}
    WHERE ORDER_ID IS NOT NULL
),

cleaned AS (
    SELECT
        ORDER_ID,
        
        -- تنظيف PAYMENT_SEQUENTIAL (لازم يكون أكبر من 0)
        CASE 
            WHEN PAYMENT_SEQUENTIAL <= 0 THEN 1 
            ELSE PAYMENT_SEQUENTIAL 
        END AS PAYMENT_SEQUENTIAL,
        
        -- تنظيف PAYMENT_TYPE (توحيد القيم)
        CASE 
            WHEN PAYMENT_TYPE IS NULL THEN 'UNKNOWN'
            WHEN PAYMENT_TYPE IN ('CREDIT_CARD', 'CREDIT CARD') THEN 'CREDIT_CARD'
            WHEN PAYMENT_TYPE IN ('DEBIT_CARD', 'DEBIT CARD') THEN 'DEBIT_CARD'
            WHEN PAYMENT_TYPE = 'BOLETO' THEN 'BOLETO'
            WHEN PAYMENT_TYPE = 'VOUCHER' THEN 'VOUCHER'
            ELSE 'OTHER'
        END AS PAYMENT_TYPE,
        
        -- تنظيف PAYMENT_INSTALLMENTS (لازم يكون بين 1 و 24)
        CASE 
            WHEN PAYMENT_INSTALLMENTS IS NULL OR PAYMENT_INSTALLMENTS <= 0 THEN 1
            WHEN PAYMENT_INSTALLMENTS > 24 THEN 24
            ELSE PAYMENT_INSTALLMENTS 
        END AS PAYMENT_INSTALLMENTS,
        
        -- تنظيف PAYMENT_VALUE (لازم يكون أكبر من 0)
        CASE 
            WHEN PAYMENT_VALUE IS NULL OR PAYMENT_VALUE <= 0 THEN NULL
            ELSE ROUND(PAYMENT_VALUE, 2)
        END AS PAYMENT_VALUE,
        
        CURRENT_TIMESTAMP() AS CLEANED_AT
    FROM base
),

-- إزالة الـ duplicates
deduped AS (
    SELECT DISTINCT *
    FROM cleaned
)

SELECT * FROM deduped
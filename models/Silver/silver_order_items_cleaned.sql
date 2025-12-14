
{{ config(
    materialized='table',
) }}

WITH cleaned AS (
    SELECT
        --  تنظيف المعرفات (IDs)
        TRIM(ORDER_ID) AS ORDER_ID,
        ORDER_ITEM_ID,
        TRIM(PRODUCT_ID) AS PRODUCT_ID,
        TRIM(SELLER_ID) AS SELLER_ID,

        --  تحويل التاريخ إلى TIMESTAMP (صيغة شهر/يوم/سنة وساعة/دقيقة)
        TRY_TO_TIMESTAMP(SHIPPING_LIMIT_DATE, 'MM/DD/YYYY HH24:MI') AS SHIPPING_LIMIT_DATE,

        --  تنظيف الأرقام
        CASE 
            WHEN PRICE <= 0 THEN NULL 
            ELSE ROUND(PRICE, 2) 
        END AS PRICE,

        CASE 
            WHEN FREIGHT_VALUE < 0 THEN NULL 
            ELSE ROUND(FREIGHT_VALUE, 2) 
        END AS FREIGHT_VALUE,

        --  طابع زمني لوقت التنظيف
        CURRENT_TIMESTAMP() AS CLEANED_AT

    FROM {{ source('bronze', 'order_items') }}

    --  استبعاد الصفوف غير الصالحة
    WHERE ORDER_ID IS NOT NULL
      AND PRICE > 0
)

SELECT * FROM cleaned

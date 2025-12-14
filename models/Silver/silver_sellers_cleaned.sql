{{ config(
    materialized='table'
) }}

WITH cleaned AS (
    SELECT
        --  تنظيف الـ IDs
        TRIM(SELLER_ID) AS SELLER_ID,

        --  تنظيف المدينة والولاية
        INITCAP(TRIM(SELLER_CITY)) AS SELLER_CITY,  -- أول حرف كابيتال
        UPPER(TRIM(SELLER_STATE)) AS SELLER_STATE,  -- كلها كابيتال (مثلاً SP, RJ...)

        -- تنظيف الكود البريدي
        CASE 
            WHEN SELLER_ZIP_CODE_PREFIX < 0 THEN NULL 
            ELSE SELLER_ZIP_CODE_PREFIX 
        END AS SELLER_ZIP_CODE_PREFIX,

        --  تاريخ ووقت التنظيف
        CURRENT_TIMESTAMP() AS CLEANED_AT

    FROM {{ source('bronze', 'sellers') }}

    --  استبعاد الصفوف اللي الـ SELLER_ID فيها مفقود
    WHERE SELLER_ID IS NOT NULL
)

SELECT * FROM cleaned
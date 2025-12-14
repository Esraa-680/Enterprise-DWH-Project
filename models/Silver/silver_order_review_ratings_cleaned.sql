{{ config(
    materialized = 'table'
) }}

WITH cleaned AS (
    SELECT
        -- 🔹 تنظيف المعرفات (IDs)
        TRIM(REVIEW_ID) AS REVIEW_ID,
        TRIM(ORDER_ID) AS ORDER_ID,

        -- 🔹 تحويل التاريخ إلى TIMESTAMP
        TRY_TO_TIMESTAMP(REVIEW_CREATION_DATE, 'MM/DD/YYYY HH24:MI') AS REVIEW_CREATION_DATE,
        TRY_TO_TIMESTAMP(REVIEW_ANSWER_TIMESTAMP, 'MM/DD/YYYY HH24:MI') AS REVIEW_ANSWER_TIMESTAMP,

        -- 🔹 تنظيف التقييمات (Score)
        CASE 
            WHEN REVIEW_SCORE < 1 OR REVIEW_SCORE > 5 THEN NULL
            ELSE REVIEW_SCORE
        END AS REVIEW_SCORE,

        -- 🔹 تصنيف التقييمات (مفيد جدًا للداشبورد)
        CASE 
            WHEN REVIEW_SCORE = 5 THEN 'Excellent'
            WHEN REVIEW_SCORE = 4 THEN 'Good'
            WHEN REVIEW_SCORE = 3 THEN 'Average'
            WHEN REVIEW_SCORE = 2 THEN 'Poor'
            WHEN REVIEW_SCORE = 1 THEN 'Terrible'
            ELSE 'Unknown'
        END AS REVIEW_CATEGORY,

        -- 🔹 حساب مدة الرد على التقييم (باليوم)
        DATEDIFF(
            'day',
            TRY_TO_TIMESTAMP(REVIEW_CREATION_DATE, 'MM/DD/YYYY HH24:MI'),
            TRY_TO_TIMESTAMP(REVIEW_ANSWER_TIMESTAMP, 'MM/DD/YYYY HH24:MI')
        ) AS RESPONSE_DAYS,

        -- 🔹 طابع زمني لوقت التنظيف
        CURRENT_TIMESTAMP() AS CLEANED_AT

    FROM {{ source('bronze', 'order_review_ratings') }}

    -- 🔹 استبعاد السجلات غير الصالحة
    WHERE REVIEW_ID IS NOT NULL
      AND ORDER_ID IS NOT NULL
)

SELECT * FROM cleaned

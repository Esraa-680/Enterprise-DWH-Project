WITH raw_customers AS (
    SELECT * 
    FROM {{ source('bronze', 'customers') }}
),

deduplicated AS (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY CUSTOMER_ID ORDER BY CUSTOMER_UNIQUE_ID) AS rn
    FROM raw_customers
),

unique_customers AS (
    SELECT *
    FROM deduplicated
    WHERE rn = 1
),

cleaned AS (
    SELECT
        TRIM(LOWER(CUSTOMER_ID)) AS customer_id,
        TRIM(LOWER(CUSTOMER_UNIQUE_ID)) AS customer_unique_id,
        TRY_TO_NUMBER(CUSTOMER_ZIP_CODE_PREFIX) AS customer_zip_code_prefix,
        INITCAP(TRIM(CUSTOMER_CITY)) AS customer_city,
        UPPER(TRIM(CUSTOMER_STATE)) AS customer_state,
        CURRENT_TIMESTAMP() AS cleaned_at
    FROM unique_customers
    WHERE CUSTOMER_ID IS NOT NULL
)

SELECT *
FROM cleaned



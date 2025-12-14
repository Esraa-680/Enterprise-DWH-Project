{{ config(materialized='table') }}

select
  customer_id,
  customer_unique_id,
  customer_city,
  customer_state,
  customer_zip_code_prefix,
  cleaned_at as customer_loaded_at
from {{ source('Silver', 'silver_customers_cleaned') }}

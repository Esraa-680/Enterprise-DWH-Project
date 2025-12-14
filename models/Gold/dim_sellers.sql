
select
  seller_id,
  seller_city,
  seller_state,
  seller_zip_code_prefix,
  cleaned_at as seller_loaded_at
from {{ source('Silver', 'silver_sellers_cleaned') }}


select
  product_id,
  product_category_name,
  product_photos_qty,
  product_weight_g,
  product_length_cm,
  product_width_cm,
  product_height_cm,
  cleaned_at as product_loaded_at
from {{ source('Silver','silver_products_cleaned') }}
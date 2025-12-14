
  
    

create or replace transient table MARKETING.GOLD.dim_customers
    
    
    
    as (

select
  customer_id,
  customer_unique_id,
  customer_city,
  customer_state,
  customer_zip_code_prefix,
  cleaned_at as customer_loaded_at
from MARKETING.SILVER.silver_customers_cleaned
    )
;


  
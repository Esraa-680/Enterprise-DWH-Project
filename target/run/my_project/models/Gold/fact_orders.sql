
  
    

create or replace transient table MARKETING.GOLD.fact_orders
    
    
    
    as (select
  o.order_id,
  o.customer_id,
  c.customer_city,
  c.customer_state,

  oi.order_item_id,
  oi.product_id,
  p.product_category_name,
  oi.seller_id,
  s.seller_city,

  o.order_purchase_timestamp,
  o.order_approved_at,
  o.order_delivered_customer_date,

  oi.price,
  oi.freight_value,
  (coalesce(oi.price,0) + coalesce(oi.freight_value,0)) as total_amount,

  datediff('day', o.order_purchase_timestamp, o.order_delivered_customer_date) as delivery_days,

  r.review_score,

  o.order_status,
  current_timestamp() as fact_loaded_at

from MARKETING.SILVER.silver_orders_cleaned                as o
left join MARKETING.SILVER.silver_order_items_cleaned      as oi on o.order_id = oi.order_id
left join MARKETING.SILVER.silver_products_cleaned         as p  on oi.product_id = p.product_id
left join MARKETING.SILVER.silver_customers_cleaned        as c  on o.customer_id = c.customer_id
left join MARKETING.SILVER.silver_sellers_cleaned          as s  on oi.seller_id = s.seller_id
left join MARKETING.SILVER.silver_order_review_ratings_cleaned as r on o.order_id = r.order_id

where o.order_id is not null
    )
;


  
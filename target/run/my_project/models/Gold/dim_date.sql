
  
    

create or replace transient table MARKETING.GOLD.dim_date
    
    
    
    as (

with days as (
  select
    date_trunc('day', order_purchase_timestamp) as date_day
  from MARKETING.SILVER.silver_orders_cleaned
  where order_purchase_timestamp is not null
  group by 1
)
select
  date_day                         as date,
  extract(year from date_day)      as year,
  extract(month from date_day)     as month,
  extract(day from date_day)       as day,
  to_char(date_day, 'YYYY-MM-DD')  as date_iso,
  extract(quarter from date_day)   as quarter,
  to_char(date_day, 'Month')       as month_name,
  to_char(date_day, 'DY')          as weekday_short,
  case when date_part('dow', date_day) in (0,6) then true else false end as is_weekend
from days
order by date
    )
;


  
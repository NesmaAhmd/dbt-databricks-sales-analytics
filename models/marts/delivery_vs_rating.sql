select
    case
        when delivery_days <= 3 then '1_fast (1-3 days)'
        when delivery_days <= 7 then '2_normal (4-7 days)'
        else '3_slow (8+ days)'
    end                                  as delivery_speed,
    count(order_id)                      as total_orders,
    round(avg(customer_rating), 2)       as avg_customer_rating,
    round(avg(delivery_days), 1)         as avg_delivery_days,
    round(sum(revenue), 2)               as total_revenue
from {{ ref('stg_sales') }}
where customer_rating is not null
  and delivery_days is not null
group by 1
order by 1

select
    region,
    count(order_id)                    as total_orders,
    round(sum(revenue), 2)             as total_revenue,
    round(avg(revenue), 2)             as avg_order_value,
    round(avg(delivery_days), 1)       as avg_delivery_days,
    round(avg(customer_rating), 2)     as avg_customer_rating
from {{ ref('stg_sales') }}
group by region
order by total_revenue desc
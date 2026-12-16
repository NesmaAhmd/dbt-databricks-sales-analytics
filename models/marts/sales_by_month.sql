select
    date_trunc('month', order_date)   as order_month,
    count(order_id)                   as total_orders,
    sum(quantity)                     as total_quantity,
    round(sum(revenue), 2)            as total_revenue,
    round(avg(revenue), 2)            as avg_order_value
from {{ ref('stg_sales') }}
group by date_trunc('month', order_date)
order by order_month
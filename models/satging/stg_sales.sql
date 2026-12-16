select
    order_id,
    cast(order_date as date)          as order_date,
    customer_id,
    lower(trim(product_category))     as product_category,
    lower(trim(region))               as region,
    quantity,
    unit_price,
    discount,
    lower(trim(payment_method))       as payment_method,
    delivery_days,
    customer_rating,
    revenue,
    load_date                         as loaded_at
from {{ source('raw_sales', 'sales_table') }}
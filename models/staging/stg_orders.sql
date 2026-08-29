{{ config(materialized='view') }}

select
    order_id,
    customer_id,
    order_date,
    status,
    quantity
from {{ source('RAW_ECOMMERCE', 'orders') }}
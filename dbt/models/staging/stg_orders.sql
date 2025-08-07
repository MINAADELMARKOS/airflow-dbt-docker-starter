{{
  config(
    materialized='view'
  )
}}

with source as (
    select * from {{ source('raw_data', 'orders') }}
),

renamed as (
    select
        -- Primary Key
        order_id,
        
        -- Foreign Keys
        customer_id,
        product_id,
        
        -- Timestamps
        created_at,
        updated_at,
        
        -- Order Details
        order_status,
        order_total,
        shipping_address,
        
        -- Metadata
        _loaded_at,
        _source_file
        
    from source
)

select * from renamed

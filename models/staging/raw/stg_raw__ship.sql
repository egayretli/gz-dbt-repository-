with 

source as (

    select * from {{ source('raw', 'ship') }}
    WHERE shipping_fee <> shipping_fee_1
),

renamed as (

    select
        orders_id,
        shipping_fee,
        logcost,
        CAST(ship_cost AS INT64) AS ship_cost

    from source
)

select * from renamed
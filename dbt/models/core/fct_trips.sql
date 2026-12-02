select
    t.trip_id,
    t.vendor_id,
    t.pickup_datetime,
    t.dropoff_datetime,
    cast(t.pickup_datetime as date) as pickup_date,
    cast(t.dropoff_datetime as date) as dropoff_date,
    t.passenger_count,
    pu.location_key as pickup_location_key,
    do_.location_key as dropoff_location_key,
    t.payment_type,
    t.trip_distance,
    t.fare_amount,
    t.tip_amount,
    t.total_amount
from {{ ref('stg_yellow_taxi_trips') }} as t
left join {{ ref('dim_locations') }} as pu
    on t.pickup_location_id = pu.location_key
left join {{ ref('dim_locations') }} as do_
    on t.dropoff_location_id = do_.location_key
select
    f.pickup_date,
    coalesce(loc.borough, 'Unknown') as pickup_borough,
    count(*) as trip_count,
    sum(f.passenger_count) as total_passengers,
    sum(f.trip_distance) as total_trip_distance,
    round(avg(f.trip_distance)::numeric, 2) as average_trip_distance,
    sum(f.fare_amount) as total_fare_amount,
    sum(f.tip_amount) as total_tip_amount,
    sum(f.total_amount) as total_revenue
from {{ ref('fct_trips') }} as f
left join {{ ref('dim_locations') }} as loc
    on f.pickup_location_key = loc.location_key
group by
    f.pickup_date,
    coalesce(loc.borough, 'Unknown')
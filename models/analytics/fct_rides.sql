{{ config(
    materialized='incremental',
    incremental_strategy='delete+insert',
    unique_key='ride_date'
) }}

-- For each New York date, use only the latest batch: it is the complete, current slice.
with rides as (
    select ride_id,
           started_at::timestamptz as started_at,
           (started_at::timestamptz at time zone 'America/New_York')::date as ride_date,
           round(extract(epoch from ended_at::timestamptz - started_at::timestamptz) / 60) as duration_min,
           batch_id
    from {{ source('raw', 'rides') }}
),

current_slice as (
    select *
    from rides r
    where batch_id = (select max(batch_id) from rides x where x.ride_date = r.ride_date)
)

select ride_id, started_at, ride_date, duration_min, batch_id
from current_slice

{% if is_incremental() %}
  {% if var('start_date', none) %}
-- TODO Task 2: replay one bounded window of New York dates, [start_date, end_date).
-- Replace the line below with a half-open filter on ride_date.
where false
  {% else %}
-- Normal daily run: only dates newer than anything already in the table.
where ride_date > (select max(ride_date) from {{ this }})
  {% endif %}
{% endif %}

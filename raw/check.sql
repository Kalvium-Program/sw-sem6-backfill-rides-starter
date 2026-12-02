SELECT ride_date, count(*) AS rides, sum(duration_min) AS ride_minutes,
       string_agg(ride_id, ' ' ORDER BY ride_id) AS rides_kept
FROM analytics.fct_rides
GROUP BY ride_date
ORDER BY ride_date;

-- Question 3: Counting short trips in November 2025

SELECT COUNT(*)
FROM green_trips
WHERE lpep_pickup_datetime >= '2025-11-01'
  AND lpep_pickup_datetime <  '2025-12-01'
  AND trip_distance <= 1;


-- Question 4: Longest trip for each day (trip_distance < 100 miles)

WITH trips AS (
    SELECT 
        DATE(lpep_pickup_datetime) AS pickup_date, 
        trip_distance
    FROM green_trips
    WHERE trip_distance < 100
)
SELECT pickup_date, trip_distance
FROM trips
WHERE trip_distance = (SELECT MAX(trip_distance) FROM trips);


-- Question 5: Biggest pickup zone by total amount on 2025-11-18

WITH trips AS (
    SELECT 
        DATE(lpep_pickup_datetime) AS pickup_date, 
        "PULocationID",
        SUM(total_amount) AS sum_of_day,
        RANK() OVER (ORDER BY SUM(total_amount) DESC) AS rnk
    FROM green_trips
    WHERE DATE(lpep_pickup_datetime) = '2025-11-18'
    GROUP BY DATE(lpep_pickup_datetime), "PULocationID"
)
SELECT tz.Zone
FROM taxi_zones tz
JOIN trips tr
  ON tz.LocationID = tr."PULocationID"
WHERE tr.rnk = 1;


-- Question 6: Largest tip dropoff zone for trips picked up in East Harlem North in November 2025

WITH tips AS (
    SELECT 
        gt."PULocationID",
        tz.Zone AS PUzone,
        gt."DOLocationID",
        ta.Zone AS DOzone,
        gt.tip_amount
    FROM green_trips gt
    JOIN taxi_zones tz
      ON tz.LocationID = gt."PULocationID"
    JOIN taxi_zones ta
      ON ta.LocationID = gt."DOLocationID"
    WHERE tz.Zone = 'East Harlem North'
      AND gt.lpep_pickup_datetime >= '2025-11-01'
      AND gt.lpep_pickup_datetime <  '2025-12-01'
    ORDER BY gt.tip_amount DESC
)
SELECT DOzone
FROM tips
LIMIT 1;

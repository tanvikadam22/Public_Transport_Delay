USE transport;

-- 16. Create a view to identify stopping stations, check all available views, and display the complete transport data.
CREATE VIEW train_stopping_locations AS
SELECT destination_station AS location,
COUNT(*) AS arrival_count
FROM public_transport_delays
WHERE destination_station IN (
    SELECT origin_station
    FROM public_transport_delays
)
GROUP BY destination_station;
SHOW FULL TABLES WHERE Table_type = 'VIEW';
select * from public_transport_delays;


-- 17. Find the total number of unique stations for each route and display the results in descending order.
SELECT route_id,
COUNT(DISTINCT station) AS total_stations
FROM (
    SELECT route_id, origin_station AS station
    FROM public_transport_delays

    UNION

    SELECT route_id, destination_station AS station
    FROM public_transport_delays
) AS stations
GROUP BY route_id
ORDER BY total_stations DESC;

-- 18. Find the total number of origin and destination stations for each route, then display the train stopping locations.
SELECT route_id,
COUNT(DISTINCT origin_station) + COUNT(DISTINCT destination_station) AS total_stations
FROM public_transport_delays
GROUP BY route_id;
SELECT *
FROM train_stopping_locations;


-- 19. Divide the transport data into four views of 500 records each and display each view.
-- view 1
CREATE VIEW data_1 AS
SELECT *
FROM public_transport_delays
LIMIT 500 OFFSET 0;
SELECT * FROM data_1;

 -- view 2
CREATE VIEW data_2 AS
SELECT *
FROM public_transport_delays
LIMIT 500 OFFSET 500;
SELECT * FROM data_2;

--  view 3
CREATE VIEW data_3 AS
SELECT *
FROM public_transport_delays
LIMIT 500 OFFSET 1000;
SELECT * FROM data_3;

-- view 4
CREATE VIEW data_4 AS
SELECT *
FROM public_transport_delays
LIMIT 500 OFFSET 1500;
SELECT * FROM data_4;


-- 20. Find the total number of unique stations served by each route and display the routes in descending order of station count.
SELECT route_id,
       COUNT(DISTINCT station) AS total_stations
FROM (
    SELECT route_id, origin_station AS station
    FROM public_transport_delays

    UNION

    SELECT route_id, destination_station AS station
    FROM public_transport_delays
) AS x
GROUP BY route_id
ORDER BY total_stations DESC;

-- 21. Find each route’s unique station connections and total number of unique stations.
SELECT route_id,
       GROUP_CONCAT(
           DISTINCT CONCAT(origin_station, ' → ', destination_station)
           SEPARATOR ' | '
       ) AS connections,
       COUNT(DISTINCT station) AS total_stations
FROM (
    SELECT route_id, origin_station, destination_station,
           origin_station AS station
    FROM public_transport_delays

    UNION ALL

    SELECT route_id, origin_station, destination_station,
           destination_station AS station
    FROM public_transport_delays
) AS x
GROUP BY route_id
ORDER BY route_id;


-- 22. Find each route and its unique origin stations.  
SELECT 
route_id,
GROUP_CONCAT(DISTINCT origin_station SEPARATOR ' | ') AS unique_origin_stations
FROM public_transport_delays
GROUP BY route_id
ORDER BY route_id;

-- 23.  Find each route and its count of origin stations. 
SELECT 
route_id AS route_number,
COUNT(DISTINCT origin_station) AS total_origin_stations
FROM public_transport_delays
GROUP BY route_id
ORDER BY route_id;


-- 24. find total  number of unique stations for each route.
SELECT 
route_id AS route_number,
COUNT(DISTINCT origin_station ) AS  origin_stations
FROM 
   ( 
      SELECT
      route_id , origin_station AS origin_station
      FROM public_transport_delays
      
      UNION ALL 
      
      SELECT route_id , origin_station AS  origin_station
       FROM public_transport_delays
)AS origin_station
GROUP BY route_id
ORDER BY route_id desc;

-- Find each route's unique origin stations, humidity, wind speed, and delay minutes for routes where a delay occurred.
SELECT 
    route_id AS route_number,
    COUNT(DISTINCT origin_station) AS origin_stations,
    MAX(humidity_percent) AS humidity_percent,
    MAX(wind_speed_kmh) AS wind_speed_kmh,
    MAX(actual_arrival_delay_min) AS delay_min
FROM public_transport_delays
WHERE actual_arrival_delay_min > 0
GROUP BY route_id
ORDER BY route_id;

DESC public_transport_delays;

-- Find the total number of delayed trips for each route and display the routes in descending order of delayed trips.
SELECT 
    route_id AS route_number,
    COUNT(*) AS total_delayed_trips
FROM public_transport_delays
WHERE actual_arrival_delay_min > 0
GROUP BY route_id
ORDER BY total_delayed_trips DESC;

-- Find the average arrival delay for each route.
SELECT 
    route_id AS route_number,
    AVG(actual_arrival_delay_min) AS average_delay
FROM public_transport_delays
WHERE actual_arrival_delay_min > 0
GROUP BY route_id
ORDER BY average_delay DESC;

-- Find the maximum arrival delay recorded for each route. 
SELECT 
    route_id AS route_number,
    MAX(actual_arrival_delay_min) AS maximum_delay
FROM public_transport_delays
GROUP BY route_id
ORDER BY maximum_delay DESC;

-- Find the minimum and maximum arrival delay for each route.
SELECT 
    route_id AS route_number,
    MIN(actual_arrival_delay_min) AS minimum_delay,
    MAX(actual_arrival_delay_min) AS maximum_delay
FROM public_transport_delays
WHERE actual_arrival_delay_min > 0
GROUP BY route_id
ORDER BY route_id;

--  Find the total number of delayed trips for each route and display the routes in descending order of delayed trips.
SELECT 
    route_id AS route_number,
    COUNT(*) AS total_delayed_trips
FROM public_transport_delays
WHERE actual_arrival_delay_min > 0
GROUP BY route_id
ORDER BY total_delayed_trips DESC;

-- Find routes that have more than 3 unique origin stations
SELECT 
    route_id AS route_number,
    COUNT(origin_station) AS unique_origin_stations
FROM public_transport_delays
GROUP BY route_id
HAVING COUNT( origin_station) > 5
ORDER BY unique_origin_stations DESC;

-- Find routes where the average arrival delay is greater than 10 minutes.
 SELECT 
    route_id AS route_number,
    AVG(actual_arrival_delay_min) AS average_delay
FROM public_transport_delays
WHERE actual_arrival_delay_min > 0
GROUP BY route_id
HAVING AVG(actual_arrival_delay_min) > 10
ORDER BY average_delay DESC;

-- Find the total number of trips for each transport type.
SELECT 
    transport_type,
    COUNT(*) AS total_trips
FROM public_transport_delays
GROUP BY transport_type
ORDER BY total_trips DESC;

-- Find the number of unique routes and total trips for each transport type.
SELECT 
    transport_type,
    COUNT(DISTINCT route_id) AS total_routes,
    COUNT(*) AS total_trips
FROM public_transport_delays
GROUP BY transport_type
ORDER BY total_routes DESC;

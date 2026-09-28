-- EDA 

CREATE DATABASE transport;
USE transport;

-- Check Total Number of Records
SELECT COUNT(*) AS Total_Records
FROM public_transport_delays;


-- Check Table Structure
DESC public_transport_delays;


-- View the Data
SELECT *
FROM public_transport_delays;


-- Find Unique Transport Types
SELECT DISTINCT transport_type
FROM public_transport_delays;


-- Find Unique Weather Conditions
SELECT DISTINCT weather_condition
FROM public_transport_delays;


-- Check Delayed vs Non-Delayed Trips
SELECT `delayed`, COUNT(*) AS Total_Trips
FROM public_transport_delays
GROUP BY `delayed`;


-- Find Average Arrival Delay
SELECT AVG(actual_arrival_delay_min) AS Average_Arrival_Delay
FROM public_transport_delays;


-- Find Average Departure Delay
SELECT AVG(actual_departure_delay_min) AS Average_Departure_Delay
FROM public_transport_delays;


-- Average Delay by Transport Type
SELECT transport_type,
AVG(actual_arrival_delay_min) AS Average_Delay
FROM public_transport_delays
GROUP BY transport_type;


-- Average Delay by Weather Condition
SELECT weather_condition,
AVG(actual_arrival_delay_min) AS Average_Delay
FROM public_transport_delays
GROUP BY weather_condition;


-- Peak Hour Delay Analysis
SELECT peak_hour,
AVG(actual_arrival_delay_min) AS Average_Delay
FROM public_transport_delays
GROUP BY peak_hour;


-- Holiday vs Non-Holiday Delay
SELECT holiday,
AVG(actual_arrival_delay_min) AS Average_Delay
FROM public_transport_delays
GROUP BY holiday;


-- Average Delay by Season
SELECT season,
AVG(actual_arrival_delay_min) AS Average_Delay
FROM public_transport_delays
GROUP BY season;


-- Find Maximum Delay
SELECT MAX(actual_arrival_delay_min) AS Maximum_Delay
FROM public_transport_delays;



-- Business Questions 

-- 1. Number of trips for each transport type
SELECT Transport_Type, COUNT(*) AS Total_Trips
FROM public_transport_delays
GROUP BY Transport_Type;


-- 2. What is the average actual arrival delay for each transport type?
SELECT Transport_Type,
AVG(actual_arrival_delay_min) AS Average_Arrival_Delay
FROM public_transport_delays
GROUP BY Transport_Type;


-- 3. Which transport type has the highest actual arrival delay?
SELECT Transport_Type,
MAX(actual_arrival_delay_min) AS Maximum_Arrival_Delay
FROM public_transport_delays
GROUP BY Transport_Type
ORDER BY Maximum_Arrival_Delay DESC
LIMIT 18;


-- 4. Stations with more than 10 delayed trips
SELECT origin_station, COUNT(*) AS Delayed_Trips
FROM public_transport_delays
WHERE actual_arrival_delay_min> 0
GROUP BY origin_station
HAVING COUNT(*) > 10;
SELECT * FROM public_transport_delays;


-- 5. Transport types having sum delay greater than 15 minutes
SELECT Transport_Type, AVG(actual_arrival_delay_min) AS actual_arrival_delay_min
FROM public_transport_delays
GROUP BY Transport_Type
HAVING sum(actual_arrival_delay_min) > 15;


-- 6. Create a view for delay analysis
CREATE VIEW transport_delay_view AS
SELECT route_id, transport_Type, actual_departure_delay_min, actual_arrival_delay_min
FROM public_transport_delays;
SELECT *
FROM transport_delay_view;


-- 7. Find routes with sum departure delay greater than 10 minutes
SELECT route_id, AVG(actual_departure_delay_min) AS actual_departure_delay_min
FROM public_transport_delays
GROUP BY route_id
HAVING sum(actual_departure_delay_min) > 10
ORDER BY actual_departure_delay_min DESC;


-- 8. Which transport types have a maximum arrival delay greater than 30 minutes?
SELECT Transport_Type,
MAX(actual_arrival_delay_min) AS Maximum_Delay
FROM public_transport_delays
GROUP BY Transport_Type
HAVING MAX(actual_arrival_delay_min) > 10;


-- 9. What are the 10 trips with the lowest arrival delay?
SELECT *
FROM public_transport_delays
ORDER BY actual_arrival_delay_min ASC;


-- 10. Count trips where the arrival delay is between 5 and 15 minutes.
SELECT COUNT(*) AS Total_Trips
FROM public_transport_delays
WHERE actual_arrival_delay_min BETWEEN 5 AND 15;


-- 11. Create a view with the first 10 records and display it.
CREATE VIEW five_origin_station_records  AS
SELECT *
FROM public_transport_delays
LIMIT 10;
SELECT *
FROM five_origin_station_records;


-- 12.  Identify the stations that appear more than once in the transport data and show their occurrence count.
CREATE VIEW repeated_stations AS
SELECT Station, COUNT(*) AS Station_Count
FROM public_transport_delays
GROUP BY Station
HAVING COUNT(*) > 1;
DESC public_transport_delays;


-- 13. Find the total number of trips starting from each origin station.
CREATE VIEW station_trip_count AS
SELECT origin_station,
COUNT(*) AS total_trips
FROM public_transport_delays
GROUP BY origin_station;
SELECT *
FROM station_trip_count;


-- 14. Create a view to find the total number of trips from each origin station and display the results.
CREATE VIEW repeated_origin_stations AS
SELECT origin_station,
COUNT(*) AS station_count
FROM public_transport_delays
GROUP BY origin_station
HAVING COUNT(*) > 1;
SELECT *
FROM repeated_origin_stations;


-- 15. Find the destination stations that are also used as origin stations, along with their arrival count.
CREATE VIEW train_stopping_locations AS
SELECT destination_station AS location,
COUNT(*) AS arrival_count
FROM public_transport_delays
WHERE destination_station IN (
    SELECT origin_station
    FROM public_transport_delays
)
GROUP BY destination_station;
SELECT *
FROM train_stopping_locations;



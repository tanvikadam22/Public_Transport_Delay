# Public_Transport_Delay
Public Transport Delay Analysis using SQL and MySQL. Performed EDA and analyzed transport delays, routes, stations, and weather conditions. Used SQL queries to answer business questions and identify meaningful insights.

This SQL file is a data-exploration and business-analysis script for a dataset named public_transport_delays. It is designed to profile delay patterns in public transport and answer common questions about trip volume, delay severity, and stations/routes.

What it does:

Creates a database called transport and selects it.
Checks the table structure and total number of records.
Looks at sample rows and distinct values for:
transport_type
weather_condition
delayed flag
Computes summary statistics such as:
total trips
average arrival delay
average departure delay
maximum delay
delay distribution by transport type, weather, peak hour, holiday, and season
Business questions covered:

Number of trips per transport type
Average arrival delay by transport type
Which transport type has the highest delay
Stations with many delayed trips
Transport types or routes with high cumulative delay
Trips with delays in certain ranges
Lowest-delay trips
Views for reusable delay analysis
Views created:

transport_delay_view
five_origin_station_records
repeated_stations
station_trip_count
repeated_origin_stations
train_stopping_locations
Overall purpose:

This is mainly an EDA-style SQL script for learning and analysis, not a production pipeline.
It demonstrates SQL aggregation, grouping, filtering, ordering, and creating views.


The script mixes column names in different styles (for example, Transport_Type vs transport_type, Station vs origin_station, and quoted delayed), so some queries may fail or behave inconsistently depending on the actual table schema. It looks like a practice script rather than a fully standardized final dataset query set.

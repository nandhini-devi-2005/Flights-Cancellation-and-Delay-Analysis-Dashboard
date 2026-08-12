CREATE DATABASE IF NOT EXISTS flight_delay_analysis;
USE flight_delay_analysis;
CREATE TABLE airlines (
    iata_code   VARCHAR(5) PRIMARY KEY,
    airline     VARCHAR(100)
);
CREATE TABLE airports (
    iata_code   VARCHAR(5) PRIMARY KEY,
    airport     VARCHAR(150),
    city        VARCHAR(100),
    state       VARCHAR(10),
    country     VARCHAR(50),
    latitude    DECIMAL(9,5),
    longitude   DECIMAL(9,5)
);
CREATE DATABASE IF NOT EXISTS flight_delay_analysis;
USE flight_delay_analysis;



CREATE TABLE flights (
    year_                   SMALLINT,
    month_                  TINYINT,
    day_                    TINYINT,
    day_of_week             TINYINT,
    airline                 VARCHAR(5),
    flight_number           INT,
    origin_airport          VARCHAR(5),
    destination_airport     VARCHAR(5),
    scheduled_departure     SMALLINT,
    departure_delay         DECIMAL(6,1),
    scheduled_time          SMALLINT,
    distance                SMALLINT,
    scheduled_arrival       SMALLINT,
    arrival_delay           DECIMAL(6,1),
    diverted                TINYINT,
    cancelled               TINYINT,
    cancellation_reason     VARCHAR(5),
    air_system_delay        DECIMAL(6,1),
    security_delay          DECIMAL(6,1),
    airline_delay           DECIMAL(6,1),
    late_aircraft_delay     DECIMAL(6,1),
    weather_delay           DECIMAL(6,1),
    primary_delay_cause     VARCHAR(20),

    FOREIGN KEY (airline) REFERENCES airlines(iata_code),
    INDEX idx_origin (origin_airport),
    INDEX idx_airline (airline),
    INDEX idx_month (month_),
    INDEX idx_dow (day_of_week)
);
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/flights_cleaned.csv'
INTO TABLE flights
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    year_,
    month_,
    day_,
    day_of_week,
    airline,
    flight_number,
    origin_airport,
    destination_airport,
    scheduled_departure,
    departure_delay,
    scheduled_time,
    distance,
    scheduled_arrival,
    arrival_delay,
    diverted,
    cancelled,
    @cancellation_reason,
    air_system_delay,
    security_delay,
    airline_delay,
    late_aircraft_delay,
    weather_delay,
    primary_delay_cause
)
SET cancellation_reason = NULLIF(@cancellation_reason, '');


ALTER TABLE flights
MODIFY COLUMN cancellation_reason VARCHAR(100);
# loading the airlines csv
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/airlines.csv'
INTO TABLE airlines
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(iata_code, airline);
#loading the airport csv
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/airports.csv'
INTO TABLE airports
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    iata_code,
    airport,
    city,
    state,
    country,
    @latitude,
    @longitude
)
SET
    latitude = NULLIF(@latitude, ''),
    longitude = NULLIF(@longitude, '');


SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/flights_cleaned.csv'
INTO TABLE flights
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    year_,
    month_,
    day_,
    day_of_week,
    airline,
    flight_number,
    origin_airport,
    destination_airport,
    scheduled_departure,
    @departure_delay,
    @scheduled_time,
    @distance,
    scheduled_arrival,
    @arrival_delay,
    diverted,
    cancelled,
    @cancellation_reason,
    @air_system_delay,
    @security_delay,
    @airline_delay,
    @late_aircraft_delay,
    @weather_delay,
    primary_delay_cause
)
SET
    departure_delay = NULLIF(@departure_delay, ''),
    scheduled_time = NULLIF(@scheduled_time, ''),
    distance = NULLIF(@distance, ''),
    arrival_delay = NULLIF(@arrival_delay, ''),
    cancellation_reason = NULLIF(@cancellation_reason, ''),
    air_system_delay = NULLIF(@air_system_delay, ''),
    security_delay = NULLIF(@security_delay, ''),
    airline_delay = NULLIF(@airline_delay, ''),
    late_aircraft_delay = NULLIF(@late_aircraft_delay, ''),
    weather_delay = NULLIF(@weather_delay, '');
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/flights_cleaned.csv'
INTO TABLE flights
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    year_,
    month_,
    day_,
    day_of_week,
    airline,
    flight_number,
    origin_airport,
    destination_airport,
    scheduled_departure,
    @departure_delay,
    @scheduled_time,
    @distance,
    scheduled_arrival,
    @arrival_delay,
    diverted,
    cancelled,
    @cancellation_reason,
    @air_system_delay,
    @security_delay,
    @airline_delay,
    @late_aircraft_delay,
    @weather_delay,
    primary_delay_cause
)
SET
    departure_delay = NULLIF(@departure_delay, ''),
    scheduled_time = NULLIF(@scheduled_time, ''),
    distance = NULLIF(@distance, ''),
    arrival_delay = NULLIF(@arrival_delay, ''),
    cancellation_reason = NULLIF(@cancellation_reason, ''),
    air_system_delay = NULLIF(@air_system_delay, ''),
    security_delay = NULLIF(@security_delay, ''),
    airline_delay = NULLIF(@airline_delay, ''),
    late_aircraft_delay = NULLIF(@late_aircraft_delay, ''),
    weather_delay = NULLIF(@weather_delay, '');
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/flights_cleaned.csv'
INTO TABLE flights
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    year_,
    month_,
    day_,
    day_of_week,
    airline,
    flight_number,
    origin_airport,
    destination_airport,
    scheduled_departure,
    @departure_delay,
    @scheduled_time,
    @distance,
    scheduled_arrival,
    @arrival_delay,
    diverted,
    cancelled,
    @cancellation_reason,
    @air_system_delay,
    @security_delay,
    @airline_delay,
    @late_aircraft_delay,
    @weather_delay,
    primary_delay_cause
)
SET
    departure_delay = NULLIF(@departure_delay, ''),
    scheduled_time = NULLIF(@scheduled_time, ''),
    distance = NULLIF(@distance, ''),
    arrival_delay = NULLIF(@arrival_delay, ''),
    cancellation_reason = NULLIF(@cancellation_reason, ''),
    air_system_delay = NULLIF(@air_system_delay, ''),
    security_delay = NULLIF(@security_delay, ''),
    airline_delay = NULLIF(@airline_delay, ''),
    late_aircraft_delay = NULLIF(@late_aircraft_delay, ''),
    weather_delay = NULLIF(@weather_delay, '');
    ALTER TABLE flights MODIFY cancellation_reason VARCHAR(100);
select count(*) from flights;

#Flights delayed more than 60 minutes
SELECT year_, month_, day_, airline, origin_airport, destination_airport, arrival_delay
FROM flights
WHERE arrival_delay > 60
ORDER BY arrival_delay DESC
LIMIT 20;
#Cancelled flights and their reason
SELECT year_, month_, day_, airline, origin_airport, destination_airport, cancellation_reason
FROM flights
WHERE cancelled = 1
ORDER BY month_, day_
LIMIT 50;
#Severe weather-caused delays only
SELECT year_, month_, day_, airline, origin_airport, destination_airport, weather_delay
FROM flights
WHERE weather_delay > 60
ORDER BY weather_delay DESC;
#Evening departures with long delays
SELECT airline, origin_airport, destination_airport, scheduled_departure, arrival_delay
FROM flights
WHERE FLOOR(scheduled_departure/100) >= 18 AND arrival_delay > 60
ORDER BY arrival_delay DESC;
#Q5 — Delay rate by airline (joined with airlines for real names)
SELECT al.AIRLINE AS airline_name,
       COUNT(*) AS total_flights,
       SUM(CASE WHEN f.arrival_delay > 15 THEN 1 ELSE 0 END) AS delayed_flights,
       ROUND(SUM(CASE WHEN f.arrival_delay > 15 THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS delay_rate_pct
FROM flights f
JOIN airlines al ON f.airline = al.IATA_CODE
GROUP BY al.AIRLINE
ORDER BY delay_rate_pct DESC;
#Airports with meaningful delay volume
SELECT f.origin_airport, ap.CITY, ap.STATE,
       COUNT(*) AS total_flights,
       ROUND(SUM(CASE WHEN f.arrival_delay > 15 THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS delay_rate_pct
FROM flights f
JOIN airports ap ON f.origin_airport = ap.IATA_CODE
GROUP BY f.origin_airport, ap.CITY, ap.STATE
HAVING COUNT(*) > 5000
ORDER BY delay_rate_pct DESC
LIMIT 10;
#Q7 — Delay rate by day of week
SELECT day_of_week,
       ROUND(SUM(CASE WHEN arrival_delay > 15 THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS delay_rate_pct
FROM flights
GROUP BY day_of_week
ORDER BY day_of_week;
#Q8 — Delay rate by month
SELECT month_,
       COUNT(*) AS total_flights,
       ROUND(SUM(CASE WHEN arrival_delay > 15 THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS delay_rate_pct
FROM flights
GROUP BY month_
ORDER BY month_
LIMIT 10;
#Worst routes by average delay
SELECT CONCAT(origin_airport, '-', destination_airport) AS route,
       COUNT(*) AS total_flights,
       ROUND(AVG(arrival_delay), 1) AS avg_delay_minutes
FROM flights
GROUP BY route
HAVING COUNT(*) > 300
ORDER BY avg_delay_minutes DESC
LIMIT 10;
#Delay severity bucket
SELECT flight_number, arrival_delay,
CASE
    WHEN arrival_delay IS NULL THEN 'Cancelled/Diverted'
    WHEN arrival_delay <= 0 THEN 'On-Time or Early'
    WHEN arrival_delay <= 15 THEN 'Minor Delay'
    WHEN arrival_delay <= 60 THEN 'Moderate Delay'
    ELSE 'Severe Delay'
END AS delay_severity
FROM flights;
#Count of flights per severity bucket
SELECT
CASE
    WHEN arrival_delay IS NULL THEN 'Cancelled/Diverted'
    WHEN arrival_delay <= 0 THEN 'On-Time or Early'
    WHEN arrival_delay <= 15 THEN 'Minor Delay'
    WHEN arrival_delay <= 60 THEN 'Moderate Delay'
    ELSE 'Severe Delay'
END AS delay_severity,
COUNT(*) AS flight_count
FROM flights
GROUP BY delay_severity
ORDER BY flight_count DESC;
#Time-of-day segment
SELECT flight_number, FLOOR(scheduled_departure/100) AS dep_hour,
CASE
    WHEN FLOOR(scheduled_departure/100) BETWEEN 5 AND 11 THEN 'Morning'
    WHEN FLOOR(scheduled_departure/100) BETWEEN 12 AND 16 THEN 'Afternoon'
    WHEN FLOOR(scheduled_departure/100) BETWEEN 17 AND 20 THEN 'Evening'
    ELSE 'Night'
END AS time_segment
FROM flights;
#Delay cause share (%)
WITH cause_summary AS (
    SELECT primary_delay_cause, COUNT(*) AS flight_count
    FROM flights
    WHERE primary_delay_cause NOT IN ('On-Time/Minor', 'Cancelled')
    GROUP BY primary_delay_cause
)
SELECT *,
       ROUND(flight_count / (SELECT SUM(flight_count) FROM cause_summary) * 100, 2) AS pct_of_all_delays
FROM cause_summary
ORDER BY flight_count DESC;
#Airlines with above-average delay rate
WITH airline_rates AS (
    SELECT al.AIRLINE AS airline_name,
           ROUND(SUM(CASE WHEN f.arrival_delay > 15 THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS delay_rate_pct
    FROM flights f
    JOIN airlines al ON f.airline = al.IATA_CODE
    GROUP BY al.AIRLINE
)
SELECT * FROM airline_rates
WHERE delay_rate_pct > (SELECT AVG(delay_rate_pct) FROM airline_rates)
ORDER BY delay_rate_pct DESC;
#Worst-performing airline per month
SELECT month_, airline_name, delay_rate_pct,
       RANK() OVER (PARTITION BY month_ ORDER BY delay_rate_pct DESC) AS rank_in_month
FROM (
    SELECT f.month_, al.AIRLINE AS airline_name,
           ROUND(SUM(CASE WHEN f.arrival_delay > 15 THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS delay_rate_pct
    FROM flights f
    JOIN airlines al ON f.airline = al.IATA_CODE
    GROUP BY f.month_, al.AIRLINE
) AS monthly_rates
WHERE rank_in_month = 1;
#Running total of cancellations by month
SELECT month_,
       SUM(cancelled) AS monthly_cancellations,
       SUM(SUM(cancelled)) OVER (ORDER BY month_) AS running_total
FROM flights
GROUP BY month_
ORDER BY month_;
#Full route detail with both origin and destination city names (double JOIN)
SELECT f.origin_airport, o.CITY AS origin_city, o.STATE AS origin_state,
       f.destination_airport, d.CITY AS dest_city, d.STATE AS dest_state,
       COUNT(*) AS total_flights
FROM flights f
JOIN airports o ON f.origin_airport = o.IATA_CODE
JOIN airports d ON f.destination_airport = d.IATA_CODE
GROUP BY f.origin_airport, o.CITY, o.STATE, f.destination_airport, d.CITY, d.STATE
HAVING COUNT(*) > 300
ORDER BY total_flights DESC
LIMIT 15;


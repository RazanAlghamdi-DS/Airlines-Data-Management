-- Airlines
INSERT INTO Airlines (airline_name)
SELECT DISTINCT airline
FROM raw_flights_data;

-- Cities
INSERT INTO Cities (city_name)
SELECT DISTINCT source_city FROM raw_flights_data
UNION
SELECT DISTINCT destination_city FROM raw_flights_data;

-- Ticket Class
INSERT INTO Ticket_Class (class_name)
SELECT DISTINCT class
FROM raw_flights_data;

-- Routes
INSERT INTO Routes (source_city_id, destination_city_id)
SELECT DISTINCT
    c1.city_id,
    c2.city_id
FROM raw_flights_data r
JOIN Cities c1 ON r.source_city = c1.city_name
JOIN Cities c2 ON r.destination_city = c2.city_name;

-- Flights
INSERT INTO Flights (
    airline_id,
    route_id,
    departure_time,
    arrival_time,
    stops,
    duration_minutes
)
SELECT DISTINCT
    a.airline_id,
    r.route_id,
    rfd.departure_time,
    rfd.arrival_time,
    CASE
        WHEN rfd.stops = 'non-stop' THEN 0
        WHEN rfd.stops = '1 stop' THEN 1
        WHEN rfd.stops = '2 stops' THEN 2
        ELSE NULL
    END,
    (
        CAST(SUBSTR(rfd.duration, 1, INSTR(rfd.duration, 'h')-1) AS INTEGER) * 60
        +
        CAST(
            SUBSTR(
                rfd.duration,
                INSTR(rfd.duration, 'h')+2,
                INSTR(rfd.duration, 'm') - INSTR(rfd.duration, 'h') - 2
            ) AS INTEGER
        )
    )
FROM raw_flights_data rfd
JOIN Airlines a ON rfd.airline = a.airline_name
JOIN Cities c1 ON rfd.source_city = c1.city_name
JOIN Cities c2 ON rfd.destination_city = c2.city_name
JOIN Routes r ON r.source_city_id = c1.city_id
              AND r.destination_city_id = c2.city_id;

-- Pricing
INSERT INTO Pricing (
    flight_id,
    class_id,
    days_left,
    price
)
SELECT
    f.flight_id,
    tc.class_id,
    rfd.days_left,
    rfd.price
FROM raw_flights_data rfd
JOIN Airlines a ON rfd.airline = a.airline_name
JOIN Cities c1 ON rfd.source_city = c1.city_name
JOIN Cities c2 ON rfd.destination_city = c2.city_name
JOIN Routes r ON r.source_city_id = c1.city_id
              AND r.destination_city_id = c2.city_id
JOIN Flights f ON f.route_id = r.route_id
JOIN Ticket_Class tc ON rfd.class = tc.class_name;

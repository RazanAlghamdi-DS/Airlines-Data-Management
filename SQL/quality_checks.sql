-- Airlines without flights
SELECT *
FROM Airlines a
LEFT JOIN Flights f ON a.airline_id = f.airline_id
WHERE f.flight_id IS NULL;

-- Cities not used in routes
SELECT *
FROM Cities c
LEFT JOIN Routes r
ON c.city_id = r.source_city_id
OR c.city_id = r.destination_city_id
WHERE r.route_id IS NULL;

-- Pricing without flights
SELECT *
FROM Pricing p
LEFT JOIN Flights f ON p.flight_id = f.flight_id
WHERE f.flight_id IS NULL;

-- Count flights
SELECT COUNT(*) AS total_flights FROM Flights;

-- Count routes
SELECT COUNT(*) AS total_routes FROM Routes;

CREATE TABLE Airlines (
    airline_id INTEGER PRIMARY KEY AUTOINCREMENT,
    airline_name TEXT UNIQUE
);

CREATE TABLE Cities (
    city_id INTEGER PRIMARY KEY AUTOINCREMENT,
    city_name TEXT UNIQUE
);

CREATE TABLE Routes (
    route_id INTEGER PRIMARY KEY AUTOINCREMENT,
    source_city_id INTEGER,
    destination_city_id INTEGER
);

CREATE TABLE Flights (
    flight_id INTEGER PRIMARY KEY AUTOINCREMENT,
    airline_id INTEGER,
    route_id INTEGER,
    departure_time TEXT,
    arrival_time TEXT,
    stops INTEGER,
    duration_minutes INTEGER
);

CREATE TABLE Ticket_Class (
    class_id INTEGER PRIMARY KEY AUTOINCREMENT,
    class_name TEXT UNIQUE
);

CREATE TABLE Pricing (
    pricing_id INTEGER PRIMARY KEY AUTOINCREMENT,
    flight_id INTEGER,
    class_id INTEGER,
    days_left INTEGER,
    price REAL
);

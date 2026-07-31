-- Сначала создаем дополнительные схемы
CREATE SCHEMA IF NOT EXISTS service;
CREATE SCHEMA IF NOT EXISTS report;
CREATE SCHEMA IF NOT EXISTS system;

-- Затем создаем таблицы (в схеме public по умолчанию)
CREATE TABLE driver (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    licenseNumber VARCHAR(50) UNIQUE NOT NULL,
    experienceYears INTEGER NOT NULL DEFAULT 0 CHECK (experienceYears >= 0)
);

CREATE TABLE passenger (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) UNIQUE,
    email VARCHAR(255) UNIQUE CHECK (email LIKE '%@%')
);

CREATE TABLE route (
    id SERIAL PRIMARY KEY,
    startCity VARCHAR(100) NOT NULL,
    endCity VARCHAR(100) NOT NULL,
    distanceKm NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (distanceKm >= 0)
);

CREATE TABLE bus (
    id SERIAL PRIMARY KEY,
    numberPlate VARCHAR(20) UNIQUE NOT NULL,
    model VARCHAR(100) NOT NULL,
    capacity INTEGER NOT NULL CHECK (capacity > 0)
);

CREATE TABLE trip (
    id SERIAL PRIMARY KEY,
    route_id INT REFERENCES route(id),
    bus_id INT REFERENCES bus(id),
    date DATE NOT NULL,
    status VARCHAR(50) NOT NULL
        CHECK (status IN ('PLANNED','ONGOING','FINISHED','CANCELLED'))
);

CREATE TABLE ticket (
    id SERIAL PRIMARY KEY,
    trip_id INT REFERENCES trip(id),
    passenger_id INT REFERENCES passenger(id),
    seatNumber INTEGER NOT NULL CHECK (seatNumber > 0),
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0)
);
-- Индексы для trip
CREATE INDEX idx_trip_route_id ON trip(route_id);
CREATE INDEX idx_trip_bus_id ON trip(bus_id);
CREATE INDEX idx_trip_date ON trip(date);

-- Индексы для route
CREATE INDEX idx_route_id ON route(id);
CREATE INDEX idx_route_start_end ON route(startCity, endCity);

-- Индексы для bus
CREATE INDEX idx_bus_id ON bus(id);
CREATE INDEX idx_bus_numberPlate ON bus(numberPlate);
CREATE INDEX idx_bus_model ON bus(model);

-- Индексы для ticket
CREATE INDEX idx_ticket_trip_id ON ticket(trip_id);
CREATE INDEX idx_ticket_passenger_id ON ticket(passenger_id);
CREATE UNIQUE INDEX idx_ticket_trip_seat ON ticket(trip_id, seatNumber);

-- Индексы для driver
CREATE INDEX idx_driver_id ON driver(id);
CREATE INDEX idx_driver_name ON driver(name);
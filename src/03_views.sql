-- VIEW в service
CREATE VIEW service.available_trips AS
SELECT t.id AS trip_id, r.startCity, r.endCity, t.date, t.status,
       b.numberPlate AS bus_number, b.model AS bus_model, b.capacity
FROM trip t
JOIN route r ON t.route_id = r.id
JOIN bus b ON t.bus_id = b.id;

CREATE VIEW service.tickets_info AS
SELECT ti.id AS ticket_id, ti.seatNumber, ti.price,
       p.name AS passenger_name, p.phone AS passenger_phone,
       t.id AS trip_id, t.date AS trip_date, t.status AS trip_status
FROM ticket ti
JOIN passenger p ON ti.passenger_id = p.id
JOIN trip t ON ti.trip_id = t.id;

-- VIEW в report
CREATE VIEW report.trip_stats AS
SELECT t.id AS trip_id, r.startCity, r.endCity, t.date, t.status,
       COUNT(ti.id) AS tickets_sold
FROM trip t
JOIN route r ON t.route_id = r.id
LEFT JOIN ticket ti ON ti.trip_id = t.id
GROUP BY t.id, r.startCity, r.endCity, t.date, t.status;

CREATE VIEW report.bus_load AS
SELECT t.id AS trip_id, b.numberPlate, b.capacity,
       COUNT(ti.id) AS occupied_seats,
       ROUND(COUNT(ti.id)::numeric / b.capacity * 100, 2) AS load_percent
FROM trip t
JOIN bus b ON t.bus_id = b.id
LEFT JOIN ticket ti ON ti.trip_id = t.id
GROUP BY t.id, b.numberPlate, b.capacity;

-- VIEW в system
CREATE VIEW system.trip_audit AS
SELECT t.id AS trip_id, r.startCity, r.endCity, t.date, t.status,
       COUNT(ti.id) AS tickets_sold
FROM trip t
JOIN route r ON t.route_id = r.id
LEFT JOIN ticket ti ON ti.trip_id = t.id
GROUP BY t.id, r.startCity, r.endCity, t.date, t.status
ORDER BY t.date;

CREATE VIEW system.driver_load AS
SELECT d.id AS driver_id, d.name AS driver_name,
       COUNT(t.id) AS trips_assigned
FROM driver d
LEFT JOIN bus b ON b.id IN (SELECT bus_id FROM trip)
LEFT JOIN trip t ON t.bus_id = b.id
GROUP BY d.id, d.name
ORDER BY trips_assigned DESC;
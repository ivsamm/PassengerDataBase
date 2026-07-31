-- Роли
CREATE ROLE admin_role;
CREATE ROLE dispatcher_role;
CREATE ROLE cashier_role;
CREATE ROLE passenger_role;

-- Права admin_role
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA service TO admin_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA report TO admin_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA system TO admin_role;
GRANT ALL PRIVILEGES ON SCHEMA public, service, report, system TO admin_role;

-- Права dispatcher_role
GRANT USAGE ON SCHEMA service, report, system TO dispatcher_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON bus, route, trip TO dispatcher_role;
GRANT SELECT ON service.available_trips, service.tickets_info, report.trip_stats, report.bus_load TO dispatcher_role;

-- Права cashier_role
GRANT USAGE ON SCHEMA service, report, system TO cashier_role;
GRANT SELECT ON trip, route, bus TO cashier_role;
GRANT SELECT, INSERT ON passenger, ticket TO cashier_role;
GRANT SELECT ON service.available_trips, service.tickets_info TO cashier_role;

-- Права passenger_role
GRANT USAGE ON SCHEMA service, report, system TO passenger_role;
GRANT SELECT ON route, trip, ticket TO passenger_role;
GRANT SELECT ON service.available_trips TO passenger_role;

-- RLS (Row-Level Security)
ALTER TABLE ticket ENABLE ROW LEVEL SECURITY;
ALTER TABLE passenger ENABLE ROW LEVEL SECURITY;
ALTER TABLE trip ENABLE ROW LEVEL SECURITY;
ALTER TABLE ticket FORCE ROW LEVEL SECURITY;
ALTER TABLE passenger FORCE ROW LEVEL SECURITY;
ALTER TABLE trip FORCE ROW LEVEL SECURITY;

CREATE POLICY passenger_ticket_policy ON ticket FOR SELECT TO passenger_role
USING (passenger_id = current_setting('app.current_passenger_id', true)::int);

CREATE POLICY passenger_self_policy ON passenger FOR SELECT TO passenger_role
USING (id = current_setting('app.current_passenger_id', true)::int);

CREATE POLICY cashier_ticket_policy ON ticket FOR ALL TO cashier_role USING (true) WITH CHECK (true);
CREATE POLICY dispatcher_trip_policy ON trip FOR ALL TO dispatcher_role USING (true) WITH CHECK (true);

CREATE POLICY passenger_trip_policy ON trip FOR SELECT TO passenger_role
USING (status IN ('PLANNED', 'ONGOING'));

CREATE POLICY admin_ticket_policy ON ticket FOR ALL TO admin_role USING (true) WITH CHECK (true);
CREATE POLICY admin_passenger_policy ON passenger FOR ALL TO admin_role USING (true) WITH CHECK (true);
CREATE POLICY admin_trip_policy ON trip FOR ALL TO admin_role USING (true) WITH CHECK (true);
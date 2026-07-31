-- Триггер: контроль вместимости
CREATE OR REPLACE FUNCTION check_bus_capacity()
RETURNS TRIGGER AS $$
DECLARE
    sold_seats INT;
    bus_capacity INT;
BEGIN
    SELECT b.capacity INTO bus_capacity
    FROM trip t JOIN bus b ON t.bus_id = b.id
    WHERE t.id = NEW.trip_id;

    SELECT COUNT(*) INTO sold_seats FROM ticket WHERE trip_id = NEW.trip_id;

    IF sold_seats + 1 > bus_capacity THEN
        RAISE EXCEPTION 'Невозможно продать билет: все места на рейс % уже заняты', NEW.trip_id;
    END IF;

    IF NEW.seatNumber < 1 OR NEW.seatNumber > bus_capacity THEN
        RAISE EXCEPTION 'Номер места % вне диапазона 1..% для рейса %', NEW.seatNumber, bus_capacity, NEW.trip_id;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_check_bus_capacity
BEFORE INSERT ON ticket
FOR EACH ROW EXECUTE FUNCTION check_bus_capacity();

-- Триггер: проверка статуса рейса
CREATE OR REPLACE FUNCTION check_trip_status_for_ticket()
RETURNS TRIGGER AS $$
DECLARE
    trip_status VARCHAR(50);
BEGIN
    SELECT status INTO trip_status FROM trip WHERE id = NEW.trip_id;

    IF trip_status IN ('CANCELLED', 'FINISHED') THEN
        RAISE EXCEPTION 'Продажа билетов на рейс % запрещена. Статус рейса: %', NEW.trip_id, trip_status;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_check_trip_status
BEFORE INSERT ON ticket
FOR EACH ROW EXECUTE FUNCTION check_trip_status_for_ticket();
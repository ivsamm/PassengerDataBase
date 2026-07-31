INSERT INTO driver (name, licenseNumber, experienceYears) VALUES
('Иван Петров', 'LIC-001', 5), ('Сергей Иванов', 'LIC-002', 12),
('Александр Смирнов', 'LIC-003', 3), ('Павел Волков', 'LIC-004', 7),
('Денис Егоров', 'LIC-005', 15), ('Николай Жуков', 'LIC-006', 2),
('Олег Никитин', 'LIC-007', 9);

INSERT INTO passenger (name, phone, email) VALUES
('Мария Крылова', '+79001112233', 'm.krylova@example.com'),
('Дмитрий Орлов', '+79005556677', 'd.orlov@example.com'),
('Елена Попова', '+79007778899', 'e.popova@example.com'),
('Андрей Лебедев', '+79006667788', 'a.lebedev@example.com'),
('Ксения Романова', '+79001234567', 'k.romanova@example.com'),
('Юрий Грачёв', '+79007894512', 'y.grachev@example.com'),
('Ольга Сидорова', '+79003451298', 'o.sidorova@example.com');

INSERT INTO route (startCity, endCity, distanceKm) VALUES
('Москва', 'Тула', 190.5), ('Санкт-Петербург', 'Выборг', 138.0),
('Казань', 'Набережные Челны', 236.2), ('Екатеринбург', 'Пермь', 360.0),
('Ростов-на-Дону', 'Краснодар', 289.7), ('Новосибирск', 'Бердск', 41.5),
('Самара', 'Ульяновск', 215.3);

INSERT INTO bus (numberPlate, model, capacity) VALUES
('A123BC77', 'Mercedes Sprinter', 20), ('B456DE98', 'Volvo 9700', 50),
('C789FG55', 'PAZ 3205', 25), ('D111AA16', 'Scania Touring', 53),
('E222BB63', 'Hyundai County', 28), ('F333CC70', 'MAN Lion’s Coach', 55),
('G444DD99', 'Iveco Daily', 19);

INSERT INTO trip (route_id, bus_id, date, status) VALUES
(1, 1, '2025-01-10', 'PLANNED'), (2, 2, '2025-01-08', 'ONGOING'),
(3, 3, '2025-01-05', 'FINISHED'), (4, 4, '2025-01-15', 'PLANNED'),
(5, 5, '2025-01-11', 'CANCELLED'), (6, 6, '2025-01-09', 'FINISHED'),
(7, 7, '2025-01-13', 'ONGOING');

INSERT INTO ticket (trip_id, passenger_id, seatNumber, price) VALUES
(1, 1, 5, 750.00), (2, 2, 12, 1200.00), 
(4, 4, 15, 1400.00), (7, 7, 6, 1300.00);
USE hotel_reservation_system;
START TRANSACTION;
INSERT INTO customers VALUES
(1,'Maya Rao','maya@example.com','00111'),(2,'Leo Park','leo@example.com','00222'),
(3,'Sara Ali','sara@example.com',NULL),(4,'Anna Roy','anna@example.com',NULL);
INSERT INTO staff VALUES (1,'Sam Lee','sam@example.com'),(2,'Eva Das','eva@example.com');
INSERT INTO room_types VALUES (1,'Standard',2,80),(2,'Deluxe',2,120),(3,'Suite',4,200);
INSERT INTO rooms VALUES (1,'101',1,1),(2,'102',1,1),(3,'201',2,1),(4,'202',2,0),(5,'301',3,1);
INSERT INTO reservations VALUES
(1,1,1,1,'2026-11-01','2026-11-03',75,'completed'),
(2,2,3,2,'2026-11-10','2026-11-13',120,'completed'),
(3,1,1,2,'2027-01-10','2027-01-15',80,'confirmed'),
(4,3,2,1,'2027-01-11','2027-01-13',80,'cancelled'),
(5,4,5,1,'2027-01-14','2027-01-16',200,'confirmed');
INSERT INTO payments VALUES
(1,1,100,'2026-11-01','card'),(2,1,50,'2026-11-03','cash'),
(3,2,360,'2026-11-13','transfer'),(4,3,100,'2026-12-01','card');
COMMIT;
SELECT * FROM reservations;


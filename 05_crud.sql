USE hotel_reservation_system;
START TRANSACTION;
INSERT INTO customers(full_name,email) VALUES ('Demo Guest','demo@example.com');
SET @guest=LAST_INSERT_ID();
SELECT * FROM customers WHERE customer_id=@guest;
UPDATE customers SET phone='00999' WHERE customer_id=@guest;
SELECT * FROM customers WHERE customer_id=@guest;
DELETE FROM customers WHERE customer_id=@guest;
SELECT COUNT(*) AS remaining FROM customers WHERE customer_id=@guest;
ROLLBACK;


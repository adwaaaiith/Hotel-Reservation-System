USE hotel_reservation_system;

-- Update guests
UPDATE customers SET full_name = 'Gayle',
email = 'gayle@example.com' WHERE customer_id = 1;

UPDATE customers SET full_name = 'Chris',
email = 'chris@example.com' WHERE customer_id = 2;

UPDATE customers SET full_name = 'Holland',
email = 'holland@example.com' WHERE customer_id = 3;

UPDATE customers SET full_name = 'Tom',
email = 'tom@example.com' WHERE customer_id = 4;

-- Update handlers
UPDATE staff SET full_name = 'Drake',
email = 'drake@example.com' WHERE staff_id = 1;

UPDATE staff SET full_name = 'Steve',
email = 'steve@example.com' WHERE staff_id = 2;

-- Add Kevin
INSERT INTO staff (staff_id, full_name, email)
VALUES (3, 'Kevin', 'kevin@example.com');

-- Assign reservations to Kevin
UPDATE reservations
SET staff_id = 3
WHERE reservation_id IN (3, 5);

-- Verify changes
SELECT * FROM customers;
SELECT * FROM staff;
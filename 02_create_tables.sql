USE hotel_reservation_system;
CREATE TABLE customers (
 customer_id INT AUTO_INCREMENT PRIMARY KEY,
 full_name VARCHAR(100) NOT NULL,
 email VARCHAR(150) NOT NULL UNIQUE,
 phone VARCHAR(25)
);
CREATE TABLE room_types (
 type_id INT AUTO_INCREMENT PRIMARY KEY,
 type_name VARCHAR(40) NOT NULL UNIQUE,
 capacity INT NOT NULL CHECK (capacity > 0),
 nightly_price DECIMAL(10,2) NOT NULL CHECK (nightly_price > 0)
);
CREATE TABLE rooms (
 room_id INT AUTO_INCREMENT PRIMARY KEY,
 room_number VARCHAR(10) NOT NULL UNIQUE,
 type_id INT NOT NULL,
 in_service BOOLEAN NOT NULL DEFAULT TRUE CHECK (in_service IN (0,1)),
 FOREIGN KEY (type_id) REFERENCES room_types(type_id)
);
CREATE TABLE staff (
 staff_id INT AUTO_INCREMENT PRIMARY KEY,
 full_name VARCHAR(100) NOT NULL,
 email VARCHAR(150) NOT NULL UNIQUE
);
CREATE TABLE reservations (
 reservation_id INT AUTO_INCREMENT PRIMARY KEY,
 customer_id INT NOT NULL,
 room_id INT NOT NULL,
 staff_id INT NOT NULL,
 check_in DATE NOT NULL,
 check_out DATE NOT NULL,
 booked_rate DECIMAL(10,2) NOT NULL CHECK (booked_rate > 0),
 status ENUM('confirmed','checked_in','completed','cancelled') NOT NULL DEFAULT 'confirmed',
 CHECK (check_out > check_in),
 FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
 FOREIGN KEY (room_id) REFERENCES rooms(room_id),
 FOREIGN KEY (staff_id) REFERENCES staff(staff_id),
 INDEX room_dates (room_id,check_in,check_out)
);
CREATE TABLE payments (
 payment_id INT AUTO_INCREMENT PRIMARY KEY,
 reservation_id INT NOT NULL,
 amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
 paid_on DATE NOT NULL,
 method ENUM('card','cash','transfer') NOT NULL,
 FOREIGN KEY (reservation_id) REFERENCES reservations(reservation_id)
);
SHOW TABLES;


USE hotel_reservation_system;
-- A. Reservation list
SELECT b.reservation_id,c.full_name AS guest,r.room_number,t.type_name,
 s.full_name AS handled_by,b.check_in,b.check_out,b.status
FROM reservations b JOIN customers c USING(customer_id)
JOIN rooms r USING(room_id) JOIN room_types t USING(type_id)
JOIN staff s USING(staff_id) ORDER BY b.check_in;

-- B. Available rooms for two guests, departure day excluded
SELECT r.room_number,t.type_name,t.nightly_price
FROM rooms r JOIN room_types t USING(type_id)
WHERE r.in_service=1 AND t.capacity>=2 AND NOT EXISTS (
 SELECT 1 FROM reservations b WHERE b.room_id=r.room_id
 AND b.status <> 'cancelled'
 AND b.check_in < '2027-01-14' AND b.check_out > '2027-01-12'
) ORDER BY r.room_number;

-- C. Amount outstanding by active or completed reservation
SELECT b.reservation_id,DATEDIFF(b.check_out,b.check_in)*b.booked_rate AS charge,
 COALESCE(p.paid,0) AS paid,
 DATEDIFF(b.check_out,b.check_in)*b.booked_rate-COALESCE(p.paid,0) AS balance
FROM reservations b LEFT JOIN
 (SELECT reservation_id,SUM(amount) paid FROM payments GROUP BY reservation_id) p
 USING(reservation_id) WHERE b.status <> 'cancelled' ORDER BY b.reservation_id;

-- D. Monthly cash receipts in EUR
SELECT DATE_FORMAT(paid_on,'%Y-%m') AS payment_month,SUM(amount) AS received
FROM payments GROUP BY payment_month ORDER BY payment_month;

-- E. Repeat guests
SELECT c.customer_id,c.full_name,COUNT(*) AS bookings
FROM customers c JOIN reservations b USING(customer_id)
WHERE b.status <> 'cancelled' GROUP BY c.customer_id,c.full_name HAVING COUNT(*)>1;

-- F. Inspect the optimizer's index choice
EXPLAIN SELECT * FROM reservations WHERE room_id=1
 AND check_in<'2027-01-14' AND check_out>'2027-01-12' AND status<>'cancelled';


/* QUERY 1 */

SELECT 
    bookings.booking_id,
    users.name AS customer_name,
    vehicles.vehicle_name,
    bookings.start_date,
    bookings.end_date,
    bookings.booking_status
FROM bookings
JOIN users
ON bookings.user_id = users.user_id
JOIN vehicles
ON bookings.vehicle_id = vehicles.vehicle_id;


/* QUERY 2 */

SELECT *
FROM vehicles
WHERE vehicle_id NOT IN (
    SELECT vehicle_id
    FROM bookings
);



/* QUERY 3 */

SELECT *
FROM vehicles
WHERE vehicle_type = 'car'
AND availability_status = 'available';



/* QUERY 4 */

SELECT 
    vehicles.vehicle_name,
    COUNT(bookings.booking_id) AS total_bookings
FROM vehicles
JOIN bookings
ON vehicles.vehicle_id = bookings.vehicle_id
GROUP BY vehicles.vehicle_name
HAVING COUNT(bookings.booking_id) > 2;


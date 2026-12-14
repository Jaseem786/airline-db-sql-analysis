-- ==========================================
-- AirlineDB SQL Analysis Queries (SkilloVilla)
-- Tables: Bookings, Tickets, Ticket_flights, Flights,
--         Airports_data, Aircrafts_data, Boarding_passes, Seats
-- ==========================================

-- 1. Total booking value and ticket count per booking
SELECT
    b.book_ref,
    b.book_date,
    b.total_amount,
    COUNT(t.ticket_no) AS total_tickets
FROM Bookings b
LEFT JOIN Tickets t
    ON b.book_ref = t.book_ref
GROUP BY
    b.book_ref,
    b.book_date,
    b.total_amount
ORDER BY
    b.total_amount DESC;

-- 2. Flight route overview with departure and arrival airport details
SELECT
    f.flight_id,
    f.flight_no,
    f.departure_airport,
    dep.airport_name AS departure_airport_name,
    dep.city AS departure_city,
    f.arrival_airport,
    arr.airport_name AS arrival_airport_name,
    arr.city AS arrival_city,
    f.status
FROM Flights f
JOIN Airports_data dep
    ON f.departure_airport = dep.airport_code
JOIN Airports_data arr
    ON f.arrival_airport = arr.airport_code;

-- 3. Revenue and segment volume by fare class (Economy, Comfort, Business, etc.)
SELECT
    fare_conditions,
    COUNT(*) AS total_segments,
    SUM(amount) AS total_revenue,
    AVG(amount) AS avg_segment_fare
FROM Ticket_flights
GROUP BY
    fare_conditions
ORDER BY
    total_revenue DESC;

-- 4. Seat count by fare class for each aircraft model
SELECT
    a.aircraft_code,
    a.model,
    s.fare_conditions,
    COUNT(s.seat_no) AS seat_count
FROM Aircrafts_data a
JOIN Seats s
    ON a.aircraft_code = s.aircraft_code
GROUP BY
    a.aircraft_code,
    a.model,
    s.fare_conditions
ORDER BY
    a.model,
    s.fare_conditions;

-- 5. Flights with above-average ticket segment revenue (subquery example)
SELECT
    f.flight_id,
    f.flight_no,
    f.status,
    SUM(tf.amount) AS flight_revenue
FROM Flights f
JOIN Ticket_flights tf
    ON f.flight_id = tf.flight_id
GROUP BY
    f.flight_id,
    f.flight_no,
    f.status
HAVING
    SUM(tf.amount) > (
        SELECT AVG(segment_total)
        FROM (
            SELECT SUM(amount) AS segment_total
            FROM Ticket_flights
            GROUP BY flight_id
        ) sub
    )
ORDER BY
    flight_revenue DESC;

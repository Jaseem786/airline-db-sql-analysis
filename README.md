# AirlineDB — SQL Relational Database Analysis

SQL analysis project based on the AirlineDB relational database schema (SkilloVilla), exploring bookings, passenger tickets, flight segments, airports, aircraft capacities, and boarding passes.

## Database Schema Overview
- Bookings & Tickets: bookings (book_ref, book_date, total_amount) linked to tickets (ticket_no, book_ref, passenger_id, passenger_name, contact_data).
- Flight Segments: ticket_flights (ticket_no, flight_id, fare_conditions, amount) connecting tickets to individual flights.
- Flights & Airports: flights (flight_id, flight_no, scheduled_departure, scheduled_arrival, departure_airport, arrival_airport, status, aircraft_code, actual_departure, actual_arrival) linked to airports_data (airport_code, airport_name, city, timezone).
- Aircraft & Seating: aircrafts_data (aircraft_code, model, range), seats (aircraft_code, seat_no, fare_conditions), and boarding_passes (ticket_no, flight_id, boarding_no, seat_no).

## SQL Focus Areas
- Multi-table JOINs across bookings, tickets, flights, and airports
- Aggregations (GROUP BY, COUNT, SUM, AVG) for revenue, route volume, and seat/class distribution
- Subqueries and filtering for flight statuses, fare classes, and boarding pass checks

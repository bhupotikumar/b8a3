# EventHive - Database Design & SQL Queries

**EventHive is an event management and ticket booking database built with **PostgreSQL**. It tracks users (attendees and organizers), events with seat capacities and pricing, and ticket bookings with cancellation support.**

## Tables -(Users, Events and Bookings)
### Users
Each account has an `id`, `name`, unique `email`, `password`, and `role`. The role is either `attendee` (the default) or `organizer`.

### Events
Each event has an `id`, `title`, `description`, `category`, `date` (date and time), `location`, `total_seats`, `available_seats`, `price`, `organizer_id`.

### Bookings
Each booking has an `id`, `event_id`, `attendee_id`, `tickets_booked`, `total_price`, and `status`.

## Table Relationships / [Full ER Diagram](https://drive.google.com/file/d/1OujSz1LN3fnzD1gT8oY6XNyCdXtZdRL4/view?usp=sharing)
- **User organizes events (`1:N` / `N:1`):** One organizer can create and run zero or more events . Each event belongs to exactly one organizer.
- **User makes bookings (`1:N` / `N:1`):** One user can make zero or more bookings. Each booking belongs to exactly one user.
- **Event receives bookings (`1:N` / `N:1`):** One event can receive zero or more bookings . Each booking is for exactly one event.
- **Attendance (`M:N` via `bookings`):** A user can attend many events, and an event can have many attendees. This many-to-many relationship is modeled using `bookings` as the junction table connecting `users` and `events`.

## Files / [Queries](queries.sql)
- `queries.sql` - Contains all four required PostgreSQL queries labeled `Query 1` through `Query 4`.

## Some Q/A About Relational Database
**[See videos](https://drive.google.com/drive/folders/1Vde7OH6WWahRmXzgBxdPv7fSvZu-Ig8K?usp=sharing)**
- Primary keys
- Foreign keys.
- Filtering.
- Joins.

---

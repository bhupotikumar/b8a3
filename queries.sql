-- Part -1
-- Create users table
CREATE TABLE users (
  id BIGSERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(250) UNIQUE NOT NULL,
  password VARCHAR(250) NOT NULL,
  role VARCHAR(15) DEFAULT 'attendee' NOT NULL CHECK (role IN ('attendee', 'organizer')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Create events table
CREATE TABLE events (
  id BIGSERIAL PRIMARY KEY,
  title VARCHAR(250) NOT NULL,
  description TEXT,
  category VARCHAR(50) NOT NULL,
  date TIMESTAMPTZ NOT NULL,
  location VARCHAR(100) NOT NULL,
  total_seats INT NOT NULL CHECK (total_seats > 0),
  available_seats INT NOT NULL CHECK (
    available_seats >= 0
    AND available_seats <= total_seats
  ),
  price NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
  organizer_id BIGINT REFERENCES users (id) NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Create bookings table
CREATE TABLE bookings (
  id BIGSERIAL PRIMARY KEY,
  event_id BIGINT NOT NULL REFERENCES events (id),
  attendee_id BIGINT NOT NULL REFERENCES users (id),
  tickets_booked INT NOT NULL CHECK (tickets_booked > 0),
  total_price NUMERIC(10, 2) NOT NULL CHECK (total_price >= 0),
  status VARCHAR(15) NOT NULL DEFAULT 'confirmed' CHECK (status IN ('confirmed', 'cancelled')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
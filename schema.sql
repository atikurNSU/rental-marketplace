-- Tables for Rental Marketplace. server.js runs this file when it starts.
CREATE TABLE IF NOT EXISTS items (
  id          TEXT PRIMARY KEY,
  name        TEXT NOT NULL,
  category    TEXT NOT NULL,
  area        TEXT NOT NULL,
  day_price   REAL NOT NULL CHECK (day_price > 0),
  deposit     REAL NOT NULL CHECK (deposit >= 0),
  rating      REAL NOT NULL DEFAULT 0,
  owner       TEXT NOT NULL,
  description TEXT NOT NULL,
  picture     TEXT NOT NULL
);
-- item_id is not a foreign key: a booking stays in the history after its listing is removed
CREATE TABLE IF NOT EXISTS bookings (
  id        TEXT PRIMARY KEY,
  item_id   TEXT NOT NULL,
  renter    TEXT NOT NULL,
  from_day  TEXT NOT NULL,
  to_day    TEXT NOT NULL,
  cost      REAL NOT NULL CHECK (cost >= 0),
  status    TEXT NOT NULL CHECK (status IN ('Requested', 'Confirmed', 'Returned', 'Cancelled', 'Declined')),
  CHECK (to_day >= from_day)
);
CREATE TRIGGER IF NOT EXISTS no_double_booking BEFORE INSERT ON bookings
WHEN NEW.status IN ('Requested', 'Confirmed') AND EXISTS (
  SELECT 1 FROM bookings WHERE item_id = NEW.item_id AND status IN ('Requested', 'Confirmed')
    AND from_day <= NEW.to_day AND to_day >= NEW.from_day)
BEGIN SELECT RAISE(ABORT, 'That item is already booked on those days'); END;

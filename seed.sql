USE ticketbox;

-- 1. Users (2 tài khoản mẫu)
INSERT INTO users (user_name, email, phone_number, password_hash)
VALUES
  ('Nguyen Van A', 'a@example.com', '0901234567', '$2b$10$seedhashuser00000000000000000000000000000000000001'),
  ('Tran Thi B', 'b@example.com', '0907654321', '$2b$10$seedhashuser00000000000000000000000000000000000002');

-- 2. Event (1 sự kiện mẫu)
INSERT INTO events (event_title, location, start_at, end_at)
VALUES
  ('Concert Demo 2026', 'Cung Van Hoa Huu Nghi', '2026-12-31 19:30:00', '2026-12-31 22:30:00');

SET @event_id = LAST_INSERT_ID();

-- 3. Seats (100 ghế: A1-J10, 1 câu INSERT nhiều dòng)
INSERT INTO seats (event_id, seat_code, status, price, version)
VALUES
  (@event_id, 'A1', 'AVAILABLE', 500000, 0), (@event_id, 'A2', 'AVAILABLE', 500000, 0), (@event_id, 'A3', 'AVAILABLE', 500000, 0), (@event_id, 'A4', 'AVAILABLE', 500000, 0), (@event_id, 'A5', 'AVAILABLE', 500000, 0),
  (@event_id, 'A6', 'AVAILABLE', 500000, 0), (@event_id, 'A7', 'AVAILABLE', 500000, 0), (@event_id, 'A8', 'AVAILABLE', 500000, 0), (@event_id, 'A9', 'AVAILABLE', 500000, 0), (@event_id, 'A10', 'AVAILABLE', 500000, 0),
  (@event_id, 'B1', 'AVAILABLE', 500000, 0), (@event_id, 'B2', 'AVAILABLE', 500000, 0), (@event_id, 'B3', 'AVAILABLE', 500000, 0), (@event_id, 'B4', 'AVAILABLE', 500000, 0), (@event_id, 'B5', 'AVAILABLE', 500000, 0),
  (@event_id, 'B6', 'AVAILABLE', 500000, 0), (@event_id, 'B7', 'AVAILABLE', 500000, 0), (@event_id, 'B8', 'AVAILABLE', 500000, 0), (@event_id, 'B9', 'AVAILABLE', 500000, 0), (@event_id, 'B10', 'AVAILABLE', 500000, 0),
  (@event_id, 'C1', 'AVAILABLE', 350000, 0), (@event_id, 'C2', 'AVAILABLE', 350000, 0), (@event_id, 'C3', 'AVAILABLE', 350000, 0), (@event_id, 'C4', 'AVAILABLE', 350000, 0), (@event_id, 'C5', 'AVAILABLE', 350000, 0),
  (@event_id, 'C6', 'AVAILABLE', 350000, 0), (@event_id, 'C7', 'AVAILABLE', 350000, 0), (@event_id, 'C8', 'AVAILABLE', 350000, 0), (@event_id, 'C9', 'AVAILABLE', 350000, 0), (@event_id, 'C10', 'AVAILABLE', 350000, 0),
  (@event_id, 'D1', 'AVAILABLE', 350000, 0), (@event_id, 'D2', 'AVAILABLE', 350000, 0), (@event_id, 'D3', 'AVAILABLE', 350000, 0), (@event_id, 'D4', 'AVAILABLE', 350000, 0), (@event_id, 'D5', 'AVAILABLE', 350000, 0),
  (@event_id, 'D6', 'AVAILABLE', 350000, 0), (@event_id, 'D7', 'AVAILABLE', 350000, 0), (@event_id, 'D8', 'AVAILABLE', 350000, 0), (@event_id, 'D9', 'AVAILABLE', 350000, 0), (@event_id, 'D10', 'AVAILABLE', 350000, 0),
  (@event_id, 'E1', 'AVAILABLE', 350000, 0), (@event_id, 'E2', 'AVAILABLE', 350000, 0), (@event_id, 'E3', 'AVAILABLE', 350000, 0), (@event_id, 'E4', 'AVAILABLE', 350000, 0), (@event_id, 'E5', 'AVAILABLE', 350000, 0),
  (@event_id, 'E6', 'AVAILABLE', 350000, 0), (@event_id, 'E7', 'AVAILABLE', 350000, 0), (@event_id, 'E8', 'AVAILABLE', 350000, 0), (@event_id, 'E9', 'AVAILABLE', 350000, 0), (@event_id, 'E10', 'AVAILABLE', 350000, 0),
  (@event_id, 'F1', 'AVAILABLE', 350000, 0), (@event_id, 'F2', 'AVAILABLE', 350000, 0), (@event_id, 'F3', 'AVAILABLE', 350000, 0), (@event_id, 'F4', 'AVAILABLE', 350000, 0), (@event_id, 'F5', 'AVAILABLE', 350000, 0),
  (@event_id, 'F6', 'AVAILABLE', 350000, 0), (@event_id, 'F7', 'AVAILABLE', 350000, 0), (@event_id, 'F8', 'AVAILABLE', 350000, 0), (@event_id, 'F9', 'AVAILABLE', 350000, 0), (@event_id, 'F10', 'AVAILABLE', 350000, 0),
  (@event_id, 'G1', 'AVAILABLE', 250000, 0), (@event_id, 'G2', 'AVAILABLE', 250000, 0), (@event_id, 'G3', 'AVAILABLE', 250000, 0), (@event_id, 'G4', 'AVAILABLE', 250000, 0), (@event_id, 'G5', 'AVAILABLE', 250000, 0),
  (@event_id, 'G6', 'AVAILABLE', 250000, 0), (@event_id, 'G7', 'AVAILABLE', 250000, 0), (@event_id, 'G8', 'AVAILABLE', 250000, 0), (@event_id, 'G9', 'AVAILABLE', 250000, 0), (@event_id, 'G10', 'AVAILABLE', 250000, 0),
  (@event_id, 'H1', 'AVAILABLE', 250000, 0), (@event_id, 'H2', 'AVAILABLE', 250000, 0), (@event_id, 'H3', 'AVAILABLE', 250000, 0), (@event_id, 'H4', 'AVAILABLE', 250000, 0), (@event_id, 'H5', 'AVAILABLE', 250000, 0),
  (@event_id, 'H6', 'AVAILABLE', 250000, 0), (@event_id, 'H7', 'AVAILABLE', 250000, 0), (@event_id, 'H8', 'AVAILABLE', 250000, 0), (@event_id, 'H9', 'AVAILABLE', 250000, 0), (@event_id, 'H10', 'AVAILABLE', 250000, 0),
  (@event_id, 'I1', 'AVAILABLE', 250000, 0), (@event_id, 'I2', 'AVAILABLE', 250000, 0), (@event_id, 'I3', 'AVAILABLE', 250000, 0), (@event_id, 'I4', 'AVAILABLE', 250000, 0), (@event_id, 'I5', 'AVAILABLE', 250000, 0),
  (@event_id, 'I6', 'AVAILABLE', 250000, 0), (@event_id, 'I7', 'AVAILABLE', 250000, 0), (@event_id, 'I8', 'AVAILABLE', 250000, 0), (@event_id, 'I9', 'AVAILABLE', 250000, 0), (@event_id, 'I10', 'AVAILABLE', 250000, 0),
  (@event_id, 'J1', 'AVAILABLE', 250000, 0), (@event_id, 'J2', 'AVAILABLE', 250000, 0), (@event_id, 'J3', 'AVAILABLE', 250000, 0), (@event_id, 'J4', 'AVAILABLE', 250000, 0), (@event_id, 'J5', 'AVAILABLE', 250000, 0),
  (@event_id, 'J6', 'AVAILABLE', 250000, 0), (@event_id, 'J7', 'AVAILABLE', 250000, 0), (@event_id, 'J8', 'AVAILABLE', 250000, 0), (@event_id, 'J9', 'AVAILABLE', 250000, 0), (@event_id, 'J10', 'AVAILABLE', 250000, 0);

-- 4. Order + Order items mẫu (test khóa ngoại và khóa chính ghép)
INSERT INTO orders (user_id, status, total_amount)
SELECT user_id, 'PENDING', 500000
FROM users
WHERE email = 'a@example.com';

SET @order_id = LAST_INSERT_ID();

INSERT INTO order_items (item_id, seat_id, order_id, price)
SELECT 1, s.seat_id, @order_id, s.price
FROM seats s
WHERE s.event_id = @event_id AND s.seat_code = 'A1';

UPDATE seats
SET status = 'HELD', version = version + 1
WHERE event_id = @event_id AND seat_code = 'A1';
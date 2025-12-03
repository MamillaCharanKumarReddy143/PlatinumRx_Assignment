-- HOTEL MANAGEMENT SYSTEM - SCHEMA SETUP

CREATE TABLE users (
    user_id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    phone_number TEXT,
    mail_id TEXT,
    billing_address TEXT
);

CREATE TABLE bookings (
    booking_id TEXT PRIMARY KEY,
    booking_date DATETIME NOT NULL,
    room_no TEXT NOT NULL,
    user_id TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE items (
    item_id TEXT PRIMARY KEY,
    item_name TEXT NOT NULL,
    item_rate DECIMAL(10, 2) NOT NULL
);

CREATE TABLE booking_commercials (
    id TEXT PRIMARY KEY,
    booking_id TEXT NOT NULL,
    bill_id TEXT NOT NULL,
    bill_date DATETIME NOT NULL,
    item_id TEXT NOT NULL,
    item_quantity DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

-- SAMPLE DATA

INSERT INTO users VALUES
('21wrcxuy-67erfn', 'John Doe', '9712345678', 'john.doe@example.com', 'XX, Street Y, ABC City'),
('user-002', 'Jane Smith', '9787654321', 'jane.smith@example.com', 'YY, Street Z, XYZ City'),
('user-003', 'Bob Johnson', '9798765432', 'bob.johnson@example.com', 'ZZ, Street X, PQR City');

INSERT INTO bookings VALUES
('bk-09f3e-95hj', '2021-09-23 07:36:48', 'rm-bhf9-aerjn', '21wrcxuy-67erfn'),
('bk-q034-q4o', '2021-09-20 10:00:00', 'rm-bhf9-qwert', 'user-002'),
('bk-11111-aaaa', '2021-11-15 14:30:00', 'rm-xyz-12345', '21wrcxuy-67erfn'),
('bk-22222-bbbb', '2021-10-10 09:15:00', 'rm-abc-67890', 'user-003'),
('bk-33333-cccc', '2021-11-28 16:45:00', 'rm-def-11111', 'user-002');

INSERT INTO items VALUES
('itm-a9e8-q8fu', 'Tawa Paratha', 18.00),
('itm-a07vh-aer8', 'Mix Veg', 89.00),
('itm-w978-23u4', 'Paneer Tikka', 150.00),
('itm-beverage-01', 'Lassi', 45.00);

INSERT INTO booking_commercials VALUES
('q34r-3q4o8-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a9e8-q8fu', 3),
('q3o4-ahf32-o2u4', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a07vh-aer8', 1),
('134lr-oyfo8-3qk4', 'bk-q034-q4o', 'bl-34qhd-r7h8', '2021-09-23 12:05:37', 'itm-w978-23u4', 0.5),
('bc-11111-xxx', 'bk-11111-aaaa', 'bl-nov-001', '2021-11-15 15:00:00', 'itm-a9e8-q8fu', 2),
('bc-11111-yyy', 'bk-11111-aaaa', 'bl-nov-001', '2021-11-15 15:00:00', 'itm-a07vh-aer8', 1),
('bc-22222-xxx', 'bk-22222-bbbb', 'bl-oct-001', '2021-10-10 10:00:00', 'itm-w978-23u4', 8),
('bc-33333-xxx', 'bk-33333-cccc', 'bl-nov-002', '2021-11-28 17:00:00', 'itm-beverage-01', 10);

CREATE DATABASE platinumrxx;
USE platinumrxx;
CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(15),
    mail_id VARCHAR(100),
    billing_address TEXT
);

CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

-- USERS
INSERT INTO users VALUES
('u1', 'John Doe', '9876543210', 'john.doe@example.com', 'ABC City'),
('u2', 'Jane Smith', '9123456780', 'jane.smith@example.com', 'XYZ City');

-- BOOKINGS
INSERT INTO bookings VALUES
('b1', '2021-09-23 07:36:48', 'rm101', 'u1'),
('b2', '2021-10-15 10:20:00', 'rm102', 'u1'),
('b3', '2021-11-05 12:00:00', 'rm201', 'u2');

-- ITEMS
INSERT INTO items VALUES
('i1', 'Tawa Paratha', 18),
('i2', 'Mix Veg', 89),
('i3', 'Paneer Butter Masala', 150);

-- BOOKING COMMERCIALS
INSERT INTO booking_commercials VALUES
('c1', 'b1', 'bill1', '2021-09-23 12:03:22', 'i1', 3),
('c2', 'b1', 'bill1', '2021-09-23 12:03:22', 'i2', 1),
('c3', 'b2', 'bill2', '2021-10-15 14:00:00', 'i3', 5),
('c4', 'b3', 'bill3', '2021-11-05 15:00:00', 'i2', 10);
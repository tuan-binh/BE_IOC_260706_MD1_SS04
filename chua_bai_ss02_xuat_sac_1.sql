CREATE DATABASE HotelDB;

CREATE SCHEMA hotel;

CREATE TABLE RoomType
(
    room_type_id    SERIAL PRIMARY KEY,
    type_name       VARCHAR(50) NOT NULL UNIQUE,
    price_per_night NUMERIC(10, 2) CHECK ( price_per_night > 0 ),
    max_capacity    INT CHECK ( max_capacity > 0 )
);

CREATE TABLE Rooms
(
    room_id      SERIAL PRIMARY KEY,
    room_number  VARCHAR(10) NOT NULL UNIQUE,
    room_type_id INT,
    status       VARCHAR(20) CHECK ( status IN ('Available', 'Occupied', 'Maintenance') )
);

CREATE TABLE Customers
(
    customer_id SERIAL PRIMARY KEY,
    full_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    phone       VARCHAR(15)  NOT NULL
);

CREATE TABLE Bookings
(
    booking_id  SERIAL PRIMARY KEY,
    customer_id INT,
    room_id     INT,
    check_in    DATE NOT NULL,
    check_out   DATE NOT NULL,
    status      VARCHAR(20) CHECK ( status IN ('Pending', 'Confirmed', 'Cancelled') )
);

CREATE TABLE Payments
(
    payment_id   SERIAL PRIMARY KEY,
    booking_id   INT UNIQUE,
    amount       NUMERIC(10, 2) CHECK ( amount > 0 ),
    payment_date DATE NOT NULL,
    method       VARCHAR(20) CHECK ( method IN ('Credit Card', 'Cash', 'Bank transfer') )
);

ALTER TABLE Rooms
    ADD CONSTRAINT fk_foreignkey_room_type FOREIGN KEY (room_type_id) REFERENCES RoomType (room_type_id);

ALTER TABLE Bookings
    ADD CONSTRAINT fk_booking_room FOREIGN KEY (room_id) REFERENCES Rooms(room_id);

ALTER TABLE Bookings
    ADD CONSTRAINT fk_booking_customer FOREIGN KEY (customer_id) REFERENCES Customers(customer_id);

ALTER TABLE Payments
    ADD CONSTRAINT fk_payment_booking FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id);

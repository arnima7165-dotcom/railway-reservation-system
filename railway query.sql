CREATE DATABASE RailwayDB;

USE RailwayDB;

CREATE TABLE Trains (
    Train_ID INT PRIMARY KEY,
    Train_Name VARCHAR(100) NOT NULL,
    Source VARCHAR(50) NOT NULL,
    Destination VARCHAR(50) NOT NULL,
    Total_Seats INT NOT NULL,
    Available_Seats INT NOT NULL,
    Price_Per_Seat DECIMAL(10,2) NOT NULL,

    CONSTRAINT chk_available_seats
        CHECK (
            Available_Seats >= 0
            AND Available_Seats <= Total_Seats
        )
);

CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(15),
    Email VARCHAR(100)
);

CREATE TABLE Bookings (
    Booking_ID INT PRIMARY KEY,
    Customer_ID INT NOT NULL,
    Train_ID INT NOT NULL,
    Travel_Date DATE NOT NULL,
    Booking_Date DATE NOT NULL,
    Seats_Booked INT NOT NULL,

    Booking_Status ENUM('Confirmed', 'Cancelled')
        NOT NULL DEFAULT 'Confirmed',

    Total_Fare DECIMAL(10,2) NOT NULL DEFAULT 0.00,

    CONSTRAINT fk_booking_customer
        FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID),

    CONSTRAINT fk_booking_train
        FOREIGN KEY (Train_ID)
        REFERENCES Trains(Train_ID),

    CONSTRAINT chk_seats_booked
        CHECK (Seats_Booked > 0)
);

INSERT INTO Trains VALUES
(101, 'Rajdhani Express', 'Delhi', 'Mumbai', 500, 420, 1800.00),
(102, 'Shatabdi Express', 'Delhi', 'Jaipur', 300, 250, 800.00),
(103, 'Duronto Express', 'Mumbai', 'Kolkata', 400, 310, 1500.00),
(104, 'Vande Bharat Express', 'Jaipur', 'Delhi', 250, 180, 1200.00),
(105, 'Garib Rath Express', 'Bhopal', 'Delhi', 350, 270, 700.00),
(106, 'Intercity Express', 'Jaipur', 'Mumbai', 300, 220, 950.00);

INSERT INTO Customers VALUES
(1, 'Aarav Sharma', '9876543210', 'aarav@example.com'),
(2, 'Priya Verma', '9876543211', 'priya@example.com'),
(3, 'Rahul Mehta', '9876543212', 'rahul@example.com'),
(4, 'Ananya Singh', '9876543213', 'ananya@example.com'),
(5, 'Rohan Gupta', '9876543214', 'rohan@example.com'),
(6, 'Neha Patel', '9876543215', 'neha@example.com');


--  INSERT SAMPLE BOOKINGS
-- Total_Fare is calculated using seats booked * ticket price.

INSERT INTO Bookings
(Booking_ID, Customer_ID, Train_ID, Travel_Date,
 Booking_Date, Seats_Booked, Booking_Status, Total_Fare)
VALUES
(1001, 1, 101, '2026-10-20', '2026-10-01', 2, 'Confirmed', 3600.00),
(1002, 2, 102, '2026-10-22', '2026-10-02', 3, 'Confirmed', 2400.00),
(1003, 1, 103, '2026-10-25', '2026-10-03', 1, 'Confirmed', 1500.00),
(1004, 3, 101, '2026-10-28', '2026-10-04', 4, 'Confirmed', 7200.00),
(1005, 4, 104, '2026-10-30', '2026-10-05', 2, 'Confirmed', 2400.00),
(1006, 2, 105, '2026-11-02', '2026-10-06', 1, 'Confirmed', 700.00),
(1007, 1, 102, '2026-11-05', '2026-10-07', 2, 'Confirmed', 1600.00),
(1008, 5, 106, '2026-11-08', '2026-10-08', 3, 'Confirmed', 2850.00),
(1009, 3, 103, '2026-11-10', '2026-10-09', 2, 'Confirmed', 3000.00),
(1010, 6, 104, '2026-11-12', '2026-10-10', 1, 'Confirmed', 1200.00),
(1011, 1, 105, '2026-11-15', '2026-10-11', 1, 'Confirmed', 700.00),
(1012, 2, 106, '2026-11-18', '2026-10-12', 2, 'Confirmed', 1900.00),
(1013, 4, 101, '2026-11-20', '2026-10-13', 2, 'Confirmed', 3600.00);


--  QUERY 1: RETRIEVE ALL TRAIN DETAILS

SELECT
    Train_ID,
    Train_Name,
    Source,
    Destination,
    Available_Seats
FROM Trains;


-- QUERY 2: COUNT TRAINS BETWEEN EACH ROUTE

SELECT
    Source,
    Destination,
    COUNT(*) AS Total_Trains
FROM Trains
GROUP BY Source, Destination;


--  QUERY 3: DISPLAY BOOKINGS WITH CUSTOMER AND TRAIN

SELECT
    B.Booking_ID,
    C.Customer_Name,
    T.Train_Name,
    B.Travel_Date,
    B.Seats_Booked,
    B.Total_Fare,
    B.Booking_Status
FROM Bookings B
JOIN Customers C
    ON B.Customer_ID = C.Customer_ID
JOIN Trains T
    ON B.Train_ID = T.Train_ID;


--  QUERY 4: CUSTOMERS WHO BOOKED MORE THAN 3 DISTINCT
-- TRAINS DURING THE PREVIOUS 3 MONTHS

SELECT
    C.Customer_ID,
    C.Customer_Name,
    COUNT(DISTINCT B.Train_ID) AS Total_Trains_Booked
FROM Customers C
JOIN Bookings B
    ON C.Customer_ID = B.Customer_ID
WHERE B.Booking_Date >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH)
  AND B.Booking_Date < CURDATE()
  AND B.Booking_Status = 'Confirmed'
GROUP BY C.Customer_ID, C.Customer_Name
HAVING COUNT(DISTINCT B.Train_ID) > 3;


-- QUERY 5: TOP 3 TRAINS BY SEATS BOOKED IN OCTOBER 2026

SELECT
    T.Train_ID,
    T.Train_Name,
    CONCAT(T.Source, ' → ', T.Destination) AS Route,
    SUM(B.Seats_Booked) AS Total_Seats_Booked,
    SUM(B.Total_Fare) AS Total_Revenue
FROM Trains T
JOIN Bookings B
    ON T.Train_ID = B.Train_ID
WHERE B.Booking_Date >= '2026-10-01'
  AND B.Booking_Date < '2026-11-01'
  AND B.Booking_Status = 'Confirmed'
GROUP BY
    T.Train_ID,
    T.Train_Name,
    T.Source,
    T.Destination
ORDER BY Total_Seats_Booked DESC
LIMIT 3;



-- CREATE BOOKING_DETAILS VIEW


CREATE OR REPLACE VIEW Booking_Details AS
SELECT
    B.Booking_ID,
    C.Customer_ID,
    C.Customer_Name,
    C.Phone,
    T.Train_ID,
    T.Train_Name,
    T.Source,
    T.Destination,
    B.Travel_Date,
    B.Booking_Date,
    B.Seats_Booked,
    B.Total_Fare,
    B.Booking_Status
FROM Bookings B
JOIN Customers C
    ON B.Customer_ID = C.Customer_ID
JOIN Trains T
    ON B.Train_ID = T.Train_ID;



--  VERIFY DATABASE OBJECTS


SHOW FULL TABLES;

SELECT * FROM Trains;

SELECT * FROM Customers;

SELECT * FROM Bookings;

SELECT * FROM Booking_Details;


--  VERIFY RECORD COUNTS

SELECT COUNT(*) AS Total_Trains FROM Trains;

SELECT COUNT(*) AS Total_Customers FROM Customers;

SELECT COUNT(*) AS Total_Bookings FROM Bookings;



USE RailwayDB;

SELECT
    T.Train_ID,
    T.Train_Name,
    CONCAT(T.Source, ' → ', T.Destination) AS Route,
    SUM(B.Seats_Booked) AS Total_Seats_Booked,
    SUM(B.Total_Fare) AS Total_Revenue
FROM Trains T
JOIN Bookings B ON T.Train_ID = B.Train_ID
WHERE B.Booking_Date >= '2026-10-01'
  AND B.Booking_Date < '2026-11-01'
  AND B.Booking_Status = 'Confirmed'
GROUP BY T.Train_ID, T.Train_Name, T.Source, T.Destination
ORDER BY Total_Seats_Booked DESC
LIMIT 3;

USE RailwayDB;

SELECT
    Source,
    Destination,
    COUNT(*) AS Total_Trains
FROM Trains
GROUP BY Source, Destination
ORDER BY Source, Destination;

USE RailwayDB;

DESCRIBE Trains;
SELECT * FROM Trains;
USE RailwayDB;

select * from Customers;


CREATE DATABASE hotel_manager;
USE hotel_manager;

CREATE TABLE Rooms(
	id INT PRIMARY KEY AUTO_INCREMENT,
	hotel_id INT,
    room_name VARCHAR(100),
    price_per_night DECIMAL(15,2)
);

DROP TABLE Rooms;

INSERT INTO Rooms (hotel_id, room_name, price_per_night) VALUES
(1, 'Standard Room', 500000),
(2, 'Deluxe Room', 800000),
(1, 'Suite Room', 1200000),
(3, 'Standard Room', 400000),
(4, 'Deluxe Room', 700000),
(2, 'Suite Room', 1500000),
(6, 'Single Room', 300000),
(5, 'Double Room', 600000),
(4, 'VIP Room', 1000000),
(3, 'Economy Room', 250000),
(1, 'Standard Room', 450000),
(2, 'Luxury Room', 900000),
(7, 'Budget Room', 200000),
(6, 'Standard Room', 500000),
(7, 'Suite Room', 1100000);


SELECT hotel_id, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;
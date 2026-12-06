CREATE DATABASE  vehiclesys;

USE vehiclesys;


-- 1. Customers Table

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    phone VARCHAR(15),
    email VARCHAR(100),
    city VARCHAR(50)
);


-- 2. Vehicles Table

CREATE TABLE vehicles (
    vehicle_id INT PRIMARY KEY,
    customer_id INT,
    vehicle_number VARCHAR(20),
    brand VARCHAR(50),
    model VARCHAR(50),
    vehicle_type VARCHAR(30),
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);


-- 3. Mechanics Table

CREATE TABLE mechanics (
    mechanic_id INT PRIMARY KEY,
    mechanic_name VARCHAR(50),
    specialization VARCHAR(50),
    experience INT,
    phone VARCHAR(15)
);


-- 4. Service Records Table

CREATE TABLE service_records (
    service_id INT PRIMARY KEY,
    vehicle_id INT,
    mechanic_id INT,
    service_date DATE,
    service_type VARCHAR(50),
    problem_description VARCHAR(100),
    service_cost DECIMAL(10,2),
    status VARCHAR(30),

    FOREIGN KEY (vehicle_id)
    REFERENCES vehicles(vehicle_id),

    FOREIGN KEY (mechanic_id)
    REFERENCES mechanics(mechanic_id)
);

-- Customers

INSERT INTO customers VALUES
(1, 'sumi', '9176620829', 'sumi@gmail.com', 'Chennai'),
(2, 'Priya', '9841065383', 'priya@gmail.com', 'Madurai'),
(3, 'sugan', '6380107693', 'sugan@gmail.com', 'Trichy'),
(4, 'thangaraj', '9827658213', 'thangam@gmail.com', 'Chennai'),
(5, 'selvi', '9876543208', 'selvi@gmail.com', 'tirunelveli'),
(6, 'gowri', '8939151902', 'gowri@gmail.com', 'tirunelveli');



-- Vehicles

INSERT INTO vehicles VALUES
(101, 1, 'TN01AB1234', 'Hyundai', 'i20', 'Car'),
(102, 1, 'TN02CD5678', 'Honda', 'Activa', 'Bike'),
(103, 2, 'TN03EF9012', 'Maruti', 'Swift', 'Car'),
(104, 3, 'TN04GH3456', 'TVS', 'Jupiter', 'Scooter'),
(105, 5, 'TN05IJ7890', 'Tata', 'Nexon', 'Car'),
(106, 6, 'TN51IJ7890', 'Kia', 'Seltos', 'SUV'),
(107, 2, 'TN49KL2345', 'Toyota', 'Innova', 'MUV'),
(108, 3, 'TN45MN6789', 'Yamaha', 'R15', 'Bike');

-- Mechanics

INSERT INTO mechanics VALUES
(1, 'Rohi', 'Engine Specialist', 8, '9000000001'),
(2, 'ajith', 'General Service', 5, '9000000002'),
(3, 'kishore', 'Electrical Specialist', 6, '9000000003'),
(4, 'karthi', 'Wheel Alignment', 2, 9876543216),
(5, 'pargavi', 'Electrical Repair', 5, 9876543217),
(6, 'Surya', 'Brake Repair', 9, 9876543218),
(7, 'Bala', 'AC Repair', 3, 9876543219);

-- Service Records

INSERT INTO service_records VALUES
(1, 101, 1, '2026-11-01', 'Engine Repair', 'Engine Problem', 6000, 'Completed'),
(2, 102, 2, '2026-11-02', 'Oil Change', 'Oil Replacement', 1500, 'Completed'),
(3, 101, 1, '2026-11-05', 'General Service', 'Regular Maintenance', 2500, 'Completed'),
(4, 103, 2, '2026-11-07', 'Engine Repair', 'Engine Noise', 4000, 'Completed'),
(5, 105, 1, '2026-11-10', 'Engine Repair', 'Engine Check', 2000, 'Completed'),
(6, 102, 1, '2026-11-12', 'Oil Change', 'Oil Replacement', 1000, 'Completed');

SELECT c.customer_name, v.vehicle_number FROM customers c
JOIN vehicles v ON c.customer_id = v.customer_id;

SELECT v.vehicle_number, v.brand, v.model, c.customer_name FROM vehicles v
JOIN customers c ON v.customer_id = c.customer_id;

SELECT s.*, v.vehicle_number FROM service_records s
JOIN vehicles v ON s.vehicle_id = v.vehicle_id;

SELECT m.mechanic_name, s.service_id, s.service_date, s.service_type, s.service_cost, s.status FROM mechanics m
JOIN service_records s ON m.mechanic_id = s.mechanic_id;

SELECT c.customer_name, v.vehicle_number, s.service_cost FROM customers c
JOIN vehicles v ON c.customer_id = v.customer_id
JOIN service_records s ON v.vehicle_id = s.vehicle_id;

SELECT c.customer_name, v.vehicle_number, m.mechanic_name, s.service_type FROM customers c
JOIN vehicles v ON c.customer_id = v.customer_id
JOIN service_records s ON v.vehicle_id = s.vehicle_id
JOIN mechanics m ON s.mechanic_id = m.mechanic_id;

SELECT c.customer_name, v.brand, s.service_date, s.service_cost FROM customers c
JOIN vehicles v ON c.customer_id = v.customer_id
JOIN service_records s ON v.vehicle_id = s.vehicle_id;

SELECT m.mechanic_name, c.customer_name, v.vehicle_number FROM mechanics m
JOIN service_records s ON m.mechanic_id = s.mechanic_id
JOIN vehicles v ON s.vehicle_id = v.vehicle_id
JOIN customers c ON v.customer_id = c.customer_id;

SELECT s.service_id, c.customer_name, v.vehicle_number, v.brand, v.model, m.mechanic_name, s.service_date,
s.service_type, s.problem_description, s.service_cost, s.status FROM service_records s
JOIN vehicles v ON s.vehicle_id = v.vehicle_id
JOIN customers c ON v.customer_id = c.customer_id
JOIN mechanics m ON s.mechanic_id = m.mechanic_id;

SELECT DISTINCT c.customer_name FROM customers c
JOIN vehicles v ON c.customer_id = v.customer_id
JOIN service_records s ON v.vehicle_id = s.vehicle_id
WHERE s.service_type = 'Engine Repair';

SELECT c.customer_name, v.vehicle_number FROM customers c
LEFT JOIN vehicles v ON c.customer_id = v.customer_id;

SELECT v.vehicle_number, v.brand, v.model, s.service_id, s.service_type FROM vehicles v
LEFT JOIN service_records s ON v.vehicle_id = s.vehicle_id;

SELECT m.mechanic_id, m.mechanic_name FROM mechanics m
LEFT JOIN service_records s ON m.mechanic_id = s.mechanic_id
WHERE s.service_id IS NULL;

SELECT c.customer_name, v.vehicle_number FROM customers c
JOIN vehicles v ON c.customer_id = v.customer_id
LEFT JOIN service_records s ON v.vehicle_id = s.vehicle_id
WHERE s.service_id IS NULL;


SELECT c.customer_name, COUNT(v.vehicle_id) AS total_vehicles FROM customers c
LEFT JOIN vehicles v ON c.customer_id = v.customer_id
GROUP BY c.customer_id, c.customer_name;

SELECT m.mechanic_name, COUNT(s.service_id) AS total_services FROM mechanics m
LEFT JOIN service_records s ON m.mechanic_id = s.mechanic_id
GROUP BY m.mechanic_id, m.mechanic_name;

SELECT c.customer_name, COALESCE(SUM(s.service_cost), 0) AS total_service_cost FROM customers c
LEFT JOIN vehicles v ON c.customer_id = v.customer_id
LEFT JOIN service_records s ON v.vehicle_id = s.vehicle_id
GROUP BY c.customer_id, c.customer_name;

SELECT m.mechanic_name, COUNT(s.service_id) AS total_services FROM mechanics m
JOIN service_records s ON m.mechanic_id = s.mechanic_id
GROUP BY m.mechanic_id, m.mechanic_name
ORDER BY total_services DESC
LIMIT 1;

SELECT c.customer_name, SUM(s.service_cost) AS total_service_cost FROM customers c
JOIN vehicles v ON c.customer_id = v.customer_id
JOIN service_records s ON v.vehicle_id = s.vehicle_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(s.service_cost) > 5000;

SELECT service_type, COUNT(*) AS total_count FROM service_records
GROUP BY service_type
ORDER BY total_count DESC
LIMIT 1;
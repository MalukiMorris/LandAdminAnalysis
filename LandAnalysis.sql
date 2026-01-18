CREATE DATABASE land_administration_db;

CREATE TABLE owners (
    owner_id INT PRIMARY KEY,
    owner_name VARCHAR(100) NOT NULL,
    national_id VARCHAR(20) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE land_parcels (
    parcel_id INT PRIMARY KEY,
    parcel_number VARCHAR(50) UNIQUE NOT NULL,
    area_hectares DECIMAL(10,2) NOT NULL,
    land_use_type VARCHAR(50),
    location VARCHAR(100)
);

CREATE TABLE ownership (
    ownership_id INT PRIMARY KEY ,
    owner_id INT NOT NULL,
    parcel_id INT NOT NULL,
    ownership_type VARCHAR(50), -- freehold, leasehold, joint
    registration_date DATE,
    FOREIGN KEY (owner_id) REFERENCES owners(owner_id),
    FOREIGN KEY (parcel_id) REFERENCES land_parcels(parcel_id)
);


CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY ,
    parcel_id INT NOT NULL,
    transaction_type VARCHAR(50), -- sale, transfer, lease
    transaction_date DATE NOT NULL,
    amount DECIMAL(12,2),
    status VARCHAR(30),
    FOREIGN KEY (parcel_id) REFERENCES land_parcels(parcel_id)
);

CREATE TABLE land_use_zones (
    zone_id INT PRIMARY KEY ,
    zone_name VARCHAR(50) NOT NULL,
    permitted_use VARCHAR(100),
    max_density INT
);

CREATE TABLE parcel_zoning (
    parcel_id INT NOT NULL,
    zone_id INT NOT NULL,
    PRIMARY KEY (parcel_id, zone_id),
    FOREIGN KEY (parcel_id) REFERENCES land_parcels(parcel_id),
    FOREIGN KEY (zone_id) REFERENCES land_use_zones(zone_id)
);

INSERT INTO owners (owner_name, national_id, phone_number, email)
VALUES
('John Mwangi', '12345678', '0712345678', 'john.mwangi@gmail.com'),
('Mary Wanjiku', '23456789', '0723456789', 'mary.wanjiku@gmail.com'),
('Peter Otieno', '34567890', '0734567890', 'peter.otieno@gmail.com'),
('Amina Hassan', '45678901', '0745678901', 'amina.hassan@gmail.com'),
('David Kamau', '56789012', '0756789012', 'david.kamau@gmail.com');


SELECT version();

DROP TABLE IF EXISTS owners CASCADE;

CREATE TABLE owners (
    owner_id SERIAL PRIMARY KEY,
    owner_name VARCHAR(100) NOT NULL,
    national_id VARCHAR(20) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    email VARCHAR(100)
);


INSERT INTO owners (owner_name, national_id, phone_number, email)
VALUES
('John Mwangi', '12345678', '0712345678', 'john.mwangi@gmail.com'),
('Mary Wanjiku', '23456789', '0723456789', 'mary.wanjiku@gmail.com'),
('Peter Otieno', '34567890', '0734567890', 'peter.otieno@gmail.com'),
('Amina Hassan', '45678901', '0745678901', 'amina.hassan@gmail.com'),
('David Kamau', '56789012', '0756789012', 'david.kamau@gmail.com');

SELECT *
FROM owners;

DROP TABLE IF EXISTS land_parcels CASCADE;

CREATE TABLE land_parcels (
    parcel_id SERIAL PRIMARY KEY,
    parcel_number VARCHAR(50) UNIQUE NOT NULL,
    area_hectares NUMERIC(10,2) NOT NULL,
    land_use_type VARCHAR(50),
    location VARCHAR(100)
);

DROP TABLE IF EXISTS ownership CASCADE;

CREATE TABLE ownership (
    ownership_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL,
    parcel_id INT NOT NULL,
    ownership_type VARCHAR(50),
    registration_date DATE,
    CONSTRAINT fk_owner
        FOREIGN KEY (owner_id)
        REFERENCES owners(owner_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_parcel
        FOREIGN KEY (parcel_id)
        REFERENCES land_parcels(parcel_id)
        ON DELETE CASCADE
);

DROP TABLE IF EXISTS transactions CASCADE;

CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,
    parcel_id INT NOT NULL,
    transaction_type VARCHAR(50),
    transaction_date DATE NOT NULL,
    amount NUMERIC(12,2),
    status VARCHAR(30),
    CONSTRAINT fk_transaction_parcel
        FOREIGN KEY (parcel_id)
        REFERENCES land_parcels(parcel_id)
        ON DELETE CASCADE
);


DROP TABLE IF EXISTS land_use_zones CASCADE;

CREATE TABLE land_use_zones (
    zone_id SERIAL PRIMARY KEY,
    zone_name VARCHAR(50) NOT NULL,
    permitted_use VARCHAR(100),
    max_density INT
);

DROP TABLE IF EXISTS parcel_zoning CASCADE;

CREATE TABLE parcel_zoning (
    parcel_id INT NOT NULL,
    zone_id INT NOT NULL,
    PRIMARY KEY (parcel_id, zone_id),
    CONSTRAINT fk_pz_parcel
        FOREIGN KEY (parcel_id)
        REFERENCES land_parcels(parcel_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_pz_zone
        FOREIGN KEY (zone_id)
        REFERENCES land_use_zones(zone_id)
        ON DELETE CASCADE
);


INSERT INTO land_parcels (parcel_number, area_hectares, land_use_type, location)
VALUES
('NAI/BLK/101', 0.50, 'Residential', 'Nairobi'),
('KSM/BLK/202', 1.20, 'Commercial', 'Kisumu'),
('MSA/BLK/303', 2.75, 'Industrial', 'Mombasa'),
('ELD/BLK/404', 5.00, 'Agricultural', 'Eldoret'),
('NAK/BLK/505', 0.80, 'Residential', 'Nakuru');



INSERT INTO ownership (owner_id, parcel_id, ownership_type, registration_date)
VALUES
(1, 1, 'Freehold', '2018-06-15'),
(2, 2, 'Leasehold', '2020-03-20'),
(3, 3, 'Freehold', '2017-11-10'),
(4, 4, 'Freehold', '2015-09-05'),
(5, 5, 'Joint', '2021-01-25');

INSERT INTO transactions (parcel_id, transaction_type, transaction_date, amount, status)
VALUES
(1, 'Sale', '2022-02-15', 4500000.00, 'Completed'),
(2, 'Lease', '2023-07-01', 1200000.00, 'Completed'),
(3, 'Transfer', '2021-10-18', 3000000.00, 'Completed'),
(4, 'Sale', '2024-05-12', 8000000.00, 'Pending'),
(5, 'Sale', '2023-11-30', 5000000.00, 'Completed');

INSERT INTO land_use_zones (zone_name, permitted_use, max_density)
VALUES
('Residential Zone', 'Residential Housing', 120),
('Commercial Zone', 'Shops and Offices', 200),
('Industrial Zone', 'Factories and Warehouses', 80),
('Agricultural Zone', 'Farming Activities', 20);

INSERT INTO parcel_zoning (parcel_id, zone_id)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 1);

-- Count total number of land parcels
SELECT COUNT(*) AS total_parcels
FROM land_parcels;

--Sort parcels by land size (largest to smallest)
SELECT parcel_number, area_hectares, land_use_type
FROM land_parcels
ORDER BY area_hectares DESC;

--Sort owners alphabetically
SELECT owner_name, national_id
FROM owners
ORDER BY owner_name ASC;

--Number of parcels per land use type
SELECT land_use_type, COUNT(*) AS total_parcels
FROM land_parcels
GROUP BY land_use_type;

--Total land area per land use type
SELECT land_use_type, SUM(area_hectares) AS total_area
FROM land_parcels
GROUP BY land_use_type
ORDER BY total_area DESC;

--Parcels owned by each owner
SELECT o.owner_name, COUNT(os.parcel_id) AS parcels_owned
FROM owners o
JOIN ownership os ON o.owner_id = os.owner_id
GROUP BY o.owner_name
ORDER BY parcels_owned DESC;

--Ownership type distribution
SELECT ownership_type, COUNT(*) AS total
FROM ownership
GROUP BY ownership_type;

--Total transaction value
SELECT SUM(amount) AS total_transaction_value
FROM transactions
WHERE status = 'Completed';

--Transactions sorted by date
SELECT transaction_type, transaction_date, amount
FROM transactions
ORDER BY transaction_date DESC;

--Transactions per year
SELECT 
    EXTRACT(YEAR FROM transaction_date) AS year,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_value
FROM transactions
GROUP BY year
ORDER BY year;

--Parcels by zoning category
SELECT z.zone_name, COUNT(pz.parcel_id) AS total_parcels
FROM land_use_zones z
JOIN parcel_zoning pz ON z.zone_id = pz.zone_id
GROUP BY z.zone_name;

--Categorize parcels by size
SELECT parcel_number, area_hectares,
CASE
    WHEN area_hectares < 1 THEN 'Small'
    WHEN area_hectares BETWEEN 1 AND 3 THEN 'Medium'
    ELSE 'Large'
END AS parcel_size_category
FROM land_parcels
ORDER BY area_hectares;

--Reporting Views (Reusable Analysis)
CREATE VIEW land_use_summary AS
SELECT land_use_type,
       COUNT(*) AS total_parcels,
       SUM(area_hectares) AS total_area
FROM land_parcels
GROUP BY land_use_type;  










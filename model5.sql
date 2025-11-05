-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS products_db;
USE products_db;

-- Drop existing tables (in correct order due to foreign keys)
DROP TABLE IF EXISTS purchases;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS suppliers;

-- Create SUPPLIERS table
CREATE TABLE suppliers (
  supplierID INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(30) NOT NULL DEFAULT '',
  phone CHAR(8) NOT NULL DEFAULT '',
  PRIMARY KEY (supplierID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Create CLIENTS table
CREATE TABLE clients (
  clientID INT NOT NULL,
  name VARCHAR(45) NOT NULL,
  surname VARCHAR(45) NOT NULL,
  profession VARCHAR(45) DEFAULT NULL,
  birthDate DATE DEFAULT NULL,
  gender ENUM('male','female') NOT NULL,
  PRIMARY KEY (clientID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Create PRODUCTS table
CREATE TABLE products (
  productID INT UNSIGNED NOT NULL AUTO_INCREMENT,
  productCode CHAR(3) NOT NULL DEFAULT '',
  name VARCHAR(30) NOT NULL DEFAULT '',
  supplierID INT UNSIGNED NOT NULL,
  quantity INT UNSIGNED NOT NULL DEFAULT '0',
  price DECIMAL(7,2) NOT NULL DEFAULT '99999.99',
  PRIMARY KEY (productID),
  KEY supplierID (supplierID),
  CONSTRAINT products_ibfk_1 FOREIGN KEY (supplierID) REFERENCES suppliers (supplierID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Create PURCHASES table
CREATE TABLE purchases (
  purchaseID INT NOT NULL AUTO_INCREMENT,
  date DATE NOT NULL,
  clientID INT DEFAULT NULL,
  productID INT NOT NULL,
  count INT DEFAULT NULL,
  salePercent DOUBLE DEFAULT NULL,
  PRIMARY KEY (purchaseID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Insert SUPPLIERS data
INSERT INTO suppliers VALUES 
(1,'ABC Traders','88881111'),
(2,'OYAL','99442222'),
(3,'MR Fix','90055333'),
(4,'Coloritm','99455333');

-- Insert CLIENTS data
INSERT INTO clients VALUES 
(1,'Adam','Smith','designer','2010-06-13','male'),
(2,'Nargis','Johnson','tutor','2014-05-19','female'),
(3,'Yolanda','Peter','teacher','2005-10-30','female'),
(4,'Melissa','Vargas','tutor','2000-07-07','female'),
(5,'John','Johnsson','designer','2004-01-15','male'),
(6,'Jasmin','Emmanuelsson','coach','2000-02-22','female');

-- Insert PRODUCTS data
INSERT INTO products VALUES 
(1,'BLK','Blackboard 1 x 0.5',3,200,12.00),
(2,'PEC','Pencil 2B',1,10000,0.48),
(3,'PEC','Pencil 2H',1,8000,0.49),
(4,'PEN','Pen Red',1,12000,1.20),
(5,'PEN','Pen Blue',2,12500,1.15),
(6,'PEN','Pen Black',2,13000,1.00),
(7,'PPR','A4',4,500,4.50),
(8,'PPR','A5',4,800,5.50),
(9,'PPR','A3',2,740,8.00),
(10,'PPR','A2',2,250,10.00),
(11,'PEC','Pencil Color Set N50',3,1000,25.50),
(12,'PEC','Pencil Color Set N25',1,1100,20.50),
(13,'PEC','Pencil Color Set N10',1,700,10.00),
(14,'BLK','Blackboard 2 x 1.5',2,210,20.00),
(15,'BLK','Blackboard 1 x 0.5',3,200,12.00),
(16,'BLK','Blackboard 0.5 x 0.2',2,400,6.00);

-- Insert PURCHASES data
INSERT INTO purchases VALUES 
(1,'2010-03-02',1,1,3,10),
(2,'2010-03-03',1,2,20,15),
(3,'2010-03-03',1,3,1,5),
(4,'2010-03-05',2,1,5,15),
(5,'2010-04-04',2,4,20,5),
(6,'2010-04-05',2,2,2,5),
(7,'2010-04-04',3,4,15,25),
(8,'2010-04-05',4,2,3,12),
(9,'2010-04-05',5,7,2,10),
(10,'2010-04-05',3,8,10,20),
(11,'2010-03-05',5,8,40,15),
(12,'2010-05-04',1,2,25,20),
(13,'2010-05-05',2,3,10,15),
(14,'2010-05-05',2,1,15,22),
(15,'2010-06-08',3,10,50,2),
(16,'2010-07-07',2,5,5,8),
(17,'2010-07-05',3,3,2,10),
(18,'2011-01-05',6,11,10,30),
(19,'2011-01-05',5,12,5,30),
(20,'2011-01-05',6,15,22,30),
(21,'2011-01-06',4,13,35,25),
(22,'2011-01-06',4,10,15,20),
(23,'2011-01-06',1,14,100,22),
(24,'2011-02-02',3,10,10,10),
(25,'2011-02-02',5,12,80,20),
(26,'2012-01-05',2,2,200,15),
(27,'2012-01-05',2,12,500,15),
(28,'2012-05-05',1,1,15,50),
(29,'2012-05-05',2,2,100,50),
(30,'2012-05-05',4,12,10,50),
(31,'2012-05-05',3,10,18,50),
(32,'2012-05-05',3,8,5,50),
(33,'2012-05-05',2,12,10,50),
(34,'2012-05-05',5,13,5,50),
(35,'2012-05-08',4,5,12,50),
(36,'2012-05-08',6,10,5,75),
(37,'2012-05-08',6,11,15,75),
(38,'2012-05-08',6,12,30,75),
(39,'2012-05-08',5,13,5,75),
(40,'2012-05-08',3,10,10,75),
(41,'2012-05-09',7,13,5,25),
(42,'2012-05-09',2,13,10,25),
(43,'2012-05-09',3,10,5,25),
(44,'2012-05-09',6,3,5,25),
(45,'2012-05-09',6,11,5,25),
(46,'2012-05-09',6,15,8,20),
(47,'2012-05-09',5,3,10,20),
(48,'2012-05-09',5,5,5,20),
(49,'2012-05-10',5,5,10,22),
(50,'2012-05-10',6,12,5,22);

-- Verify data was inserted
SELECT 'Database setup complete!' AS status;
SELECT COUNT(*) AS supplier_count FROM suppliers;
SELECT COUNT(*) AS client_count FROM clients;
SELECT COUNT(*) AS product_count FROM products;
SELECT COUNT(*) AS purchase_count FROM purchases;



DELIMITER $$

-- TASK 1: Get all product names by supplier name
DROP PROCEDURE IF EXISTS GetProductsBySupplier$$
CREATE PROCEDURE GetProductsBySupplier(IN supplier_name VARCHAR(100))
BEGIN
    SELECT GROUP_CONCAT(p.name SEPARATOR ', ') AS product_names
    FROM products p
    INNER JOIN suppliers s ON p.supplierID = s.supplierID
    WHERE s.name = supplier_name;
END$$

-- TASK 2.1: Get total quantity by code (WITH OUT parameter)
DROP PROCEDURE IF EXISTS GetTotalQuantityByCodeOUT$$
CREATE PROCEDURE GetTotalQuantityByCodeOUT(
    IN prod_code VARCHAR(50),
    OUT total_quantity INT
)
BEGIN
    SELECT SUM(quantity) INTO total_quantity
    FROM products
    WHERE productCode = prod_code;
END$$

-- TASK 2.2: Get total quantity by code (WITHOUT OUT parameter)
DROP PROCEDURE IF EXISTS GetTotalQuantityByCode$$
CREATE PROCEDURE GetTotalQuantityByCode(IN prod_code VARCHAR(50))
BEGIN
    SELECT SUM(quantity) AS total_quantity
    FROM products
    WHERE productCode = prod_code;
END$$

-- TASK 3: Get product stats by supplier
DROP PROCEDURE IF EXISTS GetProductStatsBySupplier$$
CREATE PROCEDURE GetProductStatsBySupplier(IN supplier_name VARCHAR(100))
BEGIN
    SELECT 
        COUNT(p.productID) AS product_count,
        SUM(p.quantity) AS total_quantity,
        GROUP_CONCAT(p.name SEPARATOR ', ') AS product_names
    FROM products p
    INNER JOIN suppliers s ON p.supplierID = s.supplierID
    WHERE s.name = supplier_name;
END$$

-- TASK 4: Get remaining products by name
DROP PROCEDURE IF EXISTS GetRemainingProductsByName$$
CREATE PROCEDURE GetRemainingProductsByName(IN product_name VARCHAR(100))
BEGIN
    SELECT 
        p.name,
        p.quantity AS total_quantity,
        COALESCE(SUM(pur.count), 0) AS purchased_quantity,
        (p.quantity - COALESCE(SUM(pur.count), 0)) AS remaining_quantity
    FROM products p
    LEFT JOIN purchases pur ON p.productID = pur.productID
    WHERE p.name = product_name
    GROUP BY p.productID, p.name, p.quantity;
END$$

-- TASK 5: Get total money saved by client
DROP PROCEDURE IF EXISTS GetTotalMoneySavedByClient$$
CREATE PROCEDURE GetTotalMoneySavedByClient(
    IN client_name VARCHAR(50),
    OUT total_saved DECIMAL(10, 2)
)
BEGIN
    SELECT 
        SUM((p.price * pur.count * pur.salePercent) / 100) INTO total_saved
    FROM purchases pur
    INNER JOIN clients c ON pur.clientID = c.clientID
    INNER JOIN products p ON pur.productID = p.productID
    WHERE c.name = client_name;
    
    IF total_saved IS NULL THEN
        SET total_saved = 0;
    END IF;
END$$

-- TASK 6.1: Get spending percentage by all suppliers
DROP PROCEDURE IF EXISTS GetSpentPercentageByAllSuppliers$$
CREATE PROCEDURE GetSpentPercentageByAllSuppliers()
BEGIN
    SELECT 
        s.name AS supplier_name,
        SUM(p.price * pur.count) AS total_spent,
        ROUND(
            (SUM(p.price * pur.count) / 
            (SELECT SUM(pr.price * purch.count) 
             FROM purchases purch 
             INNER JOIN products pr ON purch.productID = pr.productID) * 100), 
            2
        ) AS spent_percentage
    FROM suppliers s
    INNER JOIN products p ON s.supplierID = p.supplierID
    INNER JOIN purchases pur ON p.productID = pur.productID
    GROUP BY s.supplierID, s.name
    ORDER BY spent_percentage DESC;
END$$

-- TASK 6.2: Get spending percentage by specific supplier
DROP PROCEDURE IF EXISTS GetSpentPercentageBySupplier$$
CREATE PROCEDURE GetSpentPercentageBySupplier(IN supplier_name VARCHAR(100))
BEGIN
    SELECT 
        s.name AS supplier_name,
        SUM(p.price * pur.count) AS total_spent,
        ROUND(
            (SUM(p.price * pur.count) / 
            (SELECT SUM(pr.price * purch.count) 
             FROM purchases purch 
             INNER JOIN products pr ON purch.productID = pr.productID) * 100), 
            2
        ) AS spent_percentage
    FROM suppliers s
    INNER JOIN products p ON s.supplierID = p.supplierID
    INNER JOIN purchases pur ON p.productID = pur.productID
    WHERE s.name = supplier_name
    GROUP BY s.supplierID, s.name;
END$$

DELIMITER ;

SELECT 'All stored procedures created successfully!' AS status;

-- ========================================
-- TEST ALL PROCEDURES
-- ========================================

SELECT '=== TESTING TASK 1 ===' AS test;
CALL GetProductsBySupplier('ABC Traders');

SELECT '=== TESTING TASK 2.1 ===' AS test;
CALL GetTotalQuantityByCodeOUT('PEC', @total);
SELECT @total AS total_quantity;

SELECT '=== TESTING TASK 2.2 ===' AS test;
CALL GetTotalQuantityByCode('PEN');

SELECT '=== TESTING TASK 3 ===' AS test;
CALL GetProductStatsBySupplier('ABC Traders');

SELECT '=== TESTING TASK 4 ===' AS test;
CALL GetRemainingProductsByName('Pencil 2B');

SELECT '=== TESTING TASK 5 ===' AS test;
CALL GetTotalMoneySavedByClient('Adam', @saved);
SELECT @saved AS total_money_saved;

SELECT '=== TESTING TASK 6.1 ===' AS test;
CALL GetSpentPercentageByAllSuppliers();

SELECT '=== TESTING TASK 6.2 ===' AS test;
CALL GetSpentPercentageBySupplier('ABC Traders');

SELECT '=== ALL TESTS COMPLETE ===' AS status;
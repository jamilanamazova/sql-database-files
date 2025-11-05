create database newStore;
use newStore;

-- TRIGGER TASKS ----------------------------------------------------------------------------
-- STORES TABLE
CREATE TABLE stores(
store_id BIGINT PRIMARY KEY AUTO_INCREMENT,
store_name VARCHAR(50)
);
INSERT INTO stores (store_name) 
VALUES
('Philadelphia'),
('Galloway');

-- PRODUCTS TABLE
CREATE TABLE products(
product_id BIGINT PRIMARY KEY AUTO_INCREMENT,
product_name VARCHAR(40),
cost_price DOUBLE,
retail_price DOUBLE,
availability VARCHAR(5)
);
INSERT INTO products (product_name, cost_price, retail_price, availability) 
VALUES 
('WIRELESS MOUSE', '18.23', '30.25','ALL'),
('8 MP CAMERA', '60.40', '85.40','ALL'),
('SMART WATCH', '189.60', '225.30','LOCAL');


-- CREATING TABLES FOR TRIGGERS ------------------------------------------------------------

 CREATE TABLE products_to_stores(
ref_id BIGINT PRIMARY KEY AUTO_INCREMENT,
product_id BIGINT,
store_id BIGINT
); 

 CREATE TABLE archived_products(
product_id BIGINT PRIMARY KEY ,
product_name VARCHAR(40),
cost_price DOUBLE,
retail_price DOUBLE,
availability VARCHAR(5)
); 

CREATE TABLE products_price_history(
product_id BIGINT PRIMARY KEY AUTO_INCREMENT,
price_date DATETIME,
retail_price DOUBLE
); 


-- TAKS 1 ----------------------------------------------------------------------------------
/* BEFORE INSERT trigger: The trigger will make sure that the retail price of a product is 
greater than the cost price whenever items are inserted into the products table. Otherwise, 
the database user will get an error. */

DELIMITER $$

CREATE TRIGGER trg_before_insert_products
BEFORE INSERT ON products
FOR EACH ROW
BEGIN
    IF NEW.retail_price <= NEW.cost_price THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Retail price must be greater than cost price.';
    END IF;
END$$

DELIMITER ;

-- TAKS 2 ----------------------------------------------------------------------------------
/* BEFORE UPDATE trigger: This trigger will prevent database users from editing a product 
name once a product has been inserted into the database. */

DELIMITER $$

CREATE TRIGGER trg_before_update_products
BEFORE UPDATE ON products
FOR EACH ROW
BEGIN
    IF NEW.product_name <> OLD.product_name THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Product name cannot be changed.';
    END IF;
END$$

DELIMITER ;

-- TAKS 3 ----------------------------------------------------------------------------------
/* BEFORE DELETE trigger: Prevent users from deleting specific records from a table where 
availability = 'ALL' */

DELIMITER $$

CREATE TRIGGER trg_before_delete_products
BEFORE DELETE ON products
FOR EACH ROW
BEGIN
    IF OLD.availability = 'ALL' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Cannot delete products with availability = ALL.';
    END IF;
END$$

DELIMITER ;


-- TAKS 4 ----------------------------------------------------------------------------------
/* AFTER UPDATE trigger: To keep track of price changes in our store over time. */

DELIMITER $$

CREATE TRIGGER trg_after_update_price_history
AFTER UPDATE ON products
FOR EACH ROW
BEGIN
    IF NEW.retail_price <> OLD.retail_price THEN
        INSERT INTO products_price_history (product_id, price_date, retail_price)
        VALUES (OLD.product_id, NOW(), NEW.retail_price);
    END IF;
END$$

DELIMITER ;

--To check triggers
-- ========================================
-- 1 BEFORE INSERT Trigger Test
-- Retail price must be greater than cost price
-- ========================================

INSERT INTO products (product_name, cost_price, retail_price, availability)
VALUES ('TEST INSERT FAIL', 50, 40, 'LOCAL');
ERROR 1644 (45000): Error: Retail price must be greater than cost price.
 


INSERT INTO products (product_name, cost_price, retail_price, availability)
VALUES ('TEST INSERT PASS', 50, 60, 'LOCAL');
Query OK, 1 row affected (0.01 sec) 

-- ========================================
-- 2️ BEFORE UPDATE Trigger Test
-- Prevent changing product_name
-- ========================================

UPDATE products 
SET product_name = 'NEW NAME FAIL' 
WHERE product_id = 1;
ERROR 1644 (45000): Error: Retail price must be greater than cost price.


UPDATE products 
SET retail_price = 100 
WHERE product_id = 1;
Query OK, 1 row affected (0.01 sec)


-- ========================================
-- 3️ BEFORE DELETE Trigger Test
-- Prevent deleting products with availability = 'ALL'
-- ========================================

DELETE FROM products 
WHERE availability = 'ALL';
ERROR 1644 (45000): Error: Retail price must be greater than cost price.


DELETE FROM products 
WHERE availability = 'LOCAL';
Query OK, 1 row affected (0.01 sec)


-- ========================================
-- 4 AFTER UPDATE Trigger Test
-- Log price changes to products_price_history
-- ========================================

UPDATE products 
SET retail_price = 200 
WHERE product_id = 2;

SELECT * FROM products_price_history;

+------------+---------------------+--------------+
| product_id | price_date          | retail_price |
+------------+---------------------+--------------+
|          1 | 2025-11-04 11:28:18 |          100 |
|          2 | 2025-11-04 11:34:47 |          200 |
+------------+---------------------+--------------+
2 rows in set (0.00 sec)

 

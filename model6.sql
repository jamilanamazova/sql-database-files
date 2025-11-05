-- ========================================
-- CLASS ASSIGNMENT 8.2 - STORED FUNCTIONS
-- DBMS, © Assoc. Prof. Mahammad Sharifov, 2024
-- ========================================

USE products_db;

DELIMITER $$

-- ========================================
-- TASK 1: Calculate client's level (PREMIUM or GENERAL)
-- Based on whether their average purchases are greater than overall average
-- ========================================

DROP FUNCTION IF EXISTS GetClientLevel$$
CREATE FUNCTION GetClientLevel(client_id INT) 
RETURNS VARCHAR(20)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE client_avg DECIMAL(10,2);
    DECLARE overall_avg DECIMAL(10,2);
    DECLARE client_level VARCHAR(20);
    
    -- Calculate average count for this specific client
    SELECT AVG(count) INTO client_avg
    FROM purchases
    WHERE clientID = client_id;
    
    -- Calculate overall average count across all purchases
    SELECT AVG(count) INTO overall_avg
    FROM purchases;
    
    -- Determine level
    IF client_avg > overall_avg THEN
        SET client_level = 'PREMIUM';
    ELSE
        SET client_level = 'GENERAL';
    END IF;
    
    RETURN client_level;
END$$

-- ========================================
-- TASK 2: Calculate count of products remaining in stock by product name
-- ========================================
DROP FUNCTION IF EXISTS GetRemainingStock$$
CREATE FUNCTION GetRemainingStock(product_name VARCHAR(30))
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE remaining INT;
    DECLARE total_quantity INT;
    DECLARE purchased_quantity INT;
    
    -- Get total quantity in stock
    SELECT quantity INTO total_quantity
    FROM products
    WHERE name = product_name
    LIMIT 1;
    
    -- Get total purchased quantity
    SELECT COALESCE(SUM(pur.count), 0) INTO purchased_quantity
    FROM purchases pur
    INNER JOIN products p ON pur.productID = p.productID
    WHERE p.name = product_name;
    
    -- Calculate remaining
    SET remaining = total_quantity - purchased_quantity;
    
    RETURN remaining;
END$$

-- ========================================
-- TASK 3.1: Count purchases by given month for specific client
-- Month format: 'YYYY-MM' or just month number (1-12)
-- ========================================
DROP FUNCTION IF EXISTS GetPurchaseCountByMonth$$
CREATE FUNCTION GetPurchaseCountByMonth(
    client_id INT, 
    target_month INT
)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE purchase_count INT;
    
    SELECT COUNT(*) INTO purchase_count
    FROM purchases
    WHERE clientID = client_id 
    AND MONTH(date) = target_month;
    
    RETURN purchase_count;
END$$

-- ========================================
-- TASK 3.2: Get purchase counts for each month for a specific client
-- Note: Since functions can't return result sets, this returns a JSON string
-- Alternative interpretation: Return count for a specific year-month
-- ========================================
DROP FUNCTION IF EXISTS GetPurchaseCountByYearMonth$$
CREATE FUNCTION GetPurchaseCountByYearMonth(
    client_id INT,
    target_year INT,
    target_month INT
)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE purchase_count INT;
    
    SELECT COUNT(*) INTO purchase_count
    FROM purchases
    WHERE clientID = client_id 
    AND YEAR(date) = target_year
    AND MONTH(date) = target_month;
    
    RETURN purchase_count;
END$$

-- ========================================
-- TASK 4: Calculate number of products for given supplier
-- ========================================
DROP FUNCTION IF EXISTS GetProductCountBySupplier$$
CREATE FUNCTION GetProductCountBySupplier(supplier_id INT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE product_count INT;
    
    SELECT COUNT(*) INTO product_count
    FROM products
    WHERE supplierID = supplier_id;
    
    RETURN product_count;
END$$

-- Alternative version using supplier name
DROP FUNCTION IF EXISTS GetProductCountBySupplierName$$
CREATE FUNCTION GetProductCountBySupplierName(supplier_name VARCHAR(30))
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE product_count INT;
    
    SELECT COUNT(*) INTO product_count
    FROM products p
    INNER JOIN suppliers s ON p.supplierID = s.supplierID
    WHERE s.name = supplier_name;
    
    RETURN product_count;
END$$

-- ========================================
-- TASK 5: Return max purchase amount with product name by given client
-- Returns format: "ProductName: Amount"
-- ========================================
DROP FUNCTION IF EXISTS GetMaxPurchaseByClient$$
CREATE FUNCTION GetMaxPurchaseByClient(client_id INT)
RETURNS VARCHAR(100)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE result VARCHAR(100);
    DECLARE max_product_name VARCHAR(30);
    DECLARE max_amount DECIMAL(10,2);
    
    -- Find the product with maximum purchase amount for this client
    SELECT 
        p.name,
        (p.price * pur.count) AS amount
    INTO max_product_name, max_amount
    FROM purchases pur
    INNER JOIN products p ON pur.productID = p.productID
    WHERE pur.clientID = client_id
    ORDER BY (p.price * pur.count) DESC
    LIMIT 1;
    
    -- Format the result
    SET result = CONCAT(max_product_name, ': $', CAST(max_amount AS CHAR));
    
    RETURN result;
END$$

-- Alternative version: Just return the max amount
DROP FUNCTION IF EXISTS GetMaxPurchaseAmount$$
CREATE FUNCTION GetMaxPurchaseAmount(client_id INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE max_amount DECIMAL(10,2);
    
    SELECT MAX(p.price * pur.count) INTO max_amount
    FROM purchases pur
    INNER JOIN products p ON pur.productID = p.productID
    WHERE pur.clientID = client_id;
    
    RETURN max_amount;
END$$

DELIMITER ;

-- ========================================
-- TEST ALL FUNCTIONS
-- ========================================

SELECT '=== TESTING TASK 1: Client Level ===' AS test;
-- Test with different clients
SELECT 
    clientID,
    name,
    surname,
    GetClientLevel(clientID) AS client_level
FROM clients
ORDER BY clientID;

-- Show detailed comparison
SELECT 
    c.name,
    c.surname,
    AVG(pur.count) AS client_avg_purchase,
    (SELECT AVG(count) FROM purchases) AS overall_avg,
    GetClientLevel(c.clientID) AS level
FROM clients c
LEFT JOIN purchases pur ON c.clientID = pur.clientID
GROUP BY c.clientID, c.name, c.surname;

SELECT '=== TESTING TASK 2: Remaining Stock ===' AS test;
-- Test with various products
SELECT 
    'Pencil 2B' AS product,
    GetRemainingStock('Pencil 2B') AS remaining_stock;

SELECT 
    'Blackboard 1 x 0.5' AS product,
    GetRemainingStock('Blackboard 1 x 0.5') AS remaining_stock;

SELECT 
    'Pen Red' AS product,
    GetRemainingStock('Pen Red') AS remaining_stock;

-- Show all products with remaining stock
SELECT 
    name AS product_name,
    quantity AS original_stock,
    GetRemainingStock(name) AS remaining_stock
FROM products
ORDER BY productID;

SELECT '=== TESTING TASK 3.1: Purchase Count by Month ===' AS test;
-- Test for Adam (clientID=1) in different months
SELECT 
    'Adam' AS client,
    3 AS month,
    GetPurchaseCountByMonth(1, 3) AS purchase_count;

SELECT 
    'Adam' AS client,
    5 AS month,
    GetPurchaseCountByMonth(1, 5) AS purchase_count;

-- Show purchase counts for all clients across different months
SELECT 
    c.name,
    c.surname,
    1 AS jan,
    GetPurchaseCountByMonth(c.clientID, 1) AS count_jan,
    3 AS mar,
    GetPurchaseCountByMonth(c.clientID, 3) AS count_mar,
    5 AS may,
    GetPurchaseCountByMonth(c.clientID, 5) AS count_may
FROM clients c;

SELECT '=== TESTING TASK 3.2: Purchase Count by Year-Month ===' AS test;
-- Test for specific year and month
SELECT 
    'Adam' AS client,
    2010 AS year,
    3 AS month,
    GetPurchaseCountByYearMonth(1, 2010, 3) AS purchase_count;

SELECT 
    'Nargis' AS client,
    2012 AS year,
    5 AS month,
    GetPurchaseCountByYearMonth(2, 2012, 5) AS purchase_count;

-- Show detailed breakdown for 2012-05
SELECT 
    c.name,
    c.surname,
    GetPurchaseCountByYearMonth(c.clientID, 2012, 5) AS purchases_in_may_2012
FROM clients c;

SELECT '=== TESTING TASK 4: Product Count by Supplier ===' AS test;
-- Test by supplier ID
SELECT 
    supplierID,
    name,
    GetProductCountBySupplier(supplierID) AS product_count
FROM suppliers;

-- Test by supplier name
SELECT 
    name AS supplier_name,
    GetProductCountBySupplierName(name) AS product_count
FROM suppliers;

SELECT '=== TESTING TASK 5: Max Purchase by Client ===' AS test;
-- Test with different clients
SELECT 
    clientID,
    name,
    surname,
    GetMaxPurchaseByClient(clientID) AS max_purchase
FROM clients;

-- Alternative: Just show amounts
SELECT 
    c.name,
    c.surname,
    GetMaxPurchaseAmount(c.clientID) AS max_purchase_amount
FROM clients c;

-- Detailed view showing all purchases for verification
SELECT 
    c.name AS client,
    p.name AS product,
    pur.count,
    p.price,
    (p.price * pur.count) AS total_amount,
    GetMaxPurchaseByClient(c.clientID) AS client_max
FROM purchases pur
INNER JOIN clients c ON pur.clientID = c.clientID
INNER JOIN products p ON pur.productID = p.productID
WHERE c.clientID = 1  -- Adam
ORDER BY total_amount DESC;

SELECT '=== ALL FUNCTION TESTS COMPLETE ===' AS status;
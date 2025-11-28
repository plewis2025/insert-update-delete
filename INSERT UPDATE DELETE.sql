/* ============================================================
   INSERT • UPDATE • DELETE — MASTER SCRIPT
   Northwind Database
   ============================================================
   This script performs all 9 required tasks in order:
   1) Add new supplier
   2) Add product for that supplier
   3) List all products + suppliers
   4) Raise price of new product by 15%
   5) List all products from that supplier
   6) Delete the new product
   7) Delete the new supplier
   8) List all products
   9) List all suppliers
   ============================================================ */



/* ============================================================
   1) INSERT NEW SUPPLIER
   We add a new supplier named "Star Student Supplies".
   ============================================================ */

INSERT INTO Suppliers
    (CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone, Fax, HomePage)
VALUES
    ('Star Student Supplies', 'Casey Example', 'Owner',
     '123 Learning Ln', 'Studyville', 'CA', '90001', 'USA',
     '(555) 111-2222', NULL, 'http://example.com');

-- Capture the SupplierID just inserted
SET @supplier_id = LAST_INSERT_ID();



/* ============================================================
   2) INSERT NEW PRODUCT FOR THAT SUPPLIER
   Using the @supplier_id captured above.
   ============================================================ */

INSERT INTO Products
    (ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock)
VALUES
    ('Homework Helper Notebook', @supplier_id, 1, '1 notebook', 9.99, 100);

-- Capture the ProductID just inserted
SET @product_id = LAST_INSERT_ID();



/* ============================================================
   3) LIST ALL PRODUCTS + THEIR SUPPLIERS
   ============================================================ */

SELECT p.ProductID,
       p.ProductName,
       s.CompanyName AS SupplierName,
       p.UnitPrice
FROM Products p
LEFT JOIN Suppliers s ON p.SupplierID = s.SupplierID
ORDER BY p.ProductName;



/* ============================================================
   4) INCREASE PRICE OF THE NEW PRODUCT BY 15%
   ============================================================ */

UPDATE Products
SET UnitPrice = ROUND(UnitPrice * 1.15, 2)
WHERE ProductID = @product_id;



/* ============================================================
   5) LIST PRODUCTS & PRICES FROM THAT SUPPLIER
   ============================================================ */

SELECT p.ProductID,
       p.ProductName,
       p.UnitPrice
FROM Products p
WHERE p.SupplierID = @supplier_id
ORDER BY p.ProductName;



/* ============================================================
   6) DELETE THE NEW PRODUCT
   (We must do this BEFORE deleting the supplier.)
   ============================================================ */

DELETE FROM Products
WHERE ProductID = @product_id;



/* ============================================================
   7) DELETE THE NEW SUPPLIER
   ============================================================ */

DELETE FROM Suppliers
WHERE SupplierID = @supplier_id;



/* ============================================================
   8) LIST ALL PRODUCTS
   ============================================================ */

SELECT ProductID, ProductName, SupplierID, UnitPrice
FROM Products
ORDER BY ProductName;



/* ============================================================
   9) LIST ALL SUPPLIERS
   ============================================================ */

SELECT SupplierID, CompanyName, ContactName, Country, Phone
FROM Suppliers
ORDER BY CompanyName;

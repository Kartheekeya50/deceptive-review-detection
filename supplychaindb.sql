CREATE DATABASE SupplyChainDB;
USE SupplyChainDB;

-- 2. TABLE CREATION
-- TABLE 1: SUPPLIERS
CREATE TABLE Suppliers (
    SupplierID INT AUTO_INCREMENT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    ContactPerson VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(50),
    State VARCHAR(50)
);

-- TABLE 2: PRODUCTS
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    SKU VARCHAR(30) NOT NULL UNIQUE,
    Category VARCHAR(50),
    Unit VARCHAR(20) NOT NULL,
    UnitPrice DECIMAL(12,2) NOT NULL,
    ReorderLevel INT DEFAULT 10,

    CHECK (UnitPrice >= 0),
    CHECK (ReorderLevel >= 0)
);

-- TABLE 3: WAREHOUSES
CREATE TABLE Warehouses (
    WarehouseID INT AUTO_INCREMENT PRIMARY KEY,
    WarehouseName VARCHAR(100) NOT NULL,
    City VARCHAR(50),
    State VARCHAR(50),
    Capacity INT,

    CHECK (Capacity IS NULL OR Capacity >= 0)
);

-- TABLE 4: CUSTOMERS
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20),
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(50),
    State VARCHAR(50)
);

-- TABLE 5: STOCK TRANSACTIONS
CREATE TABLE StockTransactions (
    TransactionID INT AUTO_INCREMENT PRIMARY KEY,
    ProductID INT NOT NULL,
    WarehouseID INT NOT NULL,
    SupplierID INT,
    CustomerID INT,
    TransactionType ENUM(
        'PURCHASE',
        'SALE',
        'RETURN_IN',
        'RETURN_OUT',
        'ADJUSTMENT_IN',
        'ADJUSTMENT_OUT'
    ) NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(12,2) NOT NULL,
    TransactionDate DATE NOT NULL,
    Remarks VARCHAR(255),

    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (WarehouseID) REFERENCES Warehouses(WarehouseID),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),

    CHECK (Quantity > 0),
    CHECK (UnitPrice >= 0),

    CHECK (
        (TransactionType = 'PURCHASE' AND SupplierID IS NOT NULL AND CustomerID IS NULL)
        OR
        (TransactionType = 'SALE' AND CustomerID IS NOT NULL AND SupplierID IS NULL)
        OR
        (TransactionType IN ('RETURN_IN', 'RETURN_OUT', 'ADJUSTMENT_IN', 'ADJUSTMENT_OUT') AND SupplierID IS NULL AND CustomerID IS NULL)
    )
);

-- 3. INSERT SAMPLE DATA 

INSERT INTO Suppliers (SupplierName, ContactPerson, Phone, Email, City, State)
VALUES
('ABC Distributors', 'Ramesh', '9876500001', 'abc@gmail.com', 'Hyderabad', 'Telangana'),
('Global Traders', 'Suresh', '9876500002', 'global@gmail.com', 'Vijayawada', 'Andhra Pradesh'),
('Prime Supplies', 'Kiran', '9876500003', 'prime@gmail.com', 'Warangal', 'Telangana'),
('Metro Wholesale', 'Rajesh', '9876500004', 'metro@gmail.com', 'Bangalore', 'Karnataka'),
('National Suppliers', 'Arun', '9876500005', 'national@gmail.com', 'Chennai', 'Tamil Nadu');

INSERT INTO Products (ProductName, SKU, Category, Unit, UnitPrice, ReorderLevel)
VALUES
('Laptop', 'ELEC001', 'Electronics', 'Piece', 55000, 10),
('Keyboard', 'ELEC002', 'Electronics', 'Piece', 800, 20),
('Mouse', 'ELEC003', 'Electronics', 'Piece', 500, 25),
('Office Chair', 'FURN001', 'Furniture', 'Piece', 4500, 10),
('Office Table', 'FURN002', 'Furniture', 'Piece', 8000, 5),
('Printer', 'ELEC004', 'Electronics', 'Piece', 12000, 8),
('Notebook', 'STAT001', 'Stationery', 'Piece', 50, 100),
('Pen', 'STAT002', 'Stationery', 'Piece', 10, 200);

INSERT INTO Warehouses (WarehouseName, City, State, Capacity)
VALUES
('Central Warehouse', 'Hyderabad', 'Telangana', 1000),
('North Warehouse', 'Delhi', 'Delhi', 800),
('South Warehouse', 'Chennai', 'Tamil Nadu', 900);

INSERT INTO Customers (CustomerName, Phone, Email, City, State)
VALUES
('Rahul Enterprises', '9123400001', 'rahul@gmail.com', 'Hyderabad', 'Telangana'),
('Tech Solutions', '9123400002', 'tech@gmail.com', 'Bangalore', 'Karnataka'),
('Smart Retail', '9123400003', 'smart@gmail.com', 'Chennai', 'Tamil Nadu'),
('Digital World', '9123400004', 'digital@gmail.com', 'Vijayawada', 'Andhra Pradesh'),
('Office Mart', '9123400005', 'office@gmail.com', 'Delhi', 'Delhi');

INSERT INTO StockTransactions (ProductID, WarehouseID, SupplierID, CustomerID, TransactionType, Quantity, UnitPrice, TransactionDate, Remarks)
VALUES
(1, 1, 1, NULL, 'PURCHASE', 50, 50000, '2026-11-01', 'Laptop stock'),
(2, 1, 2, NULL, 'PURCHASE', 100, 700, '2026-11-02', 'Keyboard stock'),
(3, 2, 3, NULL, 'PURCHASE', 150, 400, '2026-11-03', 'Mouse stock'),
(4, 1, 4, NULL, 'PURCHASE', 30, 4000, '2026-11-04', 'Chair stock'),
(5, 3, 5, NULL, 'PURCHASE', 20, 7500, '2026-11-05', 'Table stock'),
(6, 2, 1, NULL, 'PURCHASE', 25, 11000, '2026-11-06', 'Printer stock'),
(7, 3, 2, NULL, 'PURCHASE', 500, 40, '2026-11-07', 'Notebook stock'),
(8, 1, 3, NULL, 'PURCHASE', 1000, 8, '2026-11-08', 'Pen stock'),
(1, 1, NULL, 1, 'SALE', 10, 55000, '2026-11-10', 'Laptop sale'),
(2, 1, NULL, 2, 'SALE', 30, 800, '2026-11-11', 'Keyboard sale'),
(3, 2, NULL, 3, 'SALE', 50, 500, '2026-11-12', 'Mouse sale'),
(4, 1, NULL, 4, 'SALE', 8, 4500, '2026-11-13', 'Chair sale'),
(5, 3, NULL, 5, 'SALE', 5, 8000, '2026-11-14', 'Table sale'),
(6, 2, NULL, 1, 'SALE', 5, 12000, '2026-11-15', 'Printer sale'),
(7, 3, NULL, 2, 'SALE', 100, 50, '2026-11-16', 'Notebook sale'),
(8, 1, NULL, 3, 'SALE', 200, 10, '2026-11-17', 'Pen sale'),

-- ADDITIONAL STOCK MOVEMENTS

(1, 1, NULL, NULL, 'RETURN_IN', 2, 55000, '2026-11-18', 'Customer return'),
(3, 2, NULL, NULL, 'ADJUSTMENT_OUT', 5, 500, '2026-11-19', 'Damaged stock'),
(7, 3, NULL, NULL, 'ADJUSTMENT_IN', 20, 50, '2026-11-20', 'Stock correction');

-- 4. BASIC DATA RETRIEVAL 

SELECT * FROM Suppliers;
SELECT * FROM Products;
SELECT * FROM Warehouses;
SELECT * FROM Customers;
SELECT * FROM StockTransactions;

SELECT DISTINCT Category FROM Products;

SELECT * FROM Products WHERE UnitPrice > 1000;

SELECT * FROM Products WHERE UnitPrice BETWEEN 500 AND 10000;

SELECT * FROM Products ORDER BY UnitPrice DESC;

SELECT * FROM Products ORDER BY UnitPrice DESC LIMIT 5;

SELECT * FROM Products WHERE ProductName LIKE '%Office%';

-- 5. AGGREGATE FUNCTIONS

SELECT COUNT(*) AS TotalProducts FROM Products;

SELECT SUM(Quantity) AS TotalUnitsMoved FROM StockTransactions;

SELECT AVG(UnitPrice) AS AverageProductPrice FROM Products;

SELECT MAX(UnitPrice) AS HighestPrice FROM Products;

SELECT MIN(UnitPrice) AS LowestPrice FROM Products;

-- 6. GROUP BY AND HAVING

SELECT Category, COUNT(*) AS ProductCount, AVG(UnitPrice) AS AveragePrice
FROM Products
GROUP BY Category;

SELECT TransactionType, SUM(Quantity) AS TotalQuantity
FROM StockTransactions
GROUP BY TransactionType;

SELECT Category, COUNT(*) AS TotalProducts
FROM Products
GROUP BY Category
HAVING COUNT(*) > 1;

-- 7. JOINS

SELECT T.TransactionID, P.ProductName, W.WarehouseName, T.TransactionType, T.Quantity, T.UnitPrice, T.TransactionDate
FROM StockTransactions T
INNER JOIN Products P ON T.ProductID = P.ProductID
INNER JOIN Warehouses W ON T.WarehouseID = W.WarehouseID;

-- Supplier purchase details

SELECT S.SupplierName, P.ProductName, T.Quantity, T.UnitPrice, T.TransactionDate
FROM StockTransactions T
INNER JOIN Suppliers S ON T.SupplierID = S.SupplierID
INNER JOIN Products P ON T.ProductID = P.ProductID
WHERE T.TransactionType = 'PURCHASE';

-- Customer sales details

SELECT C.CustomerName, P.ProductName, T.Quantity, T.UnitPrice, T.Quantity * T.UnitPrice AS SalesValue
FROM StockTransactions T
INNER JOIN Customers C ON T.CustomerID = C.CustomerID
INNER JOIN Products P ON T.ProductID = P.ProductID
WHERE T.TransactionType = 'SALE';

-- LEFT JOIN: All products and their transactions

SELECT P.ProductName, T.TransactionID, T.TransactionType, T.Quantity
FROM Products P
LEFT JOIN StockTransactions T ON P.ProductID = T.ProductID;

-- 8. INVENTORY ANALYSIS

SELECT P.ProductID, P.ProductName, W.WarehouseName,
COALESCE(SUM(
    CASE
        WHEN T.TransactionType IN ('PURCHASE', 'RETURN_IN', 'ADJUSTMENT_IN') THEN T.Quantity
        WHEN T.TransactionType IN ('SALE', 'RETURN_OUT', 'ADJUSTMENT_OUT') THEN -T.Quantity
        ELSE 0
    END
), 0) AS CurrentStock
FROM Products P
CROSS JOIN Warehouses W
LEFT JOIN StockTransactions T ON P.ProductID = T.ProductID AND W.WarehouseID = T.WarehouseID
GROUP BY P.ProductID, P.ProductName, W.WarehouseID, W.WarehouseName;

-- Total current stock per product across warehouses

SELECT P.ProductName,
COALESCE(SUM(
    CASE
        WHEN T.TransactionType IN ('PURCHASE', 'RETURN_IN', 'ADJUSTMENT_IN') THEN T.Quantity
        WHEN T.TransactionType IN ('SALE', 'RETURN_OUT', 'ADJUSTMENT_OUT') THEN -T.Quantity
        ELSE 0
    END
), 0) AS CurrentStock,
P.ReorderLevel
FROM Products P
LEFT JOIN StockTransactions T ON P.ProductID = T.ProductID
GROUP BY P.ProductID, P.ProductName, P.ReorderLevel;

SELECT P.ProductName, P.ReorderLevel,
COALESCE(SUM(
    CASE
        WHEN T.TransactionType IN ('PURCHASE', 'RETURN_IN', 'ADJUSTMENT_IN') THEN T.Quantity
        WHEN T.TransactionType IN ('SALE', 'RETURN_OUT', 'ADJUSTMENT_OUT') THEN -T.Quantity
        ELSE 0
    END
), 0) AS CurrentStock
FROM Products P
LEFT JOIN StockTransactions T ON P.ProductID = T.ProductID
GROUP BY P.ProductID, P.ProductName, P.ReorderLevel
HAVING CurrentStock <= P.ReorderLevel;

-- 9. BUSINESS ANALYTICS

SELECT SUM(Quantity * UnitPrice) AS TotalPurchaseValue
FROM StockTransactions
WHERE TransactionType = 'PURCHASE';

SELECT SUM(Quantity * UnitPrice) AS TotalSalesRevenue
FROM StockTransactions
WHERE TransactionType = 'SALE';

SELECT P.ProductName, SUM(T.Quantity) AS UnitsSold, SUM(T.Quantity * T.UnitPrice) AS Revenue
FROM StockTransactions T
JOIN Products P ON T.ProductID = P.ProductID
WHERE T.TransactionType = 'SALE'
GROUP BY P.ProductID, P.ProductName
ORDER BY Revenue DESC;

SELECT S.SupplierName, SUM(T.Quantity) AS TotalUnitsPurchased, SUM(T.Quantity * T.UnitPrice) AS PurchaseValue
FROM Suppliers S
JOIN StockTransactions T ON S.SupplierID = T.SupplierID
WHERE T.TransactionType = 'PURCHASE'
GROUP BY S.SupplierID, S.SupplierName
ORDER BY PurchaseValue DESC;

SELECT C.CustomerName, COUNT(T.TransactionID) AS TotalTransactions, SUM(T.Quantity * T.UnitPrice) AS TotalSpent
FROM Customers C
JOIN StockTransactions T ON C.CustomerID = T.CustomerID
WHERE T.TransactionType = 'SALE'
GROUP BY C.CustomerID, C.CustomerName
ORDER BY TotalSpent DESC;

SELECT W.WarehouseName,
SUM(
    CASE
        WHEN T.TransactionType IN ('PURCHASE', 'RETURN_IN', 'ADJUSTMENT_IN') THEN T.Quantity
        WHEN T.TransactionType IN ('SALE', 'RETURN_OUT', 'ADJUSTMENT_OUT') THEN -T.Quantity
        ELSE 0
    END * P.UnitPrice
) AS EstimatedInventoryValue
FROM Warehouses W
JOIN StockTransactions T ON W.WarehouseID = T.WarehouseID
JOIN Products P ON T.ProductID = P.ProductID
GROUP BY W.WarehouseID, W.WarehouseName;

SELECT YEAR(TransactionDate) AS SalesYear, MONTH(TransactionDate) AS SalesMonth, SUM(Quantity * UnitPrice) AS MonthlyRevenue
FROM StockTransactions
WHERE TransactionType = 'SALE'
GROUP BY YEAR(TransactionDate), MONTH(TransactionDate)
ORDER BY SalesYear, SalesMonth;

-- 10. SUBQUERIES

SELECT * FROM Products
WHERE UnitPrice > (SELECT AVG(UnitPrice) FROM Products);

-- Customers who made purchases

SELECT * FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM StockTransactions
    WHERE TransactionType = 'SALE'
);

-- Most expensive product

SELECT * FROM Products
WHERE UnitPrice = (SELECT MAX(UnitPrice) FROM Products);

-- 11. CASE STATEMENT

SELECT ProductName, UnitPrice,
CASE
    WHEN UnitPrice >= 10000 THEN 'High Value'
    WHEN UnitPrice >= 1000 THEN 'Medium Value'
    ELSE 'Low Value'
END AS PriceCategory
FROM Products;

-- 12. UPDATE AND DELETE OPERATIONS

UPDATE Products SET UnitPrice = 57000 WHERE SKU = 'ELEC001';

UPDATE Suppliers SET City = 'Hyderabad' WHERE SupplierID = 3;

INSERT INTO Customers (CustomerName, Phone, Email, City, State) VALUES ('Temporary Customer', '9000000000', 'temporary@example.com', 'Warangal', 'Telangana');

DELETE FROM Customers WHERE Email = 'temporary@example.com';

-- FINAL DATABASE VERIFICATION

SHOW TABLES;

SELECT COUNT(*) AS TotalSuppliers FROM Suppliers;
SELECT COUNT(*) AS TotalProducts FROM Products;
SELECT COUNT(*) AS TotalWarehouses FROM Warehouses;
SELECT COUNT(*) AS TotalCustomers FROM Customers;
SELECT COUNT(*) AS TotalTransactions FROM StockTransactions;



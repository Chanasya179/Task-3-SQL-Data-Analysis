CREATE DATABASE EcomDB;
USE EcomDB;

CREATE TABLE products (
ProductID INT PRIMARY KEY,
ProductName VARCHAR(100),
Price DECIMAL(10,2)
);

CREATE TABLE orders (
OrderID INT PRIMARY KEY,
CustomerID INT,
ProductID INT,
Quantity INT,
OrderDate DATE,
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO customers VALUES
(1,'Rahul','Chennai'),
(2,'Priya','Madurai'),
(3,'Arun','Coimbatore');

INSERT INTO products VALUES
(101,'Laptop',50000),
(102,'Mobile',20000),
(103,'Headphones',2000);

INSERT INTO orders VALUES
(1001,1,101,1,'2024-01-05'),
(1002,2,102,2,'2024-01-10'),
(1003,1,103,3,'2024-01-15'),
(1004,3,101,1,'2024-01-20');

SELECT * FROM customers;

SELECT * FROM products
WHERE price>10000;

SELECT * FROM products
ORDER BY price DESC;

SELECT CustomerID,
SUM(Quantity) AS TotalItems
FROM orders
GROUP BY CustomerID;

SELECT SUM(Quantity) AS TotalQuantity
FROM orders;

SELECT AVG(price) AS AveragePrice
FROM products;

SELECT
c.CustomerName,
p.ProductName,
o.Quantity
FROM orders o
INNER JOIN customers c
ON o.CustomerID = c.CustomerID
INNER JOIN products p
ON o.ProductID = p.ProductID;

SELECT
c.CustomerName,
o.OrderID
FROM customers c
LEFT JOIN orders o
ON c.CustomerID = o.CustomerID;

SELECT
o.OrderID,
c.CustomerName
FROM orders o
RIGHT JOIN customers c
ON o.CustomerID = c.CustomerID;

SELECT ProductName
FROM products
WHERE price >
(
SELECT AVG(price)
FROM products
);

CREATE VIEW SalesView AS
SELECT
c.CustomerName,
p.ProductName,
o.Quantity
FROM orders o
JOIN customers c
ON o.CustomerID = c.CustomerID
JOIN products p
ON o.ProductID = p.ProductID;

SELECT * FROM SalesView;

CREATE INDEX idx_customer
ON orders(CustomerID);

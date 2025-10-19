CREATE DATABASE AmazonDB;
USE AmazonDB;

CREATE TABLE AmazonSales (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    ProductName VARCHAR(50),
    Category VARCHAR(30),
    Quantity INT,
    Price DECIMAL(10,2),
    OrderDate DATE
);

INSERT INTO AmazonSales VALUES
(1001, 'Rahul Sharma', 'Echo Dot', 'Electronics', 2, 3499, '2025-01-05'),
(1002, 'Priya Verma', 'Kindle Paperwhite', 'Electronics', 1, 8999, '2025-01-06'),
(1003, 'Aman Kumar', 'Samsung TV 55"', 'Electronics', 1, 45000, '2025-01-07'),
(1004, 'Neha Singh', 'Nike Shoes', 'Fashion', 2, 4999, '2025-01-08'),
(1005, 'Rohan Gupta', 'Levi’s Jeans', 'Fashion', 3, 2999, '2025-01-09'),
(1006, 'Sanya Roy', 'Apple iPhone 14', 'Electronics', 1, 80000, '2025-01-10'),
(1007, 'Karan Mehta', 'JBL Speaker', 'Electronics', 2, 3999, '2025-01-11'),
(1008, 'Tanya Jain', 'Puma T-shirt', 'Fashion', 4, 1299, '2025-01-12'),
(1009, 'Vikram Patel', 'HP Laptop', 'Electronics', 1, 55000, '2025-01-13'),
(1010, 'Alok Sharma', 'Sony Headphones', 'Electronics', 2, 5999, '2025-01-14');

SELECT * FROM AmazonSales;

-- 1️⃣ Total Sales of All Orders

SELECT SUM(Price * Quantity) AS TotalSales
FROM AmazonSales;

-- 2️⃣ List of All Customers Who Bought Electronics

SELECT CustomerName, ProductName
FROM AmazonSales
WHERE Category = 'Electronics';

-- 3️⃣ Orders With Quantity More Than 2

SELECT * 
FROM AmazonSales
WHERE Quantity > 2;

-- 4️⃣ Total Sales Per Category

SELECT Category, SUM(Price * Quantity) AS CategorySales
FROM AmazonSales
GROUP BY Category;

-- 5️⃣ Count of Orders Per Customer

SELECT CustomerName, COUNT(OrderID) AS TotalOrders
FROM AmazonSales
GROUP BY CustomerName;

-- 6️⃣ Orders Sorted By Price Descending

SELECT CustomerName, ProductName, Price, Quantity
FROM AmazonSales
ORDER BY Price DESC;

-- 7️⃣ Total Quantity Sold for Each Product

SELECT ProductName, SUM(Quantity) AS TotalQuantity
FROM AmazonSales
GROUP BY ProductName;

-- 8️⃣ Orders Between Two Dates

SELECT *
FROM AmazonSales
WHERE OrderDate BETWEEN '2025-01-06' AND '2025-01-12';

-- 9️⃣ Most Expensive Order

SELECT *
FROM AmazonSales
ORDER BY Price*Quantity DESC
LIMIT 1;

-- 10️⃣ Average Price of Electronics Products

SELECT AVG(Price) AS AvgElectronicsPrice
FROM AmazonSales
WHERE Category = 'Electronics';

-- End project







-- Total Sales of All Orders
SELECT SUM(Price * Quantity) AS TotalSales
FROM AmazonSales;

-- List of Customers Who Bought Electronics
SELECT CustomerName, ProductName
FROM AmazonSales
WHERE Category = 'Electronics';

-- Orders With Quantity More Than 2
SELECT * 
FROM AmazonSales
WHERE Quantity > 2;

-- Total Sales Per Category
SELECT Category, SUM(Price * Quantity) AS CategorySales
FROM AmazonSales
GROUP BY Category;

-- Count of Orders Per Customer
SELECT CustomerName, COUNT(OrderID) AS TotalOrders
FROM AmazonSales
GROUP BY CustomerName;

-- Orders Sorted By Price Descending
SELECT CustomerName, ProductName, Price, Quantity
FROM AmazonSales
ORDER BY Price DESC;

-- Total Quantity Sold for Each Product
SELECT ProductName, SUM(Quantity) AS TotalQuantity
FROM AmazonSales
GROUP BY ProductName;

-- Orders Between Two Dates
SELECT *
FROM AmazonSales
WHERE OrderDate BETWEEN '2025-01-06' AND '2025-01-12';

-- Most Expensive Order
SELECT *
FROM AmazonSales
ORDER BY Price*Quantity DESC
LIMIT 1;

-- Average Price of Electronics Products
SELECT AVG(Price) AS AvgElectronicsPrice
FROM AmazonSales
WHERE Category = 'Electronics';

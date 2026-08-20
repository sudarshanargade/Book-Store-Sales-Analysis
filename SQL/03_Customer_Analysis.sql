-- =====================================================
-- PROJECT : BOOK STORE SALES ANALYSIS
-- FILE    : 03_Customer_Analysis.sql
-- PURPOSE : Analyze customer behavior and purchasing patterns
-- =====================================================

-- Business Question 1:
-- How many customers belong to each country?
SELECT 
    Country, COUNT(*) AS Total_Customers
FROM
    customers
GROUP BY country
ORDER BY Total_Customers DESC;

-- Business Question 2:
-- How many customers belong to each city?
SELECT 
    City, COUNT(*) AS Total_Customers
FROM
    customers
GROUP BY city
ORDER BY Total_Customers DESC;

-- Business Question 3:
-- Which customers have placed the highest number of orders?
SELECT 
    c.Customer_Id,
    c.name AS Customer_Name,
    COUNT(o.order_id) AS Total_Orders
FROM
    customers c
        JOIN
    orders o ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID , c.name
ORDER BY Total_Orders DESC;


-- Business Question 4:
-- Which customers have spent the most money?
SELECT 
    c.Customer_Id,
    c.name AS Customer_Name,
    SUM(o.total_amount) AS Total_Money_Spent
FROM
    customers c
JOIN
    orders o 
    ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID , c.Name
ORDER BY SUM(o.Total_Amount) DESC;

-- Business Question 5:
-- What is the average amount spent per customer?
SELECT 
    c.Customer_Id,
    c.name AS Customer_Name,
    ROUND(AVG(o.total_amount), 2) AS Avg_Money_Spent
FROM
    customers c
JOIN
    orders o 
	ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID , c.Name
ORDER BY AVG(o.Total_Amount) DESC;


-- Business Question 6:
-- Which customers have never placed an order?
SELECT 
    Customer_Id, name AS Customer_Name
FROM
    customers
WHERE
    Customer_ID 
    NOT IN (SELECT 
            Customer_ID
        FROM
            orders);

SELECT 
    c.Customer_ID, c.Name AS Customer_Name
FROM
    customers c
LEFT JOIN
    orders o 
    ON c.Customer_ID = o.Customer_ID
WHERE
    o.Order_ID IS NULL;

-- Business Question 7:
-- Which city generates the highest revenue?
SELECT 
    c.City, SUM(o.total_amount) AS Total_Revenue
FROM
    customers c
JOIN
    orders o 
    ON c.Customer_ID = o.Customer_ID
GROUP BY city
ORDER BY Total_Revenue DESC;

-- Business Question 8:
-- Which country generates the highest revenue?
SELECT 
    c.Country, SUM(o.total_amount) AS Total_Revenue
FROM
    customers c
JOIN
    orders o 
    ON c.Customer_ID = o.Customer_ID
GROUP BY country
ORDER BY Total_Revenue DESC;

-- Business Question 9:
-- Who are the top 10 customers by total spending?
SELECT 
    c.Customer_Id,
    c.name AS Customer_Name,
    SUM(o.Total_Amount) AS Total_Spent
FROM
    customers c
JOIN
    orders o 
    ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID , c.Name
ORDER BY Total_Spent DESC
LIMIT 10;

-- Business Question 10:
-- Which customers have placed more than one order?
SELECT 
    c.Customer_Id,
    c.name AS Customer_Name,
    COUNT(o.order_id) AS Total_Orders
FROM
    customers c
JOIN
    orders o 
    ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID , c.Name
HAVING COUNT(o.order_id) > 1
ORDER BY Total_Orders DESC;
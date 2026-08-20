-- =====================================================
-- PROJECT : BOOK STORE SALES ANALYSIS
-- FILE    : 02_Basic_Analysis.sql
-- PURPOSE : Analyze the overall performance of the bookstore
-- =====================================================

-- Business Question 1:
-- How many customers are registered in the bookstore?
SELECT 
    COUNT(customer_id) AS Total_Customers
FROM
    customers;

-- Business Question 2:
-- How many books are available in the bookstore?
SELECT 
    COUNT(book_id) AS Total_Books
FROM
    books;

-- Business Question 3:
-- How many orders have been placed?
SELECT 
    COUNT(order_id) AS Total_Orders
FROM
    orders;

-- Business Question 4:
-- What is the total revenue generated from all orders?
SELECT 
    SUM(total_amount) AS Total_Revenue
FROM
    orders;

-- Business Question 5:
-- What is the average value of an order?
SELECT 
    ROUND(AVG(total_amount), 2) AS Average_Order_Value
FROM
    orders;

-- Business Question 6:
-- How many books have been sold in total?
SELECT 
    SUM(quantity) AS Total_Sold_Books
FROM
    orders;

-- Business Question 7:
-- Which book has the highest selling price?
SELECT 
    Title AS Book_Name, Price
FROM
    books
ORDER BY price DESC
LIMIT 1;

-- Business Question 8:
-- Which book has the lowest selling price?
SELECT 
    Title AS Book_Name, Price
FROM
    books
ORDER BY price ASC
LIMIT 1;

-- Business Question 9:
-- What is the average price of all books?
SELECT 
    ROUND(AVG(price), 2) AS Average_Books_Price
FROM
    books;

-- Business Question 10:
-- What is the total stock available in the bookstore?
SELECT 
    SUM(stock) AS Total_Stock
FROM
    books;
    
    
    
   
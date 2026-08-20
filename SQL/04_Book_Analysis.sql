-- =====================================================
-- PROJECT : BOOK STORE SALES ANALYSIS
-- FILE    : 04_Book_Analysis.sql
-- PURPOSE : Analyze book sales and inventory performance
-- =====================================================

-- Business Question 1:
-- Which books have sold the highest number of copies?
SELECT 
    b.Book_Id,
    b.title AS Book_Name,
    SUM(o.quantity) AS Total_Copies_Sold
FROM
    books b
JOIN
    orders o 
    ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID , b.Title
ORDER BY Total_Copies_Sold DESC;

-- Business Question 2:
-- Which books have sold the fewest copies?
SELECT 
    b.Book_Id,
    b.title AS Book_Name,
    SUM(o.quantity) AS Total_Copies_Sold
FROM
    books b
JOIN
    orders o 
    ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID , b.Title
ORDER BY Total_Copies_Sold ASC;

-- Business Question 3:
-- Which books have never been sold?
SELECT 
    b.Book_Id, b.title AS Book_Name
FROM
    books b
LEFT JOIN
    orders o 
    ON b.Book_ID = o.Book_ID
WHERE
    o.Order_ID IS NULL;

-- Business Question 4:
-- How much revenue has each book generated?
SELECT 
    b.Book_Id,
    b.title AS Book_Name,
    SUM(o.Total_Amount) AS Total_Revenue
FROM
    books b
JOIN
    orders o 
	ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID , b.Title
ORDER BY Total_Revenue DESC;

-- Business Question 5:
-- Which genre has generated the highest revenue?
SELECT 
    b.Genre, SUM(o.Total_Amount) AS Total_Revenue
FROM
    books b
JOIN
    orders o 
    ON b.Book_ID = o.Book_ID
GROUP BY b.Genre
ORDER BY Total_Revenue DESC;

-- Business Question 6:
-- Which author has generated the highest revenue?
SELECT 
    b.Author, SUM(o.Total_Amount) AS Total_Revenue
FROM
    books b
JOIN
    orders o 
    ON b.Book_ID = o.Book_ID
GROUP BY b.Author
ORDER BY Total_Revenue DESC;

-- Business Question 7:
-- Which 10 book has generated the highest revenue?
SELECT 
    b.Book_Id,
    b.title AS Book_Name,
    SUM(o.Total_Amount) AS Total_Revenue
FROM
    books b
JOIN
    orders o 
    ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID , b.Title
ORDER BY Total_Revenue DESC
LIMIT 10;

-- Business Question 8:
-- Which book has generated the lowest revenue?
SELECT 
    b.Book_Id,
    b.title AS Book_Name,
    SUM(o.Total_Amount) AS Total_Revenue
FROM
    books b
JOIN
    orders o 
    ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID , b.Title
ORDER BY Total_Revenue ASC
;

-- Business Question 9:
-- What is the average quantity sold per book?
SELECT 
    b.Book_Id,
    b.title AS Book_Name,
    ROUND(AVG(o.Quantity), 0) AS Avg_Quantity_Sold
FROM
    books b
JOIN
    orders o 
    ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID , b.Title
ORDER BY Avg_Quantity_Sold DESC;

-- Business Question 10:
-- Which books have the lowest stock remaining?
SELECT 
    Book_Id, title AS Book_Name, SUM(stock) AS Remaining_Stock
FROM
    books
GROUP BY Book_ID , Title
ORDER BY Remaining_Stock ASC;
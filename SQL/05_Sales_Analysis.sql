-- =====================================================
-- PROJECT : BOOK STORE SALES ANALYSIS
-- FILE    : 05_Sales_Analysis.sql
-- PURPOSE : Analyze sales trends and business performance
-- =====================================================

-- Business Question 1:
-- What is the total revenue generated each month?
SELECT 
    YEAR(order_date) AS Order_Year,
    MONTH(order_date) AS Order_Month,
    SUM(total_amount) AS Total_Revenue
FROM
    orders
GROUP BY Order_Year , Order_Month
ORDER BY Order_Year , Order_Month ASC;


-- Business Question 2:
-- How many orders were placed each month?
SELECT 
    YEAR(order_date) AS Order_Year,
    MONTH(order_date) AS Order_Month,
    COUNT(Order_ID) AS Total_Orders_Placed
FROM
    orders
GROUP BY Order_Year , Order_Month
ORDER BY Order_Year , Order_Month;

-- Business Question 3:
-- What is the total revenue generated each year?
SELECT 
    YEAR(order_date) AS Order_Year,
    SUM(total_amount) AS Total_Revenue
FROM
    orders
GROUP BY Order_Year
ORDER BY Order_Year;

-- Business Question 4:
-- How many orders were placed each day?
SELECT 
    Order_Date,
    COUNT(order_id) AS Total_Orders_Placed
FROM
    orders
GROUP BY order_date
ORDER BY Order_Date;

-- Business Question 5:
-- Which month generated the highest revenue?
with monthlyrevenue as (
select 
	year(order_date) as Order_Year, 
	monthname(order_date) as Order_Month, 
	sum(total_amount) as Total_Revenue 
from 
	orders 
group by 
	Order_Year, 
	Order_Month
)

select 
	Order_Year,
	Order_Month,
	Total_Revenue
from 
	( select *, rank() over (
    partition by order_year 
    order by total_revenue desc
    ) as rn 
	from 
    monthlyrevenue) as revenuerank
where 
	rn = 1;


-- Business Question 6:
-- Which month generated the lowest revenue?
with monthlyrevenue as (
select 
	year(order_date) as Order_Year, 
	monthname(order_date) as Order_Month, 
	sum(total_amount) as Total_Revenue 
from 
	orders 
group by 
	Order_Year, 
    Order_Month
)

select 
	Order_Year,
	Order_Month,
	Total_Revenue
from 
	(select 
		*, 
        rank() over (
        partition by order_year 
        order by total_revenue asc
        ) as rn 
	from 
		monthlyrevenue) as revenuerank
where 
	rn = 1;


-- Business Question 7:
-- What is the average monthly revenue?
with monthlyrevenue as (
select 
	year(order_date) as Order_Year, 
	monthname(order_date) as Order_Month, 
	sum(total_amount) as Total_Revenue 
from 
	orders 
group by 
	Order_Year, 
    Order_Month
)

select 
	order_year, 
    round(avg(total_revenue),2) as Avg_Monthly_Revenue 
from 
	monthlyrevenue
group by 
	order_year
order by 
	order_year asc;
 
-- Business Question 8:
-- How many books were sold each month?
SELECT
    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Order_Month,
    SUM(Quantity) AS Total_Books_Sold
FROM Orders
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date)
ORDER BY
    Order_Year,
    Order_Month;


-- Business Question 9:
-- On which date was the highest revenue generated?
SELECT 
    Order_Date, 
    SUM(total_amount) AS Total_Revenue
FROM
    orders
GROUP BY Order_Date
ORDER BY Total_Revenue DESC
LIMIT 1;

-- Business Question 10:
-- What is the average quantity of books sold per order?
SELECT 
    ROUND(AVG(quantity), 0) AS Avg_Quantity_Sold_Per_Order
FROM
    orders;

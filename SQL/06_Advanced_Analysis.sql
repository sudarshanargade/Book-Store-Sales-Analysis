-- =====================================================
-- PROJECT : BOOK STORE SALES ANALYSIS
-- FILE    : 06_Advanced_Analysis.sql
-- PURPOSE : Perform advanced business analysis using SQL
-- =====================================================

-- Business Question 1:
-- Rank customers based on total spending.
with CustomerSpending as (
select	
	c.Customer_Id, 
	c.Name as Customer_Name,
	sum(o.Total_Amount) as Total_Spending
from 
	customers c 
join 
	orders o 
	on 
	c.Customer_ID = o.Customer_ID
group by 
c.Customer_ID, 
c.Name
)

select 
	Customer_Id, 
	Customer_Name,
    Total_Spending,
	rank() over (
    order by Total_Spending desc
    ) as Spending_Rank
from 
	CustomerSpending
order by 
	spending_rank;
    

-- Business Question 2:
-- Rank books based on total revenue generated.
with BookRevenue as (
select 
	b.Book_Id, 
    b.Title as Book_Name, 
    sum(o.Total_Amount) as Total_Revenue
from 
	books b 
join 
	orders o 
	on 
    b.Book_ID = o.Book_ID
group by 
	b.Book_ID, 
	b.Title
)

select 
	Book_Id, 
    Book_Name, 
    Total_Revenue, 
    rank() over (
    order by total_revenue desc
    ) as Revenue_Rank
from 
	bookrevenue
order by 
	revenue_rank;


-- Business Question 3:
-- Calculate a running total of revenue by order date.
with DailyRevenue as (
select 
	order_date, 
    sum(total_amount) as Daily_Revenue
from 
	orders
group by 
	Order_Date
)

select 
	Order_Date, 
    Daily_Revenue, 
    sum(Daily_Revenue) over (
    order by Order_Date
	) as Runnnig_Total_Revenue
from 
	DailyRevenue
order by 
	order_date;

-- Business Question 4:
-- Compare each month's revenue with the previous month.
with MonthlyRevenue as (
select 
	year(order_date) as Order_Year, 
    month(order_date) as Order_Month, 
    monthname(order_date) as Month_Name,
	sum(total_amount) as Monthly_Revenue 
from 
	orders
group by 
	Order_Year, 
    Order_Month, 
    Month_Name
)

select 
	Order_Year, 
    Order_Month, 
    Month_Name, 
    Monthly_Revenue,
	lag(Monthly_Revenue) over (
    partition by order_year 
    order by order_month
    ) as Previous_Month_Revenue
from 
	monthlyrevenue
order by 
	order_year, 
    order_month, 
    month_name;

-- Business Question 5:
-- Compare each month's revenue with the next month.
with MonthlyRevenue as (
select 
	year(order_date) as Order_Year,
    month(order_date) as Order_Month, 
    monthname(order_date) as Month_Name,
	sum(total_amount) as Monthly_Revenue 
from 
	orders
group by 
	Order_Year, 
    Order_Month, 
    Month_Name
)

select 
	Order_Year, 
    Order_Month, 
    Month_Name, 
    Monthly_Revenue,
	lead(Monthly_Revenue) over (
    partition by order_year 
    order by order_month
    ) as Next_Month_Revenue
from 
	monthlyrevenue
order by 
	order_year, 
	order_month, 
    month_name;

-- Business Question 6:
-- Find the top 3 best-selling books in each genre.
with Book_sold as (
select 
	b.Genre, 
    b.Book_Id, 
    b.Title as Book_Name, 
    sum(o.quantity) as Total_Quantity_Sold
from 
	books b 
join 
	orders o 
	on b.Book_ID = o.Book_ID
group by 
	b.genre, 
	b.Book_ID, 
    b.Title
),

Book_Rank as (
select 
	*, 
    dense_rank() over (
	partition by genre 
    order by total_quantity_sold desc
    ) as Genre_Ranking
from 
	book_sold
)

select 
	* 
from 
	book_rank
where 
	genre_Ranking <=3
order by 
	genre,
    genre_ranking;


-- Business Question 7:
-- Rank authors based on total revenue generated.
with AuthorRevenue as (
select 
	b.author as Author_Name, 
    sum(o.total_amount) as Total_Revenue 
from 
	books b 
join 
	orders o 
	on b.Book_ID = o.Book_ID
group by 
	b.author 
)

select 
	Author_Name, 
	Total_Revenue, 
    Rank() over (
    order by Total_Revenue desc 
    ) as Author_Rank
from 
	AuthorRevenue
order by 
	Author_Rank;

-- Business Question 8:
-- What percentage of total revenue does each genre contribute?
WITH GenreRevenue AS (
    SELECT
        b.Genre,
        SUM(o.Total_Amount) AS Genre_Revenue
    FROM Books b
    JOIN Orders o
        ON b.Book_ID = o.Book_ID
    GROUP BY b.Genre
)

SELECT
    Genre,
    Genre_Revenue,
    ROUND(
        Genre_Revenue * 100.0 /
        SUM(Genre_Revenue) OVER (),
        2
    ) AS Revenue_Percentage
FROM GenreRevenue
ORDER BY Revenue_Percentage DESC;

-- Business Question 9:
-- Calculate cumulative quantity sold over time.
with DailySales as (
select 
	Order_Date, 
	sum(quantity) as Daily_Quantity_Sold 
from 
	orders
group by 
	order_date 
)

select 
	Order_Date, 
    Daily_Quantity_Sold, 
    sum(Daily_Quantity_Sold) over (
    order by order_date
    ) as Cumulative_Quantity_Sold
from 
	DailySales
order by 
	Order_date;

-- Business Question 10:
-- Calculate a moving average of monthly revenue.
with MonthlyRevenue as (
select 
	year(order_date) as Order_Year,
    month(order_date) as Order_Month, 
    monthname(order_date) as Month_Name,
	sum(total_amount) as Monthly_Revenue 
from 
	orders
group by 
	Order_Year, 
    Order_Month, 
    Month_Name
)

select 
	*, 
    avg(monthly_revenue) over (
    partition by order_year 
    order by order_month
    ) as Monthly_Moving_Avg
from 
	monthlyrevenue
order by 
	order_year, 
	order_month, 
    month_name;
---------------------------- PIZZA SALES SQL QUERIES ----------------------------------

-----------------------------------  A. KPI’s  ----------------------------------------
--- 1. Total Revenue:

SELECT * FROM pizza_sales

SELECT SUM(total_price) AS Total_Revenue FROM pizza_sales;

 
--- 2. Average Order Value

SELECT * FROM pizza_sales

SELECT (SUM(total_price) / COUNT(DISTINCT order_id)) AS Avg_order_Value FROM pizza_sales

 
--- 3. Total Pizzas Sold

SELECT * FROM pizza_sales

SELECT SUM(quantity) AS Total_pizza_sold FROM pizza_sales

 
--- 4. Total Orders

SELECT * FROM pizza_sales

SELECT COUNT(DISTINCT order_id) AS Total_Orders FROM pizza_sales

 
--- 5. Average Pizzas Per Order

SELECT * FROM pizza_sales

SELECT CAST(CAST(SUM(quantity) AS DECIMAL(10,2)) / 
CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS DECIMAL(10,2))
AS Avg_Pizzas_per_order
FROM pizza_sales
 
--------------------------------------------------------------------------------------

-- B. Daily Trend for Total Orders

select * from pizza_sales

select DATENAME(DW,order_date) as order_day,count(distinct order_id) as total_orders
from pizza_sales
group by DATENAME(DW,order_date) 

-- C. Monthly Trend for Orders

select * from pizza_sales

select DATENAME(MONTH , order_date) as month_name,COUNT(distinct order_id) as total_orders
from pizza_sales
group by DATENAME(MONTH , order_date)
order by total_orders desc

-- D. % of Sales by Pizza Category

select * from pizza_sales

select pizza_category,sum(total_price) * 100 / (select sum(total_price) from pizza_sales) as percentage_of_total
from pizza_sales
group by pizza_category

-- E. % of Sales by Pizza Size

select * from pizza_sales

select pizza_size,cast(sum(total_price) as decimal(10,2)) as total_sales, cast(sum(total_price) * 100 /
(select sum(total_price) from pizza_sales where datepart(quarter,order_date)=1) as decimal(10,2)) as percentage_of_total from pizza_sales
where datepart(quarter,order_date)=1
group by pizza_size
order by percentage_of_total desc

-- F. Total Pizzas Sold by Pizza Category

select * from pizza_sales

SELECT pizza_category, SUM(quantity) as Total_Quantity_Sold
FROM pizza_sales
WHERE MONTH(order_date) = 2
GROUP BY pizza_category
ORDER BY Total_Quantity_Sold DESC


-- G. Top 5 Pizzas by Revenue

select top 5 pizza_name,sum(total_price) as total_revenue from pizza_sales
group by pizza_name
order by total_revenue desc

-- H. Bottom 5 Pizzas by Revenue

select top 5 pizza_name,sum(total_price) as total_revenue from pizza_sales
group by pizza_name
order by total_revenue asc

-- I. Top 5 Pizzas by Quantity

SELECT Top 5 pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC

-- J. Bottom 5 Pizzas by Quantity

SELECT Top 5 pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold ASC


-- K. Top 5 Pizzas by Total Orders

SELECT Top 5 pizza_name, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders DESC


-- L. Bottom 5 Pizzas by Total Orders

SELECT Top 5 pizza_name, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders ASC


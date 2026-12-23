create database Retail_Analysis;
use Retail_Analysis;

create table Retail_sales 
(Transaction_ID INT,
Date date,
Customer_ID varchar(20),
Gender varchar(10),
Age int,
Product_Category Varchar(50),
Quantity int,
Price_per_Unit int,
Revenue int,
Age_Group varchar(20));

select count(*) from Retail_sales; 
select * from Retail_sales limit 10;

-- Total Revenue
Select sum(revenue)as Total_revenue from Retail_sales;

-- Revenue by category
select product_category,
sum(revenue) as Total_sales
from Retail_sales
group by product_category
order by Total_sales desc;

-- Revenue by Gender
select gender,
sum(revenue) as Total_revenue
from Retail_sales
group by gender 
order by total_revenue desc;

-- Average Order Value 
select avg(revenue) as Avg_Order_Value 
from retail_sales;

-- Monthly Sales Trend
Select month(date) as month,
sum(revenue) as monthly_sales
from retail_sales
group by month 
order by monthly_sales desc;

-- Quantity from each category
select product_category,
sum(quantity) as total_quantity
from retail_sales
group by product_category
order by total_quantity desc;

-- Revenue analysis by category
select product_category,
count(*)as Total_orders ,
sum(revenue) as Total_revenue,
avg(revenue) as Avg_order_value
from retail_sales
group by product_category
order by total_revenue desc;

-- Segment Gender spending by category
select gender,
product_category,
sum(revenue) as total_revenue
from retail_sales
group by gender,product_category
order by gender,total_revenue desc;

-- May peak Analysis or dynamic analysis
select product_category,
monthname(date) as month,
sum(revenue) as total_sales
from retail_sales
where month(date) = 5
group by product_category,monthname(date)
order by total_sales desc; 

-- Top Customers
select customer_id,
sum(revenue) as total_spent,
dense_rank() over(order by sum(revenue) desc) as spending_rank
from retail_sales
group by customer_id;

-- Avg ,Total units and Total revenue
select product_category,
avg(price_per_unit) as avg_price,
sum(quantity) as total_units,
sum(revenue) as total_revenue
from retail_sales
group by	product_category
order by total_revenue desc;

-- Monthly sales for every year
select year(date) as year,
month(date) as month,
sum(revenue) as monthly_sales
from retail_sales
group by year,month
order by year,month;






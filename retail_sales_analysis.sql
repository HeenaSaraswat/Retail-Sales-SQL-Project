Create database retail_sales;
use retail_sales;
create table sales_data(Transaction_iD int ,
purchase_date text ,
Customer_id text ,
Gender text ,
Age int ,
Product_cat text ,
Quantity int ,
Price int ,
Total_Amount int);

select * from sales_data limit 10;

-- 1. total sales by gender
select gender , sum(Total_Amount) as gender_based
from sales_data 
group by gender;

-- 2. which age group spend the most 
select age , sum(Total_Amount) as age_based
from sales_data  
group by age
order by age_based desc;

 -- 3. Top 5 best selling product categories
select Product_cat , sum(Total_Amount) as cat_based
from sales_data  
group by Product_cat
order by cat_based desc limit 5;

-- 4. count of order per category
select Product_cat , count(*) as total_orders
from sales_data
group by product_cat;


-- 5. Monthly sales trend
SELECT month(purchase_date) AS month, 
SUM(total_amount) AS monthly_revenue
FROM sales_data
GROUP BY purchase_date
ORDER BY purchase_date;

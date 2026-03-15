Create table zepto(
sku_id SERIAL Primary KEy,
category Varchar (120),
name varchar(150) NOT NULL,
mrp NUMERIC(8,2),
discountpercent NUMERIC(5,2),
availableQuantity INTEGER,
DiscountedSellingPrice Numeric(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);

-- Data Exploration
-- Count of rows
SELECT count(*) from zepto;

-- Sample Data
Select * from zepto
limit 10;

--Null Values
Select * from zepto
where name is null
or
category is null
or
mrp is null
or
discountpercent is null
or
availableQuantity is null
or
DiscountedSellingPrice is null
or
weightInGms is null
or
outOfStock is null
or
quantity is null;

--Different product categories
Select Distinct category from zepto
order by category;

-- Product in stock vu out out of stock
select outOfStock, Count(sku_id)
from zepto
group by outOfStock;

--product names present multiple times
select name, count(sku_id) as "NUmber of sku"
from zepto 
group by name
having count(sku_id)>1
order by count(sku_id) DESC;


--Data cleaning

--product with price =0
select *
from zepto
where mrp=0 or DiscountedSellingPrice=0;

Delete From zepto
where  mrp=0;

---convert paise to rupees
Update Zepto
SET mrp=mrp/100.0,
DiscountedSellingPrice =DiscountedSellingPrice/100.0;

select mrp,DiscountedSellingPrice from zepto;


--Q1. Find the top 10 best-value products based on the discount percentage.
select distinct name, mrp, discountpercent from zepto
order by discountpercent desc
limit 10;


--Q2.What are the Products with High MRP but Out of Stock
select distinct name ,mrp from zepto
where outOfStock = True and mrp >300
order by mrp Desc;


--Q3.Calculate Estimated Revenue for each category
select  category, sum(DiscountedSellingPrice *availableQuantity) as total_revenue
from zepto
group by category
order by total_revenue;

--Q4. Find all products where MRP is greater than 500 and discount is less than 10%.
select distinct name ,mrp , discountpercent
from zepto
where mrp>500 and discountpercent <10
order by mrp desc, discountpercent desc;

--Q5. Identify the top 5 categories offering the highest average discount percentage.
select distinct category ,round(avg(discountpercent),2) as avg_discountpercent
from zepto 
group by category
order by avg_discountpercent desc
limit 5;

--Q6. Find the price per gram for products above 100g and sort by best value.
select distinct name , DiscountedSellingPrice, round(DiscountedSellingPrice/weightInGms,2) as price_per_gram
from zepto
where weightInGms >= 100
order by price_per_gram;

--Q7.Group the products into categories like Low, Medium, Bulk.
select distinct name ,weightIngms,
case when weightIngms <1000 then 'Low'
	when weightIngms < 5000 then 'Medium'
	else 'Bulk'
	end as weight_category
from zepto;

--Q8. What is the Total Inventory Weight Per Category
select category ,sum (weightIngms * availableQuantity) as total_weight
from Zepto 
group by category
order by total_weight ;
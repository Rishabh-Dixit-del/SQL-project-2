--- Database Created ----
Create database SQL_Project_2


----- Table created for dataset ----

Create table Retail_Sales 
					(	transactions_id int primary key,	
						sale_date date,	
						sale_time time,	
						customer_id int,	
						gender varchar(15),
						age int,
						category varchar(15),
						quantiy int,
						price_per_unit float,	
						cogs float,
						total_sale float
					)


---- Imported Raw Csv Data -------

Bulk insert Retail_Sales
from 'D:\OneDrive - Libas\Documents\Sql\Project 2\SQL - Retail Sales Analysis_utf .csv'
with 
	(	FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		ROWTERMINATOR = '0x0a'
	)

---- CHecking if our data conatin null value in any column------------


Select * from Retail_Sales
where sale_date is null or 
		sale_time is null or 
		customer_id is null or 
		gender is null or 
		age is null or 
		category is null or 
		quantiy is null or 
		price_per_unit is null or
		cogs is null or
		total_sale is null



---- Deleting the null values from data set ---------------
delete from Retail_Sales
where sale_date is null or 
		sale_time is null or 
		customer_id is null or 
		gender is null or 
		age is null or 
		category is null or 
		quantiy is null or 
		price_per_unit is null or
		cogs is null or
		total_sale is null



---- Data Exploration starts from here --------------------

--- Q1 how many sales do we have ?
select count(*) as 'Total Sales' from Retail_Sales

--- Q2 How many unique customer do we have? 

select  count(distinct customer_id) as 'Total Customer' from Retail_Sales

--- Q3 How many unique Category do we have?
select  distinct category as 'Category' from Retail_Sales


--------- Q4 Write a sql query to find the all columns for sales made on 2022-11-05 -------
select * from Retail_Sales  where sale_date ='2022-11-05'


---- Q5 write a sql query to retrive all records where the category is Clothing and quantity sold is more than 4 in the month of nov-22

select * from Retail_Sales 
where category='clothing' and quantiy>=4 and cast(sale_date as date) between '2022-11-01' and '2022-11-30';


---- Q6 write a sql query to find the total sales for each category---------
Select category, sum(total_sale) as'Total Sales' , count(quantiy) as 'No of Orders' from Retail_Sales Group by category


---- Q7 write a sql query to find the avg age of customers who purchased item from beauty category ---------

select avg(age) from Retail_Sales
where category='Beauty'


------------- Q8 write a sql query to find the all sales transection where the total_salesis greater then 1000. ---------
select * from Retail_Sales
where total_sale>1000



----------------- Q9 write a Sql query to find the total number of (transcetion_id) made by each gender in each caregory--------
select category,gender, count(transactions_id) as 'Total_Transection' from Retail_Sales 
group by category, gender


-------------- Q10 write a sql query to find the average sales for each month, find the out best selling month in each year ---------
select Sales_Year,Sales_Month,AVG_Sales from 

		(Select 
			YEAR(sale_Date) as 'Sales_Year', 
			MONTH(sale_date) as 'Sales_Month', 
			round(avg(total_sale),0) as 'AVG_Sales' ,
			rank() over( partition by YEAR(sale_Date) order by round(avg(total_sale),0) desc) as rank
			from Retail_Sales
		Group by YEAR(sale_Date), MONTH(sale_date)) as t1  where t1.rank =1


-------------- Q11 write a Sql query to find the top 5 customer based on the highest total sales ----------------

select top 5 customer_id as 'Customer_ID', sum(total_sale) as 'Total_Sales'from Retail_Sales
group by customer_id
order by sum(total_sale) desc


--------------Q12  write a sql query to find the number of unique customer who purchased items from each category -------------

select count(distinct customer_id) as 'Count of Customer', category  from Retail_Sales
group by category;


--------------Q13 write a sql query to create each shift and number of orders (Example <=12, Afternoon between 12 & 17 , Evening >17)
with Hourly_sale As
(
	select *,
		case 
			when datepart(HH,sale_time) <12 then 'Morning' 
			when datepart(HH,sale_time) between 12 and 17 then 'Afternoon'
			else 'Evening'
		end as 'Shift'
	from Retail_Sales
)
select Shift as 'Shift', Count(*)  as 'Total Sales' from Hourly_sale
group by Shift

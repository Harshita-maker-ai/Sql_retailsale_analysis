--sql retail sale analysis
create database sqlproject1;
use sqlproject1;

create table Retail_sales(
	transactions_id	int Primary key,
	sale_date date,
	sale_time time,
	customer_id int,
	gender varchar(15),
    age int,
	category varchar(20),
	quantiy int, 
	price_per_unit float,
	cogs float,
	total_sale float
    );
    use sqlproject1;
select * from retail_sales;
select count(*) as total_sale from retail_sales;
--How many customers we have 
select count(distinct customer_id) as total_customers from retail_sales;
--Data analysis and busines key problems
--Q1 Write a sql query to retrieve all sales made on 2022-11-05
select * from retail_sales where Sale_date = '2022-11-05';
--Q2 retrieve all the transactions where category is clothing and quantity is mored than 10
select transactions_id from retail_sales where category='clothing 'and quantity>10;
select category ,sum(quantity) from retail_sales where category='clothing' and sale_date between '2022-11-01' and '2022-11-30';
--Q3 write a sql query to calculate total_sales for each category
select category , sum(total_sale) as net_sale,count(*) as total_orders  from retail_sales group by category;
--Q4 average sales of customer who purchased from beauty category
select category,avg(age) as avg_age,avg(total_sale) as avg_sales from retail_sales where category='Beauty';
--Q5 Write a sql query to find all transactions where the total_sale is greater than 1000
select * from retail_sales where total_sale>1000;
--Q6 write a sql query to find total number of transactions(transaction_id) made by each gender in each category
select category,gender,count(*) as total_transactions  from retail_sales group by category,gender; 
--Q7 write a query to  the average sale for each month find the best selling month each year

select
year,
month,
avg_sale
from
(SELECT
    YEAR(sale_date) AS year,
    MONTH(sale_date) AS month,
    AVG(total_sale) AS avg_sale,
    RANK() OVER (
        PARTITION BY YEAR(sale_date)
        ORDER BY AVG(total_sale) DESC
    ) AS rank_num
FROM retail_sales
GROUP BY
    YEAR(sale_date),
    MONTH(sale_date)) as t1
    where rank_num=1;
    --Q8 find top five customers 
    select
    customer_id,
    sum(total_sale) as total_sales
    from retail_sales
    group by 1
    order by 2 desc limit 5;
    --Q9 write a sql query to find the number of unique customers who purchased items from each category
    select category,
    count(distinct customer_id) as unique_customers
    from retail_sales
    group by category;
    --Q10 write a sql query to create each sh9ift and number of orders(example morning<=12,afternoon between 12 and 17 ,evening>17.
    with hourly_sale
    as 
    (select *,
    case 
    when hour(sale_time) <12 
    then 'Morning'
    when hour(sale_time)  between 12 and 17
    then 'afternoon'
    else
    'evening'
    end as shift
    from retail_sales)
    select shift,count(*) as total_orders
    from hourly_sale
    group by shift;
    --END OF PROJECT--
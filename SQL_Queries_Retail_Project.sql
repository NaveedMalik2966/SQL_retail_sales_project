
SELECT * FROM public.retail_sales_table
-- FINDING NULL VALUES IN THE DATASET
select *
from public.retail_sales_table
where 
	transactions_id IS NULL
	OR
	sale_date IS NULL
	OR
	sale_time IS NUll
	OR
	customer_id IS NULL
	OR
	gender IS NULL
	OR
	category IS NULL
	or
	quantiy IS NULL
	OR
	price_per_unit IS NULL
	OR
	cogs IS NULL
	OR
	total_sale IS NULL
-- DELETING NULL VALUES FROM THE DATASET
DELETE FROM public.retail_sales_table
where 
	transactions_id IS NULL
	OR
	sale_date IS NULL
	OR
	sale_time IS NUll
	OR
	customer_id IS NULL
	OR
	gender IS NULL
	OR
	category IS NULL
	or
	quantiy IS NULL
	OR
	price_per_unit IS NULL
	OR
	cogs IS NULL
	OR
	total_sale IS NULL
-- CHECKING RECORD COUNT 
SELECT COUNT(*)
FROM public.retail_sales_table

-- Data Exploration
--How many sales we have?
SELECT COUNT(*)as Total_Sales
FROM retail_sales_table

-- How many unique customers do we have?
SELECT COUNT(DISTINCT(customer_id)) as Total_Customers
FROM retail_sales_table

-- How many unique categories do we have?
SELECT COUNT(DISTINCT(category)) as Total_Categories
FROM retail_sales_table
-- Name of Categories?
SELECT DISTINCT(category)
FROM retail_sales_table

-- MAIN DATA ANALYSIS FOR BUSINESS KEY PROBLEMS AND ANSWERS
-- The following SQL queries were developed to answer specific business questions:

-- 1. **Retrieve all columns for sales made on '2022-11-05**
SELECT *
FROM retail_sales_table
where sale_date = '2022-11-05'

-- 2. **Retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022**
SELECT 
  *
FROM retail_sales_table
WHERE 
    category = 'Clothing'
    AND 
    TO_CHAR(sale_date, 'YYYY-MM') = '2022-11'
    AND
    quantiy >= 4
-- 3. **Calculate the total sales (total_sale) for each category.**:
SELECT category,
SUM(total_sale) as Net_Sales,
COUNT(*) as total_orders
from retail_sales_table
GROUP BY category

-- 4. **Find the average age of customers who purchased items from the 'Beauty' category.**:
SELECT 
	round(AVG (age),2) as Average_Age
FROM retail_sales_table
where category ='Beauty'
-- 5. **Find all transactions where the total_sale is greater than 1000.**:
SELECT * FROM retail_sales_table
WHERE total_sale > 1000

-- 6. **Find the total number of transactions (transaction_id) made by each gender in each category.**:
SELECT
	gender,
	category,
	COUNT(*) as Total_Transactions
FROM retail_sales_table
GROUP BY gender,category
ORDER BY 1

-- 7. **Calculate the average sale for each month. Find out best selling monthin each year**:
SELECT 	
       year,
       month,
       avg_sale
FROM 
(    
SELECT 
    EXTRACT(YEAR FROM sale_date) as year,
    EXTRACT(MONTH FROM sale_date) as month,
    AVG(total_sale) as avg_sale,
    RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) as rank
FROM retail_sales_table
GROUP BY 1, 2
) as t1
WHERE rank = 1

-- 8. **Find the top 5 customers based on the highest total sales **:
SELECT 
	sum(total_sale) as Highest_Sale,
	customer_id
from retail_sales_table
group by customer_id
ORDER BY 1 DESC
LIMIT 5

-- 9. **Find the number of unique customers who purchased items from each category.**:
SELECT 
	category,
	COUNT(distinct customer_id)as Unique_customer_id
from retail_sales_table
GROUP BY category

-- 10. **Create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)**
WITH hourly_sale
AS
(
SELECT *,
    CASE
        WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END as shift
FROM retail_sales_table
)
SELECT 
    shift,
    COUNT(*) as total_orders    
FROM hourly_sale
GROUP BY shift
ORDER BY total_orders DESC
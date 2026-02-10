# Retail Sales Analysis SQL Project

## Project Overview

**Project Title**: Retail Sales Analysis  
**Database**: `SQL_PROJECT_RETAIL`

This project is designed to demonstrate SQL skills and techniques typically used by data analysts to explore, clean, and analyze retail sales data. The project involves setting up a retail sales database, performing exploratory data analysis (EDA), and answering specific business questions through SQL queries. This project is ideal for those who are starting their journey in data analysis and want to build a solid foundation in SQL.

## Objectives

1. **Set up a retail sales database**: Create and populate a retail sales database with the provided sales data.
2. **Data Cleaning**: Identify and remove any records with missing or null values.
3. **Exploratory Data Analysis (EDA)**: Perform basic exploratory data analysis to understand the dataset.
4. **Business Analysis**: Use SQL to answer specific business questions and derive insights from the sales data.

## Project Structure

### 1. Database Setup

- **Database Creation**: The project starts by creating a database named `SQL_PROJECT_RETAIL`.
- **Table Creation**: A table named `retail_sales_table` is created to store the sales data. The table structure includes columns for transaction ID, sale date, sale time, customer ID, gender, age, product category, quantity sold, price per unit, cost of goods sold (COGS), and total sale amount.

```sql
CREATE DATABASE SQL_PROJECT_RETAIL;

CREATE TABLE retail_sales_table
(
    transactions_id INT PRIMARY KEY,
    sale_date DATE,	
    sale_time TIME,
    customer_id INT,	
    gender VARCHAR(10),
    age INT,
    category VARCHAR(35),
    quantity INT,
    price_per_unit FLOAT,	
    cogs FLOAT,
    total_sale FLOAT
);
```

### 2. Data Exploration & Cleaning

- **Record Count**: Determine the total number of records in the dataset.
- **Customer Count**: Find out how many unique customers are in the dataset.
- **Category Count**: Identify all unique product categories in the dataset.
- **Null Value Check**: Check for any null values in the dataset and delete records with missing data.

```sql
SELECT COUNT(*) FROM retail_sales_table;
SELECT COUNT(DISTINCT customer_id) FROM retail_sales_table;
SELECT DISTINCT category FROM retail_sales_table;
```sql
SELECT * FROM retail_sales_table
WHERE 
    sale_date IS NULL OR sale_time IS NULL OR customer_id IS NULL OR 
    gender IS NULL OR age IS NULL OR category IS NULL OR 
    quantity IS NULL OR price_per_unit IS NULL OR cogs IS NULL;
```sql
DELETE FROM retail_sales_table
WHERE 
    sale_date IS NULL OR sale_time IS NULL OR customer_id IS NULL OR 
    gender IS NULL OR age IS NULL OR category IS NULL OR 
    quantity IS NULL OR price_per_unit IS NULL OR cogs IS NULL;
```

### 3. Data Analysis & Findings

MAIN DATA ANALYSIS FOR BUSINESS KEY PROBLEMS AND ANSWERS
The following SQL queries were developed to answer specific business questions:

1. **Retrieve all columns for sales made on '2022-11-05**
```sql
SELECT *
FROM retail_sales_table
where sale_date = '2022-11-05'

2. **Retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022**
```sql
SELECT 
  *
FROM retail_sales_table
WHERE 
    category = 'Clothing'
    AND 
    TO_CHAR(sale_date, 'YYYY-MM') = '2022-11'
    AND
    quantiy >= 4
3. **Calculate the total sales (total_sale) for each category.**:
```sql
SELECT category,
	SUM(total_sale) as Net_Sales,
	COUNT(*) as total_orders
from retail_sales_table
GROUP BY category

4. **Find the average age of customers who purchased items from the 'Beauty' category.**:
```sql
SELECT 
	round(AVG (age),2) as Average_Age
FROM retail_sales_table
where category ='Beauty'

5. **Find all transactions where the total_sale is greater than 1000.**:
```sql
SELECT * FROM retail_sales_table
WHERE total_sale > 1000

6. **Find the total number of transactions (transaction_id) made by each gender in each category.**:
```sql
SELECT
	gender,
	category,
	COUNT(*) as Total_Transactions
FROM retail_sales_table
GROUP BY gender,category
ORDER BY 1

7. **Calculate the average sale for each month. Find out best selling monthin each year**:
```sql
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

8. **Find the top 5 customers based on the highest total sales **:
```sql
SELECT 
	sum(total_sale) as Highest_Sale,
	customer_id
from retail_sales_table
group by customer_id
ORDER BY 1 DESC
LIMIT 5

9. **Find the number of unique customers who purchased items from each category.**:
```sql
SELECT 
	category,
	COUNT(distinct customer_id)as Unique_customer_id
from retail_sales_table
GROUP BY category

10. **Create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)**
```sql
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

## Findings

- **Customer Demographics**: The dataset includes customers from various age groups, with sales distributed across different categories such as Clothing and Beauty.
- **High-Value Transactions**: Several transactions had a total sale amount greater than 1000, indicating premium purchases.
- **Sales Trends**: Monthly analysis shows variations in sales, helping identify peak seasons.
- **Customer Insights**: The analysis identifies the top-spending customers and the most popular product categories.

## Reports

- **Sales Summary**: A detailed report summarizing total sales, customer demographics, and category performance.
- **Trend Analysis**: Insights into sales trends across different months and shifts.
- **Customer Insights**: Reports on top customers and unique customer counts per category.

### File Structure Section
├── SQL - Retail Sales Analysis_utf .csv  # Raw data
├── SQL_Queries_Retail_Project.sql        # Business logic queries
└── README.md                             # Project documentation

## Conclusion

This project serves as a comprehensive introduction to SQL for data analysts, covering database setup, data cleaning, exploratory data analysis, and business-driven SQL queries. The findings from this project can help drive business decisions by understanding sales patterns, customer behavior, and product performance.

## How to Use

1. **Clone the Repository**: Clone this project repository from GitHub.
2. **Set Up the Database**: Run the SQL scripts provided in the `database_setup.sql` file to create and populate the database.
3. **Explore and Modify**: Feel free to modify the queries to explore different aspects of the dataset or answer additional business questions.

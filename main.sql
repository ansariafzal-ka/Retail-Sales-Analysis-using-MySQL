USE retail_sales_analysis_project;
CREATE DATABASE IF NOT EXISTS retail_sales_analysis_project;
CREATE TABLE IF NOT EXISTS retail_sales (
	transactions_id INT PRIMARY KEY,
    sale_date DATE,
	sale_time TIME,
    customer_id INT,
    gender VARCHAR(15), 
    age INT,
    category VARCHAR(15),
    quantity INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
);

-- viewing the data
SELECT *
FROM retail_sales
LIMIT 10;

-- viewing the number of records
SELECT COUNT(*)
FROM retail_sales;

-- checking for null values
SELECT *
FROM retail_sales
WHERE transactions_id IS NULL 
	OR
	sale_date IS NULL 
    OR
	sale_time IS NULL 
    OR
	customer_id IS NULL 
    OR
	gender IS NULL 
    OR
	age IS NULL 
    OR
	category IS NULL 
    OR
	quantity IS NULL 
    OR
	price_per_unit IS NULL 
    OR
	cogs IS NULL 
    OR
	total_sale IS NULL;

-- Data exploration

-- No. of sales
SELECT COUNT(*) AS total_sales 
FROM retail_sales;

-- No. of unique customers
SELECT COUNT(DISTINCT customer_id) AS customer_count
FROM retail_sales;

-- No. of unique category
SELECT DISTINCT category
FROM retail_sales;

-- Data Analysis

-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 3 in the month of Nov-2022
SELECT *
FROM retail_sales
WHERE category = 'Clothing' AND quantity > 3 AND YEAR(sale_date) = 2022 AND MONTH(sale_date) = 11;

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
SELECT category, SUM(total_sale) AS net_sale, COUNT(*) AS total_orders
FROM retail_sales
GROUP BY category;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
SELECT AVG(age) AS avg_age
FROM retail_sales
WHERE category = 'Beauty';

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
SELECT *
FROM retail_sales
WHERE total_sale > 1000;

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
SELECT category, gender, COUNT(transactions_id)
FROM retail_sales
GROUP BY category, gender
ORDER BY category;

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
SELECT YEAR(sale_date) AS sale_year, MONTH(sale_date) AS sale_month, AVG(total_sale) AS avg_monthly_sale
FROM retail_sales
GROUP BY sale_year, sale_month
ORDER BY sale_year, avg_monthly_sale DESC;

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
SELECT customer_id, SUM(total_sale) as total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
SELECT category, COUNT(DISTINCT customer_id)
FROM retail_sales
GROUP BY category;
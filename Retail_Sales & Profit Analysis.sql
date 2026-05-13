CREATE DATABASE RetailIQ_DB;
USE RetailIQ_DB;
# Create Table
CREATE TABLE retail_sales (
    Order_ID VARCHAR(20),
    Order_Date DATE,
    Customer_Name VARCHAR(100),
    Region VARCHAR(50),
    Segment VARCHAR(50),
    Category VARCHAR(50),
    Product_Name VARCHAR(100),
    Sales DECIMAL(10,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(10,2),
    Ship_Mode VARCHAR(50)
);
show tables;
# Display All Records
SELECT * FROM retail_sales;
# Count Total Records
SELECT COUNT(*) AS Total_Records
FROM retail_sales;
# Data Cleaning in MySQL
                 # Step 1 — Check Null Values
SELECT *
FROM retail_sales
WHERE Sales IS NULL
   OR Profit IS NULL
   OR Category IS NULL;
			    # Step 2 — Check Duplicate Records
SELECT Order_ID,
       COUNT(*) AS duplicate_count
FROM retail_sales
GROUP BY Order_ID
HAVING COUNT(*) > 1;
				# Step 3 — Remove Duplicates
DELETE r1
FROM retail_sales r1
JOIN retail_sales r2
ON r1.Order_ID = r2.Order_ID
AND r1.Sales > r2.Sales;
				# Step 4 — Check Negative Values
SELECT *
FROM retail_sales
WHERE Sales < 0
   OR Profit < 0;
				# Step 5 — Standardize Category Names
set sql_safe_updates=0;
UPDATE retail_sales
SET Category = 'Office Supplies'
WHERE Category = 'Office supplies';
				# Step 6 — Check Distinct Values
SELECT DISTINCT Region
FROM retail_sales;

SELECT DISTINCT Segment
FROM retail_sales;
				# Step 7 — Data Type Validation
DESCRIBE retail_sales;
# Data Exploration Using SQL
	# 1. Total Sales
    SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales;
	# 2. Total Profit
    SELECT ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales;
	# 3. Total Orders
    SELECT COUNT(Order_ID) AS Total_Orders
FROM retail_sales;
	# 4. Average Sales
    SELECT ROUND(AVG(Sales),2) AS Average_Sales
FROM retail_sales;
	# 5. Top Performing Region
    SELECT Region,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales
GROUP BY Region
ORDER BY Total_Sales DESC;
	# 6. Profit by Region
    SELECT Region,
       ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales
GROUP BY Region
ORDER BY Total_Profit DESC;
	# 7. Category Performance
    SELECT Category,
       ROUND(SUM(Sales),2) AS Sales,
       ROUND(SUM(Profit),2) AS Profit
FROM retail_sales
GROUP BY Category;
	# 8. Customer Segment Analysis
    SELECT Segment,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales
GROUP BY Segment;
	# 9. Monthly Sales Trend
    SELECT MONTH(Order_Date) AS Month_Number,
       ROUND(SUM(Sales),2) AS Monthly_Sales
FROM retail_sales
GROUP BY MONTH(Order_Date)
ORDER BY Month_Number;
	# 10. Discount Impact Analysis
    SELECT Discount,
       ROUND(AVG(Profit),2) AS Avg_Profit
FROM retail_sales
GROUP BY Discount
ORDER BY Discount;
	# 11. Top 10 Products by Sales
    SELECT Product_Name,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 10;
	# 12. Shipping Mode Analysis
    SELECT Ship_Mode,
       COUNT(*) AS Total_Orders
FROM retail_sales
GROUP BY Ship_Mode;
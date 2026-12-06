
-- A.	KPI’S
-- 1.	Total Revenue

SELECT CAST(SUM(transaction_qty*unit_price) AS DECIMAL(10,2)) AS total_revenue FROM Coffee_Shop_Sales

 
-- 2.	Total Transactions
SELECT COUNT(DISTINCT(transaction_id)) AS TOTAL_TRANSACTIONS FROM Coffee_Shop_Sales

 

-- 3.	Total Products Sold

SELECT SUM(transaction_qty) AS TOTAL_PRODUCTS_SOLD FROM Coffee_Shop_Sales


 

-- 4.	Average transaction Value

SELECT CAST(SUM(transaction_qty*unit_price)/ COUNT(DISTINCT(transaction_id)) AS DECIMAL(10,2)) AS AVG_TRANSACTION_VALUE FROM Coffee_Shop_Sales

 

-- 5.	Average Items Per Transaction 

SELECT CAST(CAST(SUM(transaction_qty) AS DECIMAL(10,2))  /COUNT(DISTINCT(transaction_id)) AS DECIMAL(10,2)) AS AVG_ITEMS_PER_TRANSACTION FROM Coffee_Shop_Sales


	 

-- 6.	Total Stores
SELECT COUNT(DISTINCT store_id) AS TOTAL_STORES FROM Coffee_Shop_Sales

 



-- B.	ANALYSIS AND VISUALIZATION
-- 1.	Daily Sales Trend

SELECT DATENAME(DW,transaction_date) AS ORDER_TIME,CAST(SUM(transaction_qty*unit_price) AS DECIMAL(10,2)) AS total_revenue FROM Coffee_Shop_Sales
GROUP BY DATENAME(DW,transaction_date)
ORDER BY total_revenue DESC

 

-- 2.	Hourly Sales Trend

SELECT DATEPART(HOUR,transaction_time) AS ORDER_TIME,CAST(SUM(transaction_qty*unit_price) AS DECIMAL(10,2)) AS total_revenue FROM Coffee_Shop_Sales
GROUP BY DATEPART(HOUR,transaction_time)
ORDER BY total_revenue DESC

  

-- 3.	Monthly Sales Trend
SELECT
    DATENAME(MONTH, transaction_date) AS MONTH_NAME,
    CAST(SUM(transaction_qty * unit_price) AS DECIMAL(10,2)) AS total_revenue
FROM Coffee_Shop_Sales
GROUP BY DATENAME(MONTH, transaction_date)
ORDER BY total_revenue


 

-- 4.	Sales by Product Category
SELECT product_category, CAST(SUM(transaction_qty*unit_price) AS DECIMAL(10,2)) As Sales FROM Coffee_Shop_Sales
GROUP BY product_category
ORDER BY Sales

 

-- 5.	Sales by Store Location
SELECT store_location, CAST(SUM(transaction_qty*unit_price) AS DECIMAL(10,2)) As Sales FROM Coffee_Shop_Sales
GROUP BY store_location
ORDER BY Sales
 

-- 6.	Top 5 best selling products
SELECT TOP 5 product_detail,sum(transaction_qty) AS total_quantity_sold FROM Coffee_Shop_Sales
GROUP BY product_detail
ORDER BY total_quantity_sold DESC

 

-- 7.	Bottom 5 Worst Selling Products
SELECT TOP 5 product_detail,sum(transaction_qty) AS total_quantity_sold FROM Coffee_Shop_Sales
GROUP BY product_detail
ORDER BY total_quantity_sold ASC

 

-- 8.	Revenue Per Store Location
SELECT store_location,CAST(SUM(transaction_qty*unit_price) AS DECIMAL(10,2)) AS total_revenue FROM Coffee_Shop_Sales
GROUP BY store_location
ORDER BY total_revenue DESC

 


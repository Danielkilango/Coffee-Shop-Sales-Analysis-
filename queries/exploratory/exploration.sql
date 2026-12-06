USE [COFFEE DB];
GO
SELECT * FROM Coffee_Shop_Sales

-- First 10 records
SELECT TOP 10 * FROM Coffee_Shop_Sales;

-- Total records
SELECT COUNT(*) AS Total_Records FROM Coffee_Shop_Sales;

-- check for duplicates
SELECT transaction_id,COUNT(*) AS Duplicate_count FROM Coffee_Shop_Sales GROUP BY transaction_id
HAVING COUNT(*) > 1;

--Check for missing values

-- Null transaction Id
SELECT COUNT(*) AS null_transaction_id FROM Coffee_Shop_Sales WHERE transaction_id IS NULL;

-- Null transaction date
SELECT COUNT(*) AS null_transaction_date FROM Coffee_Shop_Sales WHERE transaction_date IS NULL;

-- Null transaction time
SELECT COUNT(*) AS null_transaction_time FROM Coffee_Shop_Sales WHERE transaction_time IS NULL;

-- Null transaction quantity
SELECT COUNT(*) AS null_transaction_quantity FROM Coffee_Shop_Sales WHERE transaction_qty IS NULL;

-- Null store id
SELECT COUNT(*) AS null_store_id FROM Coffee_Shop_Sales WHERE store_id IS NULL;

-- Null store location
SELECT COUNT(*) AS null_store_location FROM Coffee_Shop_Sales WHERE store_location IS NULL;

-- Null product id
SELECT COUNT(*) AS null_product_id FROM Coffee_Shop_Sales WHERE product_id IS NULL;

-- Null unit price
SELECT COUNT(*) AS null_unit_price FROM Coffee_Shop_Sales WHERE unit_price IS NULL;

-- Null product category
SELECT COUNT(*) AS null_product_category FROM Coffee_Shop_Sales WHERE product_category IS NULL;

-- Null product type
SELECT COUNT(*) AS null_product_type FROM Coffee_Shop_Sales WHERE product_type IS NULL;

-- check for invalid qty
SELECT * FROM Coffee_Shop_Sales WHERE transaction_qty <= 0;

-- check for invalid prices
SELECT * FROM Coffee_Shop_Sales WHERE transaction_qty <= 0;
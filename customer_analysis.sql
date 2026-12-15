-- Customer Data Analysis Project

USE customer_analysis;

-- 1. View all customers
SELECT * FROM customers;

-- 2. Total Revenue
SELECT SUM(Order_Amount) AS Total_Revenue
FROM customers;

-- 3. Average Order Amount
SELECT AVG(Order_Amount) AS Average_Order_Amount
FROM customers;

-- 4. Highest Order Amount
SELECT MAX(Order_Amount) AS Highest_Order_Amount
FROM customers;

-- 5. Lowest Order Amount
SELECT MIN(Order_Amount) AS Lowest_Order_Amount
FROM customers;

-- 6. Total Customers
SELECT COUNT(*) AS Total_Customers
FROM customers;

-- 7. Gender-wise Customer Count
SELECT Gender, COUNT(*) AS Customer_Count
FROM customers
GROUP BY Gender;

-- 8. City-wise Customer Count
SELECT City, COUNT(*) AS Customer_Count
FROM customers
GROUP BY City;

-- 9. Category-wise Revenue
SELECT Product_Category, SUM(Order_Amount) AS Total_Revenue
FROM customers
GROUP BY Product_Category;

-- 10. Payment Method-wise Order Count
SELECT Payment_Method, COUNT(*) AS Order_Count
FROM customers
GROUP BY Payment_Method;

-- 11. Month-wise Revenue
SELECT
    MONTHNAME(Purchase_Date) AS Month,
    SUM(Order_Amount) AS Total_Revenue
FROM customers
GROUP BY MONTH(Purchase_Date), MONTHNAME(Purchase_Date)
ORDER BY MONTH(Purchase_Date);

-- 12. Correct Purchase Dates
UPDATE customers
SET Purchase_Date = CASE Customer_ID
    WHEN 1001 THEN '2026-01-05'
    WHEN 1002 THEN '2026-01-08'
    WHEN 1003 THEN '2026-01-12'
    WHEN 1004 THEN '2026-01-15'
    WHEN 1005 THEN '2026-02-02'
    WHEN 1006 THEN '2026-02-10'
    WHEN 1007 THEN '2026-02-18'
    WHEN 1008 THEN '2026-03-01'
    WHEN 1009 THEN '2026-03-12'
    WHEN 1010 THEN '2026-03-20'
END
WHERE Purchase_Date = '0000-00-00';

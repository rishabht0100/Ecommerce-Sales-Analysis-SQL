-- ==========================================================
-- PROJECT: E-commerce Sales Performance Analysis
-- AUTHOR: Rishabh Tiwari
-- TOOL: MySQL
-- ==========================================================

-- 1. SALES OVERVIEW: Total Revenue & Orders
-- This provides a high-level summary of the entire year
SELECT 
    COUNT(Order_Id) AS Total_Orders,
    SUM(Amount) AS Total_Revenue,
    ROUND(AVG(Amount), 2) AS Average_Order_Value
FROM Cleaned_Data;

-- 2. MONTHLY PERFORMANCE
-- Analyzing which month generated the most revenue
SELECT mahina, SUM(Amount) as Monthly_Revenue, COUNT(Order_Id) as Order_Count
FROM Cleaned_Data
GROUP BY mahina
ORDER BY Monthly_Revenue DESC;

-- 3. CUSTOMER SEGMENTATION
-- Classifying customers based on their total spending
SELECT Cust_Id, SUM(Amount) as Total_Spent,
CASE 
    WHEN SUM(Amount) > 2000 THEN 'Premium'
    WHEN SUM(Amount) BETWEEN 1000 AND 2000 THEN 'Gold'
    ELSE 'Silver'
END AS Customer_Tag
FROM Cleaned_Data
GROUP BY Cust_Id
ORDER BY Total_Spent DESC;

-- 4. TOP PERFORMING CATEGORIES
-- Identifying which product categories are most popular
SELECT Category, SUM(Amount) as Revenue, COUNT(Order_Id) as Orders
FROM Cleaned_Data
GROUP BY Category
ORDER BY Revenue DESC;

-- 5. STATE-WISE ANALYSIS (Top 5 States)
SELECT Ship_State, SUM(Amount) as State_Revenue
FROM Cleaned_Data
GROUP BY Ship_State
ORDER BY State_Revenue DESC
LIMIT 5;

-- 6. ADVANCED: Ranking Top Customers per Category
WITH Category_Ranking AS (
    SELECT Category, Cust_Id, SUM(Amount) as Total_Amount,
    RANK() OVER(PARTITION BY Category ORDER BY SUM(Amount) DESC) as Sales_Rank
    FROM Cleaned_Data
    GROUP BY Category, Cust_Id
)
SELECT * FROM Category_Ranking WHERE Sales_Rank <= 3;
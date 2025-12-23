-- 1. Total sales by category 
SELECT 
	category,
    SUM(Sales) AS Total_Sales
FROM store
GROUP BY 1
ORDER BY 2 DESC;

-- 2. Total profit by region
SELECT 
	Region,
    SUM(Profit)
FROM store
GROUP BY 1
ORDER BY 2 DESC;

-- 3. Top 10 customers by sales 
SELECT 
	Customer_Name,
    SUM(sales)
FROM store
GROUP BY 1
ORDER BY 2 DESC
LIMIT 10;

-- 4. Identify products with negative profit (loss-making items)
SELECT 
	Prouduct_Id,
    Profit
FROM store
WHERE Profit < 0
ORDER BY 2;

-- 5. Correlation between discount and profit (group by discount ranges)
 SELECT 
		CASE
			WHEN Discount BETWEEN 0.00 AND 0.10 THEN '0-10%'
            WHEN Discount BETWEEN 0.11 AND 0.20 THEN '11-20%'
            WHEN Discount BETWEEN 0.21 AND 0.30 THEN '21-30%'
            ELSE 'Above 30%'
		END AS Discount_Range,
		SUM(sales) AS Toatal_Sales,
		SUM(Profit) AS Total_Profit,
        AVG(Profit) AS Avg_Profit
	FROM store
    GROUP BY 1
    ORDER BY 1;
    
-- 6. Profitability by customer segment (Consumer, Corporate, Home Office)
SELECT 
		Segment,
        COUNT(Sales) AS Total_Sales_Number,
        SUM(Profit) AS Total_Profit,
        AVG(Profit) AS Avg_Profit,
        ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS Profit_Margin_Percent
	FROM store
GROUP BY 1
ORDER BY 1;
 
 
-- 7. Build a regression-ready dataset (sales/profit vs. discount, quantity, category, region).
SELECT 
	Order_ID, 
    Prouduct_Id, 
    Category, 
    Region, 
    Quantity, 
    Discount, 
    Sales, 
    Profit,
    ROUND((Profit/Sales)*100,2) AS Profit_Margin_Percent
FROM store;

-- 8.  Forecast monthly sales using SQL window functions (rolling averages).
WITH MonthlySales AS 
( SELECT 
		YEAR(Order_Date) AS Year, 
		MONTH(Order_Date) AS Month, 
		SUM(Sales) AS Total_Sales 
	FROM store 
	GROUP BY YEAR(Order_Date), MONTH(Order_Date) ) 
SELECT 
		Year, 
        Month, 
        Total_Sales, 
        AVG(Total_Sales) OVER ( ORDER BY Year, Month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW ) AS Rolling_Avg_Sales 
	FROM MonthlySales 
    ORDER BY Year, Month;
    
-- 9. Customer lifetime value analysis (aggregate sales/profit per customer across time).
SELECT 
		Customer_ID,
        Customer_Name,
        Segment,
        SUM(sales) AS Total_Sales,
        SUM(Profit) AS Total_Profit,
        COUNT(DISTINCT Order_ID) AS Total_Sales,
        ROUND(SUM(Profit)/NULLIF(SUM(sales),0)*100,2) AS Profit_Margin_Percent,
        MIN(Order_Date) AS First_Purchase_Date,
        MAX(Order_Date) AS Last_Purchase_Date
	FROM store
GROUP BY 1,2,3
ORDER BY Total_Profit DESC;
    



ALTER TABLE store
RENAME COLUMN `Product ID` TO Prouduct_Id ;

SELECT * FROM store;


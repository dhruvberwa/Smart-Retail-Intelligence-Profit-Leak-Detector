USE SmartRetailDB;

-- ==========================================================
-- 1. OVERALL BUSINESS HEALTH (KPIs)
-- ==========================================================
SELECT 
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    SUM(Quantity) AS Total_Units_Sold,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Pct
FROM Superstore_Orders;


-- ==========================================================
-- 2. PROFIT LEAK DETECTOR: Category & Sub-Category Performance
-- (Kaunsi category paisa bana rahi hai aur kaunsi duba rahi hai)
-- ==========================================================
SELECT 
    Category,
    Sub_Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Pct,
    ROUND(AVG(Discount) * 100, 2) AS Avg_Discount_Pct
FROM Superstore_Orders
GROUP BY Category, Sub_Category
ORDER BY Total_Profit ASC; -- Sabse zyada loss wale upar dikhenge


-- ==========================================================
-- 3. DISCOUNT IMPACT ANALYSIS (Main Profit Leak Point)
-- (Kis discount level ke baad company loss mein ja rahi hai?)
-- ==========================================================
SELECT 
    CASE 
        WHEN Discount = 0 THEN '0% (No Discount)'
        WHEN Discount > 0 AND Discount <= 0.20 THEN '1% - 20% (Low)'
        WHEN Discount > 0.20 AND Discount <= 0.40 THEN '21% - 40% (Medium)'
        ELSE '41%+ (High Discount)'
    END AS Discount_Slab,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(AVG(Profit), 2) AS Avg_Profit_Per_Order
FROM Superstore_Orders
GROUP BY 
    CASE 
        WHEN Discount = 0 THEN '0% (No Discount)'
        WHEN Discount > 0 AND Discount <= 0.20 THEN '1% - 20% (Low)'
        WHEN Discount > 0.20 AND Discount <= 0.40 THEN '21% - 40% (Medium)'
        ELSE '41%+ (High Discount)'
    END
ORDER BY Avg_Profit_Per_Order DESC;


-- ==========================================================
-- 4. TOP 10 WORST (LOSS-MAKING) PRODUCTS
-- ==========================================================
SELECT TOP 10
    Product_Name,
    Category,
    Sub_Category,
    SUM(Quantity) AS Units_Sold,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Loss,
    ROUND(AVG(Discount) * 100, 2) AS Avg_Discount_Pct
FROM Superstore_Orders
GROUP BY Product_Name, Category, Sub_Category
HAVING SUM(Profit) < 0
ORDER BY Total_Loss ASC;


-- ==========================================================
-- 5. REGION & SEGMENT WISE PROFITABILITY
-- ==========================================================
SELECT 
    Region,
    Segment,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Pct
FROM Superstore_Orders
GROUP BY Region, Segment
ORDER BY Region, Total_Profit DESC;


-- ==========================================================
-- 6. YEAR-OVER-YEAR (YoY) SALES & PROFIT TREND
-- ==========================================================
SELECT 
    YEAR(Order_Date) AS Order_Year,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Pct
FROM Superstore_Orders
GROUP BY YEAR(Order_Date)
ORDER BY Order_Year;

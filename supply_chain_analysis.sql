-- Supply Chain & Delivery Performance Analysis
-- Author: Hemant Sharma | Belfast, UK
-- 1. Overall Business KPIs (Total Orders, Revenue, Profit, Margin %)
SELECT
COUNT(DISTINCT "Order ID") AS Total_Orders,
ROUND(SUM(Sales), 2) AS Total_Revenue,
ROUND(SUM(Profit), 2) AS Total_Profit,
ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Pct
FROM orders;
-- 2. Regional Performance & Profitability Breakdown
SELECT
Region,
COUNT(DISTINCT "Order ID") AS Orders,
ROUND(SUM(Sales), 2) AS Revenue,
ROUND(SUM(Profit), 2) AS Profit,
ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Margin_Pct
FROM orders
GROUP BY Region
ORDER BY Profit DESC;
-- 3. Shipping Mode Volume & Cost/Profit Efficiency
SELECT
"Ship Mode",
COUNT(DISTINCT "Order ID") AS Total_Shipments,
ROUND(AVG(Discount) * 100, 2) AS Avg_Discount_Pct,
ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders
GROUP BY "Ship Mode"
ORDER BY Total_Shipments DESC;
-- 4. Loss-Making Sub-Categories (Root-Cause Variance Analysis)
SELECT
Category,
"Sub-Category",
ROUND(SUM(Sales), 2) AS Revenue,
ROUND(SUM(Profit), 2) AS Profit,
ROUND(AVG(Discount) * 100, 2) AS Avg_Discount_Pct
FROM orders
GROUP BY Category, "Sub-Category"
HAVING SUM(Profit) < 0
ORDER BY Profit ASC;

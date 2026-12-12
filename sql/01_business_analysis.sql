-- =====================================================
-- PROJECT: Food Delivery Analytics
-- Tools: MySQL, Python, Power BI
-- Analysis: SQL Business Analysis
-- Dataset: 100,002 Orders
-- =====================================================

USE food_delivery_analytics;


-- =====================================================
-- 1. TOTAL ORDERS AND REVENUE
-- =====================================================

SELECT
    COUNT(DISTINCT Order_ID) AS Total_Delivered_Orders,
    ROUND(SUM(Total_Price), 2) AS Total_Revenue
FROM orders
WHERE Order_Status = 'Delivered';


-- =====================================================
-- 2. MONTHLY REVENUE ANALYSIS
-- =====================================================

SELECT
    DATE_FORMAT(
        STR_TO_DATE(Order_Time, '%d-%m-%Y %H:%i'),
        '%Y-%m'
    ) AS Order_Month,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(SUM(Total_Price), 2) AS Monthly_Revenue
FROM orders
WHERE Order_Status = 'Delivered'
GROUP BY Order_Month
ORDER BY Order_Month;

-- =====================================================
-- 3. CITY-WISE REVENUE ANALYSIS
-- =====================================================

SELECT
    City,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(SUM(Total_Price), 2) AS Total_Revenue
FROM orders
WHERE Order_Status = 'Delivered'
GROUP BY City
ORDER BY Total_Revenue DESC;


-- =====================================================
-- 4. PAYMENT METHOD ANALYSIS
-- =====================================================

SELECT
    Payment_Method,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(SUM(Total_Price), 2) AS Total_Revenue
FROM orders
WHERE Order_Status = 'Delivered'
GROUP BY Payment_Method
ORDER BY Total_Orders DESC;


-- =====================================================
-- 5. ORDER STATUS ANALYSIS
-- =====================================================

SELECT
    Order_Status,
    COUNT(*) AS Total_Orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders),
        2
    ) AS Order_Percentage
FROM orders
GROUP BY Order_Status
ORDER BY Total_Orders DESC;

-- =====================================================
-- 6. CITY-WISE AVERAGE DELIVERY TIME
-- =====================================================

SELECT
    City,
    COUNT(*) AS Delivered_Orders,
    ROUND(AVG(Delivery_Duration_Minutes), 2) AS Avg_Delivery_Minutes
FROM orders
WHERE Order_Status = 'Delivered'
GROUP BY City
ORDER BY Avg_Delivery_Minutes ASC;


-- =====================================================
-- 7. TRAFFIC IMPACT ANALYSIS
-- =====================================================

SELECT
    Traffic_Level,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Delivery_Duration_Minutes), 2) AS Avg_Delivery_Minutes
FROM orders
WHERE Order_Status = 'Delivered'
GROUP BY Traffic_Level
ORDER BY Avg_Delivery_Minutes DESC;


-- =====================================================
-- 8. DRIVER VEHICLE ANALYSIS
-- =====================================================

SELECT
    Driver_Vehicle,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Delivery_Duration_Minutes), 2) AS Avg_Delivery_Minutes,
    ROUND(SUM(Total_Price), 2) AS Total_Revenue
FROM orders
WHERE Order_Status = 'Delivered'
GROUP BY Driver_Vehicle
ORDER BY Total_Orders DESC;

-- =====================================================
-- 9. DRIVER AVAILABILITY ANALYSIS
-- =====================================================

SELECT
    Driver_Availability,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Delivery_Duration_Minutes), 2) AS Avg_Delivery_Minutes,
    ROUND(SUM(Total_Price), 2) AS Total_Revenue
FROM orders
WHERE Order_Status = 'Delivered'
GROUP BY Driver_Availability
ORDER BY Total_Orders DESC;


-- =====================================================
-- 10. CUSTOMER PURCHASE BEHAVIOR
-- =====================================================

SELECT
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Order_Count = 1 THEN 1 ELSE 0 END) AS One_Time_Customers,
    SUM(CASE WHEN Order_Count > 1 THEN 1 ELSE 0 END) AS Repeat_Customers
FROM (
    SELECT
        User_ID,
        COUNT(DISTINCT Order_ID) AS Order_Count
    FROM orders
    WHERE Order_Status = 'Delivered'
    GROUP BY User_ID
) AS Customer_Orders;

-- =====================================================
-- 11. TOP 10 CUSTOMERS BY REVENUE
-- =====================================================

SELECT
    User_ID,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(SUM(Total_Price), 2) AS Total_Revenue
FROM orders
WHERE Order_Status = 'Delivered'
GROUP BY User_ID
ORDER BY Total_Revenue DESC
LIMIT 10;


-- =====================================================
-- 12. FOOD ITEM PERFORMANCE ANALYSIS
-- =====================================================

SELECT
    Item_Name,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(SUM(Total_Price), 2) AS Total_Revenue
FROM orders
WHERE Order_Status = 'Delivered'
GROUP BY Item_Name
ORDER BY Total_Revenue DESC;

-- =====================================================
-- 13. CITY-WISE CANCELLATION RATE
-- =====================================================

SELECT
    City,
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Order_Status = 'Cancelled' THEN 1 ELSE 0 END)
        AS Cancelled_Orders,
    ROUND(
        SUM(CASE WHEN Order_Status = 'Cancelled' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS Cancellation_Rate
FROM orders
GROUP BY City
ORDER BY Cancellation_Rate DESC;


-- =====================================================
-- 14. PAYMENT METHOD-WISE CANCELLATION RATE
-- =====================================================

SELECT
    Payment_Method,
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Order_Status = 'Cancelled' THEN 1 ELSE 0 END)
        AS Cancelled_Orders,
    ROUND(
        SUM(CASE WHEN Order_Status = 'Cancelled' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS Cancellation_Rate
FROM orders
GROUP BY Payment_Method
ORDER BY Cancellation_Rate DESC;

-- =====================================================
-- 15. VEHICLE-WISE CANCELLATION RATE
-- =====================================================

SELECT
    Driver_Vehicle,
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Order_Status = 'Cancelled' THEN 1 ELSE 0 END)
        AS Cancelled_Orders,
    ROUND(
        SUM(CASE WHEN Order_Status = 'Cancelled' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS Cancellation_Rate
FROM orders
GROUP BY Driver_Vehicle
ORDER BY Cancellation_Rate DESC;


-- =====================================================
-- 16. TRAFFIC-WISE CANCELLATION RATE
-- =====================================================

SELECT
    Traffic_Level,
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Order_Status = 'Cancelled' THEN 1 ELSE 0 END)
        AS Cancelled_Orders,
    ROUND(
        SUM(CASE WHEN Order_Status = 'Cancelled' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS Cancellation_Rate
FROM orders
GROUP BY Traffic_Level
ORDER BY Cancellation_Rate DESC;

-- =====================================================
-- 17. TRAFFIC LEVEL vs ORDER STATUS
-- =====================================================

SELECT
    Traffic_Level,
    Order_Status,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(Delivery_Duration_Minutes), 2)
        AS Avg_Delivery_Minutes
FROM orders
GROUP BY Traffic_Level, Order_Status
ORDER BY Traffic_Level, Order_Status;


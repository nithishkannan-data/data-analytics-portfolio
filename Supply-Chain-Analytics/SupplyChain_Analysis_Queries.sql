
USE SupplyChain_Analytics;

-- Question 1: How many total records are available in the dataset?

SELECT
    COUNT(*) AS Total_Rows
FROM dbo.SupplyChainRaw;


-- Question 2: How many unique orders, customers, and products are available?

SELECT
    COUNT(DISTINCT Order_Id) AS Total_Orders,
    COUNT(DISTINCT Customer_Id) AS Total_Customers,
    COUNT(DISTINCT Product_Card_Id) AS Total_Products
FROM dbo.SupplyChainRaw;


-- Question 3: What is the date range of the orders?

SELECT
    MIN(order_date_DateOrders) AS First_Order_Date,
    MAX(order_date_DateOrders) AS Last_Order_Date
FROM dbo.SupplyChainRaw;


-- Question 4: Are there any duplicate Order Item IDs?

SELECT
    Order_Item_Id,
    COUNT(*) AS Duplicate_Count
FROM dbo.SupplyChainRaw
WHERE Order_Item_Id IS NOT NULL
GROUP BY Order_Item_Id
HAVING COUNT(*) > 1;


-- Question 5: How many missing values exist in important columns?

SELECT
    SUM(CASE WHEN Customer_Zipcode IS NULL THEN 1 ELSE 0 END) AS Missing_Zipcode,
    SUM(CASE WHEN Latitude IS NULL THEN 1 ELSE 0 END) AS Missing_Latitude,
    SUM(CASE WHEN Longitude IS NULL THEN 1 ELSE 0 END) AS Missing_Longitude,
    SUM(CASE WHEN order_date_DateOrders IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Dates
FROM dbo.SupplyChainRaw;


-- Question 6: Are there any negative sales or profit values?

SELECT
    SUM(CASE WHEN Sales_per_customer < 0 THEN 1 ELSE 0 END) AS Negative_Sales,
    SUM(CASE WHEN Benefit_per_order < 0 THEN 1 ELSE 0 END) AS Negative_Profit
FROM dbo.SupplyChainRaw;


-- Question 7: What are the total sales, total profit, total orders, and customers?

SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Order_Profit_Per_Order) AS Total_Profit,
    COUNT(DISTINCT Order_Id) AS Total_Orders,
    COUNT(DISTINCT Customer_Id) AS Total_Customers
FROM dbo.SupplyChainRaw;


-- Question 8: How many orders are there in each order status?

SELECT
    Order_Status,
    COUNT(DISTINCT Order_Id) AS Total_Orders
FROM dbo.SupplyChainRaw
GROUP BY Order_Status
ORDER BY Total_Orders DESC;


-- Question 9: Which product categories generate the highest sales?

SELECT
    Category_Name,
    SUM(Sales) AS Total_Sales
FROM dbo.SupplyChainRaw
GROUP BY Category_Name
ORDER BY Total_Sales DESC;


-- Question 10: Which shipping mode has the highest late delivery percentage?

SELECT
    Shipping_Mode,
    COUNT(DISTINCT Order_Id) AS Total_Orders,
    COUNT(DISTINCT CASE
        WHEN Delivery_Status = 'Late delivery'
        THEN Order_Id
    END) AS Late_Orders,
    CAST(
        COUNT(DISTINCT CASE
            WHEN Delivery_Status = 'Late delivery'
            THEN Order_Id
        END) * 100.0 /
        NULLIF(COUNT(DISTINCT Order_Id), 0)
        AS DECIMAL(10,2)
    ) AS Late_Delivery_Percentage
FROM dbo.SupplyChainRaw
GROUP BY Shipping_Mode
ORDER BY Late_Delivery_Percentage DESC;


-- Question 11: What is the average actual and scheduled shipping time?

SELECT
    Shipping_Mode,
    ROUND(AVG(CAST(Days_for_shipping_real AS FLOAT)), 2) AS Average_Actual_Days,
    ROUND(AVG(CAST(Days_for_shipment_scheduled AS FLOAT)), 2) AS Average_Scheduled_Days
FROM dbo.SupplyChainRaw
GROUP BY Shipping_Mode;


-- Question 12: How many orders are there under each delivery status?

SELECT
    Delivery_Status,
    COUNT(DISTINCT Order_Id) AS Total_Orders
FROM dbo.SupplyChainRaw
GROUP BY Delivery_Status
ORDER BY Total_Orders DESC;


-- Question 13: Which regions have the highest late deliveries?

SELECT
    Order_Region,
    COUNT(DISTINCT Order_Id) AS Total_Orders,
    COUNT(DISTINCT CASE
        WHEN Delivery_Status = 'Late delivery'
        THEN Order_Id
    END) AS Late_Orders
FROM dbo.SupplyChainRaw
GROUP BY Order_Region
ORDER BY Late_Orders DESC;


-- Question 14: Which cities have the highest number of orders?

SELECT
    Order_City,
    COUNT(DISTINCT Order_Id) AS Total_Orders
FROM dbo.SupplyChainRaw
GROUP BY Order_City
ORDER BY Total_Orders DESC;


-- Question 15: Which product categories generate negative profit?

SELECT
    Category_Name,
    COUNT(*) AS Loss_Order_Items,
    SUM(Benefit_per_order) AS Total_Negative_Profit
FROM dbo.SupplyChainRaw
WHERE Benefit_per_order < 0
GROUP BY Category_Name
ORDER BY Total_Negative_Profit ASC;

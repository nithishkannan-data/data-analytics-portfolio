

-- Question 1 Count Total Customers

USE ECommerce_Analytics;

SELECT COUNT(*) AS Total_Customers
FROM Customers;


-- Question 2 — Calculate total revenue



SELECT
SUM(Quantity * Selling_Price) AS total_sales
FROM Order_Items;



-- Question 3 — What is our total number of orders? 📊

SELECT
    COUNT(*) AS total_orders
FROM Orders;

-- Question 4 — How many unique customers placed orders?

SELECT
COUNT(DISTINCT(Customer_ID)) AS unique_customers
FROM Orders;

-- Question 5 — How many orders are Delivered, Cancelled, and Returned?



SELECT
    Order_status,
    COUNT(*) AS total_orders
FROM Orders
GROUP BY Order_status
ORDER BY total_orders DESC;

-- Question 6 — What is the total revenue for each product category?




SELECT
    ca.Category_Name,
    SUM(o.Quantity * o.Selling_Price) AS total_revenue
FROM Categories AS ca
JOIN Products AS pr
    ON ca.Category_ID = pr.Category_ID
JOIN Order_Items AS o
    ON pr.Product_ID = o.Product_ID
WHERE o.Quantity IS NOT NULL
  AND o.Selling_Price IS NOT NULL
GROUP BY ca.Category_Name
ORDER BY total_revenue DESC;


-- Question 7 — Find the Top 10 Products by Revenue



SELECT TOP 10
    pr.Product_ID,
    pr.Product_Name,
    SUM(o.Quantity) AS total_quantity_sold,
    SUM(o.Quantity * o.Selling_Price) AS total_revenue
FROM Order_Items AS o
JOIN Products AS pr
    ON o.Product_ID = pr.Product_ID
WHERE o.Quantity IS NOT NULL
  AND o.Selling_Price IS NOT NULL
GROUP BY
    pr.Product_ID,
    pr.Product_Name
ORDER BY total_revenue DESC;


  -- Question 8 — Which cities have the most customers?

  select
  City,
  count(Customer_ID)  as total_customers
  from Customers
  where City is not null
  group by City
  order by total_customers desc;


  -- Question 9 — Which payment methods are most popular?
 

SELECT
    Payment_Method,
    COUNT(*) AS total_payments
FROM Payments
GROUP BY Payment_Method
ORDER BY total_payments DESC;

 



 -- Question 10 — What is the monthly order trend?

 

SELECT
    YEAR(Order_Date) AS yearly,
    MONTH(Order_Date) AS month_number,
    DATENAME(MONTH, Order_Date) AS monthly,
    COUNT(*) AS total_orders
FROM Orders
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date),
    DATENAME(MONTH, Order_Date)
ORDER BY
    yearly,
    month_number;

-- =====================================================================================
-- Project      : Ecommerce Analytics
-- File Name    : 05_SQL_JOINS_Industry_Interview_Questions.sql
-- Purpose      : Industry-Level SQL JOIN Practice and Interview Preparation
-- Database     : Ecommerce_Analytics
-- Topics       : JOIN Fundamentals, Primary Key, Foreign Key, INNER JOIN, LEFT JOIN,
--                RIGHT JOIN, FULL OUTER JOIN, SELF JOIN, CROSS JOIN,
--                Multiple-Table JOIN, JOIN with WHERE, JOIN with GROUP BY,
--                JOIN with HAVING, JOIN with Aggregate Functions.
-- =====================================================================================
-- SELECT DATABASE
-- =====================================================================================
	
    USE Ecommerce_Analytics;
    
-- ======================================================================================
-- Q.1 – Customer Order Details - Tables: Customers, Orders
-- 1. Display Customer_ID, First_Name, Last_Name, Order_ID and Total_Amount.
-- 2. Retrieve only customers who have placed orders.
-- 3. Match both tables using Customer_ID.
-- 4. Display the results in descending order of Total_Amount.
-- ======================================================================================

	SELECT 
		C.Customer_ID,
		C.First_Name, 
        C.Last_Name, 
        O.Order_ID, 
        O.Total_Amount
    FROM Customers AS C
    INNER JOIN Orders AS O
    ON C.Customer_ID = O.Customer_ID
    ORDER BY Total_Amount DESC; 
    
-- ======================================================================================
-- Q.2 – Customers Without Orders - Tables: Customers, Orders
-- 1. Display Customer_ID, First_Name, Last_Name and Order_ID.
-- 2. Retrieve all customers, including customers who have not placed any orders.
-- 3. Match both tables using Customer_ID.
-- 4. Display customers in ascending order of Customer_ID.
-- ======================================================================================

	SELECT 
		C.Customer_ID,
        C.First_Name, 
        C.Last_Name,
        O.Order_ID
	FROM Customers AS C
    LEFT JOIN Orders AS O
    ON 	C.Customer_ID = O.Customer_ID
    ORDER BY C.Customer_ID ASC;
    
-- ======================================================================================
-- Q.3 – All Orders with Customer Details - Tables: Customers, Orders
-- 1. Display Order_ID, Customer_ID, First_Name, Last_Name and Total_Amount.
-- 2. Retrieve all orders, including orders without matching customer records.
-- 3. Match both tables using Customer_ID.
-- 4. Display results in descending order of Order_ID.
-- ======================================================================================

	SELECT 
		O.Order_ID, 
        C.Customer_ID, 
        C.First_Name, 
        C.Last_Name,
        O.Total_Amount
	FROM Customers AS C
    RIGHT JOIN Orders AS O
    ON  O.Customer_ID = C.Customer_ID
    ORDER BY O.Order_ID DESC;
	









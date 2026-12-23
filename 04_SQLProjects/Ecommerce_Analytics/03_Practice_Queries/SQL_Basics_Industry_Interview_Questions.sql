-- =====================================================================================
-- Project      : Ecommerce Analytics
-- File Name    : 04_SQL_Basics_Industry_Interview_Questions.sql
-- Purpose      : Industry-Level SQL Practice and Interview Preparation
-- Database     : Ecommerce_Analytics
-- Topics       : SELECT, FROM, WHERE, AND, OR, NOT, ORDER BY, LIMIT, DISTINCT, GROUP BY , 
-- Aggregate Functions ,Having , LIMIT .
-- =====================================================================================
-- SELECT DATABASE
-- =====================================================================================

	USE Ecommerce_Analytics;
    
-- =====================================================================================
-- Q1. Customer Data Quality Investigation
-- =====================================================================================
-- Scenario: The company wants to identify incomplete customer profiles.
--
-- Find customers who satisfy ALL the following conditions:
-- 1. Email is NULL OR Phone is NULL.
-- 2. Country is 'India'.
-- 3. State is NOT NULL.
-- 4. City is NOT Pune OR Mumbai.
--
-- Display Customer_ID, First_Name, Last_Name, Email, Phone, City, State and Country.
--
-- Sort by State ASC and Customer_ID DESC.
-- =====================================================================================

	SELECT Customer_ID , First_Name , Last_Name , Email , Phone , City , State , Country 
    FROM 
		Customers
    WHERE 
		(Email IS NULL OR Phone IS NULL)
		AND Country = "India"
		AND State IS NOT NULL
		AND City NOT IN ("Pune" , "Mumbai")
    ORDER BY 
		State ASC ,
		Customer_ID DESC; 

-- =====================================================================================
-- Q2. High-Value Customer Identification
-- =====================================================================================
-- Scenario: Marketing team wants to identify customers from selected high-priority regions.
--
-- Find customers who:
-- 1. Belong to Maharashtra, Karnataka or Gujarat.
-- 2. Are NOT from Pune, Mumbai or Bengaluru.
-- 3. Registered between 2024-01-01 and 2025-12-31.
--
-- Display Customer_ID, First_Name, Last_Name, City, State and Registration_Date.
--
-- Display the 50 most recently registered customers.
-- =====================================================================================

	SELECT 
		Customer_ID, First_Name, Last_Name, City, State, Registration_Date
    FROM
		Customers
	WHERE
		State IN ("Maharashtra", "Karnataka", "Gujarat")
        AND City NOT IN ("Pune", "Mumbai", "Bengaluru")
        AND Registration_Date BETWEEN "2024-01-01" AND "2025-12-31"
	ORDER BY 
		Registration_Date DESC
	LIMIT
		50;
		
-- =====================================================================================
-- Q3. Product Inventory Risk Analysis
-- =====================================================================================
-- Scenario: Inventory management team wants to identify products that may require stock replenishment.
--
-- Find products where:
-- 1. Stock_Quantity is less than 20.
-- 2. Price is greater than 2,000.
-- 3. Product_Status is 'Active'.
-- 4. Product_Name is NOT NULL.
--
-- Display Product_ID, Product_Name, Category_ID, Price, Stock_Quantity and Product_Status.
--
-- Sort by Stock_Quantity ASC and Price DESC.
-- =====================================================================================

	SELECT * 
		FROM Products
	WHERE 
		Stock_Quantity < 20
        AND Price > 2000
        AND Product_Status = "Active"
        AND Product_Name IS NOT NULL
	ORDER BY 
		Stock_Quantity ASC, 
        Price DESC;
  
-- =====================================================================================
-- Q4. Employee Salary Audit
-- =====================================================================================
-- Scenario: HR department wants to investigate employee salary records.
--
-- Find employees who:
-- 1. Belong to Sales, HR, Finance or Marketing.
-- 2. Salary is greater than 50,000.
-- 3. Job_Title is NOT NULL.
-- 4. Hire_Date is NOT NULL.
--
-- Exclude employees from the HR department whose salary is below 75,000.
--
-- Display Employee_ID, First_Name, Last_Name, Department, Job_Title, Salary and Hire_Date.
--
-- Sort by Salary DESC.
-- =====================================================================================

	SELECT Employee_ID, First_Name, Last_Name, Department, Job_Title, Salary, Hire_Date
	FROM
		Employees
	WHERE
		Department IN ("Sales" ,"HR", "Finance", "Marketing")
        AND  Salary > 50000  
        AND Job_Title IS NOT NULL
		AND Hire_Date IS NOT NULL
        AND NOT (Department = "HR" AND Salary < 75000)
	ORDER BY 
		Salary DESC;
    
-- =====================================================================================
-- Q5. Expensive Product Investigation
-- =====================================================================================
-- Scenario: Management wants to review expensive products.
--
-- Find products where:
-- 1. Price is between 5,000 and 50,000.
-- 2. Stock_Quantity is NOT between 10 and 100.
-- 3. Product_Status is 'Active'.
--
-- Display Product_ID, Product_Name, Category_ID, Price and Stock_Quantity.
--
-- Show the top 30 products by Price DESC.
-- =====================================================================================

	SELECT * 
    FROM Products
	WHERE
		Price Between 5000 and 50000
        AND Stock_Quantity NOT BETWEEN 10 AND 100
        AND Product_Status = "Active"
	ORDER BY Price DESC
	LIMIT 30;
    
-- =====================================================================================
-- Q6. Payment Exception Investigation
-- =====================================================================================
-- Scenario: Finance team wants to investigate payment exceptions.
--
-- Find payments where:
-- 1. Payment_Status is NOT 'Completed' OR Payment_Amount is NULL.
-- 2. Payment_Method is NOT NULL.
-- 3. Payment_Date is NOT NULL.
--
-- Sort by Payment_Date DESC.
-- =====================================================================================

	SELECT *
    FROM Payments
    WHERE 
		(Payment_Status <> "Completed" OR Payment_Amount IS NULL)
        AND Payment_Method IS NOT NULL
        AND Payment_Date IS NOT NULL
	ORDER BY Payment_Date DESC;
		
-- =====================================================================================
-- Q7. Order Management Risk Analysis
-- =====================================================================================
-- Scenario: Operations team wants to investigate potentially problematic orders.
--
-- Find orders where:
-- 1. Total_Amount is greater than 15,000.
-- 2. Order_Status is NOT 'Cancelled'.
-- 3. Shipping_City is NOT NULL.
-- 4. Shipping_State is NOT NULL.
--
-- Exclude orders shipped to Pune and Mumbai.
--
-- Show the 25 highest-value orders.
-- =====================================================================================

	SELECT * 
    FROM Orders
    WHERE
		Total_Amount > 15000
        AND Order_Status <> "Cancelled"
        AND Shipping_City IS NOT NULL
        AND Shipping_State IS NOT NULL
        AND Shipping_City NOT IN ("Pune" , "Mumbai")
	ORDER BY Total_Amount DESC
    LIMIT 25;


-- =====================================================================================
-- Q8. Customer Profile Segmentation
-- =====================================================================================
-- Scenario: Marketing team wants to create a targeted customer campaign.
--
-- Find customers who:
-- 1. Are either Male or Female.
-- 2. Belong to Maharashtra, Delhi or Karnataka.
-- 3. Did NOT register during the first quarter of 2025.
-- 4. Email is NOT NULL.
-- 5. City is NOT NULL.
--
-- Display Customer_ID, First_Name, Last_Name,
-- Gender, Email, City, State and Registration_Date.
--
-- Sort by Registration_Date ASC.
-- =====================================================================================

	SELECT *
    FROM Customers
    WHERE
		Gender IN ("Male" , "Female")
        AND State IN ("Maharashtra" , "Delhi" , "Karnataka")
        AND Registration_Date NOT BETWEEN "2025-01-01" AND "2025-03-31"
        AND Email IS NOT NULL
        AND City IS NOT NULL
	ORDER BY Registration_Date ASC;

-- =====================================================================================
-- Q9. Product Data Quality Audit
-- =====================================================================================
-- Scenario: E-Commerce data team wants to identify suspicious product records.
--
-- Find products where:
-- 1. Product_Status is NULL OR Product_Name is NULL.
-- 2. Category_ID is NOT NULL.
--    OR Stock_Quantity is less than 5.
-- =====================================================================================

	SELECT * 
    FROM Products
    WHERE
		(Product_Status IS NULL OR Product_Name IS NULL)
        AND 
        (Category_ID IS NULL OR Stock_Quantity < 5);
        
-- =====================================================================================
-- Q10. Complex Business Filtering Challenge
-- =====================================================================================
-- Scenario: The Business Head wants a report of priority products.
--
-- Identify products satisfying the following conditions:
-- 1. Price is between 3,000 and 30,000.
-- 2. Stock_Quantity is less than 15 OR greater than 200.
-- 3. Product_Status is 'Active'.
-- 4. Category_ID is NOT NULL.
--
-- Sort by Price DESC, followed by Stock_Quantity ASC.
--
-- Display the top 20 records.
-- =====================================================================================

	SELECT *
    FROM Products
    WHERE
		Price BETWEEN 3000 AND 30000
        AND (Stock_Quantity < 15 OR Stock_Quantity > 200)
        AND Product_Status = "Active"
        AND Category_ID IS NOT NULL
	ORDER BY
		Price DESC,
        Stock_Quantity ASC
	LIMIT 20;

-- =====================================================================================
-- Q11 – Employee Department Analysis
-- Display department-wise employee details:
-- 1. Consider employees whose salary is greater than ₹25,000.
-- 2. Group employees department-wise.
-- 3. Calculate total employees in each department.
-- 4. Display only departments having more than 3 employees.
-- 5. Sort by total employees (highest to lowest).
-- Expected columns:
-- Department
-- Total_Employees
-- =====================================================================================

	SELECT 
		DEPARTMENT,
		COUNT(*) AS Total_Employees
    FROM Employees
    WHERE Salary > 25000
    GROUP BY Department
    HAVING COUNT(*) > 3
    ORDER BY Total_Employees DESC;
    
-- =====================================================================================
-- Q12 – Salary Analysis
-- Display employees who:
-- 1. Belong to HR, Finance or Marketing departments.
-- 2. Have salary between ₹25,000 and ₹70,000.
-- 3. Display unique department names.
-- 4. Sort salary from highest to lowest.
-- Expected columns:
-- Employee_Name
-- Department
-- Salary
-- =====================================================================================

	SELECT First_NAME , DEPARTMENT , SALARY
	FROM EMPLOYEES
	WHERE SALARY BETWEEN 25000 AND 70000
	AND DEPARTMENT IN ( "HR" , "FINANCE" , "MARKETING") 
	ORDER BY SALARY DESC;
    
-- =====================================================================================
-- Q13 – Department-wise Employee Analysis
-- 1. Consider employees whose salary is greater than ₹30,000.
-- 2. Group employees by Department.
-- 3. Calculate average salary for each Department.
-- 4. Display cities where average salary is greater than ₹40,000.
-- 5. Sort by average salary descending.
-- Expected columns:
-- Department
-- Average_Salary
-- =====================================================================================
	
    SELECT Department,
    AVG(SALARY) AS AVERAGE_SALARY
	FROM EMPLOYEES
	WHERE SALARY > 30000
	GROUP BY Department
	HAVING AVG(SALARY) > 40000
	ORDER BY AVG(SALARY) DESC;
    
-- =====================================================================================
-- Q14 – Department Salary Analysis
-- 1. Consider employees whose salary is greater than ₹20,000.
-- 2. Group employees department-wise.
-- 3. Calculate minimum and maximum salary.
-- 4. Display departments where maximum salary is greater than ₹60,000.
-- 5. Show only the top 5 departments based on maximum salary.
-- Expected columns:
-- Department
-- Minimum_Salary
-- Maximum_Salary
-- =====================================================================================

	SELECT DEPARTMENT ,
		MIN(SALARY) AS MINIMUM_SALARY,
		MAX(SALARY) AS MAXIMUM_SALARY
	FROM EMPLOYEES
	WHERE SALARY > 20000
	GROUP BY DEPARTMENT
	HAVING
		MAX(SALARY) > 60000
	ORDER BY MAXIMUM_SALARY DESC
	LIMIT 5;
    
-- =====================================================================================
-- Q15 – Department Salary Analysis
-- Write an SQL query to:
-- 1. Select employees belonging to the departments HR, Finance, Sales, and Marketing.
-- 2. Consider only employees whose salary is between ₹30,000 and ₹80,000.
-- 3. Group the employees department-wise.
-- 4. Calculate the following for each department:
-- Total Salary
-- Minimum Salary
-- Maximum Salary
-- 5. Display only those departments where the Minimum Salary is greater than ₹35,000.
-- 6. Sort the results by Total Salary in descending order.
-- 7. Display only the Top 3 departments.
-- Expected Output Columns:
-- Department
-- Total_Salary
-- Minimum_Salary
-- Maximum_Salary
-- =====================================================================================

	SELECT DEPARTMENT,
		SUM(SALARY) AS TOTAL_SALARY,
		MIN(SALARY) AS MINIMUM_SALARY,
		MAX(SALARY) AS MAXIMUM_SALARY
    FROM EMPLOYEES
		WHERE DEPARTMENT IN ("HR", "Finance" , "Sales" , "Marketing")
		AND SALARY BETWEEN 30000 AND 80000
    GROUP BY DEPARTMENT
    HAVING MIN(SALARY) > 35000
    ORDER BY TOTAL_SALARY DESC
    LIMIT 3;
    
-- ======================================================================================
-- Q.16 – Product Analysis - Table: Products
-- 1. Display Category_ID.
-- 2. Calculate the total number of products in each category.
-- 3. Calculate the average product price.
-- 4. Calculate the minimum and maximum product price.
-- 5. Consider only products where Price is between 500 and 10000.
-- 6. Exclude products whose Product_Status is 'Discontinued'.
-- 7. Display only categories having more than 5 products.
-- 8. Display only categories whose average product price is greater than 2000.
-- 9. Sort the result by average product price in descending order.
-- 10. Display only the top 5 categories.
-- ======================================================================================
 
	SELECT Category_ID,
		COUNT(*) AS Total_Products,
        AVG(Price) AS Average_Price,
        MIN(Price) AS Minimum_Price,
        MAX(Price) AS Maximum_Price
	FROM Products
    WHERE Price BETWEEN 500 AND 10000
		AND Product_Status <> "Discontinued"
    GROUP BY Category_ID
		HAVING COUNT(*) > 2
        AND AVG(Price) > 2000
	ORDER BY Average_Pric DESC
    LIMIT 5;
    
-- ======================================================================================
-- Q.17 – Department-wise Salary Analysis - Table: Employees
-- 1. Display Department.
-- 2. Count the total employees in each department.
-- 3. Calculate the average salary.
-- 4. Calculate the highest salary in each department.
-- 5. Consider only employees whose salary is greater than 25000.
-- 6. Display departments having an average salary greater than 35000.
-- 7. Display departments having at least 3 employees.
-- 8. Sort by average salary in descending order.
-- ======================================================================================

	SELECT Department,
		COUNT(*) AS Total_Employees,
        AVG(Salary) AS Average_Salary,
        MAX(Salary) AS Highest_Salary
	FROM Employees
    WHERE Salary > 25000
    GROUP BY Department
    HAVING AVG(Salary) > 35000
    AND COUNT(*) >= 3
    ORDER BY Average_Salary DESC;
    
-- ======================================================================================
-- Q.18 – Customer-wise Order Analysis - Table: Orders
-- 1. Display Customer_ID.
-- 2. Count the total number of orders for each customer.
-- 3. Calculate the total Order_Amount for each customer.
-- 4. Calculate the highest Order_Amount for each customer.
-- 5. Consider only orders with Order_Amount greater than 1000.
-- 6. Exclude orders whose Order_Status is 'Cancelled'.
-- 7. Display customers having at least 2 orders.
-- 8. Display customers whose total Order_Amount is greater than 10000.
-- 9. Sort by total Order_Amount in descending order.
-- 10. Display the top 10 customers.
-- ======================================================================================

	SELECT Customer_ID,
		COUNT(*) AS Total_Order,
		SUM(Total_Amount) AS Total_Amount,
		MAX(Total_Amount) AS Maximum_Amount
	FROM Orders
    WHERE Total_Amount > 1000
    AND Order_Status <> "Cancelled"
    GROUP BY Customer_ID
    HAVING Total_Order >= 2
    AND Total_Amount > 10000
    ORDER BY Total_Amount DESC
    LIMIT 10;
    
-- ======================================================================================
-- Q.19 – Order Status Performance Analysis - Table: Orders
-- 1. Display Order_Status.
-- 2. Count the total orders for each Order_Status.
-- 3. Calculate the total revenue for each Order_Status.
-- 4. Calculate the average order value for each Order_Status.
-- 5. Consider only orders with Total_Amount greater than 2000.
-- 6. Exclude orders whose Order_Status is 'Cancelled'.
-- 7. Display only statuses having more than 5 orders.
-- 8. Display statuses whose average order value is greater than 5000.
-- 9. Sort by total revenue in descending order.
-- 10. Display the top 3 statuses.
-- ======================================================================================

	SELECT Order_Status,
    COUNT(*) AS Total_Statuswise_Orders,
    SUM(Total_Amount) AS Total_Statuswise_Revenue,
    AVG(Total_Amount) AS Statuswise_Average
    FROM Orders
    WHERE Total_Amount > 2000
    AND Order_Status <> "Cancelled"
    GROUP BY Order_Status
    HAVING COUNT(*) > 5
    AND AVG(Total_Amount) > 5000
    ORDER BY Total_Statuswise_Revenue DESC
    LIMIT 3;

-- ======================================================================================
-- Q.20 – Employee Salary Distribution Analysis - Table: Employees
-- 1. Display Department.
-- 2. Display the minimum and maximum salary in each department.
-- 3. Count employees in each department.
-- 4. Consider only employees earning more than 25000.
-- 5. Exclude employees from the 'Intern' department.
-- 6. Display departments where the highest salary is above 60000.
-- 7. Display departments having at least 2 employees.
-- 8. Sort by highest salary in descending order.
-- ======================================================================================
    
    SELECT Department,
		COUNT(*) AS Total_Employees,
		MIN(Salary) AS Minimum_Salary,
		MAX(Salary) AS Maximum_Salary
	FROM Employees	
    WHERE Salary > 25000
    AND Department <> "Intern"
    GROUP BY Department
    HAVING MAX(Salary) > 60000
    AND COUNT(*) >= 2
    ORDER BY Maximum_Salary DESC;
    
-- ======================================================================================
-- Q.21 – Product Demand Analysis - Table: Order_Details
-- 1. Display Product_ID.
-- 2. Calculate the total quantity sold for each product.
-- 3. Calculate the total sales value for each product using Quantity and Unit_Price.
-- 4. Consider only records where Quantity is greater than 2.
-- 5. Consider only records where Unit_Price is greater than 500.
-- 6. Display products having a total quantity sold greater than 10.
-- 7. Display products whose total sales value exceeds 15000.
-- 8. Sort by total sales value in descending order.
-- 9. Display the top 5 products.
-- ======================================================================================

	SELECT Product_ID,
		SUM(Quantity) AS TotalSold_Quantity,
        SUM(Quantity * Unit_Price) AS TotalSales_Value
	FROM Order_Details 
    WHERE Quantity > 2 
    AND Unit_Price > 500
    GROUP BY Product_ID
    HAVING SUM(Quantity) > 10
    AND TotalSales_Value > 15000
    ORDER BY TotalSales_Value DESC
    LIMIT 5;

-- ======================================================================================
-- Q.22 – Order Value Distribution Analysis - Table: Orders
-- 1. Display Order_Status.
-- 2. Calculate the total number of orders for each order status.
-- 3. Calculate the average order amount for each order status.
-- 4. Find the minimum and maximum order amount for each status.
-- 5. Consider only orders where Total_Amount is greater than 2000.
-- 6. Exclude orders with "Cancelled" status.
-- 7. Display only statuses having more than 5 qualifying orders.
-- 8. Display only statuses where the average order amount is greater than 5000.
-- 9. Sort by average order amount in descending order.
-- ======================================================================================
		
	SELECT Order_Status,
		COUNT(*) AS TotalStatusWise_Orders,
		AVG(Total_Amount) AS StatusWise_OrderAmount,
        MIN(Total_Amount) AS Minimum_OrderAmount,
        MAX(Total_Amount) AS Maximum_OrderAmount
	FROM Orders
    WHERE Total_Amount > 2000
    AND Order_Status <> "Cancelled" 
    GROUP BY Order_Status
	HAVING	COUNT(*) > 5 
    AND AVG(Total_Amount) > 5000
    ORDER BY StatusWise_OrderAmount DESC;
    
-- ======================================================================================
-- Q.23 – Payment Method Performance Analysis - Table: Payments
-- 1. Display Payment_Method.
-- 2. Calculate the total number of payments for each payment method.
-- 3. Calculate the total Payment_Amount for each payment method.
-- 4. Calculate the average Payment_Amount for each payment method.
-- 5. Consider only payments where Payment_Amount is greater than 1000.
-- 6. Display payment methods having more than 5 qualifying payments.
-- 7. Display payment methods where total payment amount exceeds 20000.
-- 8. Sort by total payment amount in descending order.
-- ======================================================================================

	SELECT Payment_Method,
			COUNT(*) AS Total_Payments,
            SUM(Payment_Amount) AS Total_Amount,
            AVG(Payment_Amount) AS Average_Amount
	FROM Payments
    WHERE Payment_Amount > 1000
    GROUP BY Payment_Method
    HAVING COUNT(*) > 5
    AND SUM(Payment_Amount) > 20000
    ORDER BY Total_Amount DESC;
	
-- ======================================================================================
-- Q.24 – Return Reason Analysis - Table: Returns
-- 1. Display each Return_Reason.
-- 2. Calculate the total number of return records for each reason.
-- 3. Calculate the total Return_Quantity for each reason.
-- 4. Consider only records where Return_Status is 'Approved'.
-- 5. Exclude return reasons having fewer than 10 returned units.
-- 6. Display the results in descending order of total returned quantity.
-- ======================================================================================

	SELECT Return_Reason,
		COUNT(*) AS Total_Returns,
        SUM(Return_Quantity) AS Total_Return_Quantity
	FROM Returns
    WHERE Return_Status = "Approved"
    GROUP BY Return_Reason
    HAVING SUM(Return_Quantity) >= 10
    ORDER BY Total_Return_Quantity DESC;
	
-- ======================================================================================
-- Q.25 – Job Title Hiring Analysis - Table: Employees
-- 1. Display each Job_Title.
-- 2. Calculate the total number of employees hired for each Job_Title.
-- 3. Calculate the average salary for each Job_Title.
-- 4. Consider only employees hired on or after 1st January 2024.
-- 5. Consider only employees whose Salary is greater than 30000.
-- 6. Display only Job_Title groups having more than 2 employees.
-- 7. Sort the results by average salary in descending order.
-- ======================================================================================

	SELECT Job_Title,
		COUNT(Job_Title) AS Total_Employee,
        AVG(Salary) AS Average_Slary
	FROM Employees
	WHERE Hire_Date >= "2024-01-01"
    AND Salary > 30000
    GROUP BY Job_Title
    HAVING COUNT(Job_Title) > 2
    ORDER BY Average_Slary DESC;
    
-- ======================================================================================
-- Q.26 – Product Purchase Pattern Analysis - Table: Order_Details
-- 1. Display unique Product_ID values.
-- 2. Include products where Quantity is greater than or equal to 5
--    AND Unit_Price is less than 500.
-- 3. OR include products where Quantity is exactly 1
--    AND Unit_Price is greater than 1000.
-- 4. Exclude records where Unit_Price is 1500.
-- 5. Display Product_ID in ascending order.
-- 6. Display only the first 10 results.
-- ======================================================================================

	SELECT DISTINCT Product_ID
    FROM Order_details
    WHERE  (
			(Quantity >= 5 AND Unit_Price < 500)
			OR 
			(Quantity = 1 AND Unit_Price > 1000)
			)
    AND Unit_Price <> 1500
    ORDER BY Product_ID ASC
    LIMIT 10;
    
-- ======================================================================================
-- Q.26 – Return Records Investigation - Table: Returns
-- 1. Display Return_ID, Order_Detail_ID, Return_Quantity, Return_Reason and Return_Status.
-- 2. Include returns where Return_Status is "Approved" OR "Pending".
-- 3. From these records, include only returns where Return_Quantity is greater than or equal to 2.
-- 4. Exclude returns having Return_Reason as "Other".
-- 5. Sort the results by Return_Quantity in descending order.
-- 6. Display only the top 10 records.
-- ======================================================================================

	SELECT Return_ID, Order_Detail_ID, Return_Quantity, Return_Reason, Return_Status
    FROM Returns
    WHERE (Return_Status = "Approved" OR Return_Status = "Pending")
		  AND
          Return_Quantity >= 2
          AND
          Return_Reason <> "Other"
	ORDER BY Return_Quantity DESC
    LIMIT 10;
	
-- ======================================================================================
-- Q.27 – State-wise Customer Distribution - Table: Customers
-- 1. Display each State.
-- 2. Calculate the total number of customers in each State.
-- 3. Calculate the number of unique cities in each State.
-- 4. Consider only customers whose Country is 'India'.
-- 5. Display only States having customers from at least 5 different cities.
-- 6. Sort the results by the number of unique cities in descending order.
-- ======================================================================================

	SELECT State, 
		COUNT(*) AS Total_Customer,
		COUNT(DISTINCT City) AS Unique_City
	FROM customers
    WHERE Country = "India"
    GROUP BY State
    HAVING COUNT(DISTINCT City) >=5
    ORDER BY COUNT(DISTINCT City) DESC;
    
-- ======================================================================================
-- Q.28 – Indian Customer Order Analysis - Table: Orders
-- 1. Consider only orders where Order_Status is not 'Cancelled'.
-- 2. Consider orders with Total_Amount greater than 1000 and less than 50000.
-- 3. Group the data customer-wise.
-- 4. Display Customer_ID, total number of orders, total order amount,
--    average order amount and maximum order amount.
-- 5. Display only customers having at least 2 orders.
-- 6. The total order amount must be greater than 10000.
-- 7. Sort the results by total order amount in descending order.
-- 8. Display only the top 10 customers.
-- ======================================================================================

	SELECT Customer_ID,
		COUNT(Order_ID) AS Total_Orders,
		SUM(Total_Amount) AS Total_Amount,
		AVG(Total_Amount) AS Average_Amount,
		MAX(Total_Amount) AS Maximum_Amount
	FROM Orders
    WHERE Order_Status <> "Cancelled"
    AND (Total_Amount > 1000 AND Total_Amount < 50000)
    GROUP BY Customer_ID
    HAVING COUNT(Order_ID) >= 2
    AND SUM(Total_Amount) > 10000
    ORDER BY Total_Amount DESC
    LIMIT 10;
	
    
    
    
	

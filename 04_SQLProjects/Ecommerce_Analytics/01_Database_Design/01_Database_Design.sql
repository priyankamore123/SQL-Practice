-- =====================================================================================
-- PROJECT       : E-COMMERCE ANALYTICS
-- FILE          : 01_Database_Design.sql
-- TOPIC         : Database Creation and Verification
-- =====================================================================================

-- Step 1: Create Database

	CREATE DATABASE Ecommerce_Analytics;


-- Step 2: Select Database

	USE Ecommerce_Analytics;


-- Step 3: Verify Database

	SHOW DATABASES;

	SELECT DATABASE();


-- =====================================================================================
-- END OF SECTION
-- =====================================================================================

-- =====================================================================================
-- SECTION 3: TABLE CREATION
-- =====================================================================================


-- =====================================================================================
-- TABLE 1: CUSTOMERS
-- PURPOSE: Store Customer Information
-- =====================================================================================

	CREATE TABLE Customers(
		Customer_ID INT PRIMARY KEY AUTO_INCREMENT,
		First_Name VARCHAR(50) NOT NULL,
		Last_Name VARCHAR(50) NOT NULL,
		Email VARCHAR(100) UNIQUE,
		Phone VARCHAR(15),
		Gender VARCHAR(10),
		City VARCHAR(50),
		State VARCHAR(50),
		Country VARCHAR(50),
		Registration_Date DATE
	);

-- =====================================================================================
-- TABLE 2: CATEGORIES
-- PURPOSE: Store Product Category Information
-- =====================================================================================

	CREATE TABLE Categories(
		Category_ID INT PRIMARY KEY AUTO_INCREMENT,
		Category_Name VARCHAR(100) NOT NULL UNIQUE,
		Description VARCHAR(255)
	);

-- =====================================================================================
-- TABLE 3: PRODUCTS
-- PURPOSE: Store Product Information
-- =====================================================================================

	CREATE TABLE Products(
		Product_ID INT PRIMARY KEY AUTO_INCREMENT,
		Product_Name VARCHAR(150) NOT NULL,
		Category_ID INT,
		Price DECIMAL(10,2) NOT NULL,
		Stock_Quantity INT DEFAULT 0,
		Product_Status VARCHAR(30),

		FOREIGN KEY (Category_ID) 
        REFERENCES Categories(Category_ID)
	);

-- =====================================================================================
-- TABLE 4: EMPLOYEES
-- PURPOSE: Store Employee Information
-- =====================================================================================

	CREATE TABLE Employees(
		Employee_ID INT PRIMARY KEY AUTO_INCREMENT,
		First_Name VARCHAR(50) NOT NULL,
		Last_Name VARCHAR(50) NOT NULL,
		Email VARCHAR(100) UNIQUE,
		Department VARCHAR(50),
		Job_Title VARCHAR(100),
		Hire_Date DATE,
		Salary DECIMAL(10,2)
	);

-- =====================================================================================
-- TABLE 5: ORDERS
-- PURPOSE: Store Customer Order Information
-- =====================================================================================

	CREATE TABLE Orders(
		Order_ID INT PRIMARY KEY AUTO_INCREMENT,
		Customer_ID INT NOT NULL,
		Employee_ID INT,
		Order_Date DATETIME,
		Order_Status VARCHAR(30),
		Shipping_City VARCHAR(50),
		Shipping_State VARCHAR(50),
		Total_Amount DECIMAL(12,2),

		FOREIGN KEY (Customer_ID)
		REFERENCES Customers(Customer_ID),

		FOREIGN KEY (Employee_ID)
		REFERENCES Employees(Employee_ID)
	);


-- =====================================================================================
-- TABLE 6: ORDER_DETAILS
-- PURPOSE: Store Products Included in Each Order
-- =====================================================================================

	CREATE TABLE Order_Details(
		Order_Detail_ID INT PRIMARY KEY AUTO_INCREMENT,
		Order_ID INT NOT NULL,
		Product_ID INT NOT NULL,
		Quantity INT NOT NULL,
		Unit_Price DECIMAL(10,2) NOT NULL,
		Discount DECIMAL(5,2) DEFAULT 0,

		FOREIGN KEY (Order_ID)
		REFERENCES Orders(Order_ID),

		FOREIGN KEY (Product_ID)
		REFERENCES Products(Product_ID)
	);
    
-- =====================================================================================
-- TABLE 7: PAYMENTS
-- PURPOSE: Store Payment Transaction Information
-- =====================================================================================

	CREATE TABLE Payments(
		Payment_ID INT PRIMARY KEY AUTO_INCREMENT,
		Order_ID INT NOT NULL,
		Payment_Date DATETIME,
		Payment_Method VARCHAR(50),
		Payment_Amount DECIMAL(12,2),
		Payment_Status VARCHAR(30),

		FOREIGN KEY (Order_ID)
		REFERENCES Orders(Order_ID)
	);

-- =====================================================================================
-- TABLE 8: RETURNS
-- PURPOSE: Store Returned Product Information
-- =====================================================================================

	CREATE TABLE Returns(
		Return_ID INT PRIMARY KEY AUTO_INCREMENT,
		Order_Detail_ID INT NOT NULL,
		Return_Date DATE,
		Return_Quantity INT NOT NULL,
		Return_Reason VARCHAR(255),
		Return_Status VARCHAR(30),

		FOREIGN KEY (Order_Detail_ID)
		REFERENCES Order_Details(Order_Detail_ID)
	);

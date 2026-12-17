-- =====================================================================================
-- Project Name : E-Commerce Analytics
-- File Name    : 03_Insert_Customers.sql
-- Description  : Insert 50 Categories records into the Categori table.
-- =====================================================================================

	USE Ecommerce_Analytics;
    
-- =====================================================================================

	INSERT INTO Categories (Category_Name, Description)
	VALUES
		('Electronics', 'Electronic devices and gadgets'),
		('Mobiles', 'Smartphones and mobile accessories'),
		('Laptops', 'Laptops and notebook computers'),
		('Computer Accessories', 'Computer peripherals and accessories'),
		('Televisions', 'Smart TVs and LED televisions'),
		('Audio Devices', 'Headphones, speakers and audio systems'),
		('Cameras', 'Digital cameras and photography equipment'),
		('Home Appliances', 'Essential home appliances'),
		('Kitchen Appliances', 'Kitchen equipment and appliances'),
		('Furniture', 'Home and office furniture'),
		('Home Decor', 'Decorative items for home interiors'),
		('Lighting', 'Indoor and outdoor lighting products'),
		('Bedding', 'Bedsheets, pillows and blankets'),
		('Storage', 'Storage boxes and organizers'),
		('Mens Clothing', 'Clothing products for men'),
		('Womens Clothing', 'Clothing products for women'),
		('Kids Clothing', 'Clothing products for children'),
		('Footwear', 'Shoes, sandals and slippers'),
		('Watches', 'Wrist watches and smart watches'),
		('Jewellery', 'Fashion and artificial jewellery'),
		('Bags', 'Handbags, backpacks and travel bags'),
		('Fashion Accessories', 'Belts, wallets and fashion accessories'),
		('Beauty Products', 'Beauty and personal care products'),
		('Skincare', 'Face creams, serums and skincare products'),
		('Haircare', 'Shampoos, conditioners and haircare products'),
		('Makeup', 'Makeup and cosmetic products'),
		('Mens Grooming', 'Mens grooming and shaving products'),
		('Health Care', 'Healthcare and wellness products'),
		('Fitness Equipment', 'Fitness and exercise equipment'),
		('Sports Equipment', 'Sports goods and accessories'),
		('Outdoor Products', 'Camping and outdoor activity products'),
		('Toys', 'Toys and games for children'),
		('Baby Products', 'Baby care and baby essentials'),
		('Books', 'Educational and general reading books'),
		('Stationery', 'Office and school stationery'),
		('Musical Instruments', 'Musical instruments and accessories'),
		('Automotive', 'Automotive parts and accessories'),
		('Car Accessories', 'Car care and interior accessories'),
		('Bike Accessories', 'Motorcycle accessories and equipment'),
		('Pet Supplies', 'Pet food and pet care products'),
		('Groceries', 'Daily grocery and household essentials'),
		('Packaged Food', 'Packaged snacks and food products'),
		('Beverages', 'Non-alcoholic drinks and beverages'),
		('Health Supplements', 'Nutrition and dietary supplement products'),
		('Garden Supplies', 'Gardening tools and accessories'),
		('Tools and Hardware', 'Tools and hardware products'),
		('Office Supplies', 'Office furniture and office essentials'),
		('Travel Accessories', 'Travel bags and travel essentials'),
		('Cleaning Supplies', 'Household cleaning products'),
		('Gift Items', 'Gift products and special occasion items');

-- =====================================================================================
	-- Verify Records
-- =====================================================================================
		
	SELECT COUNT(*) AS Total_Categories
	FROM Categories;
    
-- =====================================================================================

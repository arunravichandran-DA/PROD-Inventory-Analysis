-- 1. Create a new database named 'test_env'
CREATE DATABASE test_env;

-- 2. Switch the active context to use the newly created 'test_env' database
USE test_env;

-- 3. Retrieve and view all records from the 'Products' table
SELECT * FROM [dbo].[Products];

-- 4. Retrieve and view all records from the inventory dataset table
SELECT * FROM [dbo].[Test+Environment+Inventory+Dataset];

-- 5. Get a list of unique Product IDs that exist in the inventory dataset
SELECT DISTINCT Product_ID FROM [dbo].[Test+Environment+Inventory+Dataset];

-- 6. Get a list of unique 'demand' values from the inventory dataset to see all possible demand categories/levels
SELECT DISTINCT demand FROM [dbo].[Test+Environment+Inventory+Dataset];

-- 7. Combine data from both tables to see inventory details alongside product names and prices
-- Using a LEFT JOIN ensures all records from the inventory table (a) are kept, bringing in matching product details (b) where the Product_IDs match.
SELECT 
    a.[Order_Date_DD_MM_YYYY],
    a.Product_ID,
    a.Availability,
    a.Demand,
    b.Product_Name,
    b.Unit_Price
FROM 
    [dbo].[Test+Environment+Inventory+Dataset] AS a
LEFT JOIN 
    Products AS b ON a.Product_ID = b.Product_ID;

-- 8. Save the combined data into a brand new table called 'new_table'
-- The SELECT * INTO command creates the new table on the fly based on the results of the subquery (alias 'x')
SELECT * INTO new_table 
FROM (
    SELECT 
        a.[Order_Date_DD_MM_YYYY],
        a.Product_ID,
        a.Availability,
        a.Demand,
        b.Product_Name,
        b.Unit_Price
    FROM 
        [dbo].[Test+Environment+Inventory+Dataset] AS a
    LEFT JOIN 
        Products AS b ON a.Product_ID = b.Product_ID
) x;

-- 9. Finally, view the contents of the newly created 'new_table' to verify the data was saved correctly
SELECT * FROM new_table;




-- ======================================================================
-- STEP 1: DATABASE SETUP
-- ======================================================================

-- Create the new production database
CREATE DATABASE PROD;

-- Switch to the newly created 'PROD' database
USE PROD;


-- ======================================================================
-- STEP 2: DATA EXPLORATION & QUALITY CHECKS
-- ======================================================================

-- View all records in the main inventory dataset
SELECT * FROM [dbo].[Prod+Env+Inventory+Dataset];

-- Check for missing or empty order dates (Data Quality Check)
SELECT DISTINCT Order_Date_DD_MM_YYYY
FROM [dbo].[Prod+Env+Inventory+Dataset]
WHERE Order_Date_DD_MM_YYYY IS NULL 
   OR Order_Date_DD_MM_YYYY = '';

-- Get a list of all unique Product IDs currently in the inventory, sorted sequentially
SELECT DISTINCT Product_ID
FROM [dbo].[Prod+Env+Inventory+Dataset] 
ORDER BY Product_ID;

-- Find all unique demand categories/levels in the dataset
SELECT DISTINCT Demand 
FROM [dbo].[Prod+Env+Inventory+Dataset];


-- ======================================================================
-- STEP 3: DATA CORRECTION / UPDATES
-- ======================================================================

-- Standardize Product IDs: Change Product ID 21 to Product ID 7
UPDATE [dbo].[Prod+Env+Inventory+Dataset]
SET Product_ID = 7 
WHERE Product_ID = 21;

-- Standardize Product IDs: Change Product ID 22 to Product ID 7
UPDATE [dbo].[Prod+Env+Inventory+Dataset]
SET Product_ID = 7 
WHERE Product_ID = 22;


-- ======================================================================
-- STEP 4: DATA CONSOLIDATION & EXPORT
-- ======================================================================

-- Combine the inventory data with product details (Name, Price) 
-- and save the result into a brand new table called 'new_table'
SELECT * INTO new_table 
FROM (
    SELECT 
        a.[Order_Date_DD_MM_YYYY],
        a.Product_ID,
        a.Availability,
        a.Demand,
        b.Product_Name,
        b.Unit_Price
    FROM 
        [dbo].[Prod+Env+Inventory+Dataset] AS a
    LEFT JOIN 
        [dbo].[Products+(1)] AS b 
        ON a.Product_ID = b.Product_ID
) x;
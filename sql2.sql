drop database store;

create database store;

USE store;

SELECT * FROM rettail_store_datta;

USE store;

RENAME TABLE rettail_store_datta TO retail_store_data;

SELECT * FROM  retail_store_data;

/* Which category generates the highest total sales?*/
SELECT Category, SUM(Amount) AS Total_Sales
FROM store.retail_store_data
GROUP BY Category
ORDER BY Total_Sales DESC
LIMIT 1;

/* How many customers are there in each gender?*/
SELECT Gender, COUNT(*) AS Total_Customers
FROM store.retail_store_data
GROUP BY Gender;

/*Which category has the highest number of customers?*/
SELECT Category, COUNT(*) AS Total_Customers
FROM store.retail_store_data
GROUP BY Category
ORDER BY Total_Customers DESC
LIMIT 1;

SELECT * 
FROM store.retail_store_data
LIMIT 10;

USE store;

ALTER TABLE retail_store_data
MODIFY COLUMN Season VARCHAR(20);

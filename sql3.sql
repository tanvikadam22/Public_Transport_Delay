SELECT Restaurant_Name
FROM enhanced_zomato_dataset_clean
WHERE City = " Hyderabad";

SELECT DISTINCT City
FROM enhanced_zomato_dataset_clean;

SELECT Restaurant_Name
FROM enhanced_zomato_dataset_clean
WHERE City LIKE "%Hyder%";
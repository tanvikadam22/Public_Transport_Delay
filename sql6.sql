use food;

desc enhanced_zomato_dataset_clean;

USE food;

SELECT *
FROM enhanced_zomato_dataset_clean
WHERE Prices > 300;

USE food;

SELECT *
FROM enhanced_zomato_dataset_clean
WHERE Prices > 600;

SELECT *
FROM enhanced_zomato_dataset_clean
WHERE Average_Rating > 4;

SELECT *
FROM enhanced_zomato_dataset_clean
WHERE City = 'Hyderabad';

SELECT *
FROM enhanced_zomato_dataset_clean
WHERE Prices > 200
AND Average_Rating > 4;

use food;

SELECT *
FROM enhanced_zomato_dataset_clean
WHERE Prices > 800;

SELECT *
FROM enhanced_zomato_dataset_clean
WHERE Average_Rating  > 3;

SELECT * 
FROM enhanced_zomato_dataset_clean
WHERE City = "Mumbai";

SELECT * 
FROM enhanced_zomato_dataset_clean
WHERE Prices > 500
AND  Average_Rating > 4;

SELECT Restaurant_Name , City , Prices FROM enhanced_zomato_dataset_clean;

SELECT City, Restaurant_Name
FROM enhanced_zomato_dataset_clean
WHERE City = 'Hyderabad';

SELECT Restaurant_Name
FROM enhanced_zomato_dataset_clean
WHERE City = "Hyderabad";

SELECT *
FROM enhanced_zomato_dataset_clean
WHERE City = 'Delhi'
AND Prices < 300;

select * from enhanced_zomato_dataset_clean;



SELECT City, AVG(Dining_Rating) AS Average_Rating
FROM enhanced_zomato_dataset_clean
WHERE Prices > 400
GROUP BY City
HAVING AVG(Dining_Rating) > 3
ORDER BY Average_Rating DESC
LIMIT 5;

use college;
select * from teacher;
drop table teacher;

CREATE TABLE teacher (
    teacher_id INT,
    teacher_name VARCHAR(50),
    teacher_subject VARCHAR(50),
    age INT,
    salary DECIMAL(10,2),
    city VARCHAR(50),
    is_active BOOLEAN
);

INSERT INTO teacher (teacher_id, teacher_name, teacher_subject, age, salary, city, is_active) VALUES
(1, 'Alice Smith', 'Mathematics', 34, 55000.00, 'New York', TRUE),
(2, 'Bob Jones', 'History', 45, 62000.00, 'Chicago', TRUE),
(3, 'Charlie Brown', 'English', 29, 48000.00, 'Los Angeles', TRUE),
(4, 'Diana Prince', 'Physics', 38, 71000.00, 'Chicago', TRUE),
(5, 'Evan Wright', 'Chemistry', 52, 85000.00, 'Houston', FALSE),
(6, 'Fiona Gallagher', 'Biology', 31, 52000.00, 'New York', TRUE),
(7, 'George Clark', 'Mathematics', 41, 64000.00, 'Phoenix', TRUE),
(8, 'Hannah Abbott', 'English', 26, 45000.00, 'New York', TRUE),
(9, 'Ian Malcolm', 'Physics', NULL, 92000.00, 'Austin', TRUE), 
(10, 'Julia Roberts', 'History', 58, NULL, 'Los Angeles', FALSE); 

select * from teacher;

truncate table teacher;

alter table teacher
 drop column is_active;

alter table teacher
 add is_active boolean;

ALTER TABLE teacher
RENAME COLUMN teacher_name TO name;

UPDATE teacher
SET salary = 75000
WHERE teacher_id = 1;

DELETE FROM teacher
WHERE teacher_id = 10;








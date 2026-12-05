-- ALL PRACTICE HERE WITH ALL EXERCISE
USE COHORT130;

SELECT * FROM movies;

-- Exercise 1 — Tasks - start up
-- • Find the title of each film
-- • Find the director of each film
-- • Find the title and director of each film
-- • Find the title and year of each film
-- • Find all the information about each film

select distinct title from movies;
select distinct director from movies;
select title, director from movies;
select title, year from movies;
select * from movies;

-- Exercise 2 — Tasks           -- learn where  and comparision
-- • Find the movie with a row id of 6
-- • Find the movies released in the years 
-- between 2000 and 2010
-- • Find the movies not released in the years 
-- between 2000 and 2010
-- • Find the first 5 Pixar movies and their 
-- release year

select  id, title from movies where id = 6;
select title, year from movies where year between 2000 and 2010;
select title, year from movies where year not between 2000 and 2010;
select year, title from movies where id < 6;

-- SELECT column, another_column, …
-- FROM mytable
-- WHERE condition
-- AND/OR another_condition
-- AND/OR …

-- Exercise 3 — Tasks     and /or condition
-- • Find all the Toy Story movies 
-- • Find all the movies directed by John Lasseter 
-- • Find all the movies (and director) not directed by John Lasseter 
-- • Find all the WALL-* movies

select title, DIRECTOR from movies where title LIKE 'Toy%' ;
select title, DIRECTOR from movies where DIRECTOR = 'John Lessester';   # LIKE can also use
select title, DIRECTOR from movies where DIRECTOR <> 'John Lessester';  # NOT LIKE can also use
select title from movies where title LIKE 'wall%';

-- Select query with limited rows
-- SELECT column, another_column, …
-- FROM mytable
-- WHERE condition(s)
-- ORDER BY column ASC/DESC
-- LIMIT num_limit OFFSET num_offset;

-- Exercise 4 — Tasks
-- • List all directors of Pixar movies 
-- (alphabetically), without duplicates 
-- • List the last four Pixar movies released 
-- (ordered from most recent to least)
-- • List the first five Pixar movies sorted 
-- alphabetically
-- • List the next five Pixar movies sorted 
-- alphabetically

select distinct DIRECTOR from movies  order by DIRECTOR ASC ;
select title, YEAR from movies order by YEAR desc LIMIT 4;
select title, YEAR from movies order by YEAR Asc, TITLE ASC LIMIT 5;
select title, YEAR from movies order by YEAR Asc, TITLE ASC LIMIT 5 offset 5;

-- Review 1 — Tasks

create table north_american_cities(
 CITY char(20),
 COUNTRY char(20),
 POPULATION int,
 LATITUDE float,
 LONGITUDE float);
 
INSERT INTO	north_american_cities (CITY, COUNTRY, POPULATION, LATITUDE, LONGITUDE) 
VALUES ('Guadalajara', 'Mexico', 1500800, 20.659699, -103.349609),
('Toronto', 'Canada', 2795060, 43.653226, -79.383184),
('Houston', 'United States', 2195914, 29.760427, -95.369803),
('New York', 'United States', 8405837, 40.712784, -74.005941),
('Philadelphia', 'United States', 1553165, 39.952584, -75.165222),
('Havana', 'Cuba', 2106146, 23.054070, -82.345189),
('Mexico City', 'Mexico', 8555500, 19.432608, -99.133208),
('Phoenix', 'United States', 1513367, 33.448377, -112.074037),
('Los Angeles', 'United States', 3884307, 34.052234, -118.243685),
('Ecatepec de Morelos', 'Mexico', 1742000, 19.601841, -99.050674),
('Montreal', 'Canada', 1717767, 45.501689, -73.567256),
('Chicago', 'United States', 2718782, 41.878114, -87.629798);

-- • List all the Canadian cities and their populations
-- • Order all the cities in the United States by their latitude from north to south
-- • List all the cities west of Chicago, ordered from west to east
-- • List the two largest cities in Mexico (by population)
-- • List the third and fourth largest cities (by population) in the United States and their population

SELECT * FROM north_american_cities;
SELECT CITY, POPULATION FROM north_american_cities WHERE COUNTRY = 'CANADA';
SELECT CITY, LATITUDE FROM north_american_cities WHERE COUNTRY = 'United States' order by LATITUDE DESC;

-- • List all the cities west of Chicago, ordered from west to east
SELECT city, longitude
FROM north_american_cities
WHERE longitude < (
    SELECT longitude
    FROM north_american_cities
    WHERE city = 'Chicago')
ORDER BY longitude ASC;

SELECT CITY, POPULATION, COUNTRY
FROM north_american_cities
WHERE COUNTRY = 'Mexico'
ORDER BY POPULATION DESC
LIMIT 2;

SELECT CITY, POPULATION, COUNTRY
FROM north_american_cities
WHERE COUNTRY = 'United States'
ORDER BY POPULATION DESC
LIMIT 2
offset 2;

-- SELECT column, another_table_column, …
-- FROM mytable
-- INNER JOIN another_table
-- ON mytable.id = another_table.id
-- WHERE condition(s)
-- ORDER BY column, … ASC/DESC
-- LIMIT num_limit OFFSET num_offset;

-- Exercise 6 — Tasks                     ## join
-- • Find the domestic and international sales for each movie
-- • Show the sales numbers for each movie that did better internationally rather than domestically
-- • List all the movies by their ratings in descending order

select m.title , ms.Domestic_sales, ms.International_sales
from movies m inner join movie_sales ms
on ms.Movie_id = m.id;

select m.title , ms.Domestic_sales, ms.International_sales
from movies m inner join movie_sales ms
on ms.Movie_id = m.id
where ms.Domestic_sales < ms.International_sales;

select m.title , ms.Rating
from movies m inner join movie_sales ms
on ms.Movie_id = m.id
order by ms.Rating desc;

-- Exercise 7 — Tasks
-- • Find the list of all buildings that have employees
-- • Find the list of all buildings and their capacity
-- • List all buildings and the distinct employee roles 
-- in each building (including empty buildings)

select * from employee_building;

select distinct building from employee_building;

select * from building_capacity;

select distinct bc.Building_name, eb.role 
from building_capacity bc left join employee_building eb
on bc.Building_name = eb.Building;

-- Exercise 8 — Tasks
-- • Find the name and role of all employees who have not been assigned to a building 
-- • Find the names of the buildings that hold no employees

select name, role  
from employee_building
where building is null;

select bc.Building_name, bc.Capacity  
from building_capacity bc left join employee_building eb
on bc.Building_name = eb.Building
where eb.Building is null;

-- Exercise 9 — Tasks
-- • List all movies and their combined sales in millions of dollars
-- • List all movies and their ratings in percent
-- • List all movies that were released on even number years

select m.title, (ms.Domestic_sales + ms.International_sales) / 1000000 as combined_sales_in_millions
from movies m left join movie_sales ms
on m.id = ms.movie_id;

select m.title, ms.rating*10 as rating_percent
from movies m left join movie_sales ms
on m.id = ms.movie_id;

select title, year
from movies 
where year%2=0;

-- Exercise 10 — Tasks
-- • Find the longest time that an employee has been at the studio
-- • For each role, find the average number of years employed by employees in that role
-- • Find the total number of employee years worked in each building

select name , Years_employed
from employee_building
where Years_employed = (SELECT MAX(years_employed) FROM employee_building);

select role , avg(Years_employed) as Avg_Years_employed
from employee_building
group by role;

select building, sum(Years_employed) as Total_Years
from employee_building
group by building;

-- SELECT group_by_column, 
-- AGG_FUNC(column_expression) AS 
-- aggregate_result_alias, …
-- FROM mytable
-- WHERE condition
-- GROUP BY column
-- HAVING group_condition;

-- Exercise 11 — Tasks
-- • Find the number of Artists in the studio (without a HAVING clause)
-- • Find the number of Employees of each role in the studio
-- • Find the total number of years employed by all Engineers

select role , count(*) as Total_artist
from employee_building
where role = 'artist'
group by role;

select role , count(name) as Total_employee
from employee_building
group by role;

select role , sum(Years_employed) as Total_employed_years
from employee_building
group by role
having role = 'engineer';

-- SELECT DISTINCT column, AGG_FUNC(column_or_expression), 
-- FROM mytable
-- JOIN another_table
-- ON mytable.column = another_table.column
-- WHERE constraint_expression
-- GROUP BY column
-- HAVING constraint_expression
-- ORDER BY column ASC/DESC
-- LIMIT count OFFSET COUNT;

-- Exercise 12 — Tasks
-- • Find the number of movies each director has 
-- directed
-- • Find the total domestic and international sales 
-- that can be attributed to each director

SELECT director, COUNT(*) AS total_movie FROM movies GROUP BY director;

SELECT m.director, 
sum(ms.Domestic_sales) as total_Domestic_sales, 
sum(ms.International_sales) as total_International_sales
FROM movies m left join movie_sales ms 
on m.id = ms.movie_id
GROUP BY director;
-- 1) Exporting tables
-- Select all columns from the 'restaurants' table with alias 'r'
SELECT * FROM restaurants;

drop table if exists sirsa_restaurants;
drop table if exists city_statistics;
drop table if exists expensive_restaurants;

-- Create a new table names 'sirsa_restaurants' containing restaurants of sirsa only
create table if not exists sirsa_restaurants as SELECT * FROM restaurants where city = 'sirsa';
select * from sirsa_restaurants;

-- Create a new table named 'city_statistics' containing aggregated statistics for each city
create table if not exists city_statistics as 
	SELECT city , avg(rating) as avg_rating, count(*) as num_of_restaurants FROM restaurants group by city;
select * from city_statistics;

-- Create a new table named 'expensive_restaurants' containing restaurants with a cost greater than 500
create table if not exists expensive_restaurants as 
	SELECT * from restaurants where cost > 500;
select * from expensive_restaurants;


-- 02) Temporary tables

drop table if exists temp_restaurants;
drop table if exists temp_restaurants_sirsa;
drop table if exists temp_city_statistics;
drop table if exists temp_expensive_restaurants;

-- Creatae your first temporary table
create temporary table temp_restaurants as SELECT * FROM restaurants;
select * from temp_restaurants;

-- Drop temporary tables if they exist
drop table if exists temp_restaurants;

-- Create a new temporary table named 'sirsa_restaurants' containing restaurants of Sirsa only
create temporary table temp_restaurants_sirsa as SELECT * FROM restaurants where city = 'sirsa';
select * from temp_restaurants_sirsa;

-- Create a new temporary table named 'city_statistics' containing aggregated statistics for each city
create temporary table if not exists temp_city_statistics as 
	SELECT city , avg(rating) as avg_rating, count(*) as num_of_restaurants FROM restaurants group by city;
select * from city_statistics;

-- Create a new temporary table named 'expensive_restaurants' containing restaurants with a cost greater than 500
create temporary table if not exists temp_expensive_restaurants as 
	SELECT * from restaurants where cost > 500;
select * from temp_expensive_restaurants;



-- 03) alias
-- Select all columns from the 'restaurants' table with alias 'r'
select * from restaurants as rest;

-- Select the city and the average cost of restaurants in each city using table aliases and aggregate functions
select rest.city, avg(rest.cost) as 'avg_cost' 
from restaurants as rest 
group by rest.city;

-- Select restaurants that have a higher rating than the average rating of all restaurants in the same city using self-referencing query with table aliases
select rest.*
from restaurants as rest 
where rest.rating > (select avg(rating) from restaurants where city = rest.city);
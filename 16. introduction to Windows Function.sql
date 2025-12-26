use anusql;
select * from restaurants;


-- (1)create new column containing average rating of restaurants throughout the dataset
select *, rating from restaurants;
-- window ( over() )
select *, avg(rating) over() from restaurants;
-- or
select *, round(avg(rating) over(), 2 ) as 'avg_rating' from restaurants;


-- (2) create a new column containing avg rating_count of restaurants throughout the dataset
select *, round(avg(rating_count) over(),0) as 'avg_rating_count' from restaurants;

-- (3) create new column containing average cost of restaurants throughout the dataset
select *, round(avg(cost) over(),0) as 'avg_cost' from restaurants;

-- (4) create column containing avg, min, max of cost,rating,rating_count of restaurants
select id, name, city, cuisine, rating,
       round(max(rating) over(), 2) as 'max_rating',
       round(min(rating) over(), 2) as 'min_rating',
       round(avg(rating) over(), 2) as 'avg_rating',
       
	   round(max(cost) over(), 2) as 'max_cost',
       round(min(cost) over(), 2) as 'min_cost',
       round(avg(cost) over(), 2) as 'avg_cost',
       
       round(max(rating_count) over(), 2) as 'max_rating_count',
       round(min(rating_count) over(), 2) as 'min_rating_count',
       round(avg(rating_count) over(), 2) as 'avg_rating_count'
from restaurants;       

-- (5)create column containing average cost of the city where the specific restaurant is
select *, round(avg(cost) over( partition by city) ) as 'avg_cost' from restaurants;


-- (6) Create column containing average cost of the cuisine which that specific restaurant is servings
select *, round(avg(cost) over( partition by cuisine) ) as 'avg_cost' from restaurants;

-- (7) create each column together
select *,
    round(avg(cost) over( partition by city) ) as 'avg_cost_city',
    round(avg(cost) over( partition by cuisine) ) as 'avg_cost_cuisine'
from restaurants;    

-- (8) List the restaurants whose cost is more than the average cost of the restaurants
select * from restaurants where cost > (select avg(cost) from restaurants );

select * from (select *, avg(cost) over() as 'avg_cost' from restaurants) t where t.cost > t.avg_cost;

-- (9) List the restaurants whose cuisine cost is more than the average cost of the restaurant?
select * from (select *, avg(cost) over(partition by cuisine) as 'avg_cost' from restaurants) t where t.cost > t.avg_cost;
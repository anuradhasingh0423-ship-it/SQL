use anusql;

select * from data;

-- Finding the number of products in the dataset
SELECT count(*) as total_product FROM data;
SELECT count(product_name) as total_product FROM data;

-- 2. AVG(): Calculating the Average2. AVG(): Calculating the Average
SELECT AVG(discounted_price) AS average_price FROM data;
SELECT AVG(marked_price) AS average_price FROM data;

-- 3. MAX(): Finding the Maximum Value
SELECT MAX(discounted_price) AS highest_discounted_price FROM data;
SELECT MAX(marked_price) AS highest_marked_price FROM data;

-- 4. MIN(): Finding the Minimum Value
SELECT MIN(discounted_price) AS lowest_discounted_price FROM data;
SELECT MIN(marked_price) AS lowest_marked_price FROM data;

-- 5. SUM(): Summing Values
select sum(rating_count) as total_rating from data;

-- 6. DISTINCT and COUNT(): Counting Unique Values
select distinct(brand_name) as brands from data;
select count(distinct(brand_name)) as total_brands from data;
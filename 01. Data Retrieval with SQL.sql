-- 01. create database
use anusql;
create table Employees(
      employee_id int primary key,
      name varchar(50),
      age int,
      department varchar(50)
);

insert into Employees (employee_id, name, age, department) values
(1, 'komal',35, 'Sales'),
(2, 'lavanya', 21, 'Marketing'),
(3, 'rohit', 20, 'Full Stack developer'),
(4, 'Anuradha', 21, 'Ai Engineer'),
(5, 'shruti',21, 'Software Developer' ),
(6, 'Atul Singh',20,'HR'),
(7, 'David', 42, 'HR'),
(8, 'Jessica', 31, 'Marketing'),
(9, 'Richard', 37, NULL),
(10, 'Michelle', 26, 'Finance'),
(11, 'Daniel', 34, 'Operations'),
(12, 'Laura', 38, 'Sales'),
(13, 'Mark', 27, NULL),
(14, 'Jennifer', 32, 'Marketing'),
(15, 'Andrew', 39, 'HR'),
(16, 'Elizabeth', 24, 'Finance'),
(17, 'Matthew', 30, 'Operations'),
(18, 'Samantha', 36, 'Sales'),
(19, 'Christopher', NULL, 'Marketing'),
(20, 'Stephanie', 41, 'HR'),
(21, 'Kevin', 29, 'Finance'),
(22, 'Amanda', 35, 'Operations'),
(23, 'Jason', 33, 'Sales'),
(24, 'Nicole', 28, 'Marketing'),
(25, 'Ryan', 39, 'HR'),
(26, 'Ashley', 27, NULL),
(27, 'Justin', 36, 'Finance'),
(28, 'Rachel', 31, 'Operations'),
(29, 'Eric', 40, 'Sales'),
(30, 'Megan', 25, 'Marketing'),
(31, 'Brandon', 37, 'HR'),
(32, 'Kimberly', 30, 'Finance'),
(33, 'Tyler', 24, 'Operations'),
(34, 'Heather', 38, 'Sales'),
(35, 'Jeffrey', 31, 'Marketing'),
(36, 'Melissa', 40, 'HR'),
(37, 'Scott', 26, 'Finance'),
(38, 'Tiffany', 35, 'Operations'),
(39, 'Joshua', 33, 'Sales'),
(40, 'Lauren', 29, 'Marketing'),
(41, 'Brian', 42, 'HR'),
(42, 'Christina', 27, 'Finance'),
(43, 'Kyle', 34, 'Operations'),
(44, 'Victoria', 39, 'Sales'),
(45, 'Nathan', 28, 'Marketing'),
(46, 'Amy', 36, 'HR'),
(47, 'Patrick', 25, 'Finance'),
(48, 'Kelly', 30, 'Operations'),
(49, 'Adam', 37, 'Sales'),
(50, 'Christine', 31, 'Marketing'),
(51, 'Gregory', 40, 'HR'),
(52, 'Maria', 26, 'Finance'),
(53, 'Jonathan', 38, 'Operations'),
(54, 'Lisa', 32, 'Sales'),
(55, 'Shawn', 29, 'Marketing'),
(56, 'Julie', 41, 'HR'),
(57, 'Stephen', 27, 'Finance'),
(58, 'Jamie', 34, 'Operations'),
(59, 'Rebecca', 39, 'Sales'),
(60, 'Aaron', NULL, 'Marketing'),
(61, 'Jacqueline', 35, 'HR'),
(62, 'Derek', 30, 'Finance'),
(63, 'Hannah', 24, 'Operations'),
(64, 'Edward', 37, 'Sales'),
(65, 'Cassandra', 31, 'Marketing'),
(66, 'Alexander', 40, 'HR'),
(67, 'Kristen', 26, 'Finance'),
(68, 'Zachary', 38, 'Operations'),
(69, 'April', 32, 'Sales'),
(70, 'Jeremy', 29, 'Marketing'),
(71, 'Katherine', 41, 'HR'),
(72, 'Dylan', 27, 'Finance'),
(73, 'Lindsay', 34, 'Operations'),
(74, 'Travis', 39, 'Sales'),
(75, 'Allison', 25, 'Marketing'),
(76, 'Phillip', 42, 'HR'),
(77, 'Kelsey', 28, 'Finance'),
(78, 'Cody', 36, 'Operations'),
(79, 'Bethany', 33, 'Sales'),
(80, 'Wesley', 30, 'Marketing'),
(81, 'Monica', 41, 'HR'),
(82, 'Brett', 26, 'Finance'),
(83, 'Tara', 35, 'Operations'),
(84, 'Gerald', 31, 'Sales'),
(85, 'Erin', 40, 'Marketing'),
(86, 'Donald', 27, 'HR'),
(87, 'Pamela', 38, 'Finance'),
(88, 'Logan', 32, 'Operations'),
(89, 'Christine', 39, 'Sales'),
(90, 'Justin', 25, 'Marketing'),
(91, 'Anna', 42, 'HR'),
(92, 'Bryan', 28, 'Finance'),
(93, 'Leah', 36, 'Operations'),
(94, 'Keith', 33, 'Sales'),
(95, 'Caitlin', 29, 'Marketing'),
(96, 'Alexander', 40, 'HR'),
(97, 'Cassandra', 27, 'Finance'),
(98, 'Jared', 34, 'Operations'),
(99, 'Tiffany', 39, 'Sales'),
(100, 'Joshua', 31, 'Marketing'),
(101, 'John', 35, 'Sales'),
(102, 'Alice', 28, 'Marketing'),
(103, 'Bob', 40, 'HR'),
(104, 'Sarah', 33, 'Finance'),
(105, 'Michael', 25, 'Operations'),
(106, 'Emily', 29, 'Sales');



-- 02 select sql
use anusql;
select * from Employees;

select * from anusql.Employees;

select age, name from Employees;

select name as employee_age, age as employee_age from Employees;


-- 03 where sql
-- (a) employees with age more than 30
select * from employees where age > 30;
-- age less than 30
select * from employees where age < 30;

-- (b) employees with age more than 30 from sales
select * from employees where age > 30 and department = 'sales';

-- (c) employess with age more than 30 from Marketing
select * from employees where age > 30 and department = 'Marketing';
-- here only and not &
select * from employees where age > 20 and department = 'sales';

-- (d)  employees with age in range 30-40 years
select * from employees where age >= 30 and age <= 40;
select * from employees where age between 30 and 40;

-- (e) employees from sales or marketing
select * from employees where department = 'Marketing' or department = 'sales';

-- (f) searching for name starting with Jo
select * from employees where name like 'Jo%';
-- example
select * from employees where name like '%A';

-- (g) getting only not null data of departments
select * from employees where department is not null;

-- (h) getting only not null data throughout the table
select * from Employees where department is not null and age is not null;

SELECT *
FROM Employees
WHERE department IS NOT NULL 
  AND age IS NOT NULL;


-- for null 
select * from employees
where department is null
and age is null;

-- department null 
select * from employees where department is null;

-- (i) getting data using IN command
select * from employees where department in ('Sales','Marketing');

-- (j) getting data using NOT IN command
select * from employees where department not in ('Sales','Marketing');

-- (k) Marketing or Sales people with age more than 30
select * from employees where (department in ('Sales','Marketing')) and age > 30;

-- (l) HR people with age more than 30
select * from employees where department = 'HR' and age > 30;



-- 04. limit & offset 
select * from employees limit 5;

select * from employees limit 4 offset 10;

select * from employees where department = 'Sales' limit 5 offset 0;

select * from employees where department = 'Sales' limit 5;
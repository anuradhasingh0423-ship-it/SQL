-- drop table if exists users;
-- create database users;

use users;

create table if not exists users.users_2023 (UserID int primary key, Name varchar(50));
create table if not exists users.users_2024 (UserID int primary key, Name varchar(50));
create table if not exists users.users_2025 (UserID int primary key, Name varchar(50));


insert into users.users_2023 (UserID, Name) values (4, 'Anu'), (2, 'Rohit'), (3, 'Aradhya');
insert into users.users_2024 (UserID, Name) values (1, 'Anu'), (2, 'Rohit'), (3, 'Aradhya'), (4, 'Devi');
insert into users.users_2024 (UserID, Name) values (1, 'Anu'), (2, 'Rohit'), (3, 'Aradhya'), (4, 'Devi'), (5, 'Dev');

select * from users.users_2023;
select * from users.users_2024;
select * from users.users_2025;

select * from users_2023;
select * from users_2024;
select * from users_2025;

-- inner join
select *
from users.users_2023 as t_2023
inner join users.users_2024 as t_2024
    on t_2023.UserID = t_2024.UserID;

select *
from users.users_2024 as t_2024
inner join users.users_2023 as t_2023
    on t_2024.UserID = t_2023.UserID;
    
SELECT *
FROM users.users_2024 AS t_2024
INNER JOIN users.users_2025 AS t_2025
    ON t_2024.UserID = t_2025.UserID;


SELECT *    
FROM users.users_2023 AS t_2023
INNER JOIN users.users_2025 AS t_2025
    ON t_2023.UserID = t_2025.UserID;    


SELECT *
FROM users.users_2023 AS t_2023
INNER JOIN users.users_2024 AS t_2024 ON t_2023.UserID = t_2024.UserID
INNER JOIN users.users_2025 AS t_2025 ON t_2025.UserID = t_2023.UserID;


-- left join 2023->2024
SELECT *
FROM users.users_2023 AS t_2023
LEFT JOIN users.users_2024 AS t_2024
    ON t_2023.UserID = t_2024.UserID;
    
-- 2024->2025
SELECT *
FROM users.users_2024 AS t_2024
LEFT JOIN users.users_2025 AS t_2025
    ON t_2024.UserID = t_2025.UserID;
    
-- 2025-->2023
SELECT *
FROM users.users_2025 AS t_2025
LEFT JOIN users.users_2023 AS t_2023
    ON t_2025.UserID = t_2023.UserID;
    
-- Right join 2023->2024
SELECT *
FROM users.users_2023 AS t_2023
RIGHT JOIN users.users_2024 AS t_2024
    ON t_2023.UserID = t_2024.UserID;
    
 -- 2024->2025
SELECT *
FROM users.users_2024 AS t_2024
RIGHT JOIN users.users_2025 AS t_2025
    ON t_2024.UserID = t_2025.UserID;

-- 2025->2023
SELECT *
FROM users.users_2025 AS t_2025
RIGHT JOIN users.users_2023 AS t_2023
    ON t_2025.UserID = t_2023.UserID;

-- full outer join : 2023-->2024
SELECT *
FROM users.users_2023 AS t_2023
LEFT JOIN users.users_2024 AS t_2024
    ON t_2023.UserID = t_2024.UserID

UNION

SELECT *
FROM users.users_2023 AS t_2023
RIGHT JOIN users.users_2024 AS t_2024
    ON t_2023.UserID = t_2024.UserID;

-- 2024-->2025
SELECT *
FROM users.users_2024 AS t_2024
LEFT JOIN users.users_2025 AS t_2025
    ON t_2024.UserID = t_2025.UserID

UNION

SELECT *
FROM users.users_2024 AS t_2024
RIGHT JOIN users.users_2025 AS t_2025
    ON t_2024.UserID = t_2025.UserID;

-- 2023->2025
SELECT *
FROM users.users_2023 AS t_2023
LEFT JOIN users.users_2025 AS t_2025
    ON t_2023.UserID = t_2025.UserID

UNION

SELECT *
FROM users.users_2023 AS t_2023
RIGHT JOIN users.users_2025 AS t_2025
    ON t_2023.UserID = t_2025.UserID;


-- cross join 2023-2024
SELECT *
FROM users.users_2023 AS t_2023
CROSS JOIN users.users_2024 AS t_2024;

-- 2024-2025
SELECT *
FROM users.users_2024 AS t_2024
CROSS JOIN users.users_2025 AS t_2025;

-- 2023-2025
SELECT *
FROM users.users_2023 AS t_2023
CROSS JOIN users.users_2025 AS t_2025;

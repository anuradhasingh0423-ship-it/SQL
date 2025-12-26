use anusql;
select * from employees;

-- 01 basic case for sales team
select name,
case department
     when 'Sales' then 'sales team'
     else 'other'
end as employee_name from Employees;

-- for HR
select name,
case department
	when 'HR' then 'HR team'
    else 'other'
end as employee_name from employees;    

-- for Marketing 
select name,
case department
     when 'Marketing' then 'Marketing team'
     else 'other'
end as employee_name from employees;

-- 02 basic case for sales and marketing team
select name,
case department
     when 'sales' then 'sales team'
     when 'Marketing' then 'Marketing team'
     else 'other'
end as employee_name from employees;     

-- cases with respect to age
select name,
case
    when age < 30 then 'Young'
    when age <= 30 and age <= 40 then 'mid-age'
    else 'Senior'
end as employee_name from employees;

-- nested cases
select name,
case
    when age < 30 then
       case
           when department = 'Sales' then 'Jr sales'
           else 'junior'
       end
    when age >= 30 and age <= 40 then 'middle'
    else 'Senior'
end as employee_id from employees;


--  Dealing with null departments
select name,
case
    when department is null then 'No Department Assigned'
    else department
end as department_status from employees;    
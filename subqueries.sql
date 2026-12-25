use mysqllearning10;
-- two query => result sub query => update,select,delete

select max(staff_salary) from staff_table;
select min(staff_salary) from staff_table;

select * from staff_table 
where staff_salary =(select max(staff_salary) from staff_table);
create view secondminsalary as select * from staff_table
where staff_salary>
(select min(staff_salary) from staff_table) order by staff_salary asc;

-- second join person
 select  min(staff_doj) from staff_table;
 
 
 select * from staff_table 
 where staff_doj >(select min(staff_doj) from staff_table) order by  staff_doj;
 
 --  2 to n =>id  
  select * from staff_table 
 where id>(select min(id) from staff_table) order by  id;
 
 
 -- first 3 min salary
 select * from staff_table order by staff_salary desc limit 3;
-- Find employees earning more than average salary
select * from staff_table 
where staff_salary>(select avg(staff_salary) from staff_table) ;
select avg(staff_salary) from staff_table;
select * from staff_table where staff_salary<(select avg(staff_salary) from staff_table) order by staff_salary desc;

-- upadate delete select => two query => subquery
update staff_table set staff_salary= staff_salary-10000 where staff_salary=
 (select max(staff_salary) from
 (select staff_salary from staff_table) as max_salary);
 
 set sql_safe_updates=0;

update staff_table set staff_role="HR" where id = (select max(staff_salary) from 
(select id from staff_table order by staff_id  desc limit 1 )as find_id);

-- delete
delete from staff_table where id=
(select id from (select id from staff_table order by id desc limit 1) as delete_lastid); 

select * from staff_table order by id desc;
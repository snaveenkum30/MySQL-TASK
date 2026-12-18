use college;
alter table student add column email varchar(20) not null;
alter table student drop column email;
set sql_safe_updates=0;
alter table student add column email varchar(20) unique key;
alter table student add constraint `age_new` check(18<=age);

use mysqllearning10;
alter table studentdetails modify column city varchar(30) default "chennai"; 
select sum(staff_salary) from staff_table;
select avg(staff_salary) from staff_table;
select count(staff_salary) from staff_table;
select max(staff_salary) from staff_table;
select min(staff_salary) from staff_table;
select count(staff_role), staff_role from staff_table group by staff_role;



 


show create table student;
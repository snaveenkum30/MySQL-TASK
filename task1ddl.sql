use employee;
create table employees(
emp_id int,
emp_name varchar(20),
salary int,
joining_date date,
city varchar(15)
);
insert employees value (101,"varun",10000,"2026-01-10","chennai"),(102,"allem",15000,"2025-02-21","banglore"),(103,"ruthu",7000,"2024-03-29","kolkata")
,(104,"charan",8000,"2023-09-13","westbengal"),(105,"kumar",5000,"2026-09-30","andra");
desc employees;
show create table employees;
update employees set salary=10000 where emp_id=105;
set sql_safe_updates=0;
delete from employees where emp_id=104;
alter table employees add column experience varchar(25); 
alter table employees modify column salary bigint;


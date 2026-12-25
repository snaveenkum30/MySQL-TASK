use mysqllearning10;

select * from staff_table where staff_salary>
(select avg(staff_salary) from staff_table) order by staff_salary;
select avg(staff_salary) from staff_table;

select * from staff_table
 where staff_salary<(select max(staff_salary) from staff_table)
 order by staff_salary desc limit 2 ;
 select max(staff_salary) from staff_table;
 
 select * from studentdetails
 where age > (select avg(age) from studentdetails) 
 order by age limit 2; 
 
 select * from products
 where product_price >(select avg(product_price) from products)
 order by product_price;
 select avg(product_price) from products;
 
 select * from staff_table where staff_role =  (select staff_role from staff_table where staff_name= "ravi");
 
 
 
 
 select staff_role, avg(staff_salary) as avg_salary
from staff_table
group by staff_role
having avg(staff_salary) > (
    select avg(staff_salary)
    from staff_table
);
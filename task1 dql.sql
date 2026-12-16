SELECT * FROM mysqllearning10.products;
use mysqllearning10;
alter table products drop column ex_date;
alter table products drop column `code`;
alter table products drop column company_name;
alter table products add column quantity int;
alter table products add column category varchar(20);
insert into products values (101, 'Laptop', 55000, 10, 'Electronics'),
(102, 'Mouse', 500, 25, 'Accessories'),
(103, 'Keyboard', 1500, 15, 'Accessories'),
(104, 'Mobile', 25000, 20, 'Electronics'),
(105, 'Chair', 3000, 8, 'Furniture');

select * from products;
select * from products where product_price>1000;
select * from products where category="electronics";
select * from products where product_price between 10000 and 30000;
select * from products order by product_price desc;

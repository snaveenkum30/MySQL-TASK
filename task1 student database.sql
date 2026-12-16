create database college;
use college;
create table student(
student_id int primary key,
student_name varchar(25) not null,
age int check(18<=age),
email varchar(30) unique,
department char(10),
phoneno bigint
);

insert into student values (01,"ravi",22,"ravi234@gmail.com","CSE",1234543211),(02,"ram",23,"ram456@yahoo.com","ECE",9876154321),(03,"karthi",19,"karthi12@gmail.com","IT",6789054321),
(04,"vishnu",28,"vishh@gmail.com","MECH",2345676543),(05,"raj",24,"rajrock@gmail.com","EEE",7890165432);
update student set age=25 where student_id=04;
 




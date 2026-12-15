use mysqllearning10;
create table studentdetails(
student_id int,
student_name varchar(25),
age tinyint,
department varchar(50),
city varchar(30)
);
insert into studentdetails value (101,"rahul",20,"CSE","chennai"),(102,"madesh",22,"IT","kolkata"),(103,"kanish",21,"MECH","andrapradesh"),
(104,"ram",25,"EEE","goa"),(105,"kumar",28,"ECE","mumbai");

update studentdetails set department="java" where student_id=101;
delete from studentdetails where student_id=105;

select * from studentdetails;





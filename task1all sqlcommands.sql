create database hospital;
use hospital;
create table patient(
patient_id int primary key,
patient_name varchar(20) not null,
age int check(18<=age),
email varchar(20) unique key,
doctor_id varchar(20),
fees int default 200
);
show create table patient;

use mysqllearning10;
create table account(
account_id int,
account_holder varchar(10),
balance int,
branch varchar(10)
);
grant select,insert on account to "mysqlclient";
revoke insert on account from "mysqlclient";
start transaction;
insert into account value (101,"sriram",3000,"egmore"),(102,"arun",1500,"navalur");
savepoint insert11;
update account set balance=2000 where account_id=102;
set sql_safe_updates=0;
rollback to insert11;	
commit;



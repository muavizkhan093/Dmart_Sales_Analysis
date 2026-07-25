#CREATE
create database bankingdb;
use bankingdb;
show databases;
create table customers(
customer_id int primary key,
firstname varchar(20) not null,
lastname varchar(20) not null,
phonenumber int unique,
email varchar(100),
occupation varchar(50),
salary decimal(6,2));
desc Accounts;   #to describe a table
drop table customers; #to drop a table

#ALTER
#alter table customers add column creation_date date not null;
alter table customers drop column occupation;
alter table customers modify column salary decimal(7,2);
alter table customers modify column salary decimal(10,2);
alter table customers add column creation_date1 date;
select * from customers ;
update customers set creation_date1= "2024-06-11" where customer_id=1;
update customers set creation_date1= "2026-07-21" where customer_id= 11;
update customers set creation_date1= "2026-07-17" where customer_id= 12;
update customers set creation_date1= "2026-07-26" where customer_id=13;
update customers set creation_date1="2026-07-10" where customer_id=14;
create table accounts(
accountID int,
account_type varchar(50),
balance decimal(7,2),
customer_id int, foreign key(customer_id) references customers(customer_id));
alter table accounts add constraint fk_accounts foreign key(customer_id) references customers(customer_id);


create table Transactions1(
TransactonID int,
Transaction_date date,
Accounts decimal(6,2));
insert into transactions1(transactionsID,Transaction_date,accounts)values
(111,"2026-07-21",6553.1),
(222,"2026-07-26",729.93),
(333,"2026-07-17",9262.82);
select*from Transactions1;
#INSERT
insert into customers(customer_id,firstname,lastname,phonenumber,email,salary)
values (11,"Muaviz","Khan",8286947914,"muaviz@gmail.com",2554.24);
insert into customers(customer_id,firstname,lastname,phonenumber,email,salary)
values (12,"Kajal","Pande",9999999999,"kajal@gmail.com",1246.00);
insert into customers(customer_id,firstname,lastname,phonenumber,email,salary)
values (14,"Rahul","Jain",1010101010,"rahul@gmail.com",6825.49);
insert into customers(customer_id,firstname,lastname,phonenumber,email,salary)
values(13,"Ram","Kumar",2323232323,"ram@gmail.com",36747358.00);
#insert into customers(customer_id,firstname,lastname,phonenumber,email,salary,creation_date)
#values(15,"Maria",);


insert into accounts(accountID,account_type,balance,customer_id)values
(227,"Saving",464.00,11),
(338,"Deposite",232.62,12),
(786,"Cash",28864.73,14);
select * from customers;
desc customers;
alter table customers modify column phonenumber bigint unique;

#UPDATE
update customers set email="khanmuaviz@gamil.com" where firstname="Muaviz";
set sql_safe_updates=0;              #to display safe update
update customers set lastname="Shaikh" where phonenumber=8286947914;
update customers set lastname="khan" where customer_id=12;


#DELETE
delete from accounts where accountID = 11;
set sql_safe_updates = 0;
delete from accounts;
#delete from customers;
#set sql_safe_updates = 0;

truncate table accounts;
select * from accounts;


#DQL
select*from customers;
select phonenumber from customers where customer_id = 11;
select firstname,phonenumber from customers where customer_id = 11;
select customer_id from customers where customer_id = 12;
select customer_id,salary from customers where customer_id = 12;
select customer_id from customers where customer_id = 14;
select customer_id,salary from customers where customer_id = 14;

select accountID,balance from accounts where balance >100;
select max(balance) from accounts;
select min(balance) from accounts;
select count(balance) from accounts;
select sum(balance) from accounts;
select avg(balance) from accounts;
select balance from accounts order by balance;  #give default accending order.
select balance from accounts order by balance desc;
select balance from accounts order by balance desc limit 1;
select balance from accounts order by balance desc limit 1 offset 1;
select balance from accounts order by balance desc limit 1 offset 2;

#GROUP BY
select*from accounts;
select max(balance), account_type from accounts group by account_type;
select account_type from accounts group by account_type;
select distinct account_type from accounts;

select * from customers;
select email from customers where firstname like "s%";
select email from customers where firstname like "R%";
select firstname,email from customers where firstname like "R%";
select lastname,email from customers where firstname like "k%";
select phonenumber from customers where "14%";
select phonenumber from customers where phonenumber like "8%";


select lastname,phonenumber,email from customers where lastname like "%an%";
select lastname,phonenumber,email from customers where lastname like "_an%";
select lastname,phonenumber,email from customers where lastname like "__an%";
select firstname,phonenumber,email from customers where firstname like "%iz%";

#LOGICAL OPERATORS(and,or)
select * from customers;
select customer_id, firstname from customers where salary>1000;
select customer_id, firstname from customers where salary>1000 and creation_date1 > "2026-06-17";    
select customer_id, firstname from customers where salary>1000 or creation_date1 > "2026-07-17";
select customer_id,firstname from customers where salary>5000 and creation_date1 = "2026-07-21";

select accountID, balance from accounts where balance>5000;
select accountID, balance from accounts where balance>2000 and account_type>"current";
select account_type,customerid, amount from transactions1 where amount between 200 and 3000;

select*from Transactions1;



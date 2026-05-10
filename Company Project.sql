-- database related queries --
 
create database company;
show databases;

CREATE DATABASE IF NOT EXISTS company;
drop database company;
DROP DATABASE IF EXISTS company; 
   
use company;



-- company tables queries

-- Table-1
-- Create the employees table
CREATE TABLE employees (
  -- Unique identifier for each employee
  id INT PRIMARY KEY AUTO_INCREMENT,
  -- First name of the employee
  first_name VARCHAR(50) NOT NULL,
  -- Last name of the employee
  last_name VARCHAR(50) NOT NULL,
  -- Email address of the employee
  email VARCHAR(100) NOT NULL UNIQUE,
  -- Phone number of the employee
  phone VARCHAR(20) NOT NULL,
  -- Department ID of the employee
  department_id INT NOT NULL,
  -- Job title of the employee
  job_title VARCHAR(50) NOT NULL,
  -- Hire date of the employee
  hire_date DATE NOT NULL,
  -- Salary of the employee
  salary DECIMAL(10, 2) NOT NULL
);

-- insert records in employee table

insert into employees
values
(1,'dhiraj','padave','dhiraj.padave@yahoo.co.in','9892949719',1,'senior engineer','2015-12-11',25000.00),
(2,'ravi','sharma','ravi.sharma@gmail.com','9988776655',2,'junior engineer','2018-05-21',18000.00),
(3,'neha','verma','neha.verma@hotmail.com','9876543210',3,'project manager','2020-01-15',35000.00),
(4,'arjun','kumar','arjun.kumar@yahoo.com','8765432109',4,'software developer','2019-03-30',22000.00),
(5,'meera','patel','meera.patel@gmail.com','9654321987',5,'data analyst','2021-07-22',24000.00),
(6,'suresh','mishra','suresh.mishra@outlook.com','9123456789',6,'senior architect','2017-11-05',40000.00),
(7,'pooja','gupta','pooja.gupta@yahoo.com','9988776644',7,'web designer','2016-08-12',21000.00),
(8,'vinay','singh','vinay.singh@gmail.com','9876543211',8,'quality analyst','2019-12-30',23000.00),
(9,'kiran','naik','kiran.naik@hotmail.com','9654321976',9,'network engineer','2022-02-10',26000.00),
(10,'sneha','jain','sneha.jain@yahoo.com','8765432190',10,'database administrator','2023-09-01',28000.00);

select * from employees;


-- alias
select * from employees;
select * from projects;
select e.first_name,e.last_name,p.name from employees as e,projects as p;
select e.first_name,e.last_name,p.name from employees as e,projects as p where e.first_name = 'dhiraj';
select e.name,e.budget from projects e;
-- ---------------------------------------
-- create view with alias	
create or replace view employeeproject as
select e.id as mainid,e.first_name as firstname,e.last_name as lastname,p.name projectname 
from employees e
join projects p on e.id = p.manager_id;
select * from employeeproject;
drop view if exists employeeproject;
-- ---------------------------------------------
-- inner join
select employees.id,employees.first_name,projects.name 
from employees
inner join projects on employees.id = projects.manager_id;

-- left join
select employees.id,employees.first_name,projects.name
from employees
left join projects on employees.id = projects.manager_id;

-- right join
select employees.id,employees.last_name,projects.name
from employees
right join projects on employees.id = projects.manager_id;

-- cross join
select employees.id,employees.first_name,projects.name
from employees
cross join projects;

-- self join
select employees.id,employees.first_name,projects.name
from employees,projects
where employees.id = projects.manager_id;

select employees.id,employees.first_name,projects.name
from employees,projects
where employees.id != projects.manager_id;

select employees.id,employees.first_name,projects.name
from employees,projects;

-- full join

select employees.id,employees.first_name,projects.name 
from employees
left join projects on employees.id = projects.manager_id
union
select employees.id,employees.last_name,projects.name
from employees
right join projects on employees.id = projects.manager_id;

-- user defined functions
delimiter //
create function add_numbers(a int,b int)
returns int
deterministic
begin
	return a + b;
end 
// delimiter ;

select add_numbers(2,6) as sum;

delimiter //
create function multiply(a int,b int)
returns int
deterministic
begin
	return a * b;
end
// delimiter ;

select multiply(2,8) as multiply;

delimiter //
create function full_name(first_name varchar(50),second_name varchar(50))
returns varchar(100)
deterministic
begin 
	return concat(first_name,' ',second_name);
end
// delimiter ;

select full_name('dhiraj','padave') as name;

-- CTE
with activeemployee as (
	select id,first_name,last_name 
    from employees
    where id > 5
)
select * from activeemployee;

with employeeproject as (
	select e.id as nameid,e.first_name as firstname,e.last_name as lastname,p.name as projectname
    from employees e
    join projects p on e.id = p.manager_id
)
select * from employeeproject;

-- subquery
-- single row subquery
select id,first_name,last_name
from employees
where id > (select avg(id) from employees);
-- multiple row subquery
select * from employees;
select * from projects;
select id,first_name,last_name
from employees
where id in ( select manager_id from projects where manager_id = 5);
-- scalar subquery
select first_name,last_name
from employees
where id = (select max(id) from employees);
-- correlated subquery
select e.id,e.first_name
from employees e
where e.id > (select avg(id) from employees where id = e.id);

-- stored procedure
-- ex 1
delimiter //
create procedure multiexecute(in employee_id int)
begin
 select * from employees where employee_id = id;
end
// delimiter ;
drop procedure if exists multiexecute;
call multiexecute(9);
-- ex 2
delimiter //
create procedure multiexecute1(in name varchar(50))
begin
 select * from employees where name = first_name;
end
// delimiter ;
drop procedure if exists multiexecute1;
call multiexecute1('dhiraj');
call multiexecute1('sneha');
-- -------------------------
-- views
create or replace view employeedetails as
select id,first_name,last_name
from employees;
select * from employeedetails;
drop view if exists employeedetails;
-- ------------------------
create or replace view employeecondition as
select id,first_name,last_name
from employees
where id > 5;
select * from employeecondition;
-- -----------------------------
select count(*) as total_salary from employees;

select first_name from employees order by first_name desc;

select first_name,last_name from employees;

select * from employees where first_name = 'dhiraj';

alter table employees
modify column first_name varchar(100);

alter table employees
add column emergency_no varchar(20);

alter table employees
drop column emergency_no;

alter table employees
rename column phone to phone_no;

alter table employees
add column passport_no varchar(50),
add column native varchar(50);

update employees set job_title = 'senior_engineer' where id = 2;
update employees set job_title = 'software developer' where salary > 21000.00;
update employees set salary = 28000.00 where job_title = 'data analyst';

delete from employees;
delete from employees where salary = 28000.00;
delete from employees where last_name = 'padave';

truncate employees;

drop table employees;

select * from employees where salary between 25000.00 and 40000.00;

-- alias
select * from employees;
select e.first_name,e.last_name,e.email from employees e;
select id as i,first_name as fn,last_name as ln,email as mail,phone_no as pn from employees;

-- functions and clauses
select first_name,avg(salary) avg_salary from employees group by first_name;
select upper('dhiraj');
select date('2015-12-11');

-- Table-2
-- Create the departments table
CREATE TABLE departments (
  -- Unique identifier for each department
  id INT PRIMARY KEY AUTO_INCREMENT,
  -- Name of the department
  name VARCHAR(50) NOT NULL UNIQUE,
  -- Description of the department
  description TEXT,
  -- Location of the department
  location VARCHAR(100) NOT NULL
);

insert into departments
values
(1,'production','product is manufactured','thane'),
(2,'manufacturing','goods are produced','pune'),
(3,'assembly','items are assembled','mumbai'),
(4,'packaging','products are packaged','nashik'),
(5,'quality control','products are inspected','aurangabad'),
(6,'supply chain','materials are sourced','nagpur'),
(7,'research','new products are developed','kolhapur'),
(8,'distribution','products are delivered','thane'),
(9,'maintenance','equipment is serviced','solapur'),
(10,'logistics','shipping operations occur','jalna');

select * from departments;

select count(*) as location from departments;

select name from departments order by name desc;

select name,description from departments;

select * from departments where name = 'logistics';

alter table departments
modify column name varchar(100);

alter table departments
add column emergency_no varchar(20);

alter table departments
drop column emergency_no;

alter table departments
rename column location to exact_location;

alter table departments
add column incharge varchar(50),
add column officer varchar(50);

update departments set exact_location = 'pune' where id = 10;
update departments set name = 'fabrication' where exact_location='mumbai';
update departments set exact_location='nagpur' where description = 'product is manufactured';

delete from departments;
delete from departments where name = 'fabrication';
delete from departments where description = 'product is manufactured';

truncate departments;

drop table departments;

select * from departments where id between 1 and 8;

-- alias

select e.name,e.exact_location from departments e;

-- functions and clauses
select upper('research');
select lower('mumbai');

-- Table-3
-- Create the projects table
CREATE TABLE projects (
  -- Unique identifier for each project
  id INT PRIMARY KEY AUTO_INCREMENT,
  -- Name of the project
  name VARCHAR(50) NOT NULL UNIQUE,
  -- Description of the project
  description TEXT,
  -- Start date of the project
  start_date DATE NOT NULL,
  -- End date of the project
  end_date DATE NOT NULL,
  -- Budget of the project
  budget DECIMAL(10, 2) NOT NULL,
  -- Manager ID of the project
  manager_id INT NOT NULL,
  -- Status of the project
  status VARCHAR(20) NOT NULL CHECK (status IN ('active', 'inactive', 'completed')),
  -- Foreign key constraint to link projects to their managers
  FOREIGN KEY (manager_id) REFERENCES employees(id)
);
drop table projects;
insert into projects (id,name,description,start_date,end_date,budget,manager_id,status)
values
(1,'alfa laval','american company','2015-11-04','2017-01-01',200000.00,3,'completed'),
(2,'caterpillar','heavy machinery manufacturer','2016-02-15','2018-03-20',500000.0,1,'inactive'),
(3,'ge appliances','home appliance brand','2014-06-10','2016-05-30',300000.00,2,'completed'),
(4,'honeywell','technology and manufacturing','2017-01-25','2019-12-10',400000.00,4,'completed'),
(5,'3m','diversified technology','2015-09-18','2018-11-22',250000.00,5,'active'),
(6,'johnson & johnson','healthcare company','2016-03-05','2018-07-15',450000.00,6,'completed'),
(7,'exxonmobil','oil and gas corporation','2015-12-01','2017-08-30',600000.00,7,'active'),
(8,'procter & gamble','consumer goods corporation','2014-10-12','2016-04-18',350000.00,8,'completed'),
(9,'ford motor company','automobile manufacturer','2015-07-20','2018-02-25',700000.00,9,'inactive'),
(10,'apple inc.','technology company','2015-01-15','2019-05-12',800000.00,10,'active');

select * from projects;

select count(*) as location from projects;
set foreign_key_checks = 0;
select name from projects order by name desc;

select budget,status from projects;

select * from projects where budget > 400000.00;

alter table projects
modify column name varchar(100);

alter table projects
add column emergency_no varchar(20);

alter table projects
drop column emergency_no;

alter table projects
rename column name to project_name;

alter table projects
add column passport_no varchar(50),
add column native varchar(50);

update projects set project_name = 'xyz' where id = 2;
update projects set project_name = 'abc' where budget > 600000.00;
update projects set budget = 600000.00 where project_name = 'caterpillar';

delete from projects;
delete from projects where budget = 600000.00;
delete from projects where project_name = 'caterpillar';

truncate projects;

drop table projects;

select * from projects where budget between 600000.00 and 800000.00;


-- functions and clauses
select upper('caterpillar');
select length('caterpillar');

-- Table-4
-- Create the tasks table
CREATE TABLE tasks (
  -- Unique identifier for each task
  id INT PRIMARY KEY AUTO_INCREMENT,
  -- Project ID of the task
  project_id INT NOT NULL,
  -- Name of the task
  name VARCHAR(50) NOT NULL,
  -- Description of the task
  description TEXT,
  -- Start date of the task
  start_date DATE NOT NULL,
  -- End date of the task
  end_date DATE NOT NULL,
  -- Status of the task
  status VARCHAR(20) NOT NULL CHECK (status IN ('active', 'inactive', 'completed')),
  -- Employee ID assigned to the task
  assigned_to INT NOT NULL,
  -- Priority of the task
  priority VARCHAR(10) NOT NULL CHECK (priority IN ('high', 'medium', 'low')),
  -- Foreign key constraint to link tasks to projects
  FOREIGN KEY (project_id) REFERENCES projects(id),
  -- Foreign key constraint to link tasks to employees
  FOREIGN KEY (assigned_to) REFERENCES employees(id)
);

INSERT INTO tasks 
VALUES
(1,1, 'Design Mockup', 'Create initial design mockups for the project.', '2023-01-15', '2023-01-30', 'completed', 2, 'high'),
(2,2, 'Develop Backend', 'Set up server and database for the application.', '2023-02-01', '2023-03-15', 'inactive', 3, 'medium'),
(3,3, 'User Testing', 'Conduct user testing for the newly developed features.', '2023-03-20', '2023-04-05', 'active', 4, 'high'),
(4,4, 'Marketing Plan', 'Develop a marketing strategy for product launch.', '2023-02-20', '2023-05-10', 'inactive', 5, 'medium'),
(5,5, 'Content Creation', 'Write content for the website and marketing materials.', '2023-01-10', '2023-02-10', 'completed', 1, 'low'),
(6,6, 'SEO Optimization', 'Optimize website for search engines.', '2023-02-11', '2023-03-01', 'completed', 2, 'medium'),
(7,7, 'Client Presentation', 'Prepare slides for the client presentation.', '2023-03-01', '2023-03-15', 'inactive', 6, 'high'),
(8,8, 'Feedback Collection', 'Collect feedback from clients after the presentation.', '2023-03-16', '2023-03-30', 'active', 7, 'medium'),
(9,9, 'Bug Fixing', 'Resolve critical bugs reported in the last release.', '2023-01-20', '2023-02-05', 'completed', 3, 'high'),
(10,10, 'Feature Development', 'Develop new features based on client requests.', '2023-02-06', '2023-04-01', 'active', 8, 'medium');

select * from tasks;

select count(*) as name from tasks;

select name from tasks order by name desc;

select status,priority from tasks;

select * from tasks where priority = 'high';

alter table tasks
modify column status varchar(50);

alter table tasks
add column emergency_no varchar(20);

alter table tasks
drop column emergency_no;

alter table tasks
rename column description to description_detail;

alter table tasks
add column incharge varchar(50),
add column ceo varchar(50);

update tasks set status = 'completed' where id = 2;
update tasks set status = 'completed' where priority = 'high';
update tasks set priority = 'high' where status = 'active';

delete from tasks;
delete from tasks where status = 'active';
delete from tasks where priority = 'high';

truncate tasks;

drop table tasks;

-- alias

select e.status,e.priority from tasks e;

-- functions and clauses
select upper('active');
select date('2023-02-20');


-- -- Table-5
-- Create the customers table
CREATE TABLE customers (
  -- Unique identifier for each customer
  id INT PRIMARY KEY AUTO_INCREMENT,
  -- Name of the customer
  name VARCHAR(50) NOT NULL,
  -- Email address of the customer
  email VARCHAR(100) NOT NULL UNIQUE,
  -- Phone number of the customer
  phone VARCHAR(20) NOT NULL,
  -- Address of the customer
  address VARCHAR(100) NOT NULL,
  -- City of the customer
  city VARCHAR(50) NOT NULL,
  -- State of the customer
  state VARCHAR(50) NOT NULL,
  -- Country of the customer
  country VARCHAR(50) NOT NULL,
  -- Zip code of the customer
  zip_code VARCHAR(10) NOT NULL
);

insert into customers
values
(1,'abc company','abc@yahoo.co.in','9898929457','ashar chamber,manpada thane','thane','maharashtra','india','400604'),
(2, 'XYZ Solutions', 'xyz@gmail.com', '9887654321', 'Mahatma Nagar, Thane', 'Thane', 'Maharashtra', 'India', '400602'),
(3, 'Tech Innovations', 'tech.innovations@gmail.com', '9876543210', 'Gokul Nagar, Thane', 'Thane', 'Maharashtra', 'India', '400601'),
(4, 'Creative Designs', 'creative.designs@yahoo.com', '9765432109', 'Siddhivinayak Complex, Thane', 'Thane', 'Maharashtra', 'India', '400603'),
(5, 'Global Enterprises', 'global@enterprises.com', '9654321098', 'Kalyan Shil Road, Thane', 'Thane', 'Maharashtra', 'India', '400605'),
(6, 'Smart Solutions', 'smart.solutions@outlook.com', '9543210987', 'Kapurbawdi, Thane', 'Thane', 'Maharashtra', 'India', '400606'),
(7, 'Future Technologies', 'future.tech@gmail.com', '9432109876', 'Manpada Road, Thane', 'Thane', 'Maharashtra', 'India', '400607'),
(8, 'Elite Services', 'elite.services@yahoo.com', '9321098765', 'Brahmand Complex, Thane', 'Thane', 'Maharashtra', 'India', '400608'),
(9, 'Dynamic Ventures', 'dynamic.ventures@gmail.com', '9210987654', 'Thakurli Road, Thane', 'Thane', 'Maharashtra', 'India', '400609'),
(10, 'Innovative Creations', 'innovative.creations@yahoo.com', '9109876543', 'Laxmi Nagar, Thane', 'Thane', 'Maharashtra', 'India', '400610');

select * from customers;

select count(*) as phone from customers;

select state from customers order by state desc;

select state,country from customers;

select * from customers where country = 'india';

alter table customers
modify column phone varchar(50);

alter table customers
add column emergency_no varchar(20);

alter table customers
drop column emergency_no;

alter table customers
rename column phone to phone_no;

alter table customers
add column passport_no varchar(50),
add column native varchar(50);

update customers set state = 'gujarat' where id = 2;
update customers set name = 'Tech Innovations' where id = 5;

delete from customers;
delete from customers where name = 'Tech Innovations';
delete from customers where phone = '9898929457';

truncate customers;

drop table customers;


-- alias

select e.name,e.state,e.email from customers e;

-- functions and clauses
select upper('Tech Innovations');
select length('india');

-- Table-6
-- Create the orders table
CREATE TABLE orders (
  -- Unique identifier for each order
  id INT PRIMARY KEY AUTO_INCREMENT,
  -- Customer ID of the order
  customer_id INT NOT NULL,
  -- Order date of the order
  order_date DATE NOT NULL,
  -- Total cost of the order
  total DECIMAL(10, 2) NOT NULL,
  -- Status of the order
  status VARCHAR(20) NOT NULL CHECK (status IN ('pending', 'shipped', 'delivered', 'cancelled')),
  -- Payment method of the order
  payment_method VARCHAR(20) NOT NULL CHECK (payment_method IN ('credit_card', 'paypal', 
  'bank_transfer')),
  -- Foreign key constraint to link orders to customers
  FOREIGN KEY (customer_id) REFERENCES customers(id)
);

 insert into orders
 values
(1,1,'2015-12-04',200000.00,'pending','paypal'),
(2, 1, '2016-01-15', 150000.00, 'shipped', 'credit_card'),
(3, 2, '2016-02-20', 300000.00, 'pending', 'bank_transfer'),
(4, 2, '2016-03-10', 250000.00, 'shipped', 'paypal'),
(5, 3, '2016-04-05', 180000.00, 'pending', 'paypal'),
(6, 3, '2016-05-12', 220000.00, 'shipped', 'paypal'),
(7, 4, '2016-06-18', 120000.00, 'pending', 'credit_card'),
(8, 4, '2016-07-25', 280000.00, 'shipped', 'bank_transfer'),
(9, 5, '2016-08-30', 50000.00, 'pending', 'paypal'),
(10, 5, '2016-09-15', 350000.00, 'delivered', 'paypal');
 
 select * from orders;
 
 select count(*) as phone from orders;

select total from orders order by total desc;

select status,payment_method from orders;

select * from orders where order_date = '2016-08-30';

alter table orders
modify column status varchar(50);

alter table orders
add column emergency_no varchar(20);

alter table orders
drop column emergency_no;

alter table orders
rename column phone to phone_no;

alter table orders
add column order_details varchar(50),
add column order_by varchar(50);

update orders set order_date = '2016-08-30' where id = 10;
update orders set total = 300000.00 where order_date = '2016-08-30';
update orders set payment_method = 'paypal' where total = 280000.00;

delete from orders;
delete from orders where order_date = '2016-08-30';
delete from orders where total = 150000.00;

truncate orders;

drop table orders;

select * from orders where total between 150000.00 and 350000.00;

-- alias

select e.total,e.payment_method from orders e;

-- functions and clauses
select upper('bank_transfer');
select date('2016-08-30');

-- Table-7
-- Create the products table
CREATE TABLE products (
  -- Unique identifier for each product
  id INT PRIMARY KEY AUTO_INCREMENT,
  -- Name of the product
  name VARCHAR(50) NOT NULL,
  -- Description of the product
  description TEXT,
  -- Price of the product
  price DECIMAL(10, 2) NOT NULL,
  -- Supplier ID of the product
  supplier_id INT NOT NULL,
  -- Category of the product
  category VARCHAR(50) NOT NULL,
  -- Sub-category of the product
  sub_category VARCHAR(50) NOT NULL,
  -- Foreign key constraint to link products to suppliers
  FOREIGN KEY (supplier_id) REFERENCES suppliers(id)
);

insert into products
values
(1,'moto g force','smart,compact,easy to use',20000.00,1,'mobile phone','touch screen with camera'),
(2, 'Samsung Galaxy S21', 'high performance, sleek design', 80000.00, 2, 'mobile phone', 'AMOLED display with camera'),
(3, 'Apple iPhone 13', 'powerful, intuitive, stylish', 90000.00, 3, 'mobile phone', 'retina display with dual camera'),
(4, 'OnePlus Nord', 'affordable, fast, reliable', 30000.00, 4, 'mobile phone', 'fluid display with camera'),
(5, 'Xiaomi Redmi Note 10', 'versatile, great battery life', 15000.00, 5, 'mobile phone', 'LCD display with camera'),
(6, 'Realme 8 Pro', 'fast charging, great camera', 20000.00, 6, 'mobile phone', 'super AMOLED display with camera'),
(7, 'Google Pixel 5', 'excellent camera, stock Android', 70000.00, 7, 'mobile phone', 'OLED display with camera'),
(8, 'Vivo V21e', 'sleek, lightweight, good performance', 25000.00, 8, 'mobile phone', ' AMOLED display with camera'),
(9, 'Nokia G50', 'durable, 5G ready, reliable', 20000.00, 9, 'mobile phone', 'HD display with camera'),
(10, 'Huawei P40 Lite', 'powerful, versatile features', 25000.00, 10, 'mobile phone', 'LCD display with camera');

select * from products;

 select count(*) as price from products;

select category from products order by category desc;

select category,sub_category from products;

select * from products where price > 20000.00;

alter table products
modify column category varchar(100);

alter table products
add column emergency_no varchar(20);

alter table products
drop column emergency_no;

alter table products
rename column sub_category to s_category;

alter table products
add column product_features varchar(50),
add column special varchar(50);

update products set name = 'OnePlus Nord' where id = 2;
update products set name = 'OnePlus Nord' where price > 70000.00;
update products set price = 70000.00 where name = 'Huawei P40 Lite';

delete from products;
delete from products where price = 70000.00 ;
delete from products where name = 'Huawei P40 Lite';

truncate products;

drop table products;

select * from products where price between 25000.00 and 70000.00;

-- alias

select e.price,e.category from products e;

-- functions and clauses
select upper('category');
select length('Huawei P40 Lite');

-- Table-8
-- Create the order_items table
CREATE TABLE order_items (
  -- Unique identifier for each order item
  id INT PRIMARY KEY AUTO_INCREMENT,
  -- Order ID of the order item
  order_id INT NOT NULL,
  -- Product ID of the order item
  product_id INT NOT NULL,
  -- Quantity of the order item
  quantity INT NOT NULL,
  -- Unit price of the order item
  unit_price DECIMAL(10, 2) NOT NULL,
  -- Total cost of the order item
  total DECIMAL(10, 2) NOT NULL,
  -- Foreign key constraint to link order items to orders
  FOREIGN KEY (order_id) REFERENCES orders(id),
  -- Foreign key constraint to link order items to products
  FOREIGN KEY (product_id) REFERENCES products(id)
);

insert into order_items 
values
(1,1,1,20,2000.00,40000.00),
(2, 1, 2, 15, 1500.00, 35000.00),
(3, 2, 1, 30, 2500.00, 45000.00),
(4, 2, 2, 25, 3000.00, 30000.00),
(5, 3, 1, 10, 1000.00, 25000.00),
(6, 3, 2, 12, 1200.00, 28000.00),
(7, 4, 1, 18, 1800.00, 32000.00),
(8, 4, 2, 22, 2200.00, 37000.00),
(9, 5, 1, 35, 3500.00, 50000.00),
(10, 5, 2, 40, 4000.00, 60000.00);

select * from order_items;

 select count(*) as quantity from order_items;

select total from order_items order by total desc;

select product_id,quantity from order_items;

select * from order_items where unit_price > 1500.00;


alter table order_items
add column emergency_no varchar(20);

alter table order_items
drop column emergency_no;

alter table order_items
rename column quantity to quantity_no;

alter table order_items
add column order_type varchar(50),
add column order_by varchar(50);

update order_items set total = 25000.00 where id = 2;
update order_items set quantity = 20 where total > 25000.00;


delete from order_items;
delete from order_items where total = 25000.00;
delete from order_items where quantity = 20;

truncate order_items;

drop table order_items;

select * from order_items where total between 25000.00 and 40000.00;

-- alias
select e.total,e.quantity from order_items e;


-- Table-9
-- Create the suppliers table
CREATE TABLE suppliers (
  -- Unique identifier for each supplier
  id INT PRIMARY KEY AUTO_INCREMENT,
  -- Name of the supplier
  name VARCHAR(50) NOT NULL,
  -- Email address of the supplier
  email VARCHAR(100) NOT NULL UNIQUE,
  -- Phone number of the supplier
  phone VARCHAR(20) NOT NULL,
  -- Address of the supplier
  address VARCHAR(100) NOT NULL,
  -- City of the supplier
  city VARCHAR(50) NOT NULL,
  -- State of the supplier
  state VARCHAR(50) NOT NULL,
  -- Country of the supplier
  country VARCHAR(50) NOT NULL,
  -- Zip code of the supplier
  zip_code VARCHAR(10) NOT NULL
);

insert into suppliers
values
(1,'raja enterprises','raja.enterprises@gmail.com','9895969392','durga estate','kolhapur','maharashtra','india','500650'),
(2, 'Shree Krishna Traders', 'shreekrishna@gmail.com', '9887654321', 'Krishna Nagar', 'Kolhapur', 'Maharashtra', 'India', '500651'),
(3, 'Mahalaxmi Industries', 'mahalaxmi@yahoo.com', '9876543210', 'Mahalaxmi Chowk', 'Kolhapur', 'Maharashtra', 'India', '500652'),
(4, 'Sai Solutions', 'sai.solutions@gmail.com', '9765432109', 'Sai Mandir Road', 'Kolhapur', 'Maharashtra', 'India', '500653'),
(5, 'Global Exports', 'global.exports@hotmail.com', '9654321098', 'Shivaji Nagar', 'Kolhapur', 'Maharashtra', 'India', '500654'),
(6, 'Omkar Enterprises', 'omkar@gmail.com', '9543210987', 'Ambedkar Road', 'Kolhapur', 'Maharashtra', 'India', '500655'),
(7, 'Innovative Tech', 'innovative.tech@yahoo.com', '9432109876', 'Tech Park', 'Kolhapur', 'Maharashtra', 'India', '500656'),
(8, 'Vishal Fabricators', 'vishal.fab@gmail.com', '9321098765', 'Industrial Area', 'Kolhapur', 'Maharashtra', 'India', '500657'),
(9, 'Keshav Associates', 'keshav.assoc@gmail.com', '9210987654', 'Near Railway Station', 'Kolhapur', 'Maharashtra', 'India', '500658'),
(10, 'Aditya Enterprises', 'aditya.enterprises@gmail.com', '9109876543', 'Gadkari Chowk', 'Kolhapur', 'Maharashtra', 'India', '500659');

select * from suppliers;

 select count(*) as phone from suppliers;

select country from suppliers order by country desc;

select country,zip_code from suppliers;

select * from suppliers where city = 'kolhapur';

alter table suppliers
modify column country varchar(100);

alter table suppliers
add column emergency_no varchar(20);

alter table suppliers
drop column emergency_no;

alter table suppliers
rename column phone to phone_no;

alter table suppliers
add column passport_no varchar(50),
add column supplier_other_no varchar(50);

update suppliers set name = 'raja enterprises' where id = 5;
update suppliers set country = 'usa' where phone = '9887654321';
update suppliers set name = 'ambani' where country = 'india';

delete from suppliers;
delete from suppliers where name = 'raja enterprises';
delete from suppliers where phone = '9887654321';

truncate suppliers;

drop table suppliers;


-- alias

select e.name,e.country from suppliers e;

-- functions and clauses
select length('raja enterprises');

-- Table-10
-- Create the invoices table
CREATE TABLE invoices (
  -- Unique identifier for each invoice
  id INT PRIMARY KEY AUTO_INCREMENT,
  -- Order ID of the invoice
  order_id INT NOT NULL,
  -- Invoice date of the invoice
  invoice_date DATE NOT NULL,
  -- Total cost of the invoice
  total DECIMAL(10, 2) NOT NULL,
  -- Payment status of the invoice
  payment_status VARCHAR(20) NOT NULL CHECK (payment_status IN ('pending', 'paid', 'overdue')),
  -- Payment method of the invoice
  payment_method VARCHAR(20) NOT NULL CHECK (payment_method IN ('credit_card', 'paypal', 'bank_transfer')),
  -- Foreign key constraint to link invoices to orders
  FOREIGN KEY (order_id) REFERENCES orders(id)
);

insert into invoices
values
(1,1,'2015-11-01',200000.00,'pending','credit_card'),
(2, 1, '2016-01-10', 150000.00, 'overdue', 'paypal'),
(3, 2,'2016-11-09', 250000.00, 'pending', 'bank_transfer'),
(4, 2, '2016-03-20', 250000.00, 'overdue', 'bank_transfer'),
(5, 3, '2016-04-25', 180000.00, 'pending', 'credit_card'),
(6, 3, '2016-05-30', 220000.00, 'overdue', 'credit_card'),
(7, 4, '2016-06-05', 120000.00, 'pending', 'bank_transfer'),
(8, 4, '2016-07-15', 280000.00, 'overdue', 'paypal'),
(9, 5, '2016-08-20', 50000.00, 'pending', 'credit_card'),
(10, 5, '2016-09-30', 350000.00, 'overdue', 'bank_transfer');

select * from invoices;

 select count(*) as total from invoices;

select total from invoices order by total asc;

select total,payment_status from invoices;

select * from invoices where payment_status = 'pending';

truncate table invoices;

alter table invoices
modify column payment_status varchar(50);

alter table invoices
add column emergency_no varchar(20);

alter table invoices
drop column emergency_no;

alter table invoices
rename column payment_status to main_payment_status;

alter table invoices
add column address varchar(50),
add column name varchar(50);

update invoices set payment_status = 'pending' where id = 2;
update invoices set total = 150000.00 where payment_method = 'credit_card';
update invoices set payment_method = 'paypal' where total = 200000.00;

delete from invoices;
delete from invoices where payment_method = 'paypal';
delete from invoices where payment_status = 'pending';

truncate invoices;

drop table invoices;

select * from invoices where total between 120000.00 and 250000.00;

-- alias

select e.payment_method,e.payment_status from invoices e;

-- functions and clauses
select payment_method,avg(total) total from invoices group by payment_method;
select upper('paypal');
select date('2016-03-20');





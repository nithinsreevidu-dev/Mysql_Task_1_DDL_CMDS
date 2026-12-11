#==================
#DDL Commands :
#======================
#1. Table Creation (CREATE): 
#Write the SQL statements to create a database named “employee”.

create database employee;
use employee;

#and the following tables based on the provided schema:
#Departments
#Location
#Employees
create table Departments (
    department_id int primary key,
    department_name varchar(100)
);


create table Location (
    location_id int primary key,
    location varchar(30)
);


create table Employees (
    employee_id int primary key,
    employee_name varchar(50),
    gender enum('M','F'),
    age int,
    hire_date Date,
    designation varchar(100),
    department_id int,
    location_id int,
    salary decimal(10,2)
);
desc location

#======================================
#2. Table Alteration (ALTER): 
#========================================
#Consider the following scenarios and write the SQL statements 
#to alter the structure of the tables accordingly:
	#2.a.Add a new column named "email" to the Employees table 
		#to store employee email addresses.
        
	select * from employees
    desc employees
    Alter table Employees
     Add Email varchar(100);

#2.b.Modify the data type of the "designation" column in the Employees table
#to support a wider range of values.

Alter table Employees
modify designation varchar(50);

#2.c.Drop the “age” column from the Employees table.

desc Employees
select *from Employees
Alter table Employees
drop column age;

#2.d.Rename the “hire_date” column to “date_of_joining”.
desc Employees
select * from Employees
alter table Employees
rename column hire_date TO date_of_joining;

#=======================================
#3. Table Renaming (RENAME): 
   #Rewrite the SQL statements to rename the following tables:
#====================================
#3.1.Rename the "Departments" table to "Departments_Info".
show tables
 Rename table Departments to Departments_Info;

#⦿ Rename the "Location" table to "Locations".
Rename table Locations to Locations;
#==================================
#4. Table Truncation (TRUNCATE):
#==================================
 #Write an SQL statement to truncate the Employees table.
 desc Employees
 select * from Employees
 Truncate table employees
 
 #========================
 #5. Database & Table Dropping (DROP): 
 #=======================================
 Write the SQL statements to drop the Employees table and 
 #then the “employee” database.
 show tables
 drop table Employees
 drop database employee
 
 #=================
 #Constraints :
#1. Database Recreation:
#==========================
# 1. Drop the 'employee' database if it exists and 
#recreate it using the provided schema, 
#ensuring that all tables are created with the appropriate constraints as instructed.
drop database  if exists employee;
create database employee;
use employee;

#====================
#2. Departments Table:
#========================
#2.1.Ensure that the "department_id" uniquely identifies each department.
#2.2.Set up constraints on the "department_name" to avoid duplicate and null entries.
create table Departments(
department_id int primary key,
department_name varchar(30) not null unique
);

#====================
#3. Location Table:
#=====================
#Establish a mechanism to automatically generate unique identifiers 
#for each location, ensuring that they are incremented sequentially.
#⦿Implement constraints to prevent the insertion of null and duplicate locations.
create table Location(
location_ID int primary key Auto_Increment,
location varchar(30) not null unique
);

#==============
#4. Employees Table:
#====================
#⦿ Guarantee that each employee has a distinct identifier.
#⦿ Create a restriction to ensure that the employee's name is always provided.
#⦿ Limit the acceptable values for the "gender" field to only 'M' or 'F'.
#⦿ Enforce a condition to ensure that the employee's age is 18 or above.
#⦿ Automatically assign the current date to the "hire_date" field if not specified.
#⦿ Establish links between the "department_id" and "location_id" fields in the "employees" table and their respective tables.
create table Employees(
employee_ID int primary key,
employee_name varchar(45) not null,
gender enum('M','F'),
age int check (age >=18),
hire_date date,
department_id int,
location_id int,
foreign key (department_id) references departments (department_id),
foreign key (location_id) references location (location_id)
);
desc departments;
desc employees;



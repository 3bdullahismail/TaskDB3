create database CompanyDB
use CompanyDB
go
create schema Sales
go
create sequence Sales.seq_employee_id
as int 
start with 1
increment by 1
create table Sales.employees(
employee_id int not null
CONSTRAINT DF_employees_id default (next value for Sales.seq_employee_id),
    first_name  VARCHAR(50),
    last_name   VARCHAR(50),
    salary      DECIMAL(10, 2)
    constraint pk_employees primary key (employee_id)
)
ALTER TABLE Sales.employees
ALTER COLUMN hire_date DATE;
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Marve', 'Maxsted', 4803.71, '11/12/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Julieta', 'Braghini', 5634.19, '1/19/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Hermine', 'Fullerton', 3206.75, '1/23/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Rawley', 'Twelvetrees', 9335.23, '10/18/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Emily', 'Udall', 7234.91, '12/1/2025');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Mamie', 'Profit', 5738.05, '5/19/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Lorene', 'Howgate', 9628.19, '7/14/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Torrie', 'Ivanets', 7287.3, '7/15/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Jenny', 'Heintze', 7100.32, '2/6/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Andrey', 'Cahey', 4891.9, '8/26/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Lacee', 'Katz', 8115.75, '9/23/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Aurel', 'Pygott', 8363.97, '7/23/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Dionis', 'Klimko', 7949.14, '10/29/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Kyle', 'O'' Bee', 8279.39, '12/6/2025');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Isa', 'Singers', 9280.29, '5/22/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Fayre', 'McVrone', 5260.66, '10/14/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Kristoforo', 'Beautyman', 3369.82, '3/22/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Gerek', 'Harder', 3140.32, '4/10/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Chic', 'Tollow', 7169.64, '6/27/2026');
insert into Sales.employees (first_name, last_name   , salary  , hire_date) values ('Ned', 'Tamblingson', 7961.19, '8/27/2026');
select * from Sales.employees
select first_name,last_name
from   Sales.employees
select first_name+' '+last_name as fullname
from Sales.employees
select avg(salary) as avg_salary
from Sales.employees
select * from Sales.employees
where salary >50000
select * from Sales.employees
where year (hire_date)=2020
select * from Sales.employees
where last_name like's%'
select top 10 *from Sales.employees
order by salary desc
select * from Sales.employees
where salary between 40000 and  60000
SELECT *
FROM Sales.employees
WHERE first_name LIKE '%man%'
   OR last_name  LIKE '%man%';
   select * from Sales.employees
   where hire_date = null
   select * from Sales.employees
   where salary =40000or salary=45000 or salary =50000
   SELECT *
FROM Sales.employees
WHERE hire_date BETWEEN '2020-01-01' AND '2021-01-01';
select * from Sales.employees
order by salary desc
select top 5 * from Sales.employees
order by last_name asc
select * from Sales.employees
where salary>55000 and  year(hire_date) =2020
select * from Sales.employees
where first_name ='jane'or first_name='jhon'
SELECT *
FROM Sales.employees
WHERE salary <= 55000
  AND hire_date > '2022-01-01';
  select * from Sales.employees
  where salary>(select  avg(salary) from Sales.employees)
  select * from Sales.employees
  order by salary desc
  offset 2 rows
  fetch next 5 rows only
  SELECT *
FROM Sales.employees
WHERE hire_date > '2021-01-01'
ORDER BY last_name ASC, first_name ASC;
select * from Sales.employees
where salary > 50000
and last_name not like 'A%'
select * from Sales.employees
where salary is not null;
SELECT *
FROM Sales.employees
WHERE (first_name LIKE '%e%' OR first_name LIKE '%i%'
    OR last_name  LIKE '%e%' OR last_name  LIKE '%i%')
  AND salary > 45000;
  create table Sales.departments(
  department_id int primary key,
  department_name varchar(20),
  manager_id int 
     CONSTRAINT fk_departments_manager
        FOREIGN KEY (manager_id)
        REFERENCES Sales.employees (employee_id)


  
  )
  ALTER TABLE Sales.employees
ADD department_id INT NULL;
GO

ALTER TABLE Sales.employees
ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES Sales.departments (department_id);
GO
select Sales.employees.first_name,Sales.employees.last_name,    Sales.employees.employee_id,Sales.departments.department_name
from Sales.employees
join Sales.departments
on Sales.employees.department_id =Sales.departments.department_id

SELECT e.employee_id,
       e.first_name,
       e.last_name,
       e.department_id
FROM Sales.employees e
LEFT JOIN Sales.departments d
    ON e.department_id = d.department_id
WHERE d.department_id IS NULL;
SELECT d.department_id,
       d.department_name,
       COUNT(e.employee_id) AS employee_count
FROM Sales.departments d
LEFT JOIN Sales.employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC;
SELECT d.department_name,
       e.employee_id,
       e.first_name,
       e.last_name,
       e.salary
FROM Sales.employees e
INNER JOIN Sales.departments d
    ON e.department_id = d.department_id
INNER JOIN (
    SELECT department_id, MAX(salary) AS max_salary
    FROM Sales.employees
    GROUP BY department_id
) m
    ON e.department_id = m.department_id
   AND e.salary = m.max_salary
ORDER BY d.department_name;
create table Employees(
Id int identity(1,1) primary key,
FirstName varchar(50),
LastName varchar(50),
Salary decimal(10,2)
)
go

create table dbo.Employees(
Id int identity(1,1) primary key,
FirstName varchar(50),
LastName varchar(50),
Salary decimal(10,2)
)
go

create procedure dbo.GetAllEmployees
as
begin
    select * from dbo.Employees
end
go

create procedure dbo.GetHighSalaryEmployees
    @MinSalary decimal(10,2)
as
begin
    select * from dbo.Employees
    where Salary > @MinSalary
end
go

create procedure dbo.AddEmployee
    @FirstName varchar(50),
    @LastName varchar(50),
    @Salary decimal(10,2)
as
begin
    insert into dbo.Employees (FirstName, LastName, Salary)
    values (@FirstName, @LastName, @Salary)
end
go

create table dbo.EmployeeLog(
Id int identity(1,1) primary key,
EmployeeId int,
Action varchar(50),
ActionDate datetime
)
go

create trigger dbo.trg_AfterInsert_Employees
on dbo.Employees
after insert
as
begin
    insert into dbo.EmployeeLog (EmployeeId, Action, ActionDate)
    select Id, 'Insert', getdate()
    from inserted
end
go
create database organization
use organization
--creating 1st table
CREATE TABLE Employee
(
    empid INT,
    ename VARCHAR(50),
    gender VARCHAR(10),
    salary INT,
    city VARCHAR(50)
);
--inserting values
INSERT INTO Employee
VALUES
(1, 'John Doe', 'Male', 50000, 'New York'),
(2, 'Jane Smith', 'Female', 55000, 'Los Angeles'),
(3, 'Michael Johnson', 'Male', 60000, 'Chicago'),
(4, 'Emily Williams', 'Female', 48000, 'Houston'),
(5, 'Robert Brown', 'Male', 52000, 'Miami');
--creating 2nd table
CREATE TABLE EmployeeDetails
(
    empid INT,
    projects VARCHAR(10),
    empposition VARCHAR(50),
    doj DATE
);
--inserting values into 2nd table
INSERT INTO EmployeeDetails
VALUES
(1, 'P1', 'Manager', '2022-01-15'),
(2, 'P2', 'Analyst', '2022-03-10'),
(3, 'P1', 'Developer', '2022-02-22'),
(4, 'P4', 'Designer', '2022-04-05'),
(5, 'P2', 'Engineer', '2022-01-30');

--displaying details of employees with salary greater than 50000
select * from employee 
where salary >50000

--displaying employees whose name start with letter 'J'
select ename from Employee
where CHARINDEX('J',ename)=1

--employees who either belong to new york or chicago
select ename, city from Employee
where city ='new york' or city ='chicago'

--display employee in descending order of their salary
select * from employee
order by salary desc

--total salary paid to all employees
select sum(salary) from Employee

--average salary of male and female seperately
select distinct gender, AVG(salary)
over(partition by gender)
from Employee

--maximum and minimum salary 
select max(salary) 
as max_salary, 
MIN(salary) 
as min_salary 
from Employee

--displaying employee with their project
select employee.empid, Employee.ename, EmployeeDetails.empposition, EmployeeDetails.projects
from Employee
inner join EmployeeDetails
on Employee.empid=EmployeeDetails.empid

--employees working on project P1
select ename, empid from employee 
where empid in (select empid from EmployeeDetails where projects='P1')

--employees joined after 1st feb
select empid from EmployeeDetails
where doj > '2022-02-1'

--second highest salary 
select max(salary) from Employee
where salary < (select max(salary) from Employee)

--employees whose salary greater than average salary
select ename from Employee
where salary > (select AVG(salary) from Employee)

--number of employees working on each project
select projects, count(empid) as num_of_emp
from EmployeeDetails
group by projects

--highest paid employee in every project
SELECT empid,
       ename,
       projects,
       salary
FROM
(
    SELECT e.empid,
           e.ename,
           e.salary,
           ed.projects,
           RANK() OVER(PARTITION BY ed.projects ORDER BY e.salary DESC) AS rnk
    FROM Employee e
    INNER JOIN EmployeeDetails ed
    ON e.empid = ed.empid
) AS t
WHERE rnk = 1;
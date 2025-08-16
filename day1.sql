create  database day1;
use day1;
create table department(deptid int primary key,deptname varchar(20));
create table employee(empid int primary key,empname varchar(20),salary int,hire_date date,deptid int,foreign key(deptid) references department(deptid));
insert into department(deptid,deptname) values (1,'HR'),(2,'IT'),(3,'Sales');
insert into employee(empid,empname,salary,hire_date,deptid) values (101,'john',50000,'2018-02-12',1),(102,'alice',60000,'2019-07-10',2),(103,'bob',55000,'2020-05-05',1),(104,'carol',45000,'2017-09-20',3);

/* display all records from the employee table */
select * from employee;
/* display only empname and salary of all empoyees */
select empname,salary from employee;
/* find all employees who belong to the IT department */
select empname,deptname from employee e join department d on e.deptid=d.deptid where deptname='IT';
/* list employees whose salary is greater than 50000 */
select * from employee where salary>50000;
/* find employees hired before 2020-01-01 */
select * from employee where  hire_date<'2020-01-01';
/* display employees in desending order of salary */
select * from employee order by salary desc;
/* count total number of employees */
select count(*) from employee;
/* find the avg salary of all employees */
select avg(salary) from employee;
/* find the maximum salary in each departent */
select deptname,max(salary) from employee e join department d on e.deptid=d.deptid group by deptname;
/* find department having morethan 1 employee */
select deptname,count(empname) from employee e join department d on e.deptid=d.deptid group by deptname having count(empname)>1;
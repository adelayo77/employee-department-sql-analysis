-- Q1:Show all employees with department names
Select em.name, 
dep.department_name
from employees em
join departments dep
on em.dept_id=dep.dept_id;

-- Q2 Show the total number of employees in each department 
select 
dep.department_name,
count(em.name) as total_no_of_employees
from employees em
join departments dep
on em.dept_id=dep.dept_id
group by department_name;

-- Q3 Show the total salary paid in each department
select
dep.department_name,
sum(em.salary) as total_salary_paid
from employees em
join departments dep
on em.dept_id=dep.dept_id
group by dep.department_name;

-- Q4 Show employees who earn more than 60,000
select 
name,
salary
from employees
where salary>60000;

-- Q5 Show the highest salary in the company
select max(salary)
from employees;

-- Q6 Show employees who work in IT or HR
Select
em.name,
dep.department_name
from employees em
join departments dep
on em.dept_id=dep.dept_id
where dep.department_name in ('IT', 'HR');




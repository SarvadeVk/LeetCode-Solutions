
/**************** Leet Code solutions set 2 *******************/

/*
Q6 Employees Whose Manager Left the Company
Table : Employees

+-------------+----------+
| Column Name | Type     |
+-------------+----------+
| employee_id | int      |
| name        | varchar  |
| manager_id  | int      |
| salary      | int      |
+-------------+----------+
In SQL, employee_id is the primary key for this table.
This table contains information about the employees, their salary, and the ID of their manager. Some employees do not have a manager (manager_id is null). 
 
Find the IDs of the employees whose salary is strictly less than $30000 and whose manager left the company. 
When a manager leaves the company, their information is deleted from the Employees table, but the reports 
still have their manager_id set to the manager that left.

Return the result table ordered by employee_id.

The result format is in the following example.

Example 1:

Input:  
Employees table:
+-------------+-----------+------------+--------+
| employee_id | name      | manager_id | salary |
+-------------+-----------+------------+--------+
| 3           | Mila      | 9          | 60301  |
| 12          | Antonella | null       | 31000  |
| 13          | Emery     | null       | 67084  |
| 1           | Kalel     | 11         | 21241  |
| 9           | Mikaela   | null       | 50937  |
| 11          | Joziah    | 6          | 28485  |
+-------------+-----------+------------+--------+
Output: 
+-------------+
| employee_id |
+-------------+
| 11          |
+-------------+

Explanation: 
The employees with a salary less than $30000 are 1 (Kalel) and 11 (Joziah).
Kalel's manager is employee 11, who is still in the company (Joziah).
Joziah's manager is employee 6, who left the company because there is no row for employee 6 as it was deleted.


create table employees(
employee_id int constraint emp_id primary key,
name nvarchar(50),
manager_id int,
salary int)

Insert into employees values(3,'Charan',9,60300), (12,'Ram',NULL,31000),
(13,'Gaja',NULL,66000),(1,'Shym',11,21241),(9,'Mani',NULL,50900),(11,'John',6,28450);
*/

select employee_id from employees 
where salary < 30000 and manager_id is not null
and manager_id not in(
select distinct employee_id from employees)
order by employee_id asc

-- OR --

select employee_id from employees e
where salary < 30000 and e.manager_id is not null
and not exists(
select 1 from employees m 
where m.employee_id = e.manager_id)

---------------------------------------------------------------------------------------------------------
/*
Q7 - Count salary categories

Table: Accounts

+-------------+------+
| Column Name | Type |
+-------------+------+
| account_id  | int  |
| income      | int  |
+-------------+------+
account_id is the primary key (column with unique values) for this table.
Each row contains information about the monthly income for one bank account.
 
Write a solution to calculate the number of bank accounts for each salary category. The salary categories are:

"Low Salary": All the salaries strictly less than $20000.
"Average Salary": All the salaries in the inclusive range [$20000, $50000].
"High Salary": All the salaries strictly greater than $50000.
The result table must contain all three categories. If there are no accounts in a category, return 0.

Return the result table in any order.

The result format is in the following example.

Example 1:

Input: 
Accounts table:
+------------+--------+
| account_id | income |
+------------+--------+
| 3          | 108939 |
| 2          | 12747  |
| 8          | 87709  |
| 6          | 91796  |
+------------+--------+
Output: 
+----------------+----------------+
| category       | accounts_count |
+----------------+----------------+
| Low Salary     | 1              |
| Average Salary | 0              |
| High Salary    | 3              |
+----------------+----------------+

create table accounts(
account_id int constraint acc_pk primary key,
income int)

insert into accounts values (3, 108390),(2,19500),(7,89400),(9,91090)
*/

with salaryCategories as(
select 'Low Salary' as category
union all
select 'Average Salary'
union all
select 'High salary')

select s.category,count(account_id) from
(select account_id, income,
	case when income<20000 then 'Low Salary'
		when income between 20000 and 50000 then 'Average Salary'
		when income>50000 then 'High salary'
	end as Category
from accounts) as c Right JOIN
salaryCategories s on c.category = s.category
Group by s.category

-- OR --

SELECT 'Low Salary' AS category,
       SUM(CASE WHEN income < 20000 THEN 1 ELSE 0 END) AS accounts_count
FROM accounts

UNION ALL

SELECT 'Average Salary',
       SUM(CASE WHEN income BETWEEN 20000 AND 50000 THEN 1 ELSE 0 END)
FROM accounts

UNION ALL

SELECT 'High Salary',
       SUM(CASE WHEN income > 50000 THEN 1 ELSE 0 END)
FROM accounts;
    


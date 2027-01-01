
/**************** Leet Code solutions set 1 *******************/

/*
Q1
Table: Logs

+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| id          | int     |
| num         | varchar |
+-------------+---------+
In SQL, id is the primary key for this table.
id is an autoincrement column starting from 1.
 
Find all numbers that appear at least three times consecutively.

Return the result table in any order.

Example 1:

Input: 
Logs table:
+----+-----+
| id | num |
+----+-----+
| 1  | 1   |
| 2  | 1   |
| 3  | 1   |
| 4  | 2   |
| 5  | 1   |
| 6  | 2   |
| 7  | 2   |
+----+-----+
Output: 
+-----------------+
| ConsecutiveNums |
+-----------------+
| 1               |
+-----------------+
Explanation: 1 is the only number that appears consecutively for at least three times.
*/

--CREATE TABLE logs(
--id int constraint pk_id1 PRIMARY KEY,
--num int);

--insert into logs values(1,1),(2,1),(3,1),(4,2),(5,1),(6,2),(7,2);

select distinct l.num as consecutive
from logs l inner join(
select id, num, lag(num,1) over(order by id) as pre1,
lag(num,2) over(order by id) as pre2
from logs) a on l.num = pre1 and l.num = pre2;

-- OR --

SELECT distinct i1.num as ConsecutiveNums 
FROM logs i1, logs i2, logs i3
WHERE i1.id=i2.id+1 AND 
i2.id=i3.id+1 AND i1.num=i2.num AND i2.num=i3.num

----------------------------------------------------------------------------------------------
/*
Q2
Table: Movies

+---------------+---------+
| Column Name   | Type    |
+---------------+---------+
| movie_id      | int     |
| title         | varchar |
+---------------+---------+
movie_id is the primary key (column with unique values) for this table.
title is the name of the movie.
Each movie has a unique title.
Table: Users

+---------------+---------+
| Column Name   | Type    |
+---------------+---------+
| user_id       | int     |
| name          | varchar |
+---------------+---------+
user_id is the primary key (column with unique values) for this table.
The column 'name' has unique values.
Table: MovieRating

+---------------+---------+
| Column Name   | Type    |
+---------------+---------+
| movie_id      | int     |
| user_id       | int     |
| rating        | int     |
| created_at    | date    |
+---------------+---------+
(movie_id, user_id) is the primary key (column with unique values) for this table.
This table contains the rating of a movie by a user in their review.
created_at is the user's review date. 
 

Write a solution to:

Find the name of the user who has rated the greatest number of movies. In case of a tie, return the lexicographically smaller user name.
Find the movie name with the highest average rating in February 2020. In case of a tie, return the lexicographically smaller movie name.
The result format is in the following example.

Example 1:

Input: 
Movies table:
+-------------+--------------+
| movie_id    |  title       |
+-------------+--------------+
| 1           | Avengers     |
| 2           | Frozen 2     |
| 3           | Joker        |
+-------------+--------------+
Users table:
+-------------+--------------+
| user_id     |  name        |
+-------------+--------------+
| 1           | Daniel       |
| 2           | Monica       |
| 3           | Maria        |
| 4           | James        |
+-------------+--------------+
MovieRating table:
+-------------+--------------+--------------+-------------+
| movie_id    | user_id      | rating       | created_at  |
+-------------+--------------+--------------+-------------+
| 1           | 1            | 3            | 2020-01-12  |
| 1           | 2            | 4            | 2020-02-11  |
| 1           | 3            | 2            | 2020-02-12  |
| 1           | 4            | 1            | 2020-01-01  |
| 2           | 1            | 5            | 2020-02-17  | 
| 2           | 2            | 2            | 2020-02-01  | 
| 2           | 3            | 2            | 2020-03-01  |
| 3           | 1            | 3            | 2020-02-22  | 
| 3           | 2            | 4            | 2020-02-25  | 
+-------------+--------------+--------------+-------------+
Output: 
+--------------+
| results      |
+--------------+
| Daniel       |
| Frozen 2     |
+--------------+
Explanation: 
Daniel and Monica have rated 3 movies ("Avengers", "Frozen 2" and "Joker") but Daniel is smaller lexicographically.
Frozen 2 and Joker have a rating average of 3.5 in February but Frozen 2 is smaller lexicographically.
*/

/*
create table movie(
movie_id int constraint pk_mid primary key,
title varchar(20));

insert into movie values(1,'Avengers'),(2,'Frozen 2'),(3,'Joker');

create table users1(
user_id int constraint pk_uid1 primary key,
name varchar(20));

insert into users1 values (1,'Daniel'),(2,'Monica'),(3,'Maria'),(4,'James');

create table movierating(
movie_id int constraint fk_mid1 references movie(movie_id),
user_id int constraint fk_uid1 references users1(user_id),
rating int,
created_at date,
constraint pk_combined_mid_uid primary key(movie_id,user_id));

insert into movierating values(1,1,3,'2020-01-12'),(1,2,4,'2020-02-11'), (1,3,2,'2020-02-12'),(1,4,1,'2020-01-01'),
(2,1,5,'2020-02-17'),(2,2,2,'2020-02-01'),(2,3,2,'2020-03-01'),(3,1,3,'2020-02-22'),(3,2,4,'2020-02-25');
*/

select name as results from(
select top 1 name  from movierating m
JOIN users1 u on u.user_id = m.user_id
group by name order by count(m.user_id) desc ,name asc) a
union all
select title as result from(
select top 1 title from Movierating m1
join movie m on m.movie_id = m1.movie_id
where month(created_at) = 2 and year(created_at) = 2020
group by title,m1.movie_id order by avg(rating*1.0) desc,title) b

----------------------------------------------------------------------------------------------

/*
Q3
Table: Users

+----------------+---------+
| Column Name    | Type    |
+----------------+---------+
| user_id        | int     |
| name           | varchar |
+----------------+---------+
user_id is the primary key (column with unique values) for this table.
This table contains the ID and the name of the user. The name consists of only lowercase and uppercase characters.
 
Write a solution to fix the names so that only the first character is uppercase and the rest are lowercase.

Return the result table ordered by user_id.

The result format is in the following example.

Input: 
Users table:
+---------+-------+
| user_id | name  |
+---------+-------+
| 1       | aLice |
| 2       | bOB   |
+---------+-------+
Output: 
+---------+-------+
| user_id | name  |
+---------+-------+
| 1       | Alice |
| 2       | Bob   |
+---------+-------+

*/

--create table users(
--userid int primary key identity,
--name varchar(20))

--SET Identity_insert users OFF

--insert users values('aLIce')
--insert users values ('sriRAM'),('lOKi')

select userid, (upper(left(name,1)) + lower(substring(name,2,len(name)))) as name
from Users order by 1 

-------------------------------------------------------------------------------------------------

/*
Q4
Table: Customer

+---------------+---------+
| Column Name   | Type    |
+---------------+---------+
| customer_id   | int     |
| name          | varchar |
| visited_on    | date    |
| amount        | int     |
+---------------+---------+
In SQL,(customer_id, visited_on) is the primary key for this table.
This table contains data about customer transactions in a restaurant.
visited_on is the date on which the customer with ID (customer_id) has visited the restaurant.
amount is the total paid by a customer.
 

You are the restaurant owner and you want to analyze a possible expansion (there will be at least one customer every day).

Compute the moving average of how much the customer paid in a seven days window (i.e., current day + 6 days before). average_amount should be rounded to two decimal places.

Return the result table ordered by visited_on in ascending order.


Create table Customer(
Customer_id Int,
Name Varchar(30),
visited_on date,
amount int,
Constraint pk_id_visited Primary key(customer_id,visited_on))

INSERT INTO Customer (customer_id, name, visited_on, amount)
VALUES
(1, 'Jhon',    '2019-01-01', 100),
(2, 'Daniel',  '2019-01-02', 110),
(3, 'Jade',    '2019-01-03', 120),
(4, 'Khaled',  '2019-01-04', 130),
(5, 'Winston', '2019-01-05', 110),
(6, 'Elvis',   '2019-01-06', 140),
(7, 'Anna',    '2019-01-07', 150),
(8, 'Maria',   '2019-01-08', 80),
(9, 'Jaze',    '2019-01-09', 110),
(1, 'Jhon',    '2019-01-10', 130),
(3, 'Jade',    '2019-01-10', 150);
*/

with daily_total as(
    select visited_on, SUM(amount) as total
    from Customer 
    group by visited_on),

moving_7d as(
    select visited_on, 
    SUM(total) over(order by visited_on rows between 6 preceding and current row) as amount,
    AVG(total) over(order by visited_on rows between 6 preceding and current row) as avgs,
    ROW_NUMBER() over(order by visited_on) as rn
    from daily_total)

select visited_on, amount, CAST(ROUND((avgs),2) as DECIMAL(10,2)) average_amount from moving_7d 
where rn >= 7

--------------------------------------------------------------------------------------------------------------
/*
Q5
Table: Seat

+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| id          | int     |
| student     | varchar |
+-------------+---------+
id is the primary key (unique value) column for this table.
Each row of this table indicates the name and the ID of a student.
The ID sequence always starts from 1 and increments continuously.
 
Write a solution to swap the seat id of every two consecutive students. If the number of students is odd, the id of the last student is not swapped.
Return the result table ordered by id in ascending order.
The result format is in the following example.

Example 1:

Input: 
Seat table:
+----+---------+
| id | student |
+----+---------+
| 1  | Abbot   |
| 2  | Doris   |
| 3  | Emerson |
| 4  | Green   |
| 5  | Jeames  |
+----+---------+
Output: 
+----+---------+
| id | student |
+----+---------+
| 1  | Doris   |
| 2  | Abbot   |
| 3  | Green   |
| 4  | Emerson |
| 5  | Jeames  |
+----+---------+
Explanation: 
Note that if the number of students is odd, there is no need to change the last one's seat.
*/
/*
create table seat(
id int constraint is_seat primary key,
student varchar(40) not null)

insert into seat values (1,'Abhi'),(2,'Doom'),(3,'Jackson'),(4,'Nandu'),(5,'Raj')
*/
select 
case when id%2 = 1 and id+1 <= (select max(id) from seat) then id+1
     when id%2 = 0 then id-1
     else id 
end as id,student
from seat order by id

-- OR --

with cte as(
select id, student, 
row_number() over(order by id) as rn
from seat)
select 
case when rn%2 = 1 and rn < (select count (*) from seat)
        then id+1
    when rn%2 = 0
        then id-1
else id
end as id, student from cte order by id

-- OR --

select case when s1.id%2 = 1 then ISNULL(s2.id,s1.id)
        else s3.id 
    end as id, s1.student 
FROM Seat s1
LEFT JOIN Seat s2 ON s1.id + 1 = s2.id
LEFT JOIN Seat s3 ON s1.id - 1 = s3.id
ORDER BY id;


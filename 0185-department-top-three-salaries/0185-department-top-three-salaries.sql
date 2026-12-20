# Write your MySQL query statement below
with cte as (select  e.name as Employee , e.salary as Salary , d.name as Department , dense_rank() over(partition by e.departmentId order by salary desc) as d_r 
from Employee e
left join Department d
on e.departmentId = d.id )

select Department, Employee, Salary
from cte where d_r<=3

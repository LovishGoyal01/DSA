# Write your MySQL query statement below
with cte as (select salary, DENSE_RANK() over(order by salary desc) as rnk
from Employee )

select Max(salary) as SecondHighestSalary 
from cte 
where rnk=2

# Write your MySQL query statement below
with tmp as (
    select reports_to , 
            round(avg(age)) as avg , 
            count(distinct employee_id) as cnt 
    from Employees 
    where reports_to is not null
    group by reports_to 
)
select 
    e.employee_id , e.name , t.cnt as reports_count , t.avg as average_age
from Employees e
join tmp as t on e.employee_id = t.reports_to
order by e.employee_id
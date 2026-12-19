with tmp as (
    select d.name as Department , e.name as Employee , e.salary , 
    dense_rank () over (
        partition by d.name 
        order by e.salary desc
    ) as rn
    from Employee e
    join Department d on e.departmentId = d.id
)

select department , Employee , salary
from tmp 
where rn <= 3
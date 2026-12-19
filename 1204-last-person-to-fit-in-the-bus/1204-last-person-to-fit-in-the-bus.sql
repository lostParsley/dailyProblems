# Write your MySQL query statement below
with tmp as (
    select *  , 
        sum(weight) over (
            order by turn 
            rows between unbounded preceding and current row 
        ) as runningsum 
    from Queue 
)

select person_name
from tmp p 
where runningsum  <= 1000 
order by runningsum desc 
limit 1 
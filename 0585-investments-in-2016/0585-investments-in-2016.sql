with tmp as (
    select * , 
        count(tiv_2015) over (partition by tiv_2015)
        as cnt , 
        count(*) over (partition by lat , lon) as loc
    from Insurance 
)

select round(sum(tiv_2016) , 2) as tiv_2016
from tmp
where cnt > 1 and loc = 1
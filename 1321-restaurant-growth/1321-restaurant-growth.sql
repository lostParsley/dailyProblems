with daily as (
    select visited_on, sum(amount) as amount 
    from Customer
    group by visited_on
) ,
tmp as (
    select visited_on , 
        sum(amount) over 
            (
                order by visited_on
                rows between 6 preceding and current row
            )
        as amount,
        round(avg(amount) over (
            order by visited_on
            rows between 6 preceding and current row
        ) ,2) as average_amount
    from daily
)
select visited_on , amount , average_amount
from tmp
where datediff(visited_on , (select min(visited_on) from Customer)) >= 6
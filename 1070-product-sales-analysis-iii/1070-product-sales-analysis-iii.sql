# Write your MySQL query statement below
with temp as (
    select product_id , min(year) as yr
    from Sales
    group by product_id
)
select 
    s.product_id , s.year as first_year , s.quantity , s.price 
from Sales s
join temp t on s.product_id = t.product_id and s.year = t.yr
 


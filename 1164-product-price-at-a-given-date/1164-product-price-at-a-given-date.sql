# Write your MySQL query statement below
with tmp as (
    select product_id , max(change_date) as cng
    from Products 
    where change_date <= '2019-08-16'
    group by product_id
) 
select p.product_id , p.new_price as price 
from Products p
join tmp t on p.product_id = t.product_id and p.change_date = t.cng

union 

select product_id , 10 as price
from Products
where product_id not in (
    select distinct product_id from tmp
) 
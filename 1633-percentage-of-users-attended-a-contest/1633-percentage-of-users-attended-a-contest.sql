# Write your MySQL query statement below

select  r.contest_id,
     round(
       ifnull(count( distinct r.user_id) * 100 / 
        nullif((select  count(distinct user_id) from Users) , 0) , 0)
        , 2) as
     percentage

from Users u 
join Register r on u.user_id = r.user_id 
group by r.contest_id 
order by percentage desc , r.contest_id
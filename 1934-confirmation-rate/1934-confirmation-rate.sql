# Write your MySQL query statement below
select s.user_id, 

    ROUND(IFNULL(
           SUM(CASE WHEN c.action = 'confirmed' THEN 1 ELSE 0 END)
           / NULLIF(COUNT(c.action), 0), 0
       ), 2) AS confirmation_rate

from Signups s 
left join Confirmations c on c.user_id = s.user_id 
group by s.user_id 
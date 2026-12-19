# Write your MySQL query statement below
(select u.name as results

from Users u 
join MovieRating m on u.user_id = m.user_id 
group by m.user_id
order by count(distinct movie_id) desc , u.name asc
limit 1 )

union all

(select 
m.title as results
from Movies m 
join MovieRating r on m.movie_id = r.movie_id
where date_format(r.created_at, '%Y-%m') = '2020-02'
group by m.movie_id
order by avg(r.rating) desc , m.title 
limit 1)
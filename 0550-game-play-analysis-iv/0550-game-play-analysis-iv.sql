# Write your MySQL query statement below
select round(
    count(*) /(select count(distinct player_id) from activity),
    2
)as fraction 
from (
    select player_id, min(event_date) as first_login 
    from activity
    group by player_id
) f 
join activity a
on f.player_id = a.player_id
and a.event_date = DATE_ADD(f.first_login, interval 1 day);
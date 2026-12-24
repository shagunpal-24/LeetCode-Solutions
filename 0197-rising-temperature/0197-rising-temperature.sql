# Write your MySQL query statement below
select today.id
FROM Weather AS today
JOIN Weather AS yesterday
on DATEDIFF(today.recordDate, yesterday.recordDate) = 1
where today.temperature > yesterday.temperature;

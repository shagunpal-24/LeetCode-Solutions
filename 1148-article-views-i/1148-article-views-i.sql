# Write your MySQL query statement below
select distinct author_id as id
from views
WHERE author_id = viewer_id
ORDER BY author_id ASC
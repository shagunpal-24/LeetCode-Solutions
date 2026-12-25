# Write your MySQL query statement below
select project.project_id, 
round(
    AVG(Employee.experience_years), 2
)as Average_years
from project
join employee
on employee.employee_id = project.employee_id
group by project.project_id;
# Write your MySQL query statement below
select name, bonus.bonus from Employee
left join bonus 
on employee.empID = bonus.empID
where bonus.bonus < 1000
or bonus.bonus is null;
# Write your MySQL query statement below
select students.student_id, students.student_name, subjects.subject_name,
COUNT(Examinations.student_id) AS attended_exams
from students
cross join subjects 
left join examinations
on Students.student_id = Examinations.student_id
and subjects.subject_name = examinations.subject_name
group by Students.student_id,
         Students.student_name,
         Subjects.subject_name
order by Students.student_id, Subjects.subject_name;
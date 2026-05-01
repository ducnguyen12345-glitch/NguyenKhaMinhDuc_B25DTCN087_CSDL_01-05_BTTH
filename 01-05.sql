use edu_pro;

select c.course_name, t.full_name
from courses c
left join teachers t on c.tea_id = t.tea_id;

select *
from students
where date_of_birth like '%2005%';

select 
	s.full_name as 'Tên sinh viên', 
	s.stu_id as 'Mã SV', 
	e.score as 'Điểm'
from students s
join enrollments e on e.stu_id = s.stu_id
join courses c on c.cou_id = e.cou_id
where c.course_name = 'Lập trình Web'
order by e.score desc;

select 
	s.full_name as 'Tên Sinh Viên',
    c.course_name as 'Tên Khóa Học',
    t.full_name as 'Tên Giảng Viên'
from enrollments e
join students s on e.stu_id = s.stu_id
join courses c on e.cou_id = c.cou_id
join teachers t on c.tea_id = t.tea_id;

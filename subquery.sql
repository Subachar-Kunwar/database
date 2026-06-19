create database school_management_system;
use school_management_system;


create table students(
student_id int primary key,
first_name varchar(50),
last_name varchar(50),
email varchar (100),
registration_date date,
country varchar(50)
);

 create table instructors(
 instructor_id  int primary key,
 instructor_name varchar (100),
 specialization varchar(100),
 joining_date date
 );
 
 create table courses(
 course_id int primary key,
 course_name varchar(100),
 category varchar(50),
 course_fee decimal (10,2),
 instructor_id int,
 foreign key(instructor_id) references instructors (instructor_id)
 );
 
 create table enrollments( 
 entrollment_id int primary key, 
 student_id int, 
 course_id int, 
 entrollment_date date,
 completion_status varchar(20),
 foreign key (student_id)
 references students(student_id),
 foreign key(course_id) references courses( course_id)
 );
 
 create table assignments (
 assignments_id int primary key,
 course_id int,
 assignment_title varchar(100),
 max_marks int,
 due_date date,
 foreign key (course_id) references courses (course_id)
 );
 
 create table assignment_submissions(
submission_id int primary key,
assignment_id int,
student_id int,
marks_obtained int,
submission_date date,
foreign key (assignment_id)
references assignments(assignments_id),
foreign key (student_id)
references students(student_id)
);

create table payments(
payment_id int primary key,
student_id int,
amount_paid decimal (10,2),
payment_date date,
payment_method varchar (40),
foreign key (student_id) 
references students (student_id)
);

insert into students values 
(1,'kuldeep','Shrestha','kulu@gmail.com','2025-01-10','kathmandu'),
(2,'hridayash','Shrestha','hridu@gmail.com','2025-01-15','butwal'),
(3,'pralov','dhital','pralu@gmail.com','2025-02-01','lalitpur');

insert into instructors values
(101,'subachar kunwar','java','2023-05-10'),
(102,'Riwaj shrestha','database','2022-08-15'),
(103,'safal begha','web development','2024-01-20');

insert into courses values
(201,'java programming','programming',150000.00,101),
(202,'dbms','database',120000.00,102),
(203,'web development','web',180000.00,103);

insert into enrollments values
(301,1,201,'2025-03-01','completed'),
(302,2,202,'2025-03-05','ongoing'),
(303,3,203,'2025-03-10','completed');

insert into assignments values
(401,201,'java project',100,'2025-06-30'),
(402,202,'sql assignment',100,'2025-07-05'),
(403,203,'website project',100,'2025-07-10');

insert into assignment_submissions values
(501,401,1,90,'2025-06-25'),
(502,402,2,85,'2025-07-01'),
(503,403,3,95,'2025-07-08');

insert into payments values
(601,1,15000.00,'2025-03-01','esewa'),
(602,2,12000.00,'2025-03-05','cash'),
(603,3,18000.00,'2025-03-10','bank transfer');


select *
from students
where student_id in (
    select student_id
    from payments
    where amount_paid >
    (
        select avg(amount_paid)
        from payments
    )
);


select *
from courses
where course_fee >
(
    select avg(course_fee)
    from courses
);



select *
from instructors
where instructor_id in
(
    select instructor_id
    from courses
    where course_fee =
    (
        select max(course_fee)
        from courses
    )
);


select *
from students
where student_id in
(
    select student_id
    from enrollments
    where course_id in
    (
        select course_id
        from courses
        where course_fee =
        (
            select max(course_fee)
            from courses
        )
    )
);



select *
from assignments
where max_marks >
(
    select avg(max_marks)
    from assignments
);



select *
from students
where student_id in
(
    select student_id
    from assignment_submissions
);



select *
from students
where student_id not in
(
    select student_id
    from assignment_submissions
);



select *
from courses
where course_id in
(
    select course_id
    from enrollments
);



select *
from courses
where course_id not in
(
    select course_id
    from enrollments
);



select *
from instructors
where instructor_id not in
(
    select instructor_id
    from courses
);


select *
from students s
where
(
    select sum(amount_paid)
    from payments p
    where p.student_id = s.student_id
)
>
(
    select avg(total_payment)
    from
    (
        select sum(amount_paid) as total_payment
        from payments
        group by student_id
    ) t
);

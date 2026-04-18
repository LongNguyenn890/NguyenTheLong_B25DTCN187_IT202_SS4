create database eLearning;
use eLearning;

create table STUDENTS (
	student_id int auto_increment primary key,
    full_name varchar (50) not null,
    DOB date not null,
    email varchar (50) not null unique
);

create table TEACHER (
	teacher_id int auto_increment primary key,
    full_name varchar (50) not null,
    email varchar (50) not null unique
);

create table COURSE (
	course_id int auto_increment primary key,
    course_name varchar (50) not null,
    description varchar (100),
    session int not null check (session > 0),
    teacher_id int,
    foreign key (teacher_id) references TEACHER (teacher_id)
);

create table ENROLLMENT (
	student_id int,
    course_id int,
    regist_date date default (current_date()),
    primary key (student_id, course_id),
    foreign key (student_id) references STUDENTS (student_id),
    foreign key (course_id) references COURSE (course_id)
);

create table SCORE (
	student_id int,
    course_id int,
    mid_score decimal (4,2) not null check (mid_score between 0 and 10),
    final_score decimal (4,2) not null check (final_score between 0 and 10),
    primary key (student_id, course_id),
    foreign key (student_id, course_id) references ENROLLMENT (student_id, course_id)
    on delete cascade
);

insert into STUDENTS (full_name, DOB, email) 
values
	('Nguyen Van A', '2000-01-15', 'a@gmail.com'),
	('Tran Thi B', '2001-03-22', 'b@gmail.com'),
	('Le Van C', '1999-07-10', 'c@gmail.com'),
	('Pham Thi D', '2000-12-05', 'd@gmail.com'),
	('Hoang Van E', '2002-09-18', 'e@gmail.com');

insert into TEACHER (full_name, email) 
values
	('Dr. Nguyen Van X', 'x@gmail.com'),
	('Dr. Tran Thi Y', 'y@gmail.com'),
	('Dr. Le Van Z', 'z@gmail.com'),
	('Dr. Pham Thi K', 'k@gmail.com'),
	('Dr. Hoang Van M', 'm@gmail.com');

insert into COURSE (course_name, description, session, teacher_id) 
values
	('Database Systems', 'Learn SQL and DB design', 30, 1),
	('Web Development', 'HTML, CSS, JS basics', 25, 2),
	('Data Structures', 'Algorithms and structures', 35, 3),
	('Software Engineering', 'Development lifecycle', 20, 4),
	('Machine Learning', 'Intro to ML concepts', 40, 5);

insert into ENROLLMENT (student_id, course_id) 
values
	(1, 1),
	(1, 2),
	(2, 1),
	(2, 3),
	(3, 2),
	(3, 4),
	(4, 5),
	(5, 1),
	(5, 3);
    
insert into SCORE (student_id, course_id, mid_score, final_score) 
values
	(1, 1, 8.5, 9.0),
	(1, 2, 7.0, 8.0),
	(2, 1, 6.5, 7.5),
	(2, 3, 9.0, 9.5),
	(3, 2, 5.5, 6.0),
	(3, 4, 8.0, 8.5),
	(4, 5, 9.5, 9.0),
	(5, 1, 7.5, 8.0),
	(5, 3, 6.0, 7.0);


update STUDENTS 
set email = 'abcxyz@gmail.com' where student_id = 1;

update COURSE 
set description = 'Học SQL và thiết kế CSDL' where course_id = 1;

update SCORE
set final_score = 10 where student_id = 1 and course_id = 2;

delete from ENROLLMENT
where student_id = 1 and course_id = 2;

select * from STUDENTS;
select * from TEACHER;
select * from COURSE;
select * from ENROLLMENT;
select * from SCORE;


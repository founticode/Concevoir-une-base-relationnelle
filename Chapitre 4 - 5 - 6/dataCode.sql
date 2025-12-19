create database testdb;
use testdb;

create table student (
id int auto_increment primary key,
full_name varchar(100) not null,
email varchar(100) unique not null,
pass_word varchar(255) not null
);

create table course (
id int auto_increment primary key,
title varchar(100) not null
);

create table student_couse (
student_id int not null,
course_id int not null,
primary key (student_id, course_id),
foreign key (student_id) references student(id),
foreign key (course_id) references course(id)
);

create table card (
id int auto_increment primary key,
student_id int unique not null,
foreign key (student_id) references student(id)
);

insert into student (full_name, email)
values ('Boukaya Mohamed', 'boukaya@gmail.com');

insert into course (title)
values ('Web Dev'), ('Mobil Dev');

insert into student_course (student_id, course_id)
values (1, 1), (1, 2);

insert into card (student_id)
values (1);

select s.full_name, c.title as course_title
from student s
join student_course sc on s.id = sc.student_id
join course c on c.id = sc.course_id;
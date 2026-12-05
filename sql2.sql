CREATE TABLE students (
  student_id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  age bigint
);

INSERT INTO students (name,age)
VALUES
('Akarsh Vyas',43),
('Simran Mehta',78);

select * from students;

alter table students
add column email varchar(100);

alter table students
drop column email ;

alter table students
add column email varchar(100) default 'not provided';

alter table students
rename column name to full_name ;

alter table students
alter column age type smallint ;

alter table students
alter column age set default 18 ;

alter table students
alter column age drop default ;

alter table students
add constraint age_check check (18>=0);

alter table students
drop constraint students_pkey;

alter table students
rename to school_name ;

select * from school_name;




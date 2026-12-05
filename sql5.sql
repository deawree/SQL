CREATE TABLE students (
  student_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL
);

INSERT INTO students (name)
VALUES ('Akarsh Vyas'), ('Simran Mehta'), ('Rohan Gupta');

select * from students;

CREATE TABLE student_profiles (
  student_id INT PRIMARY KEY, 
  address TEXT,
  age INT,
  phone VARCHAR(15)
);

INSERT INTO student_profiles (student_id, address, age, phone)
VALUES
(1, 'Delhi, India', 22, '9999999999'),
(2, 'Mumbai, India', 21, '8888888888'),
(3, 'Bangalore, India', 23, '7777777777');

select * from student_profiles;

ALTER TABLE student_profiles
ADD CONSTRAINT fk_student_id
FOREIGN KEY (student_id)
REFERENCES students(student_id);

SELECT
  s.student_id,
  s.name,
  sp.address,
  sp.age,
  sp.phone
FROM students s
JOIN student_profiles sp
ON s.student_id = sp.student_id;

CREATE TABLE student (
  student_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL
);

CREATE TABLE marks (
  mark_id SERIAL PRIMARY KEY,
  student_id INT,
  subject VARCHAR(50),
  marks INT,
  FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO student (name)
VALUES ('Akarsh Vyas'), ('Simran Mehta'), ('Rohan Gupta');

select * from student;

INSERT INTO marks (student_id, subject, marks)
VALUES
(1, 'English', 85),
(1, 'Math', 89),
(1, 'Science', 92),

(2, 'English', 80),
(2, 'Math', 75),
(2, 'Science', 78),

(3, 'English', 72),
(3, 'Math', 70),
(3, 'Science', 74);

select * from marks;

select * from student s join marks m on s.student_id=m.student_id;

select m.subject,s.name,m.marks
from students s join marks m
on s.student_id = m.student_id;

select m.subject,s.name,m.marks
from students s join marks m
on s.student_id = m.student_id
where name='Simran Mehta';

insert into student(name)
values('Harsh patel');

select m.subject,s.name,m.marks
from students s  join marks m
on s.student_id = m.student_id;

INSERT INTO students (name)
VALUES ('Harsh Patel');

SELECT s.name, m.subject, m.marks
FROM students s
LEFT JOIN marks m
ON s.student_id = m.student_id;

SELECT s.name, m.subject, m.marks
FROM students s
RIGHT JOIN marks m
ON s.student_id = m.student_id;

INSERT INTO marks (student_id, subject, marks)
VALUES (4, 'English', 34);


INSERT INTO students (name)
VALUES ('Sarthak Sharma');

SELECT s.name, m.subject, m.marks
FROM students s
full JOIN marks m
ON s.student_id = m.student_id;

select m.subject,s.name,m.marks
from students s  cross join marks m;










































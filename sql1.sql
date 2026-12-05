create table students(
student_id INT,
name char(50),
age INT,
grade char(1)
);

INSERT INTO students(name,age,grade)
values('Deawree',23,'A'),
       ('Anjali',22,'B');


select * from students;

select name from students;

select name from students where age =23;

UPDATE students
SET age = 23
WHERE name = 'Deawree';

UPDATE students
SET age = 24
WHERE name = 'Deawree';

select * from students;

UPDATE students
SET student_id = 1
WHERE name = 'Deawree';
UPDATE students
SET student_id = 2
WHERE name = 'Anjali';


select * from students;

DELETE FROM students
WHERE name = 'Sayanton';

select * from students;

INSERT INTO students
values(3,'Harsh',24,'C');

select * from students;

create table numbers(
Id serial,
age smallint,
price numeric(4,2),
rating Real
);

insert  into numbers(age,price,rating)
values(23,23.67,12.567);

select * from numbers;

insert  into numbers(age,price,rating)
values(23,23.657563467,12.567);

select * from numbers;

create table strings(
code char(5),
email varchar(100),
bio  text
);

insert into strings
values('avbvv','deawree@gmail.com','dsnfginofgnmfhimdhgfmidmfdm');

select * from strings;


CREATE TABLE random (
    ID serial PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email TEXT UNIQUE,
    created_at DATE DEFAULT NOW(),
    age INT CHECK (age >= 18)
);

insert into random(name,age)
values('akarsh',23);

select * from random;

CREATE TABLE random (
    ID SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email TEXT UNIQUE NOT NULL,
    created_at DATE DEFAULT NOW(),
    age INT CHECK (age >= 18)
);

INSERT INTO random (name, email, age)
VALUES ('Akarsh', 'akarshvyas100@gmail.com', 23);

INSERT INTO random (name, email, age)
VALUES ('Anjali', 'akarshvyas100@gmail.com', 23);

SELECT * FROM random;

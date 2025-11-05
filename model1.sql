DROP DATABASE IF EXISTS classwork5;
CREATE DATABASE classwork5;
USE classwork5;

create table STUDENTS(
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    surname VARCHAR(50),
    age INT,
    department VARCHAR(150),
    gpa FLOAT(1),
    birth_city VARCHAR(150),
    KEY(birth_city)
);

insert into STUDENTS(name, surname, age, department, gpa, birth_city)
VALUES
('Mazahir', 'Mammadov', 19, 'Information Security', 92, 'Moscow'),
('Asmar', 'Shikhamirli', 19, 'Information Security', 92, 'Gakh'),
('Asmar', 'Hajizada', 19, 'Information Security', 93, 'Gazakh'),
('Artoghrul', 'Yusifli', 18, 'Information Security', 73, 'Shaki'),
('Nihat', 'Aliyev', 18, 'Information Security', 81, 'Shaki'),
('Ipak', 'Mammadli', 21, 'Computer Engineering', 95, 'Ordubad'),
('Javahir', 'Mammadli', 23, 'Computer Engineering', 97, 'Ordubad'),
('Malak', 'Susanli', 21, 'Computer Engineering', 53, 'Ordubad'),
('Eshgin', 'Hasanov', 19, 'Information Security', 73, 'Tovuz'),
('Isgandar', 'Isgandarov',19, 'Information Security', 99, 'Baku'),
('Nilufar', 'Seyidli',19, 'Economics', 100, 'Sumgayit'),
('Elmir', 'Yusifli',20, 'Economics', 55, 'Baku'),
('Fuad', 'Hajiyev',19, 'Economics', 89, 'Sumgayit'),
('Javidan', 'Zeynalov',19, 'Chemical Engineering', 100, 'Moscow'),
('Mehin', 'Huseyn',19, 'Chemical Engineering', 65, 'Baku'),
('Farman', 'Ahmadov',19, 'Chemical Engineering', 99, 'Ganja'),
('Azer', 'Verdiyev',19, 'Chemical Engineering',82, 'Ganja'),
('Asiman', 'Hamzayev',18, 'Mathematics', 79, 'Ismayilli');


-- run etmek ucun hemin setri secib ctrl+enter e basiriq ve ya hamisini secib ctrl+shift+enter, ve ya line secib simsek isaresine basiriq

-- TASK 1
SELECT CONCAT(name,' ',surname) as 'Name/Surname', age, birth_city
FROM students;

-- TASK 2
SELECT CONCAT(SUBSTRING(surname, 1, 1), '.', name, ', ', age) as 'Surname/Name/Age',
birth_city FROM students;

-- TASK 3
SELECT GROUP_CONCAT(SUBSTRING(surname, 1, 1), '.', name, '-', age) as 'Surname/Name/Age',
birth_city FROM students
group by birth_city;

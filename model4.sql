CREATE DATABASE university;
USE university;

CREATE TABLE student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(80),
    enterYear VARCHAR(80),
    dateOfBirth VARCHAR(80)
);

CREATE TABLE course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(80),
    credit INT,
    teacherName VARCHAR(80)
);

CREATE TABLE enrollment (
    student_id INT,
    course_id INT,
    date VARCHAR(80)
);

INSERT INTO student (student_name, enterYear, dateOfBirth)
VALUES
('Samire', '2021', '2004-08-21'),
('Jamilia', '2023', '2004-07-03'),
('Banou', '2022', '2005-03-04'),
('Aydin', '2022', '2005-10-13'),
('Nayla', '2023', '2005-06-01'),
('Selin', '2022', '2005-02-28'),
('Seyinc', '2023', '2005-07-03'),
('Camil', '2021', '2005-06-02');


INSERT INTO course (course_name, credit, teacherName)
VALUES
('System Design', 6, 'K.Abidin'),
('Databases', 6, 'S.Mehmed'),
('Digital Logic', 5, 'N.Aidin'),
('Mathematics', 4, 'B.Turali'),
('Networking', 5, 'A.Nihat'),
('Operating Systems', 5, 'A.Azar');


INSERT INTO enrollment (student_id, course_id, date)
VALUES
(1, 3, '2021'),
(1, 5, '2024'),
(1, 6, '2022'),
(2, 1, '2023'),
(2, 2, '2024'),
(2, 3, '2022'),
(4, 3, '2021'),
(4, 1, '2023'),
(4, 6, '2022'),
(5, 3, '2024'),
(5, 4, '2022'),
(5, 5, '2023'),
(6, 1, '2022'),
(6, 2, '2022'),
(6, 6, '2023'),
(7, 1, '2023'),
(7, 2, '2024'),
(8, 3, '2023'),
(8, 4, '2022');


-- task 4

mysql> SELECT
    ->     student.student_name,
    ->     GROUP_CONCAT(course.course_name SEPARATOR ', ') AS courses
    -> FROM student
    -> JOIN enrollment ON student.student_id = enrollment.student_id
    -> JOIN course ON enrollment.course_id = course.course_id
    -> GROUP BY student.student_id;
+--------------+-------------------------------------------------+
| student_name | courses                                         |
+--------------+-------------------------------------------------+
| Samire       | Digital Logic, Networking, Operating Systems    |
| Jamilia      | System Design, Databases, Digital Logic         |
| Aydin        | Digital Logic, System Design, Operating Systems |
| Nayla        | Digital Logic, Mathematics, Networking          |
| Selin        | System Design, Databases, Operating Systems     |
| Seyinc       | System Design, Databases                        |
| Camil        | Digital Logic, Mathematics                      |
+--------------+-------------------------------------------------+
7 rows in set (0.00 sec)

-- task 5

mysql> SELECT
    ->     enterYear,
    ->     GROUP_CONCAT(student_name SEPARATOR ', ') AS students,
    ->     COUNT(student_id) AS number_of_students
    -> FROM student
    -> GROUP BY enterYear;
+-----------+------------------------+--------------------+
| enterYear | students               | number_of_students |
+-----------+------------------------+--------------------+
| 2021      | Samire, Camil          |                  2 |
| 2022      | Banou, Aydin, Selin    |                  3 |
| 2023      | Jamilia, Nayla, Seyinc |                  3 |
+-----------+------------------------+--------------------+
3 rows in set (0.00 sec)

-- task 6

mysql> SELECT
    ->     teacherName,
    ->     GROUP_CONCAT(course_name SEPARATOR ', ') AS courses,
    ->     COUNT(course_id) AS course_count
    -> FROM course
    -> GROUP BY teacherName;
+-------------+-------------------+--------------+
| teacherName | courses           | course_count |
+-------------+-------------------+--------------+
| A.Azar      | Operating Systems |            1 |
| A.Nihat     | Networking        |            1 |
| B.Turali    | Mathematics       |            1 |
| K.Abidin    | System Design     |            1 |
| N.Aidin     | Digital Logic     |            1 |
| S.Mehmed    | Databases         |            1 |
+-------------+-------------------+--------------+
6 rows in set (0.00 sec)

-- task 7

mysql>  SELECT enterYear,
    ->     MIN(TIMESTAMPDIFF(YEAR, STR_TO_DATE(dateOfBirth, '%d.%m.%Y'), CURDATE())) AS minimum_age
    -> FROM student
    -> GROUP BY enterYear;
+-----------+-------------+
| enterYear | minimum_age |
+-----------+-------------+
| 2021      |        NULL |
| 2023      |        NULL |
| 2022      |        NULL |
+-----------+-------------+
3 rows in set, 8 warnings (0.00 sec)

-- task 8

mysql> SELECT student_name,
    ->     GROUP_CONCAT(course_name SEPARATOR ', ') AS courses,
    ->     SUM(course.credit) AS total_credits
    -> FROM student
    -> JOIN enrollment ON student.student_id = enrollment.student_id
    -> JOIN course ON enrollment.course_id = course.course_id
    -> GROUP BY student.student_id;
+--------------+-------------------------------------------------+---------------+
| student_name | courses                                         | total_credits |
+--------------+-------------------------------------------------+---------------+
| Samire       | Digital Logic, Networking, Operating Systems    |            15 |
| Jamilia      | System Design, Databases, Digital Logic         |            17 |
| Aydin        | Digital Logic, System Design, Operating Systems |            16 |
| Nayla        | Digital Logic, Mathematics, Networking          |            14 |
| Selin        | System Design, Databases, Operating Systems     |            17 |
| Seyinc       | System Design, Databases                        |            12 |
| Camil        | Digital Logic, Mathematics                      |             9 |
+--------------+-------------------------------------------------+---------------+
7 rows in set (0.00 sec)



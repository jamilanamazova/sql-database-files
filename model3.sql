-- # creating database usa;
-- CREATE DATABASE usa;

-- # using database
-- USE usa;

-- # creating table states;
-- CREATE TABLE states (
-- id INT AUTO_INCREMENT PRIMARY KEY,
-- name VARCHAR(20),
-- join_year INT,
-- population INT,
-- UNIQUE (name),
-- KEY (join_year)
-- );


-- # inserting datas into table 
-- INSERT INTO states VALUES
-- (1, 'Alabama', 1819, 4661900),
-- (2, 'Alaska', 1959, 686293),
-- (3, 'Arizona', 1912, 6500180),
-- (4, 'Arkansas', 1836, 2855390),
-- (5, 'California', 1850, 36756666),
-- (6, 'Colorado', 1876, 4939456),
-- (7, 'Connecticut', 1788, 3501252),
-- (8, 'Delaware', 1787, 873092),
-- (9, 'Florida', 1845, 18328340),
-- (10, 'Georgia', 1788, 9685744),
-- (11, 'Hawaii', 1959, 1288198),
-- (12, 'Idaho', 1890, 1523816),
-- (13, 'Illinois', 1818, 12901563),
-- (14, 'Indiana', 1816, 6376792),
-- (15, 'Iowa', 1846, 3002555),
-- (16, 'Kansas', 1861, 2802134),
-- (17, 'Kentucky', 1792, 4269245),
-- (18, 'Louisiana', 1812, 4410796),
-- (19, 'Maine', 1820, 1316456),
-- (20, 'Maryland', 1788, 5633597),
-- (21, 'Massachusetts', 1788, 6497967),
-- (22, 'Michigan', 1837, 10003422),
-- (23, 'Minnesota', 1858, 5220393),
-- (24, 'Mississippi', 1817, 2938618),
-- (25, 'Missouri', 1821, 5911605),
-- (26, 'Montana', 1889, 967440),
-- (27, 'Nebraska', 1867, 1783432),
-- (28, 'Nevada', 1864, 2600167),
-- (29, 'New Hampshire', 1788, 1315809),
-- (30, 'New Jersey', 1787, 8682661),
-- (31, 'New Mexico', 1912, 1984356),
-- (32, 'New York', 1788, 19490297),
-- (33, 'North Carolina', 1789, 9222414),
-- (34, 'North Dakota', 1889, 641481),
-- (35, 'Ohio', 1803, 11485910),
-- (36, 'Oklahoma', 1907, 3642361),
-- (37, 'Oregon', 1859, 3790060),
-- (38, 'Pennsylvania', 1787, 12448279),
-- (39, 'Rhode Island', 1790, 1050788),
-- (40, 'South Carolina', 1788, 4479800),
-- (41, 'South Dakota', 1889, 804194),
-- (42, 'Tennessee', 1796, 6214888),
-- (43, 'Texas', 1845, 24326974),
-- (44, 'Utah', 1896, 2736424),
-- (45, 'Vermont', 1791, 621270),
-- (46, 'Virginia', 1788, 7769089),
-- (47, 'Washington', 1889, 6549224),
-- (48, 'West Virginia', 1863, 1814468),
-- (49, 'Wisconsin', 1848, 5627967),
-- (50, 'Wyoming', 1890, 532668);

select * from states;


SELECT 
    sum(CASE WHEN population > 5000000 THEN 1 ELSE 0 END) AS count_of_big_states,
    sum(CASE WHEN population < 5000000 THEN 1 ELSE 0 END) AS count_of_small_states
FROM states;
/*
+---------------------+-----------------------+
| count_of_big_states | count_of_small_states |
+---------------------+-----------------------+
|                  21 |                    29 |
+---------------------+-----------------------+*/


select name
from states
where population > (select avg(population) from states);
/*+----------------+
| name           |
+----------------+
| Arizona        |
| California     |
| Florida        |
| Georgia        |
| Illinois       |
| Indiana        |
| Massachusetts  |
| Michigan       |
| New Jersey     |
| New York       |
| North Carolina |
| Ohio           |
| Pennsylvania   |
| Tennessee      |
| Texas          |
| Virginia       |
| Washington     |
+----------------+*/

select join_year, GROUP_CONCAT(name ORDER BY name SEPARATOR ', ') AS state, 
count(*) as count from states 
group by join_year;
/*+-----------+--------------------------------------------------------------------------------------------------+-------+
| join_year | state                                                                                            | count |
+-----------+--------------------------------------------------------------------------------------------------+-------+
|      1787 | Delaware, New Jersey, Pennsylvania                                                               |     3 |
|      1788 | Connecticut, Georgia, Maryland, Massachusetts, New Hampshire, New York, South Carolina, Virginia |     8 |
|      1789 | North Carolina                                                                                   |     1 |
|      1790 | Rhode Island                                                                                     |     1 |
|      1791 | Vermont                                                                                          |     1 |
|      1792 | Kentucky                                                                                         |     1 |
|      1796 | Tennessee                                                                                        |     1 |
|      1803 | Ohio                                                                                             |     1 |
|      1812 | Louisiana                                                                                        |     1 |
|      1816 | Indiana                                                                                          |     1 |
|      1817 | Mississippi                                                                                      |     1 |
|      1818 | Illinois                                                                                         |     1 |
|      1819 | Alabama                                                                                          |     1 |
|      1820 | Maine                                                                                            |     1 |
|      1821 | Missouri                                                                                         |     1 |
|      1836 | Arkansas                                                                                         |     1 |
|      1837 | Michigan                                                                                         |     1 |
|      1845 | Florida, Texas                                                                                   |     2 |
|      1846 | Iowa                                                                                             |     1 |
|      1848 | Wisconsin                                                                                        |     1 |
|      1850 | California                                                                                       |     1 |
|      1858 | Minnesota                                                                                        |     1 |
|      1859 | Oregon                                                                                           |     1 |
|      1861 | Kansas                                                                                           |     1 |
|      1863 | West Virginia                                                                                    |     1 |
|      1864 | Nevada                                                                                           |     1 |
|      1867 | Nebraska                                                                                         |     1 |
|      1876 | Colorado                                                                                         |     1 |
|      1889 | Montana, North Dakota, South Dakota, Washington                                                  |     4 |
|      1890 | Idaho, Wyoming                                                                                   |     2 |
|      1896 | Utah                                                                                             |     1 |
|      1907 | Oklahoma                                                                                         |     1 |
|      1912 | Arizona, New Mexico                                                                              |     2 |
|      1959 | Alaska, Hawaii                                                                                   |     2 |
+-----------+--------------------------------------------------------------------------------------------------+-------+*/

select join_year, group_concat(name), count(*) from states 
where join_year in(select join_year from states group by join_year having count(*) > 1 ) 
group by join_year;
/*
+-----------+-------------------------------------------------------------------------------------------+----------+
| join_year | group_concat(name)                                                                        | count(*) |
+-----------+-------------------------------------------------------------------------------------------+----------+
|      1787 | Delaware,New Jersey,Pennsylvania                                                          |        3 |
|      1788 | Connecticut,Georgia,Maryland,Massachusetts,New Hampshire,New York,South Carolina,Virginia |        8 |
|      1845 | Florida,Texas                                                                             |        2 |
|      1889 | Montana,North Dakota,South Dakota,Washington                                              |        4 |
|      1890 | Idaho,Wyoming                                                                             |        2 |
|      1912 | Arizona,New Mexico                                                                        |        2 |
|      1959 | Alaska,Hawaii                                                                             |        2 |
+-----------+-------------------------------------------------------------------------------------------+----------+
*/

SELECT join_year, name, population, round((SELECT avg(population) from states AS B WHERE A.join_year = B.join_year)) as avg_population_year
FROM states AS A 
WHERE population < ( SELECT avg(population) from states AS B WHERE A.join_year = B.join_year )
ORDER BY join_year;
/*+-----------+----------------+------------+---------------------+
| join_year | name           | population | avg_population_year |
+-----------+----------------+------------+---------------------+
|      1787 | Delaware       |     873092 |             7334677 |
|      1788 | Connecticut    |    3501252 |             7296694 |
|      1788 | Maryland       |    5633597 |             7296694 |
|      1788 | Massachusetts  |    6497967 |             7296694 |
|      1788 | New Hampshire  |    1315809 |             7296694 |
|      1788 | South Carolina |    4479800 |             7296694 |
|      1845 | Florida        |   18328340 |            21327657 |
|      1889 | Montana        |     967440 |             2240585 |
|      1889 | North Dakota   |     641481 |             2240585 |
|      1889 | South Dakota   |     804194 |             2240585 |
|      1890 | Wyoming        |     532668 |             1028242 |
|      1912 | New Mexico     |    1984356 |             4242268 |
|      1959 | Alaska         |     686293 |              987246 |
+-----------+----------------+------------+---------------------+*/
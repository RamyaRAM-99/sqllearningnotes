#Class 04

CREATE DATABASE LearningChapter04;

USE LearningChapter04;

Create table employee02(
name varchar(255),
salary bigint
);

insert into employee02 (name, salary) values ("JANE" , 1100000);
insert into employee02 (name, salary) values ("WILL" , 800000);
insert into employee02 (name, salary) values ("MIKE" , 700000);
insert into employee02 (name, salary) values ("DUSTIN" , 900000);
insert into employee02 (name, salary) values ("MAX" , 500000);
insert into employee02 (name, salary) values ("LUCUS" , 100000);

SELECT * FROM employee02;

SELECT * FROM employee02 ORDER BY salary ASC;

SELECT * FROM employee02 ORDER BY salary DESC;



#LIMIT

SELECT * FROM employee02 ORDER BY salary ASC LIMIT 3;
SELECT * FROM employee02 ORDER BY salary DESC LIMIT 3;


SELECT MAX(salary) FROM employee02;
SELECT MIN(salary) FROM employee02;


#SECOND HIGHEST SALARY IN THE TABLE

SELECT * FROM employee02 LIMIT 1;
SELECT * FROM employee02 WHERE salary < (SELECT MAX(salary) FROM employee02) ORDER BY salary DESC LIMIT 1;




#LIKE

SELECT * FROM employee02 WHERE name LIKE 'W%';
SELECT * FROM employee02 WHERE name LIKE '%TIN';
SELECT * FROM employee02 WHERE name LIKE 'MA%';
SELECT * FROM employee02 WHERE name LIKE 'MA_';
SELECT * FROM employee02 WHERE name LIKE 'MA ';



#IN

SELECT * FROM employee02 WHERE salary in (1100000, 800000);


#NOT IN

SELECT * FROM employee02 WHERE salary NOT IN (100000, 500000);


#BETWEEN

SELECT * FROM employee02 WHERE salary BETWEEN 200000 AND 900000;


#DROP -> DELETE ENTIRE TABLE

DROP TABLE employee02;


#TRUNCATE -> WILL NOT DELETE THE STRUCTURE

TRUNCATE TABLE employee02;

SELECT * FROM employee02;















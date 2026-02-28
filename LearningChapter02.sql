SHOW DATABASES;

CREATE DATABASE LearningChapter02;

USE LearningChapter02;

SHOW TABLES;

CREATE TABLE Students(
StudID INT NOT NULL AUTO_INCREMENT,
StudName VARCHAR(255) NOT NULL,
Address TEXT,
PRIMARY KEY (StudID)
);

DESCRIBE Students;

INSERT INTO Students (StudName,Address) VALUES ("AMMU", "KARNATAKA");
INSERT INTO Students (StudName,Address) VALUES ("ABHI", "KARNATAKA");
INSERT INTO Students (StudName,Address) VALUES ("SNEHA", "KERALA");
INSERT INTO Students (StudName,Address) VALUES ("ASNA", "KERALA");
INSERT INTO Students (StudName,Address) VALUES ("AJU", "TAMILNADU");
INSERT INTO Students (StudName,Address) VALUES ("AJU", "GERMANY");

SELECT * FROM Students;

SELECT * FROM Students WHERE Address = "GERMANY";
SELECT * FROM Students WHERE StudName = "SNEHA";
SELECT * FROM Students WHERE StudID = 4;
SELECT * FROM Students WHERE StudName = "ASNA" AND Address = "PALAKKAD";

#KEY

SELECT DISTINCT StudName FROM Students;
SELECT DISTINCT StudName FROM Students;


#ORDER BY
#ASC

SELECT * FROM Students ORDER BY StudName ASC;
SELECT * FROM Students ORDER BY Address ASC;
SELECT * FROM Students ORDER BY StudID ASC;

#DESC

SELECT * FROM Students ORDER BY StudName DESC;
SELECT * FROM Students ORDER BY Address DESC;
SELECT * FROM Students ORDER BY StudID DESC;

#NULL

INSERT INTO Students (StudName,Address) VALUES ("ANU", NULL);
INSERT INTO Students (StudName,Address) VALUES ("AJI", NULL);

SELECT * FROM Students WHERE Address IS NULL;

#NOT NULL

SELECT * FROM Students WHERE Address IS NOT NULL;

#UPDATE

UPDATE Students SET Address = "DUBAI" WHERE StudName = "ANU";
UPDATE Students SET Address = "KERALA" WHERE StudID = 13;

#DELETE

DELETE FROM Students WHERE StudID = 12;
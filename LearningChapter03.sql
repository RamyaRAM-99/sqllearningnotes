#Class 03

SHOW DATABASES;

CREATE DATABASE LearningChapter03;

USE LearningChapter03;

SHOW TABLES;

CREATE TABLE StudentsTable(
StudID INT NOT NULL AUTO_INCREMENT,
StudName VARCHAR(255) NOT NULL,
Address TEXT,
PRIMARY KEY (StudID)
);

DESCRIBE StudentsTable;

INSERT INTO StudentsTable (StudName,Address) VALUES ("AMMU", "KARNATAKA");
INSERT INTO StudentsTable (StudName,Address) VALUES ("ABHI", "KARNATAKA");
INSERT INTO StudentsTable (StudName,Address) VALUES ("SNEHA", "KERALA");
INSERT INTO StudentsTable (StudName,Address) VALUES ("ASNA", "KERALA");
INSERT INTO StudentsTable (StudName,Address) VALUES ("AJU", "TAMILNADU");
INSERT INTO StudentsTable (StudName,Address) VALUES ("AJU", "GERMANY");

SELECT * FROM StudentsTable;

SELECT * FROM StudentsTable WHERE Address = "GERMANY";
SELECT * FROM StudentsTable WHERE StudName = "SNEHA";
SELECT * FROM StudentsTable WHERE StudID = 4;
SELECT * FROM StudentsTable WHERE StudName = "ASNA" AND Address = "PALAKKAD";



#KEY

SELECT DISTINCT StudName FROM StudentsTable;



#ORDER BY
#ASC

SELECT * FROM StudentsTable ORDER BY StudName ASC;
SELECT * FROM StudentsTable ORDER BY Address ASC;
SELECT * FROM StudentsTable ORDER BY StudID ASC;



#DESC

SELECT * FROM StudentsTable ORDER BY StudName DESC;
SELECT * FROM StudentsTable ORDER BY Address DESC;
SELECT * FROM StudentsTable ORDER BY StudID DESC;



#NULL

INSERT INTO StudentsTable (StudName,Address) VALUES ("ANU", NULL);
INSERT INTO StudentsTable (StudName,Address) VALUES ("AJI", NULL);

#IS 

SELECT * FROM StudentsTable WHERE Address IS NULL;

#NOT NULL

SELECT * FROM StudentsTable WHERE Address IS NOT NULL;



#UPDATE

UPDATE StudentsTable SET Address = "DUBAI" WHERE StudName = "ANU";
UPDATE StudentsTable SET Address = "KERALA" WHERE StudID = 13;




#DELETE

DELETE FROM StudentsTable WHERE StudID = 12;
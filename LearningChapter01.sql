SHOW DATABASE;

CREATE DATABASE LearningChapter01;

USE Chapter01;

SHOW TABLES;

CREATE TABLE `Student` (
    `ID` INT(10) NOT NULL AUTO_INCREMENT,
    `Name` VARCHAR(255) NOT NULL,
    `Address` TEXT,
    PRIMARY KEY (`ID`)
);

DESCRIBE Student;

SELECT * FROM Student;

INSERT into Student (Name, Address) values ("Peter Parker", "New York");
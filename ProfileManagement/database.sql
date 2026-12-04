/* 
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
/**
 * Author:  User
 * Created: Dec 5, 2026
 */

CREATE DATABASE IF NOT EXISTS StudentProfilesDB;
USE StudentProfilesDB;

CREATE TABLE IF NOT EXISTS Profile (
    studentID    VARCHAR(20)  NOT NULL PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    programme    VARCHAR(100) NOT NULL,
    email        VARCHAR(100) NOT NULL,
    hobbies      VARCHAR(255),
    introduction VARCHAR(500)
);

INSERT INTO Profile VALUES
('2024123456','Akma','CS110 - Computer Science','akma@example.com','Reading, Coding','Hi, I am a CSC584 student.'),
('2024654321','Aisyah','CS230 - Information Systems','aisyah@example.com','Gaming, Cooking','Love building web apps.');
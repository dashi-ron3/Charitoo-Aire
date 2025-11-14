CREATE DATABASE accounts;
#users table
CREATE TABLE users(
	userID int not null primary key auto_increment,
    firstname varchar(255),
    lastname varchar(255),
    school varchar(255),
    email varchar(255),
    pass varchar(255),
    accountType varchar(255));
#quiz table
CREATE TABLE quiz (
    quizID INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    descri text not null,
    StartDate DATETIME NOT NULL,
    EndDate DATETIME NOT NULL,
    userID int not null,
    totalPoints int,
    saved boolean,
    FOREIGN KEY (userID) REFERENCES users(userID)
);
#question
CREATE TABLE question (
    questionID INT AUTO_INCREMENT PRIMARY KEY,
    quizID INT,
    questionText TEXT NOT NULL,
    correctAnswer TEXT, 
    points int,
    FOREIGN KEY (quizID) REFERENCES quiz(quizID)
);
#dummy question table to fetch unanswered questions
CREATE TABLE unansQues(
	tempID INT AUTO_INCREMENT primary key,
    quizID INT,
    questionText TEXT NOT NULL,
    correctAnswer TEXT, 
    points int,
    questionID int,
    FOREIGN KEY (quizID) REFERENCES quiz(quizID)
);
#question bank
CREATE TABLE qbank (
	qbankID INT auto_increment primary key,
    userID int,
    questionText text,
    correctAnswer varchar(255),
    points int,
    foreign key (userID) references users(userID)
);

#uploaded quiz
create table upQuiz(
	upQuiz int auto_increment primary key,
    userID int,
    quizID int,
    title text,
    totalPoints int,
    foreign key (quizID) references quiz(quizID)
);

#for submission
CREATE TABLE quiz_taken (
    takenID INT AUTO_INCREMENT PRIMARY KEY,
    userID INT, #student
    upQuiz INT,
    title text,
    totalScore int, #score of student
    feedback text, #equivalent 
    FOREIGN KEY (userID) REFERENCES users(userID), #to access in student side, get userID
    FOREIGN KEY (upQuiz) REFERENCES upQuiz(upQuiz) #to access in teacher side, select the userID in upQuiz using the this upQuiz
);

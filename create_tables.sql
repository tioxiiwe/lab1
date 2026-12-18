-- Практическая работа №1, вариант 14
-- Борисова Александра, группа 25ис2-5

CREATE TABLE Faculties (
    Faculty_ID SERIAL PRIMARY KEY,
    Faculty_Name VARCHAR(100) NOT NULL,
    Foundation_Date DATE NOT NULL,
    Activity_Type TEXT,
    Max_Students INT NOT NULL
);

CREATE TABLE Groups (
    Group_Number VARCHAR(10) PRIMARY KEY,
    Max_People INT,
    Faculty_ID INT,
    Curator VARCHAR(100),
    FOREIGN KEY (Faculty_ID) REFERENCES Faculties(Faculty_ID)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

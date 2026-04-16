--CREATE DATABASE CinemaManagenemt

CREATE TABLE Movies(
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    ReleaseYear INT CHECK (ReleaseYear >= 1900),
    Language NVARCHAR(50),
    DirectorId INT,
    
    FOREIGN KEY (DirectorId) REFERENCES Directors(Id)
);

CREATE TABLE Actors(
    Id INT PRIMARY KEY IDENTITY(1,1),
    FullName NVARCHAR(100) NOT NULL,
    Age INT CHECK (Age > 0),
    Gender NVARCHAR(10)
);

CREATE TABLE Genres(
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Directors(
    Id INT PRIMARY KEY IDENTITY(1,1),
    FullName NVARCHAR(100) NOT NULL,
    BirthDate DATE,
    Nationality NVARCHAR(50)
);

CREATE TABLE Users(
    Id INT PRIMARY KEY IDENTITY(1,1),
    Username NVARCHAR(50) NOT NULL UNIQUE,
    Email NVARCHAR(100) UNIQUE,
    Password NVARCHAR(100) NOT NULL,
    CreatedAt DATETIME DEFAULT GETDATE()
);

CREATE TABLE Reviews(
    Id INT PRIMARY KEY IDENTITY(1,1),
    UserId INT,
    MovieId INT,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    Comment NVARCHAR(255),

    FOREIGN KEY (UserId) REFERENCES Users(Id),
    FOREIGN KEY (MovieId) REFERENCES Movies(Id)
);

CREATE TABLE MovieActors(
    MovieId INT,
    ActorId INT,
    PRIMARY KEY (MovieId, ActorId),

    FOREIGN KEY (MovieId) REFERENCES Movies(Id),
    FOREIGN KEY (ActorId) REFERENCES Actors(Id)
);

CREATE TABLE MovieGenres(
    MovieId INT,
    GenreId INT,
    PRIMARY KEY (MovieId, GenreId),

    FOREIGN KEY (MovieId) REFERENCES Movies(Id),
    FOREIGN KEY (GenreId) REFERENCES Genres(Id)
);

SELECT * FROM Movies;

SELECT * 
FROM Movies
WHERE ReleaseYear > 2020;

SELECT DISTINCT m.*
FROM Movies m
JOIN Reviews r ON m.Id = r.MovieId
WHERE r.Rating > 4;



INSERT INTO Directors (FullName, BirthDate, Nationality) VALUES
('Christopher Nolan', '1970-07-30', 'British'),
('Quentin Tarantino', '1963-03-27', 'American'),
('James Cameron', '1954-08-16', 'Canadian');

INSERT INTO Movies (Name, ReleaseYear, Language, DirectorId) VALUES
('Inception', 2010, 'English', 1),
('Django Unchained', 2012, 'English', 2),
('Avatar', 2009, 'English', 3),
('Tenet', 2020, 'English', 1),
('Oppenheimer', 2023, 'English', 1);

INSERT INTO Actors (FullName, Age, Gender) VALUES
('Leonardo DiCaprio', 49, 'M'),
('Jamie Foxx', 56, 'M'),
('Sam Worthington', 47, 'M'),
('Cillian Murphy', 48, 'M'),
('Brad Pitt', 60, 'M');

INSERT INTO Genres (Name) VALUES
('Action'),
('Drama'),
('Sci-Fi'),
('Thriller');

INSERT INTO Users (Username, Email, Password) VALUES
('user1', 'user1@gmail.com', '12345'),
('user2', 'user2@gmail.com', '12345'),
('user3', 'user3@gmail.com', '12345');  

INSERT INTO MovieActors (MovieId, ActorId) VALUES
(1,1), 
(2,2), 
(3,3),
(4,4),
(5,4), 
(2,5);

INSERT INTO MovieGenres (MovieId, GenreId) VALUES
(1,3),
(1,4), 
(2,1),
(2,2), 
(3,3), 
(4,4),
(5,2); 

INSERT INTO Reviews (UserId, MovieId, Rating, Comment) VALUES
(1,1,5,'Möhtəşəm film'),
(2,1,4,'Çox yaxşı'),
(3,2,5,'Əla idi'),
(1,3,3,'Normal'),
(2,5,5,'Oscar-lıq film'),
(3,5,4,'Gözəl çəkilib');
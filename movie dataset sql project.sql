create database movies

use movies;

CREATE TABLE shows (
    show_id VARCHAR(10) PRIMARY KEY,
    type VARCHAR(10), -- Movie / TV Show
    title VARCHAR(255),
    release_year INT,
    rating VARCHAR(10),
    duration VARCHAR(20),
    date_added DATE
);

CREATE TABLE directors (
    director_id INT AUTO_INCREMENT PRIMARY KEY,
    director_name VARCHAR(100)
);

CREATE TABLE show_directors (
    show_id VARCHAR(10),
    director_id INT,
    FOREIGN KEY (show_id) REFERENCES shows(show_id),
    FOREIGN KEY (director_id) REFERENCES directors(director_id)
);

CREATE TABLE genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(50)
);

CREATE TABLE show_genres (
    show_id VARCHAR(10),
    genre_id INT,
    FOREIGN KEY (show_id) REFERENCES shows(show_id),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

CREATE TABLE countries (
    country_id INT AUTO_INCREMENT PRIMARY KEY,
    country_name VARCHAR(50)
);

CREATE TABLE show_countries (
    show_id VARCHAR(10),
    country_id INT,
    FOREIGN KEY (show_id) REFERENCES shows(show_id),
    FOREIGN KEY (country_id) REFERENCES countries(country_id)
);

INSERT INTO shows VALUES
('s1','Movie','Extraction',2020,'R','116 min','2020-04-24'),
('s2','TV Show','Stranger Things',2016,'TV-14','4 Seasons','2016-07-15'),
('s3','Movie','Dangal',2016,'PG','161 min','2018-12-15'),
('s4','TV Show','Money Heist',2017,'TV-MA','5 Seasons','2019-01-01'),
('s5','Movie','RRR',2022,'PG-13','187 min','2022-05-20');

INSERT INTO directors (director_name) VALUES
('Sam Hargrave'),
('The Duffer Brothers'),
('Nitesh Tiwari'),
('Álex Pina'),
('S. S. Rajamouli');

INSERT INTO show_directors VALUES
('s1',1),
('s2',2),
('s3',3),
('s4',4),
('s5',5);

INSERT INTO genres (genre_name) VALUES
('Action'),
('Drama'),
('Thriller'),
('Crime'),
('Adventure');

INSERT INTO show_genres VALUES
('s1',1),
('s1',3),
('s2',2),
('s2',5),
('s3',2),
('s3',5),
('s4',4),
('s4',3),
('s5',1),
('s5',5);

INSERT INTO countries (country_name) VALUES
('United States'),
('India'),
('Spain');

INSERT INTO show_countries VALUES
('s1',1),
('s2',1),
('s3',2),
('s4',3),
('s5',2);

-- QUESTIONS AND ANSWERS

--  Select all movies (duration in minutes)
      SELECT * FROM shows 
      WHERE duration LIKE '%min%';
      
-- Select all TV Shows
      SELECT * FROM shows 
      WHERE duration LIKE '%Season%';
      
-- List all directors
      SELECT * FROM directors;
      
-- Movies released after 2018
      SELECT title, release_year 
      FROM shows 
      WHERE release_year > 2018;

-- Show title with director
	SELECT s.title, d.director_name
    FROM shows s
    JOIN show_directors sd ON s.show_id = sd.show_id
    JOIN directors d ON sd.director_id = d.director_id;

-- List shows with multiple genres
     SELECT s.title, COUNT(*) AS genre_count
     FROM shows s
     JOIN show_genres sg ON s.show_id = sg.show_id
     GROUP BY s.title
     HAVING COUNT(*) > 1;

-- Shows added after 2019
	SELECT title, date_added 
    FROM shows 
    WHERE date_added > '2019-01-01';

-- Number of shows per country
    SELECT c.country_name, COUNT(*) AS total
    FROM show_countries sc
    JOIN countries c ON sc.country_id = c.country_id
    GROUP BY c.country_name; 

--  Movies with duration > 150 min
    SELECT title, CAST(SUBSTRING_INDEX(duration,' ',1) AS UNSIGNED) AS runtime
    FROM shows
    WHERE duration LIKE '%min%' AND CAST(SUBSTRING_INDEX(duration,' ',1) AS UNSIGNED) > 150;

-- Show count by release year
     SELECT release_year, COUNT(*) AS total_shows
     FROM shows
     GROUP BY release_year
     ORDER BY release_year;

-- List directors with their movie count
      SELECT d.director_name, COUNT(*) AS total_shows
      FROM directors d
      JOIN show_directors sd ON d.director_id = sd.director_id
      JOIN shows s ON s.show_id = sd.show_id
      GROUP BY d.director_name;

-- Top 3 longest movies
      SELECT title, CAST(SUBSTRING_INDEX(duration,' ',1) AS UNSIGNED) AS runtime
	  FROM shows
      WHERE duration LIKE '%min%'
      ORDER BY runtime DESC
      LIMIT 3;

-- Shows added each year
      SELECT YEAR(date_added) AS year, COUNT(*) AS total
      FROM shows
	  GROUP BY year
      ORDER BY year;

-- Shows whose title contains 'Money'
      SELECT title 
      FROM shows 
      WHERE title LIKE '%Money%';

-- Rank shows by release_year 
       SELECT title, release_year,
       RANK() OVER(ORDER BY release_year DESC) AS rank_year
       FROM shows;

-- Directors who directed movies and TV Shows
       SELECT d.director_name
	   FROM directors d
       JOIN show_directors sd ON d.director_id = sd.director_id
       JOIN shows s ON s.show_id = sd.show_id
	   GROUP BY d.director_name
       HAVING COUNT(DISTINCT CASE WHEN duration LIKE '%min%' THEN 'Movie' ELSE 'TV Show' END) > 1;


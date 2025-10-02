-- Create Database
CREATE DATABASE spotifydb;

-- Create Table
DROP TABLE spotify;
CREATE TABLE spotify
	(
    artist VARCHAR(100),
    track VARCHAR(255),
    album VARCHAR(255),
    album_type VARCHAR(20),
    danceability FLOAT,
    energy FLOAT,
    loudness FLOAT,
    speechiness FLOAT,
    acousticness FLOAT,
    instrumentalness FLOAT,
    liveness FLOAT,
    valence FLOAT,
    tempo FLOAT,
    duration_min FLOAT,
    title VARCHAR(200),
    channel VARCHAR(75),
    views BIGINT,
    likes BIGINT,
    comments BIGINT,
    licensed BOOLEAN,
    official_video BOOLEAN,
    stream BIGINT,
    energyliveness FLOAT,
    most_played_on VARCHAR(20)
    );

-- Load the Data
LOAD DATA LOCAL INFILE 'C:/Users/jacks/OneDrive/Desktop/External Data Analyst Learning/Data Analyst Roadmap/Projects/Spotify (SQL)/cleaned_dataset.csv'
INTO TABLE spotify
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    artist,
    track,
    album,
    album_type,
    danceability,
    energy,
    loudness,
    speechiness,
    acousticness,
    instrumentalness,
    liveness,
    valence,
    tempo,
    duration_min,
    title,
    channel,
    views,
    likes,
    comments,
    @licensed,          -- temp variables
    @official_video,    -- temp variables
    stream,
    energyliveness,
    most_played_on
)
SET 
    licensed = CASE 
                 WHEN UPPER(@licensed) = 'TRUE' THEN 1
                 ELSE 0
               END,
    official_video = CASE 
                       WHEN UPPER(@official_video) = 'TRUE' THEN 1
                       ELSE 0
                     END;

-- Testing the Data for Correctness
SELECT * FROM spotify;

SELECT COUNT(*) FROM spotify;

SELECT COUNT(DISTINCT(artist)) FROM spotify;
SELECT DISTINCT(album) FROM spotify;
SELECT DISTINCT(licensed) FROM spotify;

SELECT * FROM spotify
WHERE duration_min = 0;
DELETE FROM spotify
WHERE duration_min = 0;

SELECT * FROM spotify
WHERE track = '';
SELECT * FROM spotify
WHERE artist = ''


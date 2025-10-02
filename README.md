# Spotify SQL Project with Query Optimization

[Click Here to get Dataset](https://www.kaggle.com/datasets/sanjanchaudhari/spotify-dataset)

![Spotify Logo](https://github.com/drinaldi12/spotify_sql_project/blob/main/Spotify-Logo.png)

## Overview
This project involves analyzing a Spotify dataset with various attributes about tracks, albums, and artists using **SQL**. It covers an end-to-end process of normalizing a denormalized dataset, performing SQL queries of varying complexity (simple, medium, and advanced), and optimizing query performance. The primary goals of the project are to practice advanced SQL skills and generate valuable insights from the dataset.

## Project Steps

### 1. Explore the Data and Create the Table

Before diving into SQL, it’s important to understand the dataset thoroughly. The dataset contains attributes such as:
- `Artist`
- `Track`
- `Album`
- `Album_type`
- Various metrics such as `danceability`, `energy`, `loudness`, `tempo`, and more.

### 2. Query/Analyze the Data
Writing various SQL queries that can further explore and analyze the data. There will be ranged "levels" for the queries which can be broken down into **Simple**, **Medium**, and **Advanced**


#### Simple Queries
- Simple data retrieval, filtering, and basic aggregations.
  
#### Medium Queries
- More complex queries involving grouping, aggregation functions, and joins.
  
#### Advanced Queries
- Nested subqueries, window functions, CTEs, and performance optimization.

### 3. Query Optimization
Improving the query performance using Indexing and Query Execution Plan:
- **Indexing**: Adding indexes on frequently queried columns.
- **Query Execution Plan**: Using `EXPLAIN ANALYZE` to review and refine query performance.
  
---

## Explore the Data and Create the Table
### Examine the Data
  Spotify Table
  - `Artist`: Name of the artist for the song
  - `Track`: Name of the song
  - `Album`: Name of the album/single that the song is on
  - `Album_type`: whether or not the song is from an album or a single release
  - `Danceability`: parameter representing how suitable the track is for dancing (scale is decimal 0-1)
  - `Energy`: parameter measures the perceptual intensity and activity of a trac (scale is decimal 0-1)
  - `Loudness`: parameter representing perceived loudness for the track based on -14 LUFS target (scale is decimal 0-1)
  - `Speechiness`: parameter measuring the presence of spoken words in the track  (scale is decimal 0-1)
  - `Acousticnes`: parameter representing how likely the track is to be acoustic (scale is decimal 0-1)
  - `Instrumentalness`: parameter predicting how likely the track contains no vocals (scale is decimal 0-1)
  - `Liveness`: parameter that detects the presence of a live audience in a recording (scale is decimal 0-1)
  - `Valence`: parameter that describes the musical positivity conveyed by a track (scale is decimal 0-1)
  - `Tempo`: the track's musical tempo (speed) based on beats per minute
  - `Duration_min`: length of the track in minutes
  - `Title`: Title of the corresponding track's YouTube video
  - `Channel`: channel that the 'Title' video was uploaded to
  - `Views`: number of views (at time of dataset) for the 'Title' video
  - `Likes`: number of likes (at time of dataset) on the 'Title' video
  - `Comments`: number of likes (at time of dataset) on the 'Title' video
  - `Licensed`: whether or not the video is licensed (true or false)
  - `Official_video`: whether or not the video is official (from the artist directly)
  - `Stream`: the number of Spotify streams that the song has (at time of dataset)
  - `EnergyLiveness`: a parameter that likely combines 'Energy' and 'Liveness' parameters 
  - `Most_playedon`: The platform (Spotify or YouTube) that the song has more listens on

### Create the Table
```sql
-- Create Database
CREATE DATABASE spotifydb;

-- Create Table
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
```

### Load the Data
```sql
-- Load the Data
LOAD DATA LOCAL INFILE '<name_of_file>'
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
    @licensed,        -- temp variables
    @official_video,  -- temp variables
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
```

### Examine the Data
```sql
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
```

## Query/Analyze the Data
### 15 Questions
#### Simple Level
##### 1. Retrieve the names of all tracks that have more than 1 billion streams.
```sql
SELECT 
	artist, 
    track, 
    stream
FROM spotify 
WHERE stream > 1000000000;
```
##### 2. List all albums along with their respective artists.
```sql
SELECT 
    DISTINCT album,
    artist
FROM spotify;
```
##### 3. Get the total number of comments for tracks where `licensed` = `TRUE`.
```sql
SELECT sum(comments) as total_comments
FROM spotify
WHERE licensed = '1';
```
##### 4. Find all tracks that belong to the album type `single`.
```sql
SELECT track
FROM spotify
WHERE album_type = 'single';
```
##### 5. Count the total number of tracks by each artist.
```sql
SELECT 
	artist,
    COUNT(track) as number_of_tracks
FROM spotify
GROUP BY 1
ORDER BY 2 DESC;
```

#### Medium Level
##### 1. Calculate the average danceability of tracks in each album.
```sql
SELECT
	artist,
    album,
    avg(danceability) as danceability
FROM spotify
GROUP BY 1, 2
ORDER BY 3 DESC;
```
##### 2. Find the top 5 tracks with the highest energy values.
```sql
SELECT
	artist,
    track,
    energy
FROM spotify
ORDER BY 3 DESC
LIMIT 5;
```
##### 3. List all tracks along with their views and likes where `official_video` = `TRUE`.
```sql
SELECT
	track,
    views,
    likes
FROM spotify
WHERE official_video = '1';
```
##### 4. For each album, calculate the total views of all associated tracks.
```sql
SELECT
    album,
    track,
    sum(views) as total_views
FROM spotify
GROUP BY 1, 2
ORDER BY 3 DESC;
```
##### 5. Retrieve the track names that have been streamed on Spotify more than YouTube.
```sql
SELECT 
	track,
    most_played_on,
	stream,
    views
FROM spotify
WHERE most_played_on = 'Spotify';
```

#### Advanced Level
##### 1. Find the top 3 most-viewed tracks for each artist using window functions.
```sql
WITH most_viewed_tracks 
AS
(SELECT
	artist,
    track,
    sum(views),
    RANK() OVER(PARTITION BY artist ORDER BY sum(views) DESC) AS ranks
FROM spotify
GROUP BY 1, 2
ORDER BY 1
)
SELECT *
FROM most_viewed_tracks
WHERE ranks <= 3;
```
##### 2. Write a query to find tracks where the liveness score is above the average.
```sql
SELECT
	artist,
    track,
    liveness
FROM spotify
WHERE liveness > (SELECT avg(liveness) FROM spotify)
ORDER BY liveness ;
```
##### 3. **Use a `WITH` clause to calculate the difference between the highest and lowest energy values for tracks in each album.**
```sql
WITH energy_ranks AS 
(SELECT 
	album,
    MAX(energy) as most_energy,
    MIN(energy) as least_energy
FROM spotify
GROUP BY 1)
SELECT
	album,
    (most_energy - least_energy) as energy_difference
FROM energy_ranks
ORDER BY 2 DESC;
```
##### 4. Find tracks where the energy-to-liveness ratio is greater than 1.2.
```sql
SELECT
	energy,
    liveness,
    energy / liveness AS ratio
FROM spotify
WHERE (energy / liveness) > 1.2
GROUP BY 1, 2
ORDER BY 3 DESC;
```
##### 5. Calculate the cumulative sum of likes for tracks ordered by the number of views, using window functions.
```sql
SELECT 
	track,
    views,
    likes,
    SUM(likes) OVER (ORDER BY views) AS cumulative_likes
FROM spotify
ORDER BY 2;
```
---

## Query Optimization Technique 

To improve query performance, For this, we will optimize the following query:
- Find the view counts for each track made by the Gorillaz that are played on YouTube more than Spotify. Limit this to a maximum of 25 songs.

- **Initial Query Performance Analysis Using `EXPLAIN ANALYZE`**
    - We began by analyzing the performance of a query using the `EXPLAIN ANALYZE` function.
    - The query retrieved tracks based on the `artist` column, and the performance metrics were as follows:
        - Planning time (P.T.): **10.3 ms**
    - Below is the **screenshot** of the `EXPLAIN ANALYZE` result before optimization:
      ![EXPLAIN ANALYZE Before Index](

- **Index Creation on the `artist` Column**
    - To optimize the query performance, we created an index on the `artist` column. This ensures faster retrieval of rows where the artist is queried.
    - **SQL command** for creating the index:
      ```sql
      CREATE INDEX idx_artist ON spotify_tracks(artist);
      ```

- **Performance Analysis After Index Creation**
    - After creating the index, we ran the same query again and observed significant improvements in performance:
        - Planning time (P.T.): **0.0713 ms**
    - Below is the **screenshot** of the `EXPLAIN` result after index creation:
      ![EXPLAIN After Index](https://github.com/najirh/najirh-Spotify-Data-Analysis-using-SQL/blob/main/spotify_explain_after_index.png)

- **Graphical Performance Comparison**
    - A graph illustrating the comparison between the initial query execution time and the optimized query execution time after index creation.
    - **Graph view** shows the significant drop in both execution and planning times:
      ![Performance Graph](https://github.com/najirh/najirh-Spotify-Data-Analysis-using-SQL/blob/main/spotify_graphical%20view%203.png)
      ![Performance Graph](https://github.com/najirh/najirh-Spotify-Data-Analysis-using-SQL/blob/main/spotify_graphical%20view%202.png)
      ![Performance Graph](https://github.com/najirh/najirh-Spotify-Data-Analysis-using-SQL/blob/main/spotify_graphical%20view%201.png)

This optimization shows how indexing can drastically reduce query time, improving the overall performance of our database operations in the Spotify project.
---

## Technology Stack
- **Database**: PostgreSQL
- **SQL Queries**: DDL, DML, Aggregations, Joins, Subqueries, Window Functions
- **Tools**: pgAdmin 4 (or any SQL editor), PostgreSQL (via Homebrew, Docker, or direct installation)

## How to Run the Project
1. Install PostgreSQL and pgAdmin (if not already installed).
2. Set up the database schema and tables using the provided normalization structure.
3. Insert the sample data into the respective tables.
4. Execute SQL queries to solve the listed problems.
5. Explore query optimization techniques for large datasets.

---

## Next Steps
- **Visualize the Data**: Use a data visualization tool like **Tableau** or **Power BI** to create dashboards based on the query results.
- **Expand Dataset**: Add more rows to the dataset for broader analysis and scalability testing.
- **Advanced Querying**: Dive deeper into query optimization and explore the performance of SQL queries on larger datasets.

---

## Contributing
If you would like to contribute to this project, feel free to fork the repository, submit pull requests, or raise issues.

---

## License
This project is licensed under the MIT License.

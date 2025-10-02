-- Answering Questions
-- Simple Queries
-- 1. Retrieve the names of all tracks that have more than 1 billion streams.
SELECT 
	artist, 
    track, 
    stream
FROM spotify 
WHERE stream > 1000000000;

-- 2. List all albums along with their respective artists.
SELECT 
    DISTINCT album,
    artist
FROM spotify;

-- 3. Get the total number of comments for tracks where licensed = TRUE.
SELECT sum(comments) as total_comments
FROM spotify
WHERE licensed = '1';

-- 4. Find all tracks that belong to the album type 'single'.
SELECT track
FROM spotify
WHERE album_type = 'single';

-- 5. Count the total number of tracks by each artist.
SELECT 
	artist,
    COUNT(track) as number_of_tracks
FROM spotify
GROUP BY 1
ORDER BY 2 DESC;

-- Medium Queries
-- 1. Calculate the average danceability of tracks in each album.
SELECT
	artist,
    album,
    avg(danceability) as danceability
FROM spotify
GROUP BY 1, 2
ORDER BY 3 DESC;

-- 2. Find the top 5 tracks with the highest energy values.
SELECT
	artist,
    track,
    energy
FROM spotify
ORDER BY 3 DESC
LIMIT 5;

-- 3. List all tracks along with their views and likes where official_video = TRUE.
SELECT
	track,
    views,
    likes
FROM spotify
WHERE official_video = '1';

-- 4. For each album, calculate the total views of all associated tracks.
SELECT
    album,
    track,
    sum(views) as total_views
FROM spotify
GROUP BY 1, 2
ORDER BY 3 DESC;

-- 5. Retrieve the track names that have been streamed on Spotify more than YouTube.
SELECT 
	track,
    most_played_on,
	stream,
    views
FROM spotify
WHERE most_played_on = 'Spotify';


-- Advanced Queries
-- 1. Find the top 3 most-viewed tracks for each artist using window functions.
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

-- 2. Write a query to find tracks where the liveness score is above the average.
SELECT
	artist,
    track,
    liveness
FROM spotify
WHERE liveness > (SELECT avg(liveness) FROM spotify)
ORDER BY liveness ;

-- 3. Use a WITH clause to calculate the difference between the highest and lowest energy values for tracks in each album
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

-- 4. Find tracks where the energy-to-liveness ratio is greater than 1.2
SELECT
	energy,
    liveness,
    energy / liveness AS ratio
FROM spotify
WHERE (energy / liveness) > 1.2
GROUP BY 1, 2
ORDER BY 3 DESC;

-- 5. Calculate the cumulative sum of likes for tracks ordered by the number of views, using window functions.
SELECT 
	track,
    views,
    likes,
    SUM(likes) OVER (ORDER BY views) AS cumulative_likes
FROM spotify
ORDER BY 2  






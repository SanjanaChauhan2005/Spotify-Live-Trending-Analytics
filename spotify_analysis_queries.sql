
-- 1. Top 10 Trending Songs
SELECT * FROM spotify_songs
ORDER BY `rank` ASC
LIMIT 10;

-- 2. Top 10 Fastest Rising Songs
SELECT * FROM spotify_songs
ORDER BY rank_change DESC
LIMIT 10;

-- 3. Top 10 Longest Charting Songs
SELECT * FROM spotify_songs
ORDER BY days_on_chart DESC
LIMIT 10;

-- 4. Artist Performance
SELECT artist_names, COUNT(*) AS total_songs
FROM spotify_songs
GROUP BY artist_names
ORDER BY total_songs DESC
LIMIT 10;

-- 5. Rank Movement Summary
SELECT
    CASE
        WHEN rank_change > 0 THEN 'Improved'
        WHEN rank_change < 0 THEN 'Declined'
        ELSE 'Unchanged'
    END AS movement_status,
    COUNT(*) AS total_songs
FROM spotify_songs
GROUP BY movement_status;

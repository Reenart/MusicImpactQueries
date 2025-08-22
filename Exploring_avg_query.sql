-- explore data
-- display overall average duration
SELECT 
ROUND(AVG(duration_mins),2)
FROM cleaned_dataset;

-- display average duration with and without music 
SELECT 
music, 
ROUND(AVG(duration_mins),2) AS avg_duration
FROM cleaned_dataset
WHERE music LIKE '%Yes'  
OR music LIKE '%No'
GROUP BY music;

-- display time difference with and without music
WITH music_played  AS
(
SELECT music, 
ROUND(AVG(duration_mins),2) AS avg_duration
FROM cleaned_dataset
WHERE music LIKE '%Yes' 
OR  music LIKE '%No'
GROUP BY music
)
-- main  query
SELECT
MAX(
CASE WHEN  music  = 'Yes' THEN avg_duration END
) AS with_music,
MAX( 
CASE WHEN  music  = 'No' THEN avg_duration END
) AS no_music,
MAX(
CASE WHEN  music  = 'Yes' THEN avg_duration END
) -
MAX(
CASE WHEN  music  = 'No' THEN avg_duration END
) AS avg_difference
FROM
music_played;

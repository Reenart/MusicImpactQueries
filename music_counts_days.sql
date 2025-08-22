-- display days that I play the most music
SELECT DISTINCT day, music, 
COUNT(music) AS music_stat
FROM cleaned_dataset
GROUP BY day, music
ORDER by music DESC;

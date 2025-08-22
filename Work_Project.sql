SELECT 
day, date, duration_mins, music, 
RANK () OVER(PARTITION BY day ORDER BY duration_mins) AS duration_rank
FROM cleaned_dataset;

WITH ranked_duration AS (
  SELECT 
    day, 
    date, 
     Start_time, duration_mins, music, Feeling, `Building Condition`, `Type of Cleaning`,
    RANK() OVER (ORDER BY duration_mins ASC) AS earliest_rank,
    RANK() OVER (ORDER BY duration_mins DESC) AS latest_rank
  FROM cleaned_dataset
)
SELECT day, date, Start_time, duration_mins, music, Feeling,
 `Building Condition`, `Type of Cleaning`, 'Earliest' AS extremes
FROM ranked_duration
WHERE earliest_rank = 1
UNION ALL
SELECT day, date, Start_time, duration_mins, music, 
Feeling, `Building Condition`, `Type of Cleaning`, 'Latest' AS extremes
FROM ranked_duration
WHERE latest_rank = 1;

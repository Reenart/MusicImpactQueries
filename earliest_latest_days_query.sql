-- display the overall earliest and  latest completion day
WITH extremes AS
(
SELECT 
day, date,
MAX(duration_mins) AS latest_day,
MIN(duration_mins) AS  earliest_day
FROM cleaned_dataset
GROUP BY day, Date
limit 1
)
SELECT e.*, 
CASE 
WHEN duration_mins = latest_day THEN 'Late'
WHEN duration_mins = earliest_day THEN 'Early'
ELSE null
END AS classifier 

FROM cleaned_dataset c
CROSS JOIN extremes e
ON c.duration_mins  = e.duration_mins;  
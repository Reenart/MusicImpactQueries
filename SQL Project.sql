SELECT * 
FROM cleaned_dataset;

-- describe dataset
describe cleaned_dataset;

ALTER TABLE cleaned_dataset
MODIFY COLUMN Date DATE; 

-- chnage start time datatype
ALTER TABLE cleaned_dataset
MODIFY `Start Time` TIME;

-- rename start time 
ALTER TABLE cleaned_dataset
CHANGE `Start Time` Start_time TIME;
-- chnange completion time datatype
ALTER TABLE cleaned_dataset
MODIFY `Completion Time` TIME;
-- rename start time 
ALTER TABLE cleaned_dataset
CHANGE `Completion Time` Completion_time TIME;

SELECT day, COUNT(day), SUM(duration_mins)
FROM cleaned_dataset
GROUP BY day; 
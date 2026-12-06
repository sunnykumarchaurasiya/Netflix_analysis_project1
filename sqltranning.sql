
CREATE TABLE netflix 
(
show_id  VARCHAR(5),
type VARCHAR(10),
title  VARCHAR(250),
director  VARCHAR(550),
casts  VARCHAR(1050),
country  VARCHAR(550),
date_added  VARCHAR(55),
release_year INT,
rating VARCHAR(15),
duration VARCHAR(15),
listed_in VARCHAR(250),
description VARCHAR(550)

);
SELECT *FROM netflix;

select count(*) from Netflix;



SELECT type, COUNT(*) AS total
FROM netflix
GROUP BY type;

SELECT *
FROM netflix
WHERE type = 'Movie'
AND release_year = 2020;

SELECT country, COUNT(*) AS total_content
FROM netflix
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_content DESC
LIMIT 5;

SELECT type, rating, COUNT(*) AS total
FROM netflix
WHERE rating IS NOT NULL
GROUP BY type, rating
ORDER BY type, total DESC; 



SELECT unnest(string_to_array(country,',')) as new_country,
COUNT(show_id) AS total_content
FROM netflix
GROUP BY  new_country
ORDER BY total_content DESC
LIMIT 5;

select country,unnest(string_to_array(country,',')) from netflix;

SELECT *FROM netflix
WHERE  type ='movie'
and duration = (select max(duration) from netflix);
-- Which movies are longer than 100 minutes?

SELECT id, title, genre, duration
FROM movies
WHERE duration > 100
ORDER BY duration DESC;

-- Made By Valter

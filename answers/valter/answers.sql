-- Which movies are longer than 100 minutes?

SELECT id, title, genre, duration
FROM movies
WHERE duration > 100
ORDER BY duration DESC;

-- Made By Valter

--What films were shown in the Red Hall?
SELECT DISTINCT m.title, m.genre, m.duration
FROM sessions s
JOIN movies m ON s.movie_id = m.id
JOIN halls h ON s.hall_id = h.id
WHERE h.name = 'Կարմիր դահլիճ';
-- Made By Valter 
-- Which films have been shown in more than one room?

SELECT m.id, m.title, r.name AS room_name, COUNT(*) AS session_count
FROM movies m
JOIN sessions s ON s.movie_id = m.id
JOIN rooms    r ON r.id = s.room_id
WHERE s.session_date < CURRENT_DATE
GROUP BY m.id, m.title, r.id, r.name
ORDER BY m.title, session_count DESC, r.name;

-- Made By Valter
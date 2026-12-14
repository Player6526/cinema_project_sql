-- Which sessions were sold out?

SELECT m.id, m.title, COUNT(*) AS sold_out_sessions
FROM movies m
JOIN sessions s ON s.movie_id = m.id
JOIN rooms    r ON r.id = s.room_id
WHERE r.capacity <= (SELECT COUNT(*) FROM tickets t
                     WHERE t.session_id = s.id AND t.status <> 'cancelled')
GROUP BY m.id, m.title
ORDER BY sold_out_sessions DESC;


-- Made By Valter
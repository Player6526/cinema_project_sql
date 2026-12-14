-- How much revenue has each genre generated?

SELECT
    m.genre,
    SUM(s.price) AS total_revenue
FROM movies m
JOIN sessions s ON s.movie_id = m.id
JOIN tickets  t ON t.session_id = s.id
WHERE t.status <> 'cancelled'
GROUP BY m.genre
ORDER BY total_revenue DESC;

-- Made By Valter
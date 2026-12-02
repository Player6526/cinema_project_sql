-- Question: Which movie has never been shown?
SELECT movies.id, movies.title, movies.genre, movies.duration
FROM movies
LEFT JOIN sessions ON movies.id = sessions.movie_id
WHERE sessions.movie_id IS NULL;
-- Answer: id=5, title=Գիշերային քաղաք, genre=Դրամա, duration=120

-- Question: Which movie made the most money (price × tickets)?
SELECT movies.id, movies.title,
       SUM(sessions.price * sessions.tickets_sold) AS total_revenue
FROM movies
JOIN sessions ON movies.id = sessions.movie_id
GROUP BY movies.id, movies.title
ORDER BY total_revenue DESC
LIMIT 1;
-- Answer: id=3, title=Տիեզերական ճամփորդություն, total_revenue=640000

-- Question: How many films of each genre?
SELECT genre, COUNT(id) AS film_count
FROM movies
GROUP BY genre;
-- Answer: Դրամա=2, Կատակերգություն=2, Ֆանտաստիկա=1

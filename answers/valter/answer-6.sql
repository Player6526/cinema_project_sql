-- Which sessions start at 6 PM or later?

SELECT
    m.title AS film_title,
    r.name  AS room_name,
    s.session_date,
    s.start_time,
    s.price AS ticket_price
FROM sessions s
JOIN movies m ON m.id = s.movie_id
JOIN rooms  r ON r.id = s.room_id
WHERE s.start_time >= '18:00'
  AND (s.session_date > CURRENT_DATE
       OR (s.session_date = CURRENT_DATE AND s.start_time > CURRENT_TIME))
  AND r.capacity > (SELECT COUNT(*) FROM tickets t
                    WHERE t.session_id = s.id AND t.status <> 'cancelled')
ORDER BY s.session_date, s.start_time;

-- Made By Valter
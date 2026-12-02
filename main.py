"""
Cinema SQL web app — buttons run specific SQLite queries against database.sql.
Run with: python manage.py runserver
Or:       python main.py
"""
import os
import sqlite3
import sys
from pathlib import Path

import django
from django.conf import settings
from django.http import Http404, HttpRequest, HttpResponse
from django.shortcuts import render

BASE_DIR = Path(__file__).resolve().parent

QUERIES = {
    "never_shown": {
        "title": "Which movie has never been shown?",
        "author": "arthur",
        "sql": """
SELECT movies.id, movies.title, movies.genre, movies.duration
FROM movies
LEFT JOIN sessions ON movies.id = sessions.movie_id
WHERE sessions.movie_id IS NULL;
""".strip(),
    },
    "most_money": {
        "title": "Which movie made the most money (price × tickets)?",
        "author": "arthur",
        "sql": """
SELECT movies.id, movies.title,
       SUM(sessions.price * sessions.tickets_sold) AS total_revenue
FROM movies
JOIN sessions ON movies.id = sessions.movie_id
GROUP BY movies.id, movies.title
ORDER BY total_revenue DESC
LIMIT 1;
""".strip(),
    },
    "films_per_genre": {
        "title": "How many films of each genre?",
        "author": "arthur",
        "sql": """
SELECT genre, COUNT(id) AS film_count
FROM movies
GROUP BY genre;
""".strip(),
    },
}


def get_connection() -> sqlite3.Connection:
    """Load schema/data from database.sql into an in-memory SQLite DB."""
    sql_path = Path(settings.CINEMA_SQL_FILE)
    conn = sqlite3.connect(":memory:")
    conn.row_factory = sqlite3.Row
    with sql_path.open(encoding="utf-8") as f:
        conn.executescript(f.read())
    return conn


def home(request: HttpRequest) -> HttpResponse:
    return render(
        request,
        "index.html",
        {
            "queries": QUERIES,
            "result": None,
            "active_key": None,
        },
    )


def run_query(request: HttpRequest, query_key: str) -> HttpResponse:
    query = QUERIES.get(query_key)
    if query is None:
        raise Http404("Unknown query")

    columns: list[str] = []
    rows: list[list] = []
    error: str | None = None

    try:
        with get_connection() as conn:
            cursor = conn.execute(query["sql"])
            columns = [col[0] for col in cursor.description] if cursor.description else []
            rows = [list(row) for row in cursor.fetchall()]
    except Exception as exc:  # noqa: BLE001 — show SQL errors in the UI
        error = str(exc)

    return render(
        request,
        "index.html",
        {
            "queries": QUERIES,
            "active_key": query_key,
            "result": {
                "title": query["title"],
                "sql": query["sql"],
                "columns": columns,
                "rows": rows,
                "error": error,
            },
        },
    )


def main() -> None:
    os.environ.setdefault("DJANGO_SETTINGS_MODULE", "cinema_project.settings")
    django.setup()
    from django.core.management import execute_from_command_line

    argv = sys.argv[:1] + ["runserver"] + sys.argv[1:]
    execute_from_command_line(argv)


if __name__ == "__main__":
    main()

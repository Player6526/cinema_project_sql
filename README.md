# Project: “Cinema” database

## Assignment
1. Run the `database.sql` file in SQLite (or on https://sqliteonline.com).
2. Write an SQL query for each of the 10 questions below.
3. Think of and add 3–5 **of your own** questions with their SQL.
4. Keep all queries in `answers.sql`. Before each query, write the question number as a comment; after the query, write the obtained answer. Example:
   ```sql
   -- Question 1
   SELECT COUNT(*) FROM ...;
   -- Answer: ...
   ```
5. In the README, describe how to run your project, and whether you used AI (which tool and for what).

## Team folders
Answers are stored per teammate under `answers/`:
- `answers/arthur/answers.sql`
- `answers/sipan/answers.sql`
- `answers/mari/answers.sql`
- `answers/valter/answers.sql`

## Rules
- Work on GitHub: each question (or a few questions) gets its own branch and pull request.
- Every PR is reviewed by a teammate.
- AI is allowed, but you must be able to explain every query. The instructor will ask.
- In the final class, another team will check your work using only the README.

## Questions
1. How many films are there?
2. Which films are in the “Comedy” genre?
3. Which films are longer than 100 minutes?
4. Which hall has the most seats?
5. How many tickets were sold in total?
6. What is the average film duration?
7. How many films are there in each genre?
8. Which films were shown in the Red Hall?
9. Which film made the most money (price × tickets)?
10. Which film has never been shown?

## Your own questions
11. ...
12. ...
13. ...

## How to run this project
1. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```
2. Start the Django web app (from the project root):
   ```bash
   python manage.py runserver
   ```
   or:
   ```bash
   python main.py
   ```
3. Open http://127.0.0.1:8000/ and use the buttons to run Arthur’s SQL queries against `database.sql`.

## AI usage
AI was used to help draft Arthur’s three SQL queries in `answers/arthur/answers.sql` and to scaffold the simple Django UI in `main.py`. Each query should still be explained by the author.

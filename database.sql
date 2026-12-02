CREATE TABLE movies (id INTEGER PRIMARY KEY, title TEXT, genre TEXT, duration INTEGER);
CREATE TABLE halls (id INTEGER PRIMARY KEY, name TEXT, seats INTEGER);
CREATE TABLE sessions (id INTEGER PRIMARY KEY, movie_id INTEGER, hall_id INTEGER, session_date TEXT, price INTEGER, tickets_sold INTEGER);
INSERT INTO movies VALUES
(1,'Սարոյան եղբայրներ','Կատակերգություն',95),(2,'Մենք ենք մեր սարերը','Դրամա',85),
(3,'Տիեզերական ճամփորդություն','Ֆանտաստիկա',140),(4,'Ծիծաղի երեկո','Կատակերգություն',100),(5,'Գիշերային քաղաք','Դրամա',120);
INSERT INTO halls VALUES (1,'Կարմիր դահլիճ',120),(2,'Կապույտ դահլիճ',60),(3,'VIP',20);
INSERT INTO sessions VALUES
(1,1,1,'2026-12-01',2000,90),(2,3,1,'2026-12-01',2500,120),(3,2,2,'2026-12-01',1500,30),
(4,3,3,'2026-12-02',5000,18),(5,4,2,'2026-12-02',1500,55),(6,1,2,'2026-12-03',2000,40),(7,3,1,'2026-12-03',2500,100);

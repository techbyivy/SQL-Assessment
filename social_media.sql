CREATE TABLE users(
userid SERIAL PRIMARY KEY,
username VARCHAR(50),
email VARCHAR(100),
fullname VARCHAR(100),
created_at TIMESTAMP
);

SELECT * FROM users;

CREATE TABLE posts(
postid SERIAL PRIMARY KEY,
userid INT,
content TEXT,
created_at TIMESTAMP
);

SELECT * FROM posts;

CREATE TABLE comments(
commentid SERIAL PRIMARY KEY,
postid INT,
userid INT,
comment_text TEXT,
created_at TIMESTAMP
);

SELECT * FROM comments;

CREATE TABLE likes(
likeid SERIAL PRIMARY KEY,
postid INT,
userid INT,
created_at TIMESTAMP
);

SELECT * FROM likes;

INSERT INTO users(username,email,fullname) VALUES
('Vivie','vivie@gmail.com','Vivian Kimathi'),
('Kamau','kamau@gmail.com','Kamau Ndegwa'),
('Anita','anita@gmail.com','Anita Moha'),
('Brian','brian@gmail.com','Brian Tululu'),
('Angellah','angellah@gmail.com','Angellah Kanjabi');

INSERT INTO posts(userid,content) VALUES
(1,'Hello world, my first post!'),
(2,'Learning PostgreSQL is fun.'),
(3,'Nairobi weather is lovely today.'),
(4,'Just finished a great book.'),
(5,'Anyone up for a coding meetup?'),
(1,'Sharing my favourite recipe.'),
(2,'Weekend hiking plans.'),
(3,'Throwback to last year''s trip.');

INSERT INTO comments(postid, userid, comment_text) VALUES
(8,5,'Welcome to the platform!'),
(7,4,'Great first post.'),
(6,3,'SQL is powerful indeed.'),
(5,2,'Enjoy the sunshine!'),
(4,1,'Which book was it?'),
(3,2,'Count me in.'),
(2,3,'Where will it be held?'),
(1,4,'Please share the recipe.'),
(5,6,'Have fun on the trail'),
(4,3,'Beautiful memories');

INSERT INTO likes(postid,userid) VALUES
(8,5),
(7,4),
(6,3),
(5,2),
(4,1),
(3,3),
(2,5),
(1,6),
(6,1),
(4,2);

/*Task 4*/
--1
SELECT * FROM users;
--2
SELECT * FROM posts;
--3
SELECT * FROM comments;
--4
SELECT * FROM posts WHERE userid=1;
--5 
SELECT * FROM users WHERE username ILIKE 'a%';
-- 6
SELECT * FROM posts WHERE created_at > '2026-10-15';
-- 7
SELECT * FROM posts ORDER BY created_at DESC;
-- 8
SELECT COUNT(*) AS total_users FROM users;
-- 9
SELECT COUNT(*) AS total_posts FROM posts;
-- 10
SELECT COUNT(*) AS total_comments FROM comments;

/*Task 5*/
--1
SELECT p.postid, p.content, u.username
FROM posts p
JOIN users u ON p.userid = u.userid;
--2
SELECT c.commentid, c.comment_text, u.username
FROM comments c
JOIN users u ON c.userid = u.userid;
--3
SELECT c.commentid, c.comment_text, p.postid, p.content
FROM comments c
JOIN posts p ON c.postid = p.postid;
--4
SELECT p.postid, p.content, c.commentid, c.comment_text
FROM posts p
LEFT JOIN comments c ON p.postid = c.postid;
--5
SELECT p.postid, p.content, COUNT(l.likeid) AS like_count
FROM posts p
LEFT JOIN likes l ON p.postid = l.postid
GROUP BY p.postid, p.content
ORDER BY p.postid;
--6
SELECT u.username, p.content
FROM users u
JOIN posts p ON u.userid = p.userid;

/*Task 6*/
--1
UPDATE users SET fullname = 'Alice Njeri' WHERE userid = 1;
--2
UPDATE posts SET content = 'Updated post content.' WHERE postid = 2;
--3
DELETE FROM comments WHERE commentid = 8; 

/*Task 7*/
--1
ALTER TABLE users ADD COLUMN bio TEXT;   
--2
ALTER TABLE users ADD COLUMN profile_picture VARCHAR(255); 
--3
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
--4
CREATE INDEX idx_posts_user_id ON posts(userid); 

/*Task 8*/
--1
SELECT u.username, COUNT(p.postid) AS total_posts
FROM users u
LEFT JOIN posts p ON u.userid = p.userid
GROUP BY u.username
ORDER BY total_posts DESC;
--2
SELECT p.content, u.username, COUNT(l.likeid) AS like_count
FROM posts p
JOIN users u ON p.userid = u.userid
LEFT JOIN likes l ON p.postid = l.postid
GROUP BY p.postid, p.content, u.username
ORDER BY like_count DESC
LIMIT 5;
--3
SELECT u.username
FROM users u
LEFT JOIN posts p ON u.userid = p.userid
WHERE p.postid IS NULL;
--4
SELECT u.username, p.content, c.comment_text
FROM posts p
JOIN users u    ON p.userid = u.userid
JOIN comments c ON p.postid = c.postid;
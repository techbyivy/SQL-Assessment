CREATE EXTENSION IF NOT EXISTS pgcrypto; 

CREATE TABLE users(
user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
username VARCHAR(50),
email VARCHAR(100),
full_name VARCHAR(100),
created_at TIMESTAMP
);
SELECT * FROM users;

CREATE TABLE posts(
post_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
user_id INT,
content TEXT,
created_at TIMESTAMP
);
SELECT * FROM posts;

CREATE TABLE comments(
comment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
post_id INT,
user_id INT,
comment_text TEXT,
created_at TIMESTAMP
);

SELECT * FROM comments;

CREATE TABLE likes(
like_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
post_id INT,
user_id INT,
created_at TIMESTAMP
);

SELECT * FROM likes;

INSERT INTO users(username,email,full_name) VALUES
('Vivie','vivie@gmail.com','Vivian Kimathi'),
('brian',  'brian@gmail.com',  'Brian Otieno'),
('carol',  'carol@gmail.com',  'Carol Mwangi'),
('david',  'david@gmail.com',  'David Kimani'),
('esther', 'esther@gmail.com', 'Esther Njeri');

INSERT INTO posts (user_id, content) VALUES
(1, 'Hello world, my first post!'),
(1, 'Learning PostgreSQL today'),
(2, 'Anyone up for football this weekend?'),
(2, 'Just finished a great book on databases'),
(3, 'Coffee in Nairobi is unbeatable'),
(4, 'Starting my new job on Monday!'),
(5, 'Weekend hike was amazing'),
(3, 'Looking for a good laptop recommendation'),
(5, 'Sunset views from Ngong Hills'),
(4, 'Built my first REST API today');

INSERT INTO comments (post_id, user_id, comment_text) VALUES
(2, 1, 'Welcome to the platform!'),
(1, 2, 'Great start, Alice.'),
(1, 3, 'Looking forward to more posts.'),
(8, 5, 'SQL is fun once it clicks.'),
(3, 1, 'Count me in!'),
(3, 4, 'What time are we playing?'),
(7, 1, 'Which book was it?'),
(5, 5, 'Agreed, best coffee ever.'),
(6, 3, 'Congratulations, Amina!'),
(8, 1, 'Beautiful photos.'),
(9, 4, 'Wow, what a view.'),
(9, 5, 'I need to go there soon.');

INSERT INTO likes (post_id, user_id) VALUES
(1, 2), (1, 3), (1, 4), (1, 5), (1, 6),
(3, 1), (3, 3), (3, 5),
(5, 1), (5, 2),
(6, 1),
(7, 2),
(9, 1),
(2, 4);


/*Task 4*/

-- 1
SELECT * FROM users;
-- 2
SELECT * FROM posts;
-- 3
SELECT * FROM comments;
-- 4
SELECT * FROM posts WHERE user_id = 1;
-- 5 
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




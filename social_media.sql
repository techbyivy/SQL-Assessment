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



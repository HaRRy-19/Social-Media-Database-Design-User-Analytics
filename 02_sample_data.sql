USE ig_clone;
-- Run once on a fresh schema.
INSERT INTO users (username, created_at) VALUES ('harish','2023-01-01'),('john','2023-01-02'),('sarah','2023-01-03'),('david','2023-01-08'),('alex','2023-01-15'),('emma','2023-02-01'),('bot_account','2023-02-10');
INSERT INTO photos (image_url,user_id) VALUES ('photo1.jpg',1),('photo2.jpg',1),('photo3.jpg',2),('photo4.jpg',3),('photo5.jpg',4);
INSERT INTO comments (comment_text,photo_id,user_id) VALUES ('Amazing photo!',1,2),('Beautiful!',1,3),('Nice picture!',2,4),('Great shot!',3,1),('Wonderful!',4,2),('Looks good!',5,3);
INSERT INTO likes (user_id,photo_id) VALUES (2,1),(3,1),(4,1),(5,1),(1,2),(3,2),(1,3),(2,4),(3,5),(7,1),(7,2),(7,3),(7,4),(7,5);
INSERT INTO follows (follower_id,followee_id) VALUES (1,2),(2,1),(3,1),(4,1),(5,2),(6,3),(7,1);
INSERT INTO tags (tag_name) VALUES ('travel'),('food'),('fitness'),('nature'),('photography');
INSERT INTO photo_tags (photo_id,tag_id) VALUES (1,1),(1,4),(1,5),(2,2),(2,5),(3,1),(3,3),(4,4),(5,1),(5,5);



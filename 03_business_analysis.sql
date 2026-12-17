USE ig_clone;

-- 1. Five earliest users
SELECT * FROM users
 ORDER BY created_at, id 
 LIMIT 5;
 
-- 2. Registration weekday
SELECT DAYNAME(created_at) AS registration_day, COUNT(*) AS total_registrations 
FROM users
GROUP BY DAYNAME(created_at)
ORDER BY total_registrations DESC, registration_day;

-- 3. Users with no photos
SELECT u.id,u.username FROM users u 
LEFT JOIN photos p 
	ON u.id=p.user_id
WHERE p.id IS NULL;

-- 4. Most liked photo
SELECT 
	u.username,
	p.id AS photo_id,
	p.image_url,
	COUNT(l.user_id) AS total_likes 
FROM photos p 
JOIN users u 
	ON p.user_id=u.id 
JOIN likes l 
	ON p.id=l.photo_id 
GROUP BY u.username,
		 p.id,
		 p.image_url 
ORDER BY total_likes DESC,p.id 
LIMIT 1;

-- 5. Average photos per registered user
SELECT 
	(SELECT COUNT(*) FROM photos)/NULLIF((SELECT COUNT(*) FROM users),0) AS average_photos_per_user;
    
-- 6. Popular hashtags
SELECT t.tag_name,COUNT(pt.photo_id) AS total_usage 
	FROM tags t 
JOIN photo_tags pt ON t.id=pt.tag_id 
GROUP BY t.id,t.tag_name 
ORDER BY total_usage DESC,t.tag_name 
LIMIT 5;

-- 7. Potential bots
SELECT u.id,
	   u.username,
       COUNT(l.photo_id) AS total_likes
       FROM users u 
JOIN likes l ON u.id=l.user_id 
GROUP BY u.id,u.username 
HAVING COUNT(l.photo_id)=(SELECT COUNT(*) FROM photos);

-- Bonus 8. Users with no comments
SELECT u.id,u.username 
	FROM users u 
    LEFT JOIN comments c 
		ON u.id=c.user_id 
    WHERE c.id IS NULL
    ORDER BY u.id;
    
-- Bonus 9. Percentage who never commented or commented on every photo
WITH activity AS (
	SELECT u.id,
    COUNT(DISTINCT c.photo_id) AS commented_photos 
    FROM users u 
    LEFT JOIN comments c ON u.id=c.user_id 
    GROUP BY u.id
    ) 
    SELECT
		100.0*COUNT(
			CASE 
				WHEN commented_photos=0 
				OR commented_photos=(SELECT COUNT(*) FROM photos) 
				THEN 1
			END
		)/NULLIF(COUNT(*),0) AS pct 
	FROM activity;

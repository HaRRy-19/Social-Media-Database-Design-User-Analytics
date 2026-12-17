# Social Media Database Design & User Engagement Analytics

## Project Overview

This project involves designing and implementing a relational database inspired by Instagram using MySQL. The objective is to simulate real-world social media operations and solve business problems related to user engagement, registration trends, content popularity and potential bot activity using SQL.

The project is inspired by the Instagram Database Clone exercise from Colt Steele's *The Ultimate MySQL Bootcamp*.

## Project Methodology

The project was implemented in two phases:

### Phase 1 – Development and Testing

- Created a smaller synthetic dataset to simulate social media activities.
- Developed and tested SQL queries against the sample dataset.
- Validated query logic, table relationships, aggregation results and relevant edge cases.

### Phase 2 – Analysis Using the Original Dataset

- Imported the larger Instagram Clone dataset associated with the original course project.
- Executed the validated SQL queries against the larger dataset.
- Analysed user behaviour, content engagement, registration patterns and potential automated account activity.

This two-phase approach helped ensure query correctness on a controlled dataset before applying the queries to a larger dataset.

## Database Schema

The database consists of seven interconnected tables:

| Table | Description |
|---|---|
| users | Registered user information |
| photos | User-uploaded photos |
| comments | Comments on photos |
| likes | User interactions with photos |
| follows | Follower and following relationships |
| tags | Available hashtags |
| photo_tags | Mapping between photos and hashtags |

## Business Use Cases

1. Identify the five earliest registered users.
2. Determine the most popular registration weekday.
3. Identify users who have never uploaded a photo.
4. Identify the photo with the highest number of likes.
5. Calculate the average number of photos per registered user.
6. Identify the five most frequently used hashtags.
7. Detect potential bot accounts that have liked every photo.
8. Identify users who have never commented on a photo.
9. Calculate the percentage of users who have either never commented or commented on every photo.

## SQL Concepts Implemented

- Data Definition Language (DDL)
- Data Manipulation Language (DML)
- Primary, foreign and composite keys
- Relational database modelling
- INNER JOIN and LEFT JOIN
- Aggregate functions
- GROUP BY and HAVING
- Scalar and nested subqueries
- Common Table Expressions (CTEs)
- Conditional aggregation
- Date functions
- NULL handling and division-by-zero prevention

## Tools and Technologies

- MySQL 8.0
- MySQL Workbench
- SQL
- Git
- GitHub

## Acknowledgements

This project is inspired by the Instagram Database Clone exercise from Colt Steele's *The Ultimate MySQL Bootcamp: Go from SQL Beginner to Expert*.

Credit for the original course material and dataset belongs to their respective creators. This repository documents my implementation, SQL query development, testing and analysis for educational and portfolio purposes.

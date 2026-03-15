-- ======================================================
-- Netflix Platform Analysis
-- Author: Smitha M B
-- Description: SQL analysis of Netflix Movies & TV Shows dataset
-- Dataset Source: Kaggle - Netflix Movies and TV Shows
-- ======================================================

-- ======================================================
-- 1. CREATE DATABASE
-- ======================================================

CREATE DATABASE IF NOT EXISTS netflix_analysis;

USE netflix_analysis;

-- ======================================================
-- 2. CREATE TABLE
-- ======================================================

CREATE TABLE netflix_titles (
show_id VARCHAR(10),
type VARCHAR(20),
title TEXT,
director TEXT,
cast TEXT,
country TEXT,
date_added TEXT,
release_year INT,
rating VARCHAR(20),
duration VARCHAR(20),
listed_in TEXT,
description TEXT
);

-- ======================================================
-- 3. DATASET OVERVIEW
-- ======================================================

-- Total number of titles in dataset
SELECT COUNT(*) AS total_titles
FROM netflix_titles;

-- Preview dataset
SELECT *
FROM netflix_titles
LIMIT 10;

-- ======================================================
-- 4. CONTENT DISTRIBUTION (MOVIES VS TV SHOWS)
-- ======================================================

SELECT
type,
COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY type;

-- ======================================================
-- 5. CONTENT RELEASE TREND
-- ======================================================

SELECT
release_year,
COUNT(*) AS titles
FROM netflix_titles
GROUP BY release_year
ORDER BY release_year;

-- ======================================================
-- 6. TOP COUNTRIES PRODUCING NETFLIX CONTENT
-- ======================================================

SELECT
country,
COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;

-- ======================================================
-- 7. MOST COMMON GENRES
-- ======================================================

SELECT
listed_in,
COUNT(*) AS genre_count
FROM netflix_titles
GROUP BY listed_in
ORDER BY genre_count DESC
LIMIT 10;

-- ======================================================
-- 8. CONTENT RATING DISTRIBUTION
-- ======================================================

SELECT
rating,
COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY rating
ORDER BY total_titles DESC;

-- ======================================================
-- 9. MOVIE DURATION ANALYSIS
-- ======================================================

SELECT
duration,
COUNT(*) AS total
FROM netflix_titles
WHERE type = 'Movie'
GROUP BY duration
ORDER BY total DESC
LIMIT 10;

-- ======================================================
-- 10. CONTENT ADDED PER YEAR
-- ======================================================

SELECT
YEAR(STR_TO_DATE(date_added,'%M %d, %Y')) AS year_added,
COUNT(*) AS content_added
FROM netflix_titles
GROUP BY year_added
ORDER BY year_added;

-- ======================================================
-- 11. MOST FREQUENT CAST APPEARANCES
-- ======================================================

SELECT
cast,
COUNT(*) AS appearances
FROM netflix_titles
WHERE cast IS NOT NULL
GROUP BY cast
ORDER BY appearances DESC
LIMIT 10;

-- ======================================================
-- 12. ADDITIONAL ANALYSIS
-- ======================================================

-- Movies released after 2015
SELECT
title,
release_year
FROM netflix_titles
WHERE release_year > 2015
LIMIT 10;

-- Count of movies vs shows by rating
SELECT
type,
rating,
COUNT(*) AS titles
FROM netflix_titles
GROUP BY type, rating
ORDER BY titles DESC;

-- Top 10 most recent movies
SELECT
title,
release_year
FROM netflix_titles
WHERE type = 'Movie'
ORDER BY release_year DESC
LIMIT 10;

-- ======================================================
-- END OF ANALYSIS
-- ======================================================

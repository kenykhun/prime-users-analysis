-- Q1: smartphone share by age group
SELECT age_band, COUNT(*) AS users,
       ROUND(100.0 * COUNT(*) FILTER (WHERE devices_used = 'Smartphone') / COUNT(*), 1) AS smartphone_pct
FROM vw_prime_users
GROUP BY age_band, age_band_order
ORDER BY age_band_order;

-- Q2: auto-renew rate by usage frequency
SELECT usage_frequency, COUNT(*) AS users,
       ROUND(100.0 * COUNT(*) FILTER (WHERE renewal_status = 'Auto-renew') / COUNT(*), 1) AS auto_renew_pct
FROM vw_prime_users
GROUP BY usage_frequency
ORDER BY auto_renew_pct DESC;

-- Q3: top genre for each gender
SELECT gender, favorite_genres, COUNT(*) AS users,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY gender), 1) AS pct_of_gender
FROM vw_prime_users
GROUP BY gender, favorite_genres
ORDER BY gender, users DESC;
CREATE VIEW vw_prime_users AS
WITH base AS (
    SELECT *,
           DATE_PART('year', AGE(DATE '2024-04-14', date_of_birth))::INT AS age
    FROM prime_users_raw
)
SELECT user_id, gender, age,
       CASE WHEN age < 30 THEN 'Young Adults (18-29)'
            WHEN age < 45 THEN 'Adults (30-44)'
            WHEN age < 60 THEN 'Mature Adults (45-59)'
            ELSE 'Seniors (60+)' END AS age_band,
       CASE WHEN age < 30 THEN 1 WHEN age < 45 THEN 2
            WHEN age < 60 THEN 3 ELSE 4 END AS age_band_order,
       subscription_plan, renewal_status, usage_frequency,
       devices_used, favorite_genres, feedback_rating
FROM base;

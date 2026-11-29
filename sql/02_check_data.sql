SELECT COUNT(*) AS rows_loaded,
       COUNT(*) - COUNT(DISTINCT user_id) AS duplicate_ids,
       COUNT(*) FILTER (WHERE date_of_birth IS NULL OR gender IS NULL
                           OR devices_used IS NULL OR usage_frequency IS NULL) AS missing_values
FROM prime_users_raw;
CREATE TABLE prime_users_raw (
    user_id INTEGER PRIMARY KEY, name TEXT, email_address TEXT, username TEXT,
    date_of_birth DATE, gender TEXT, location TEXT,
    membership_start_date DATE, membership_end_date DATE,
    subscription_plan TEXT, payment_information TEXT, renewal_status TEXT,
    usage_frequency TEXT, purchase_history TEXT, favorite_genres TEXT,
    devices_used TEXT, engagement_metrics_category TEXT,
    feedback_rating NUMERIC(2,1), customer_support_interactions INTEGER
);
--03_complaint_customers.sql
--what this file fixes:extracting date
-- window:2025-01-01 to 2025-06-30
--written by:thasfiya

DROP VIEW IF EXISTS v_usage_month;

CREATE VIEW v_usage_month AS
SELECT
    customer_id,

    strftime('%Y-%m', usage_date) AS month,

    COUNT(*) AS usage_days,

    SUM(data_mb) AS total_mb,

    SUM(voice_minutes) AS total_voice,

    SUM(is_roaming) AS roaming_days

FROM usage_daily

GROUP BY
    customer_id,
    strftime('%Y-%m', usage_date);
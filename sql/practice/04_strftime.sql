-- Tool 4: Count library loans by month

SELECT
    strftime('%Y-%m', loan_date) AS month,
    COUNT(*) AS loans
FROM loans
GROUP BY month
ORDER BY month;

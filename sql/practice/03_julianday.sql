-- Tool 3: Days each returned book was out

SELECT book,
    CAST(julianday(returned_on) - julianday(loan_date)AS INT) AS days_out
FROM loans
WHERE returned_on IS NOT NULL;

-- Tool 3: Average, shortest and longest days out

SELECT
    ROUND(AVG(julianday(returned_on) - julianday(loan_date)), 1) AS avg_,
    MIN(julianday(returned_on) - julianday(loan_date)) AS min_,
    MAX(julianday(returned_on) - julianday(loan_date)) AS max_
FROM loans;

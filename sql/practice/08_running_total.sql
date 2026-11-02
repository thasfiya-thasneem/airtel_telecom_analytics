-- Tool 8: Running totals for library loans

SELECT
    loan_date,
    book,
    COUNT(*) OVER (ORDER BY loan_date) AS loans_so_far,
    SUM(returned_on IS NULL)
        OVER (ORDER BY loan_date) AS out_so_far
FROM loans
ORDER BY loan_date;

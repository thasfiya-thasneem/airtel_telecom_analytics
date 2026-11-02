-- Tool 1: Books still out by member

SELECT
    member_id,
    COUNT(*) AS loans,
    SUM(returned_on IS NULL) AS still_out
FROM loans
GROUP BY member_id;

-- Tool 1: Percentage of books still out

SELECT
    COUNT(*) AS loans,
    SUM(returned_on IS NULL) AS still_out,
    ROUND(100.0 * AVG(returned_on IS NULL), 1) AS pct_out
FROM loans;

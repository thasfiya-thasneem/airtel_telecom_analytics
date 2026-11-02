-- Tool 7: Heavy and light borrowers
WITH b AS (
    SELECT member_id, COUNT(*) AS books
    FROM loans
    GROUP BY member_id)
SELECT m.name, b.books,
    RANK() OVER (ORDER BY b.books DESC) AS rk,
    NTILE(2) OVER (ORDER BY b.books DESC) AS half
FROM b
JOIN members m
    ON m.member_id = b.member_id
ORDER BY b.books DESC;

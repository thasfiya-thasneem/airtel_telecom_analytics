-- Tool 5: Members who never borrowed a book
SELECT
    m.name
FROM members m
LEFT JOIN loans l
    ON l.member_id = m.member_id
WHERE l.member_id IS NULL;

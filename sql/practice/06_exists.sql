-- Tool 6: Members with at least one book still out
SELECT m.name
FROM members m
WHERE EXISTS (
    SELECT 1
    FROM loans l
    WHERE l.member_id = m.member_id
      AND l.returned_on IS NULL);

-- Tool 6: Members who never borrowed
SELECT m.name
FROM members m
WHERE NOT EXISTS (
    SELECT 1
    FROM loans l
    WHERE l.member_id = m.member_id);

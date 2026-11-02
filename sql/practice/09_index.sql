-- Tool 9: Index on library loans

-- Before creating index
EXPLAIN QUERY PLAN
SELECT book FROM loans WHERE member_id = 1;

-- Create index
CREATE INDEX IF NOT EXISTS ix_loans_member
ON loans(member_id);

-- After creating index
EXPLAIN QUERY PLAN
SELECT book FROM loans WHERE member_id = 1;

-- Actual result
SELECT book FROM loans WHERE member_id = 1;

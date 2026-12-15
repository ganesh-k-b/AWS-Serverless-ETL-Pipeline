-- Athena query based on the query shown in the supplied screenshot.
-- In Athena, use single quotes for string values.
SELECT *
FROM "testdb"."testtable"
WHERE a = 'A';

-- Optional: inspect a small sample of rows.
SELECT *
FROM "testdb"."testtable"
LIMIT 10;

-- Optional: count the rows matching the filter.
SELECT COUNT(*) AS matching_rows
FROM "testdb"."testtable"
WHERE a = 'A';

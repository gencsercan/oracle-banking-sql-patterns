# Explain plan quick notes

## Basic
```sql
EXPLAIN PLAN FOR
SELECT ...;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);
```

## What to look for
- Predicate Information (which conditions are used where)
- Unexpected FULL TABLE SCAN
- FILTER operations after large row sources
- SORT ORDER BY that could be avoided via index

## Tip
If paging queries are slow, ensure:
- Filter columns are indexed
- ORDER BY matches an index
- No implicit conversion on indexed columns

# Performance checklist (practical)

## 1) Deterministic ORDER BY for paging
Always add a tie-breaker (e.g., primary key columns). Otherwise pages can "shuffle".

## 2) Prefer bind variables
Avoid hard-parsing and plan instability:
- `WHERE branch_code = :branch_code`
- Not `WHERE branch_code = '0459'` everywhere

## 3) Indexes must match access pattern
If you filter by `(LISTKEY)` and sort by `SNPST_DT DESC`, an index like:
- `(LISTKEY, SNPST_DT DESC)` can help a lot.

## 4) Read the plan, then decide
- Identify full scans vs index range scans
- Watch for implicit conversions (CHAR↔NUMBER) causing full scans

## 5) Implicit conversions are silent killers
If column is CHAR and you compare with NUMBER, Oracle may convert the column (bad).
Normalize inputs (e.g., `LPAD` on bind) to keep index usage.

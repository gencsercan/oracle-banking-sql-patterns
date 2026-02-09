# oracle-banking-sql-patterns

**Oracle SQL / PL/SQL patterns** derived from real-world enterprise banking systems.

This repository focuses on *how experienced engineers actually solve problems* in Oracle-heavy environments,
rather than tutorial-style CRUD examples.

## Why this repo exists
In large banking systems, data access challenges often involve:
- Snapshot-based data models
- Pagination on very large tables
- CHAR vs NUMBER data inconsistencies
- Performance regressions caused by implicit conversions
- Maintaining stable execution plans

This repo demonstrates **battle-tested patterns** addressing those problems.

## Structure
```
sql/         # Query patterns (copy–paste usable)
plsql/       # Small helper packages (ref cursors, paging)
schema/      # Lightweight demo schema & seed data
perf-notes/  # Performance checklists & explain plan notes
docker/      # Optional local Oracle setup
```


- Latest record per business key using analytic functions
- Snapshot-date based filtering (`<= :snapshot_dt`)
- Oracle 11g pagination vs 12c OFFSET/FETCH
- Deterministic ORDER BY for stable paging
- CHAR code (`'0459'`) vs NUMBER (`459`) comparison pitfalls
- When DISTINCT is wrong and analytic functions are right

## Example output (conceptual)
```text
LISTKEY  CUSTOMER_ID  SNPST_DT     BRANCH_CODE  STATUS
------   -----------  -----------  -----------  ------
L001     C001         2026-01-15   0459         A
L002     C003         2026-01-02   0789         P
```

## Running locally (optional)
```bash
cd docker
docker compose up -d
```

Connection example:
- Host: localhost
- Port: 1521
- Service: FREEPDB1
- User: APP / app

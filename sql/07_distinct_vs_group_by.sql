-- When you need distinct LISTKEYs with latest SNPST_DT
-- Avoid DISTINCT with non-deterministic columns.
-- Use analytic or aggregate then join back if needed.

-- Option A: analytic
SELECT *
FROM (
  SELECT t.*,
         ROW_NUMBER() OVER (PARTITION BY t.LISTKEY ORDER BY t.SNPST_DT DESC) rn
  FROM POSP_POSCUSTOMER_LIST t
)
WHERE rn = 1;

-- Option B: aggregate + join
SELECT t.*
FROM POSP_POSCUSTOMER_LIST t
JOIN (
  SELECT LISTKEY, MAX(SNPST_DT) AS max_dt
  FROM POSP_POSCUSTOMER_LIST
  GROUP BY LISTKEY
) m
  ON m.LISTKEY = t.LISTKEY
 AND m.max_dt  = t.SNPST_DT;

-- Latest row per LISTKEY by SNPST_DT (typical "latest snapshot" logic)
-- Uses analytic function for correctness + performance.

SELECT *
FROM (
  SELECT t.*,
         ROW_NUMBER() OVER (PARTITION BY t.LISTKEY ORDER BY t.SNPST_DT DESC) AS rn
  FROM   POSP_POSCUSTOMER_LIST t
)
WHERE rn = 1;

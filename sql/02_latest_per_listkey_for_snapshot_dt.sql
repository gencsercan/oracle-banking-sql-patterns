-- Example: get each LISTKEY's latest record at or before a given snapshot date
-- Bind: :snapshot_dt (DATE)

SELECT *
FROM (
  SELECT t.*,
         ROW_NUMBER() OVER (
           PARTITION BY t.LISTKEY
           ORDER BY t.SNPST_DT DESC
         ) AS rn
  FROM POSP_POSCUSTOMER_LIST t
  WHERE t.SNPST_DT <= :snapshot_dt
)
WHERE rn = 1;

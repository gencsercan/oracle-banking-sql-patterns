-- Oracle 11g pagination with ROWNUM
-- Binds: :offset (0-based), :limit

SELECT *
FROM (
  SELECT q.*, ROWNUM rn
  FROM (
    SELECT t.*
    FROM   POSP_POSCUSTOMER_LIST t
    WHERE  t.STATUS = 'A'
    ORDER  BY t.SNPST_DT DESC, t.LISTKEY, t.CUSTOMER_ID
  ) q
  WHERE ROWNUM <= (:offset + :limit)
)
WHERE rn > :offset;

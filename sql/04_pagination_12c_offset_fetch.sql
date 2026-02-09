-- Oracle 12c+ pagination with OFFSET/FETCH
-- Binds: :offset, :limit

SELECT t.*
FROM   POSP_POSCUSTOMER_LIST t
WHERE  t.STATUS = 'A'
ORDER  BY t.SNPST_DT DESC, t.LISTKEY, t.CUSTOMER_ID
OFFSET :offset ROWS FETCH NEXT :limit ROWS ONLY;

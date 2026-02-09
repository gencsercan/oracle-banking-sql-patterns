-- Simple helper package: returns a ref cursor for paged queries
-- Use-case: service layer wants a generic paging mechanism in Oracle 11g/12c

CREATE OR REPLACE PACKAGE pagination_pkg AS
  TYPE refcur IS REF CURSOR;
  FUNCTION paged_customers(p_status IN CHAR, p_offset IN NUMBER, p_limit IN NUMBER)
    RETURN refcur;
END pagination_pkg;
/

CREATE OR REPLACE PACKAGE BODY pagination_pkg AS
  FUNCTION paged_customers(p_status IN CHAR, p_offset IN NUMBER, p_limit IN NUMBER)
    RETURN refcur
  IS
    rc refcur;
  BEGIN
    OPEN rc FOR
      SELECT *
      FROM (
        SELECT q.*, ROWNUM rn
        FROM (
          SELECT t.*
          FROM   POSP_POSCUSTOMER_LIST t
          WHERE  t.STATUS = p_status
          ORDER  BY t.SNPST_DT DESC, t.LISTKEY, t.CUSTOMER_ID
        ) q
        WHERE ROWNUM <= (p_offset + p_limit)
      )
      WHERE rn > p_offset;

    RETURN rc;
  END;
END pagination_pkg;
/

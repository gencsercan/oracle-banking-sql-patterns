-- Oracle CONCAT takes only TWO arguments. Prefer || for multiple pieces.

-- Bad:
-- SELECT CONCAT(a, b, c) FROM ...

-- Good:
SELECT 'BR-' || BRANCH_CODE || '-ST-' || STATUS AS code_desc
FROM   POSP_POSCUSTOMER_LIST
WHERE  ROWNUM <= 10;

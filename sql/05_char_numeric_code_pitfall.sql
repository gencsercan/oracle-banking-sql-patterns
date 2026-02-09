-- Common pitfall: CHAR code stored as '0459' compared to numeric 459
-- Recommendation: normalize comparison to the same type.
-- If column is CHAR(4) and your input is NUMBER (e.g., 459), use LPAD on input.
-- Bind: :branch_num (NUMBER)

SELECT *
FROM POSP_POSCUSTOMER_LIST t
WHERE t.BRANCH_CODE = LPAD(TO_CHAR(:branch_num), 4, '0');

-- Alternative: if input is string already, validate and compare directly:
-- WHERE t.BRANCH_CODE = :branch_code_char;

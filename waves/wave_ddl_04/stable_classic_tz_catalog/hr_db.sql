-- ============================================================
-- hr_db -> stable_classic_tz_catalog.hr_db
-- Generated: 2026-07-22 15:36:26
-- Policies: 4 grants, 4 masks, 1 row filters, 1 deny/revoke
-- ============================================================

-- GRANTS
-- ----------------------------------------------------------
GRANT SELECT ON TABLE stable_classic_tz_catalog.hr_db.employees TO `team_hr`;  -- citi_hr_employees_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.hr_db.employees TO `team_compliance`;  -- citi_hr_employees_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.hr_db.headcount TO `team_hr`;  -- citi_hr_employees_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.hr_db.headcount TO `team_compliance`;  -- citi_hr_employees_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.hr_db.org_chart TO `team_hr`;  -- citi_hr_employees_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.hr_db.org_chart TO `team_compliance`;  -- citi_hr_employees_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.hr_db.payroll TO `svc-payroll-prod`;  -- citi_hr_payroll_restricted
GRANT SELECT ON TABLE stable_classic_tz_catalog.hr_db.payroll TO `team_hr`;  -- citi_hr_payroll_restricted
GRANT SELECT ON SCHEMA stable_classic_tz_catalog.hr_db TO `team_compliance`;  -- citi_compliance_xdb_hr
GRANT SELECT ON TABLE stable_classic_tz_catalog.hr_db.transactions TO `svc-aml-engine`;  -- citi_aml_investigations
GRANT SELECT ON TABLE stable_classic_tz_catalog.hr_db.accounts TO `svc-aml-engine`;  -- citi_aml_investigations
GRANT SELECT ON TABLE stable_classic_tz_catalog.hr_db.employees TO `svc-aml-engine`;  -- citi_aml_investigations

-- REVOKES (from deny policies)
-- ----------------------------------------------------------
REVOKE ALL PRIVILEGES ON TABLE stable_classic_tz_catalog.hr_db.payroll FROM `team_sales`;  -- deny: citi_hr_deny_external
REVOKE ALL PRIVILEGES ON TABLE stable_classic_tz_catalog.hr_db.payroll FROM `team_retail_banking`;  -- deny: citi_hr_deny_external
REVOKE ALL PRIVILEGES ON TABLE stable_classic_tz_catalog.hr_db.employees FROM `team_sales`;  -- deny: citi_hr_deny_external
REVOKE ALL PRIVILEGES ON TABLE stable_classic_tz_catalog.hr_db.employees FROM `team_retail_banking`;  -- deny: citi_hr_deny_external

-- COLUMN MASKS
-- ----------------------------------------------------------
-- Mask stable_classic_tz_catalog.hr_db.employees.ssn (MASK_SHOW_LAST_4) - citi_mask_hr_ssn
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_ssn(ssn_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_hr') OR is_account_group_member('team_analytics') THEN CONCAT(REPEAT('X', GREATEST(LENGTH(ssn_val) - 4, 0)), RIGHT(ssn_val, 4))
    ELSE ssn_val
END;
ALTER TABLE stable_classic_tz_catalog.hr_db.employees ALTER COLUMN ssn SET MASK stable_classic_tz_catalog.hr_db.mask_hr_db_employees_ssn;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_ssn TO `team_hr`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_ssn TO `team_analytics`;

-- Mask stable_classic_tz_catalog.hr_db.employees.ssn (MASK) - citi_mask_hr_ssn
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_ssn(ssn_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_retail_banking') OR is_account_group_member('team_sales') THEN REPEAT('X', LENGTH(ssn_val))
    ELSE ssn_val
END;
ALTER TABLE stable_classic_tz_catalog.hr_db.employees ALTER COLUMN ssn SET MASK stable_classic_tz_catalog.hr_db.mask_hr_db_employees_ssn;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_ssn TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_ssn TO `team_sales`;

-- Mask stable_classic_tz_catalog.hr_db.payroll.salary (MASK_NONE) - citi_mask_hr_salary
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_payroll_salary(salary_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_hr') THEN REPEAT('X', LENGTH(salary_val))
    ELSE salary_val
END;
ALTER TABLE stable_classic_tz_catalog.hr_db.payroll ALTER COLUMN salary SET MASK stable_classic_tz_catalog.hr_db.mask_hr_db_payroll_salary;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_payroll_salary TO `team_hr`;

-- Mask stable_classic_tz_catalog.hr_db.payroll.salary (MASK_NULL) - citi_mask_hr_salary
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_payroll_salary(salary_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_retail_banking') OR is_account_group_member('team_compliance') OR is_account_group_member('team_finance') OR is_account_group_member('team_treasury') OR is_account_group_member('team_wealth_mgmt') OR is_account_group_member('team_corp_banking') OR is_account_group_member('team_operations') OR is_account_group_member('team_analytics') OR is_account_group_member('team_data_eng') OR is_account_group_member('team_sales') THEN REPEAT('X', LENGTH(salary_val))
    ELSE salary_val
END;
ALTER TABLE stable_classic_tz_catalog.hr_db.payroll ALTER COLUMN salary SET MASK stable_classic_tz_catalog.hr_db.mask_hr_db_payroll_salary;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_payroll_salary TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_payroll_salary TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_payroll_salary TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_payroll_salary TO `team_treasury`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_payroll_salary TO `team_wealth_mgmt`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_payroll_salary TO `team_corp_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_payroll_salary TO `team_operations`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_payroll_salary TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_payroll_salary TO `team_data_eng`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_payroll_salary TO `team_sales`;

-- Mask stable_classic_tz_catalog.hr_db.employees.email (MASK_NONE) - expr_mask_hr_email_custom
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_email(email_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_hr') THEN REPEAT('X', LENGTH(email_val))
    ELSE email_val
END;
ALTER TABLE stable_classic_tz_catalog.hr_db.employees ALTER COLUMN email SET MASK stable_classic_tz_catalog.hr_db.mask_hr_db_employees_email;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_email TO `team_hr`;

-- Mask stable_classic_tz_catalog.hr_db.employees.email (CUSTOM) - expr_mask_hr_email_custom
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_email(email_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_analytics') THEN REPEAT('X', LENGTH(email_val))
    ELSE email_val
END;
ALTER TABLE stable_classic_tz_catalog.hr_db.employees ALTER COLUMN email SET MASK stable_classic_tz_catalog.hr_db.mask_hr_db_employees_email;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_email TO `team_analytics`;

-- Mask stable_classic_tz_catalog.hr_db.employees.email (CUSTOM) - expr_mask_hr_email_custom
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_email(email_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('public') THEN REPEAT('X', LENGTH(email_val))
    ELSE email_val
END;
ALTER TABLE stable_classic_tz_catalog.hr_db.employees ALTER COLUMN email SET MASK stable_classic_tz_catalog.hr_db.mask_hr_db_employees_email;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_email TO `public`;

-- Mask stable_classic_tz_catalog.hr_db.employees.phone (MASK_NONE) - expr_mask_hr_phone_country_cond
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_phone(phone_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_hr') OR is_account_group_member('team_compliance') THEN REPEAT('X', LENGTH(phone_val))
    ELSE phone_val
END;
ALTER TABLE stable_classic_tz_catalog.hr_db.employees ALTER COLUMN phone SET MASK stable_classic_tz_catalog.hr_db.mask_hr_db_employees_phone;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_phone TO `team_hr`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_phone TO `team_compliance`;

-- Mask stable_classic_tz_catalog.hr_db.employees.phone (MASK_SHOW_LAST_4) - expr_mask_hr_phone_country_cond
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_phone(phone_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_analytics') THEN CONCAT(REPEAT('X', GREATEST(LENGTH(phone_val) - 4, 0)), RIGHT(phone_val, 4))
    ELSE phone_val
END;
ALTER TABLE stable_classic_tz_catalog.hr_db.employees ALTER COLUMN phone SET MASK stable_classic_tz_catalog.hr_db.mask_hr_db_employees_phone;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_phone TO `team_analytics`;

-- Mask stable_classic_tz_catalog.hr_db.employees.phone (MASK_HASH) - expr_mask_hr_phone_country_cond
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_phone(phone_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('public') THEN SHA2(phone_val, 256)
    ELSE phone_val
END;
ALTER TABLE stable_classic_tz_catalog.hr_db.employees ALTER COLUMN phone SET MASK stable_classic_tz_catalog.hr_db.mask_hr_db_employees_phone;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.mask_hr_db_employees_phone TO `public`;


-- ROW FILTERS
-- ----------------------------------------------------------
-- Row filter stable_classic_tz_catalog.hr_db.employees - citi_rls_hr_department
-- Original filter (citi_rls_hr_department): department_code = current_user()
-- Original filter (citi_rls_hr_department): status = 'ACTIVE'
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.hr_db.rls_hr_db_employees(department_code STRING, status STRING)
RETURNS BOOLEAN
RETURN CASE
    WHEN is_account_group_member('team_hr') THEN department_code = current_user()
    WHEN is_account_group_member('team_compliance') THEN status = 'ACTIVE'
    ELSE TRUE
END;
ALTER TABLE stable_classic_tz_catalog.hr_db.employees SET ROW FILTER stable_classic_tz_catalog.hr_db.rls_hr_db_employees ON (department_code, status);
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.rls_hr_db_employees TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.hr_db.rls_hr_db_employees TO `team_hr`;


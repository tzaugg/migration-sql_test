-- ============================================================
-- team01_retail_banking -> stable_classic_tz_catalog.team01_retail_banking
-- Generated: 2026-07-22 16:22:27
-- Policies: 5 grants, 6 masks, 5 row filters, 2 deny/revoke
-- ============================================================

-- GRANTS
-- ----------------------------------------------------------
GRANT CREATE, MODIFY, SELECT ON SCHEMA stable_classic_tz_catalog.team01_retail_banking TO `team_retail_banking`;  -- team01_retail_banking_full_access
GRANT CREATE, MODIFY, SELECT ON SCHEMA stable_classic_tz_catalog.team01_retail_banking TO `team_retail_banking`;  -- team01_retail_banking_full_access
GRANT CREATE, MODIFY, SELECT ON SCHEMA stable_classic_tz_catalog.team01_retail_banking TO `team_retail_banking`;  -- team01_retail_banking_full_access
GRANT CREATE, MODIFY, SELECT ON SCHEMA stable_classic_tz_catalog.team01_retail_banking TO `team_retail_banking`;  -- team01_retail_banking_full_access
GRANT SELECT ON SCHEMA stable_classic_tz_catalog.team01_retail_banking TO `team_compliance`;  -- wildcard_all_teams_readonly_for_audit

-- REVOKES (from deny policies)
-- ----------------------------------------------------------
REVOKE ALL PRIVILEGES ON TABLE stable_classic_tz_catalog.team01_retail_banking.customer_accounts FROM `team_operations`;  -- deny: deny_client_ssn_for_ops  -- COLUMN-LEVEL: applies to ssn
REVOKE ALL PRIVILEGES ON TABLE stable_classic_tz_catalog.team01_retail_banking.customer_accounts FROM `team_data_platform`;  -- deny: deny_client_ssn_for_ops  -- COLUMN-LEVEL: applies to ssn
REVOKE ALL PRIVILEGES ON TABLE stable_classic_tz_catalog.team01_retail_banking.loan_applications FROM `team_operations`;  -- deny: deny_salary_data_broad  -- COLUMN-LEVEL: applies to income
REVOKE ALL PRIVILEGES ON TABLE stable_classic_tz_catalog.team01_retail_banking.loan_applications FROM `team_market_risk`;  -- deny: deny_salary_data_broad  -- COLUMN-LEVEL: applies to income

-- COLUMN MASKS
-- ----------------------------------------------------------
-- Mask stable_classic_tz_catalog.team01_retail_banking.customer_accounts.ssn (MASK_SHOW_LAST_4) - team01_retail_banking_mask_customer_accounts_ssn
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_ssn(ssn_val STRING)
RETURNS STRING
RETURN CASE
    WHEN current_user() = 'team_retail_banking' THEN CONCAT(REPEAT('X', GREATEST(LENGTH(ssn_val) - 4, 0)), RIGHT(ssn_val, 4))
    ELSE ssn_val
END;
ALTER TABLE stable_classic_tz_catalog.team01_retail_banking.customer_accounts ALTER COLUMN ssn SET MASK stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_ssn;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_ssn TO `team_retail_banking`;

-- Mask stable_classic_tz_catalog.team01_retail_banking.customer_accounts.email (MASK_HASH) - team01_retail_banking_mask_customer_accounts_email
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_email(email_val STRING)
RETURNS STRING
RETURN CASE
    WHEN current_user() = 'team_retail_banking' THEN SHA2(email_val, 256)
    ELSE email_val
END;
ALTER TABLE stable_classic_tz_catalog.team01_retail_banking.customer_accounts ALTER COLUMN email SET MASK stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_email;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_email TO `team_retail_banking`;

-- Mask stable_classic_tz_catalog.team01_retail_banking.customer_accounts.phone (MASK_SHOW_LAST_4) - team01_retail_banking_mask_customer_accounts_phone
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_phone(phone_val STRING)
RETURNS STRING
RETURN CASE
    WHEN current_user() = 'team_retail_banking' THEN CONCAT(REPEAT('X', GREATEST(LENGTH(phone_val) - 4, 0)), RIGHT(phone_val, 4))
    ELSE phone_val
END;
ALTER TABLE stable_classic_tz_catalog.team01_retail_banking.customer_accounts ALTER COLUMN phone SET MASK stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_phone;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_phone TO `team_retail_banking`;

-- Mask stable_classic_tz_catalog.team01_retail_banking.loan_applications.income (MASK) - team01_retail_banking_mask_loan_applications_income
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_income(income_val STRING)
RETURNS STRING
RETURN CASE
    WHEN current_user() = 'team_retail_banking' THEN REPEAT('X', LENGTH(income_val))
    ELSE income_val
END;
ALTER TABLE stable_classic_tz_catalog.team01_retail_banking.loan_applications ALTER COLUMN income SET MASK stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_income;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_income TO `team_retail_banking`;

-- Mask stable_classic_tz_catalog.team01_retail_banking.loan_applications.credit_score (MASK) - team01_retail_banking_mask_loan_applications_credit_score
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_credit_score(credit_score_val STRING)
RETURNS STRING
RETURN CASE
    WHEN current_user() = 'team_retail_banking' THEN REPEAT('X', LENGTH(credit_score_val))
    ELSE credit_score_val
END;
ALTER TABLE stable_classic_tz_catalog.team01_retail_banking.loan_applications ALTER COLUMN credit_score SET MASK stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_credit_score;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_credit_score TO `team_retail_banking`;

-- Mask stable_classic_tz_catalog.team01_retail_banking.credit_cards.card_number (MASK_SHOW_LAST_4) - team01_retail_banking_mask_credit_cards_card_number
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_credit_cards_card_number(card_number_val STRING)
RETURNS STRING
RETURN CASE
    WHEN current_user() = 'team_retail_banking' THEN CONCAT(REPEAT('X', GREATEST(LENGTH(card_number_val) - 4, 0)), RIGHT(card_number_val, 4))
    ELSE card_number_val
END;
ALTER TABLE stable_classic_tz_catalog.team01_retail_banking.credit_cards ALTER COLUMN card_number SET MASK stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_credit_cards_card_number;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_credit_cards_card_number TO `team_retail_banking`;


-- ROW FILTERS
-- ----------------------------------------------------------
-- Row filter stable_classic_tz_catalog.team01_retail_banking.branch_performance - rls_residency_gdpr_default__team01_retail_banking__branch_performance
-- Original filter (rls_residency_gdpr_default__team01_retail_banking__branch_performance): 1=1
-- Original filter (rls_residency_gdpr_default__team01_retail_banking__branch_performance): region IN ('NAM','EU')
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_branch_performance(region STRING)
RETURNS BOOLEAN
RETURN CASE
    WHEN is_account_group_member('team_compliance') THEN 1=1
    WHEN is_account_group_member('public') THEN region IN ('NAM','EU')
    ELSE TRUE
END;
ALTER TABLE stable_classic_tz_catalog.team01_retail_banking.branch_performance SET ROW FILTER stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_branch_performance ON (region);
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_branch_performance TO `public`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_branch_performance TO `team_compliance`;

-- Row filter stable_classic_tz_catalog.team01_retail_banking.credit_cards - rls_residency_gdpr_default__team01_retail_banking__credit_cards
-- Original filter (rls_residency_gdpr_default__team01_retail_banking__credit_cards): 1=1
-- Original filter (rls_residency_gdpr_default__team01_retail_banking__credit_cards): region IN ('NAM','EU')
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_credit_cards(region STRING)
RETURNS BOOLEAN
RETURN CASE
    WHEN is_account_group_member('team_compliance') THEN 1=1
    WHEN is_account_group_member('public') THEN region IN ('NAM','EU')
    ELSE TRUE
END;
ALTER TABLE stable_classic_tz_catalog.team01_retail_banking.credit_cards SET ROW FILTER stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_credit_cards ON (region);
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_credit_cards TO `public`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_credit_cards TO `team_compliance`;

-- Row filter stable_classic_tz_catalog.team01_retail_banking.customer_accounts - rls_residency_gdpr_default__team01_retail_banking__customer_accounts
-- Original filter (rls_residency_gdpr_default__team01_retail_banking__customer_accounts): 1=1
-- Original filter (rls_residency_gdpr_default__team01_retail_banking__customer_accounts): region IN ('NAM','EU')
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_customer_accounts(region STRING)
RETURNS BOOLEAN
RETURN CASE
    WHEN is_account_group_member('team_compliance') THEN 1=1
    WHEN is_account_group_member('public') THEN region IN ('NAM','EU')
    ELSE TRUE
END;
ALTER TABLE stable_classic_tz_catalog.team01_retail_banking.customer_accounts SET ROW FILTER stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_customer_accounts ON (region);
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_customer_accounts TO `public`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_customer_accounts TO `team_compliance`;

-- Row filter stable_classic_tz_catalog.team01_retail_banking.loan_applications - team01_retail_banking_rls_loan_applications
-- Original filter (team01_retail_banking_rls_loan_applications): officer_id = current_user()
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_loan_applications(officer_id STRING)
RETURNS BOOLEAN
RETURN CASE
    WHEN current_user() = 'team_retail_banking' THEN officer_id = current_user()
    ELSE TRUE
END;
ALTER TABLE stable_classic_tz_catalog.team01_retail_banking.loan_applications SET ROW FILTER stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_loan_applications ON (officer_id);
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_loan_applications TO `team_retail_banking`;

-- Row filter stable_classic_tz_catalog.team01_retail_banking.transactions - rls_residency_gdpr_default__team01_retail_banking__transactions
-- Original filter (rls_residency_gdpr_default__team01_retail_banking__transactions): 1=1
-- Original filter (rls_residency_gdpr_default__team01_retail_banking__transactions): region IN ('NAM','EU')
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_transactions(region STRING)
RETURNS BOOLEAN
RETURN CASE
    WHEN is_account_group_member('team_compliance') THEN 1=1
    WHEN is_account_group_member('public') THEN region IN ('NAM','EU')
    ELSE TRUE
END;
ALTER TABLE stable_classic_tz_catalog.team01_retail_banking.transactions SET ROW FILTER stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_transactions ON (region);
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_transactions TO `public`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_transactions TO `team_compliance`;


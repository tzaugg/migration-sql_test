-- ============================================================
-- sales_db -> stable_classic_tz_catalog.sales_db
-- Generated: 2026-07-22 15:36:26
-- Policies: 4 grants, 3 masks, 2 row filters, 0 deny/revoke
-- ============================================================

-- GRANTS
-- ----------------------------------------------------------
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.accounts TO `team_retail_banking`;  -- citi_sales_accounts_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.accounts TO `team_corp_banking`;  -- citi_sales_accounts_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.accounts TO `team_wealth_mgmt`;  -- citi_sales_accounts_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.accounts TO `team_sales`;  -- citi_sales_accounts_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.customer_profiles TO `team_retail_banking`;  -- citi_sales_accounts_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.customer_profiles TO `team_corp_banking`;  -- citi_sales_accounts_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.customer_profiles TO `team_wealth_mgmt`;  -- citi_sales_accounts_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.customer_profiles TO `team_sales`;  -- citi_sales_accounts_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.product_holdings TO `team_retail_banking`;  -- citi_sales_accounts_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.product_holdings TO `team_corp_banking`;  -- citi_sales_accounts_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.product_holdings TO `team_wealth_mgmt`;  -- citi_sales_accounts_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.product_holdings TO `team_sales`;  -- citi_sales_accounts_ro
GRANT MODIFY, SELECT ON TABLE stable_classic_tz_catalog.sales_db.leads TO `svc-crm-prod`;  -- citi_sales_leads_rw
GRANT MODIFY, SELECT ON TABLE stable_classic_tz_catalog.sales_db.leads TO `team_retail_banking`;  -- citi_sales_leads_rw
GRANT MODIFY, SELECT ON TABLE stable_classic_tz_catalog.sales_db.leads TO `team_corp_banking`;  -- citi_sales_leads_rw
GRANT MODIFY, SELECT ON TABLE stable_classic_tz_catalog.sales_db.opportunities TO `svc-crm-prod`;  -- citi_sales_leads_rw
GRANT MODIFY, SELECT ON TABLE stable_classic_tz_catalog.sales_db.opportunities TO `team_retail_banking`;  -- citi_sales_leads_rw
GRANT MODIFY, SELECT ON TABLE stable_classic_tz_catalog.sales_db.opportunities TO `team_corp_banking`;  -- citi_sales_leads_rw
GRANT SELECT ON SCHEMA stable_classic_tz_catalog.sales_db TO `team_compliance`;  -- citi_sales_compliance_audit
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.transactions TO `svc-aml-engine`;  -- citi_aml_investigations
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.accounts TO `svc-aml-engine`;  -- citi_aml_investigations
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.employees TO `svc-aml-engine`;  -- citi_aml_investigations

-- COLUMN MASKS
-- ----------------------------------------------------------
-- Mask stable_classic_tz_catalog.sales_db.customer_profiles.dob (MASK_DATE_SHOW_YEAR) - citi_mask_sales_dob
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_dob(dob_val TIMESTAMP)
RETURNS TIMESTAMP
RETURN CASE
    WHEN is_account_group_member('team_analytics') THEN DATE_TRUNC('YEAR', dob_val)
    ELSE dob_val
END;
ALTER TABLE stable_classic_tz_catalog.sales_db.customer_profiles ALTER COLUMN dob SET MASK stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_dob;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_dob TO `team_analytics`;

-- Mask stable_classic_tz_catalog.sales_db.customer_profiles.dob (MASK_NULL) - citi_mask_sales_dob
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_dob(dob_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_retail_banking') OR is_account_group_member('team_compliance') OR is_account_group_member('team_hr') OR is_account_group_member('team_finance') OR is_account_group_member('team_treasury') OR is_account_group_member('team_wealth_mgmt') OR is_account_group_member('team_corp_banking') OR is_account_group_member('team_operations') OR is_account_group_member('team_data_eng') OR is_account_group_member('team_sales') THEN REPEAT('X', LENGTH(dob_val))
    ELSE dob_val
END;
ALTER TABLE stable_classic_tz_catalog.sales_db.customer_profiles ALTER COLUMN dob SET MASK stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_dob;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_dob TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_dob TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_dob TO `team_hr`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_dob TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_dob TO `team_treasury`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_dob TO `team_wealth_mgmt`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_dob TO `team_corp_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_dob TO `team_operations`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_dob TO `team_data_eng`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_dob TO `team_sales`;

-- Mask stable_classic_tz_catalog.sales_db.customer_profiles.email (MASK_SHOW_FIRST_4) - citi_mask_sales_email
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_email(email_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_retail_banking') OR is_account_group_member('team_corp_banking') THEN CONCAT(LEFT(email_val, 4), REPEAT('X', GREATEST(LENGTH(email_val) - 4, 0)))
    ELSE email_val
END;
ALTER TABLE stable_classic_tz_catalog.sales_db.customer_profiles ALTER COLUMN email SET MASK stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_email;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_email TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_email TO `team_corp_banking`;

-- Mask stable_classic_tz_catalog.sales_db.customer_profiles.email (MASK_HASH) - citi_mask_sales_email
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_email(email_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_analytics') THEN SHA2(email_val, 256)
    ELSE email_val
END;
ALTER TABLE stable_classic_tz_catalog.sales_db.customer_profiles ALTER COLUMN email SET MASK stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_email;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customer_profiles_email TO `team_analytics`;

-- Mask stable_classic_tz_catalog.sales_db.customers.contact_email (MASK_SHOW_FIRST_4) - expr_mask_sales_contact_email_cond
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customers_contact_email(contact_email_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_sales') THEN CONCAT(LEFT(contact_email_val, 4), REPEAT('X', GREATEST(LENGTH(contact_email_val) - 4, 0)))
    ELSE contact_email_val
END;
ALTER TABLE stable_classic_tz_catalog.sales_db.customers ALTER COLUMN contact_email SET MASK stable_classic_tz_catalog.sales_db.mask_sales_db_customers_contact_email;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customers_contact_email TO `team_sales`;

-- Mask stable_classic_tz_catalog.sales_db.customers.contact_email (CUSTOM) - expr_mask_sales_contact_email_cond
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customers_contact_email(contact_email_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_analytics') THEN REPEAT('X', LENGTH(contact_email_val))
    ELSE contact_email_val
END;
ALTER TABLE stable_classic_tz_catalog.sales_db.customers ALTER COLUMN contact_email SET MASK stable_classic_tz_catalog.sales_db.mask_sales_db_customers_contact_email;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customers_contact_email TO `team_analytics`;

-- Mask stable_classic_tz_catalog.sales_db.customers.contact_email (MASK_NULL) - expr_mask_sales_contact_email_cond
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customers_contact_email(contact_email_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('public') THEN REPEAT('X', LENGTH(contact_email_val))
    ELSE contact_email_val
END;
ALTER TABLE stable_classic_tz_catalog.sales_db.customers ALTER COLUMN contact_email SET MASK stable_classic_tz_catalog.sales_db.mask_sales_db_customers_contact_email;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.mask_sales_db_customers_contact_email TO `public`;


-- ROW FILTERS
-- ----------------------------------------------------------
-- Row filter stable_classic_tz_catalog.sales_db.accounts - citi_rls_sales_segment
-- Original filter (citi_rls_sales_segment): segment = 'RETAIL'
-- Original filter (citi_rls_sales_segment): segment = 'CORPORATE'
-- Original filter (citi_rls_sales_segment): segment = 'WEALTH'
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.sales_db.rls_sales_db_accounts(segment STRING)
RETURNS BOOLEAN
RETURN CASE
    WHEN is_account_group_member('team_retail_banking') THEN segment = 'RETAIL'
    WHEN is_account_group_member('team_corp_banking') THEN segment = 'CORPORATE'
    WHEN is_account_group_member('team_wealth_mgmt') THEN segment = 'WEALTH'
    ELSE TRUE
END;
ALTER TABLE stable_classic_tz_catalog.sales_db.accounts SET ROW FILTER stable_classic_tz_catalog.sales_db.rls_sales_db_accounts ON (segment);
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.rls_sales_db_accounts TO `team_corp_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.rls_sales_db_accounts TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.rls_sales_db_accounts TO `team_wealth_mgmt`;

-- Row filter stable_classic_tz_catalog.sales_db.customers - cbat_rls_sales_customers_eu_country
-- Original filter (cbat_rls_sales_customers_eu_country): country IN ('US', 'CA', 'MX')
-- Original filter (cbat_rls_sales_customers_eu_country): country IN ('GB', 'DE', 'FR', 'NL', 'IE', 'ES', 'IT')
-- Original filter (cbat_rls_sales_customers_eu_country): 1=1
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.sales_db.rls_sales_db_customers(country STRING)
RETURNS BOOLEAN
RETURN CASE
    WHEN is_account_group_member('team_sales') THEN country IN ('US', 'CA', 'MX')
    WHEN is_account_group_member('team_compliance_eu') THEN country IN ('GB', 'DE', 'FR', 'NL', 'IE', 'ES', 'IT')
    WHEN is_account_group_member('team_compliance') THEN 1=1
    ELSE TRUE
END;
ALTER TABLE stable_classic_tz_catalog.sales_db.customers SET ROW FILTER stable_classic_tz_catalog.sales_db.rls_sales_db_customers ON (country);
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.rls_sales_db_customers TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.rls_sales_db_customers TO `team_compliance_eu`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.sales_db.rls_sales_db_customers TO `team_sales`;


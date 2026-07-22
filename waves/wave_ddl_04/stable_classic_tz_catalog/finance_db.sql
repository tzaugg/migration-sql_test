-- ============================================================
-- finance_db -> stable_classic_tz_catalog.finance_db
-- Generated: 2026-07-22 15:36:26
-- Policies: 5 grants, 3 masks, 2 row filters, 1 deny/revoke
-- ============================================================

-- GRANTS
-- ----------------------------------------------------------
GRANT SELECT ON TABLE stable_classic_tz_catalog.finance_db.transactions TO `team_finance`;  -- citi_finance_transactions_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.finance_db.transactions TO `team_compliance`;  -- citi_finance_transactions_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.finance_db.wire_transfers TO `team_finance`;  -- citi_finance_transactions_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.finance_db.wire_transfers TO `team_compliance`;  -- citi_finance_transactions_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.finance_db.fx_positions TO `team_finance`;  -- citi_finance_transactions_ro
GRANT SELECT ON TABLE stable_classic_tz_catalog.finance_db.fx_positions TO `team_compliance`;  -- citi_finance_transactions_ro
GRANT MODIFY, SELECT ON TABLE stable_classic_tz_catalog.finance_db.transactions TO `svc-etl-finance-prod`;  -- citi_finance_transactions_rw
GRANT MODIFY, SELECT ON TABLE stable_classic_tz_catalog.finance_db.transactions TO `svc-rpt-finance-prod`;  -- citi_finance_transactions_rw
GRANT MODIFY, SELECT ON TABLE stable_classic_tz_catalog.finance_db.transactions TO `team_finance`;  -- citi_finance_transactions_rw
GRANT ALL PRIVILEGES ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_finance` WITH GRANT OPTION;  -- citi_finance_admin
GRANT SELECT ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_compliance`;  -- citi_finance_admin
GRANT SELECT ON TABLE stable_classic_tz_catalog.finance_db.fx_positions TO `team_treasury`;  -- citi_treasury_positions
GRANT SELECT ON TABLE stable_classic_tz_catalog.finance_db.fx_positions TO `team_wealth_mgmt`;  -- citi_treasury_positions
GRANT SELECT ON TABLE stable_classic_tz_catalog.finance_db.bond_positions TO `team_treasury`;  -- citi_treasury_positions
GRANT SELECT ON TABLE stable_classic_tz_catalog.finance_db.bond_positions TO `team_wealth_mgmt`;  -- citi_treasury_positions
GRANT SELECT ON TABLE stable_classic_tz_catalog.finance_db.transactions TO `svc-aml-engine`;  -- citi_aml_investigations
GRANT SELECT ON TABLE stable_classic_tz_catalog.finance_db.accounts TO `svc-aml-engine`;  -- citi_aml_investigations
GRANT SELECT ON TABLE stable_classic_tz_catalog.finance_db.employees TO `svc-aml-engine`;  -- citi_aml_investigations

-- REVOKES (from deny policies)
-- ----------------------------------------------------------
REVOKE ALL PRIVILEGES ON TABLE stable_classic_tz_catalog.finance_db.wire_transfers FROM `team_operations`;  -- deny: citi_finance_deny_contractors

-- COLUMN MASKS
-- ----------------------------------------------------------
-- Mask stable_classic_tz_catalog.finance_db.transactions.account_number (MASK_SHOW_LAST_4) - citi_mask_finance_account_number
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number(account_number_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_finance') OR is_account_group_member('team_compliance') THEN CONCAT(REPEAT('X', GREATEST(LENGTH(account_number_val) - 4, 0)), RIGHT(account_number_val, 4))
    ELSE account_number_val
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.transactions ALTER COLUMN account_number SET MASK stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_compliance`;

-- Mask stable_classic_tz_catalog.finance_db.transactions.account_number (MASK) - citi_mask_finance_account_number
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number(account_number_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_retail_banking') OR is_account_group_member('team_corp_banking') THEN REPEAT('X', LENGTH(account_number_val))
    ELSE account_number_val
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.transactions ALTER COLUMN account_number SET MASK stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_corp_banking`;

-- Mask stable_classic_tz_catalog.finance_db.transactions.tax_id (MASK_HASH) - citi_mask_finance_tax_id
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id(tax_id_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_analytics') OR is_account_group_member('team_data_eng') THEN SHA2(tax_id_val, 256)
    ELSE tax_id_val
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.transactions ALTER COLUMN tax_id SET MASK stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_data_eng`;

-- Mask stable_classic_tz_catalog.finance_db.transactions.tax_id (MASK_NULL) - citi_mask_finance_tax_id
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id(tax_id_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_sales') OR is_account_group_member('team_operations') THEN REPEAT('X', LENGTH(tax_id_val))
    ELSE tax_id_val
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.transactions ALTER COLUMN tax_id SET MASK stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_sales`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_operations`;

-- Mask stable_classic_tz_catalog.finance_db.transactions.amount (MASK_NONE) - expr_mask_finance_amount_custom
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount(amount_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_finance') OR is_account_group_member('team_compliance') THEN REPEAT('X', LENGTH(amount_val))
    ELSE amount_val
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.transactions ALTER COLUMN amount SET MASK stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_compliance`;

-- Mask stable_classic_tz_catalog.finance_db.transactions.amount (CUSTOM) - expr_mask_finance_amount_custom
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount(amount_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_analytics') THEN REPEAT('X', LENGTH(amount_val))
    ELSE amount_val
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.transactions ALTER COLUMN amount SET MASK stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_analytics`;

-- Mask stable_classic_tz_catalog.finance_db.transactions.amount (CUSTOM) - expr_mask_finance_amount_custom
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount(amount_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_retail_banking') OR is_account_group_member('team_sales') THEN REPEAT('X', LENGTH(amount_val))
    ELSE amount_val
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.transactions ALTER COLUMN amount SET MASK stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_sales`;


-- ROW FILTERS
-- ----------------------------------------------------------
-- Row filter stable_classic_tz_catalog.finance_db.transactions - citi_rls_finance_region
-- Original filter (citi_rls_finance_region): region IN ('US', 'CA')
-- Original filter (citi_rls_finance_region): region IN ('EU', 'UK', 'DE')
-- Original filter (citi_rls_finance_region): region IS NOT NULL
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions(region STRING)
RETURNS BOOLEAN
RETURN CASE
    WHEN is_account_group_member('team_retail_banking') THEN region IN ('US', 'CA')
    WHEN is_account_group_member('team_wealth_mgmt') THEN region IN ('EU', 'UK', 'DE')
    WHEN is_account_group_member('team_analytics') THEN region IS NOT NULL
    ELSE TRUE
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.transactions SET ROW FILTER stable_classic_tz_catalog.finance_db.rls_finance_db_transactions ON (region);
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `team_wealth_mgmt`;

-- Row filter stable_classic_tz_catalog.finance_db.wire_transfers - citi_rls_finance_classification
-- Original filter (citi_rls_finance_classification): classification_level <= 2
-- Original filter (citi_rls_finance_classification): classification_level <= 4
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers(classification_level STRING)
RETURNS BOOLEAN
RETURN CASE
    WHEN is_account_group_member('team_operations') THEN classification_level <= 2
    WHEN is_account_group_member('team_finance') THEN classification_level <= 4
    ELSE TRUE
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.wire_transfers SET ROW FILTER stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers ON (classification_level);
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `team_operations`;


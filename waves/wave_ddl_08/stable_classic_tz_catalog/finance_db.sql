-- ============================================================
-- finance_db -> stable_classic_tz_catalog.finance_db
-- Generated: 2026-07-23 20:02:56
-- Policies: 5 grants, 8 masks, 2 row filters, 2 deny/revoke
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
GRANT ALL PRIVILEGES ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_finance`;  -- citi_finance_admin
-- REVIEW: Ranger delegateAdmin -> UC does not support grant-option delegation; ownership conveys admin/grant rights. UC allows ONE owner per securable -- for multi-principal admin use instead: GRANT MANAGE ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_finance`;
ALTER SCHEMA stable_classic_tz_catalog.finance_db OWNER TO `team_finance`;  -- citi_finance_admin (delegateAdmin->OWNER)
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
-- WARNING: denyExceptions exist for [svc-etl-finance-prod, svc-pci-auditor, team_finance].
-- These principals are EXEMPTED from the deny in Ranger.
-- The REVOKEs below will apply to them too — re-GRANT manually if needed.
REVOKE ALL PRIVILEGES ON SCHEMA stable_classic_tz_catalog.finance_db FROM `public`;  -- deny: custwarn_deny_udf_finance_db

-- COLUMN MASKS
-- ----------------------------------------------------------
-- Mask stable_classic_tz_catalog.finance_db.transactions.account_number (2 items: MASK_SHOW_LAST_4, MASK) - citi_mask_finance_account_number
-- REVIEW: 2 mask items target this column; coalesced into one function with a WHEN branch per item in Ranger policy order (first matching principal wins). Verify precedence.
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number(account_number_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_finance') OR is_account_group_member('team_compliance') THEN CONCAT(REPEAT('X', GREATEST(LENGTH(account_number_val) - 4, 0)), RIGHT(account_number_val, 4))
    WHEN is_account_group_member('team_retail_banking') OR is_account_group_member('team_corp_banking') THEN REPEAT('X', LENGTH(account_number_val))
    ELSE account_number_val
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.transactions ALTER COLUMN account_number SET MASK stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_corp_banking`;

-- Mask stable_classic_tz_catalog.finance_db.transactions.tax_id (2 items: MASK_HASH, MASK_NULL) - citi_mask_finance_tax_id
-- REVIEW: 2 mask items target this column; coalesced into one function with a WHEN branch per item in Ranger policy order (first matching principal wins). Verify precedence.
-- WARNING: Nullify mask (MASK_NULL) declares STRING NULL — adjust the function return/param type if the column is numeric/date
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id(tax_id_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_analytics') OR is_account_group_member('team_data_eng') THEN SHA2(tax_id_val, 256)
    WHEN is_account_group_member('team_sales') OR is_account_group_member('team_operations') THEN NULL
    ELSE tax_id_val
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.transactions ALTER COLUMN tax_id SET MASK stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_data_eng`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_sales`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_operations`;

-- Mask stable_classic_tz_catalog.finance_db.transactions.amount (3 items: MASK_NONE, CUSTOM, CUSTOM) - expr_mask_finance_amount_custom
-- REVIEW: 3 mask items target this column; coalesced into one function with a WHEN branch per item in Ranger policy order (first matching principal wins). Verify precedence.
-- REVIEW: custom Ranger mask (dataMaskType=CUSTOM) emitted verbatim from valueExpr — it may reference Hive-only UDFs (e.g. mask_show_last_n, mask_hash) that do not exist in Databricks SQL. Verify/rewrite this expression before applying.
-- REVIEW: custom Ranger mask (dataMaskType=CUSTOM) emitted verbatim from valueExpr — it may reference Hive-only UDFs (e.g. mask_show_last_n, mask_hash) that do not exist in Databricks SQL. Verify/rewrite this expression before applying.
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount(amount_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_finance') OR is_account_group_member('team_compliance') THEN amount_val
    WHEN is_account_group_member('team_analytics') THEN concat('~', cast(round(amount_val, 0) as string))
    WHEN is_account_group_member('team_retail_banking') OR is_account_group_member('team_sales') THEN '0.00'
    ELSE amount_val
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.transactions ALTER COLUMN amount SET MASK stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_sales`;

-- Mask stable_classic_tz_catalog.finance_db.wire_transfers.beneficiary (MASK) - citi_mask_ref_mask
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary(beneficiary_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_finance') THEN REPEAT('X', LENGTH(beneficiary_val))
    ELSE beneficiary_val
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.wire_transfers ALTER COLUMN beneficiary SET MASK stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary TO `team_finance`;

-- Mask stable_classic_tz_catalog.finance_db.wire_transfers.swift_code (MASK_HASH) - citi_mask_ref_mask_hash
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code(swift_code_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_analytics') THEN SHA2(swift_code_val, 256)
    ELSE swift_code_val
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.wire_transfers ALTER COLUMN swift_code SET MASK stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code TO `team_analytics`;

-- Mask stable_classic_tz_catalog.finance_db.wire_transfers.transfer_id (MASK_SHOW_LAST_4) - citi_mask_ref_show_last4
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id(transfer_id_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_compliance') THEN CONCAT(REPEAT('X', GREATEST(LENGTH(transfer_id_val) - 4, 0)), RIGHT(transfer_id_val, 4))
    ELSE transfer_id_val
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.wire_transfers ALTER COLUMN transfer_id SET MASK stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id TO `team_compliance`;

-- Mask stable_classic_tz_catalog.finance_db.wire_transfers.amount (2 items: MASK_NONE, CUSTOM) - expr_mask_ref_case_acct
-- REVIEW: 2 mask items target this column; coalesced into one function with a WHEN branch per item in Ranger policy order (first matching principal wins). Verify precedence.
-- REVIEW: custom Ranger mask (dataMaskType=CUSTOM) emitted verbatim from valueExpr — it may reference Hive-only UDFs (e.g. mask_show_last_n, mask_hash) that do not exist in Databricks SQL. Verify/rewrite this expression before applying.
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount(amount_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('team_finance') THEN amount_val
    WHEN is_account_group_member('team_operations') THEN CASE WHEN is_account_group_member('team_finance') THEN amount_val ELSE concat('****', substr(cast(amount_val as string), -4)) END
    ELSE amount_val
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.wire_transfers ALTER COLUMN amount SET MASK stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `team_operations`;

-- Mask stable_classic_tz_catalog.finance_db.bond_positions.cusip (CUSTOM) - archetype_mask_custom_cusip
-- REVIEW: custom Ranger mask (dataMaskType=CUSTOM) emitted verbatim from valueExpr — it may reference Hive-only UDFs (e.g. mask_show_last_n, mask_hash) that do not exist in Databricks SQL. Verify/rewrite this expression before applying.
CREATE OR REPLACE FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip(cusip_val STRING)
RETURNS STRING
RETURN CASE
    WHEN is_account_group_member('ops') THEN mask_show_last_n(cusip_val, 4, 'x', 'x', 'x', -1, '1')
    ELSE cusip_val
END;
ALTER TABLE stable_classic_tz_catalog.finance_db.bond_positions ALTER COLUMN cusip SET MASK stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip TO `ops`;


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


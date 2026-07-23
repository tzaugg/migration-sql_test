-- ============================================================
-- USE CATALOG / USE SCHEMA grants
-- Required for principals to navigate to granted objects.
-- These are idempotent — safe to run even if already granted.
-- Generated: 2026-07-23 20:02:56
-- ============================================================

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `ops`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.finance_db TO `ops`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `public`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.team01_retail_banking TO `public`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `rb_admin`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.team01_retail_banking TO `rb_admin`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `rb_analyst`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.team01_retail_banking TO `rb_analyst`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `rb_manager`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.team01_retail_banking TO `rb_manager`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `svc-aml-engine`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.finance_db TO `svc-aml-engine`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.hr_db TO `svc-aml-engine`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.sales_db TO `svc-aml-engine`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `svc-etl-finance-prod`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.finance_db TO `svc-etl-finance-prod`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `svc-rpt-finance-prod`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.finance_db TO `svc-rpt-finance-prod`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `team_analytics`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_analytics`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.team01_retail_banking TO `team_analytics`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `team_compliance`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_compliance`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.hr_db TO `team_compliance`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.sales_db TO `team_compliance`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.team01_retail_banking TO `team_compliance`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `team_corp_banking`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_corp_banking`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `team_data_eng`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_data_eng`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `team_finance`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_finance`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `team_operations`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_operations`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `team_retail_banking`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_retail_banking`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.team01_retail_banking TO `team_retail_banking`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `team_sales`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_sales`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `team_treasury`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_treasury`;

GRANT USE CATALOG ON CATALOG stable_classic_tz_catalog TO `team_wealth_mgmt`;
GRANT USE SCHEMA ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_wealth_mgmt`;

-- EXECUTE on mask/RLS functions
-- Principals with SELECT on a table need EXECUTE on its mask/filter functions.
-- ----------------------------------------------------------
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `ops`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `ops`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `ops`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary TO `ops`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code TO `ops`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id TO `ops`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `ops`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip TO `ops`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `ops`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `ops`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_ssn TO `public`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_email TO `public`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_phone TO `public`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_income TO `public`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_credit_score TO `public`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_credit_cards_card_number TO `public`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_branch_performance TO `public`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_credit_cards TO `public`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_customer_accounts TO `public`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_loan_applications TO `public`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_transactions TO `public`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_ssn TO `rb_admin`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_email TO `rb_admin`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_phone TO `rb_admin`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_income TO `rb_admin`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_credit_score TO `rb_admin`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_credit_cards_card_number TO `rb_admin`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_branch_performance TO `rb_admin`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_credit_cards TO `rb_admin`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_customer_accounts TO `rb_admin`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_loan_applications TO `rb_admin`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_transactions TO `rb_admin`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_ssn TO `rb_analyst`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_email TO `rb_analyst`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_phone TO `rb_analyst`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_income TO `rb_analyst`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_credit_score TO `rb_analyst`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_credit_cards_card_number TO `rb_analyst`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_branch_performance TO `rb_analyst`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_credit_cards TO `rb_analyst`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_customer_accounts TO `rb_analyst`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_loan_applications TO `rb_analyst`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_transactions TO `rb_analyst`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_ssn TO `rb_manager`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_email TO `rb_manager`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_phone TO `rb_manager`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_income TO `rb_manager`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_credit_score TO `rb_manager`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_credit_cards_card_number TO `rb_manager`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_branch_performance TO `rb_manager`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_credit_cards TO `rb_manager`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_customer_accounts TO `rb_manager`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_loan_applications TO `rb_manager`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_transactions TO `rb_manager`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `svc-aml-engine`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `svc-aml-engine`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `svc-aml-engine`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary TO `svc-aml-engine`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code TO `svc-aml-engine`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id TO `svc-aml-engine`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `svc-aml-engine`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip TO `svc-aml-engine`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `svc-aml-engine`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `svc-aml-engine`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `svc-etl-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `svc-etl-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `svc-etl-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary TO `svc-etl-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code TO `svc-etl-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id TO `svc-etl-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `svc-etl-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip TO `svc-etl-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `svc-etl-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `svc-etl-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `svc-rpt-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `svc-rpt-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `svc-rpt-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary TO `svc-rpt-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code TO `svc-rpt-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id TO `svc-rpt-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `svc-rpt-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip TO `svc-rpt-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `svc-rpt-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `svc-rpt-finance-prod`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_ssn TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_email TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_phone TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_income TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_credit_score TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_credit_cards_card_number TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_branch_performance TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_credit_cards TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_customer_accounts TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_loan_applications TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_transactions TO `team_analytics`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_ssn TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_email TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_phone TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_income TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_credit_score TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_credit_cards_card_number TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_branch_performance TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_credit_cards TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_customer_accounts TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_loan_applications TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_transactions TO `team_compliance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_corp_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_corp_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_corp_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary TO `team_corp_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code TO `team_corp_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id TO `team_corp_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `team_corp_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip TO `team_corp_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `team_corp_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `team_corp_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_data_eng`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_data_eng`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_data_eng`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary TO `team_data_eng`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code TO `team_data_eng`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id TO `team_data_eng`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `team_data_eng`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip TO `team_data_eng`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `team_data_eng`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `team_data_eng`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `team_finance`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_operations`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_operations`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_operations`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary TO `team_operations`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code TO `team_operations`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id TO `team_operations`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `team_operations`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip TO `team_operations`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `team_operations`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `team_operations`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_ssn TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_email TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_customer_accounts_phone TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_income TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_loan_applications_credit_score TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.mask_team01_retail_banking_credit_cards_card_number TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_branch_performance TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_credit_cards TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_customer_accounts TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_loan_applications TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.team01_retail_banking.rls_team01_retail_banking_transactions TO `team_retail_banking`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_sales`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_sales`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_sales`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary TO `team_sales`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code TO `team_sales`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id TO `team_sales`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `team_sales`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip TO `team_sales`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `team_sales`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `team_sales`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_treasury`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_treasury`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_treasury`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary TO `team_treasury`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code TO `team_treasury`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id TO `team_treasury`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `team_treasury`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip TO `team_treasury`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `team_treasury`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `team_treasury`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_account_number TO `team_wealth_mgmt`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_tax_id TO `team_wealth_mgmt`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_transactions_amount TO `team_wealth_mgmt`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_beneficiary TO `team_wealth_mgmt`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_swift_code TO `team_wealth_mgmt`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_transfer_id TO `team_wealth_mgmt`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_wire_transfers_amount TO `team_wealth_mgmt`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.mask_finance_db_bond_positions_cusip TO `team_wealth_mgmt`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_transactions TO `team_wealth_mgmt`;
GRANT EXECUTE ON FUNCTION stable_classic_tz_catalog.finance_db.rls_finance_db_wire_transfers TO `team_wealth_mgmt`;

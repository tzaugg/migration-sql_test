-- ==========================================================
-- SUGGESTED SCHEMA-LEVEL GRANTS (coalesced from table-level)
-- ADVISORY / NON-APPLIED — every GRANT below is commented out.
-- A reviewer accepts a recommendation by UNCOMMENTING its GRANT,
-- after confirming the over-grant delta is acceptable.
--
-- 'known tables' = tables Ranger has a policy on for the schema,
-- not the live metastore. Uncommenting a REVIEW/RISKY grant will
-- expose the listed over-grant delta tables to the principal.
-- Generated: 2026-07-22 15:36:26
-- ==========================================================

-- --------------------------------------------------------
-- TIER: RISKY  (low coverage — probably keep 1:1, uncomment only if intended)
-- --------------------------------------------------------

-- stable_classic_tz_catalog.finance_db | `svc-aml-engine` | SELECT
--   collapses 3 table grant(s) -> 1 schema grant
--   coverage: 3/6 known tables (50.0%)
--   over-grant delta: +3 newly accessible: bond_positions, fx_positions, wire_transfers
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.finance_db TO `svc-aml-engine`;

-- stable_classic_tz_catalog.finance_db | `team_finance` | SELECT
--   collapses 3 table grant(s) -> 1 schema grant
--   coverage: 3/6 known tables (50.0%)
--   over-grant delta: +3 newly accessible: accounts, bond_positions, employees
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_finance`;

-- stable_classic_tz_catalog.finance_db | `team_treasury` | SELECT
--   collapses 2 table grant(s) -> 1 schema grant
--   coverage: 2/6 known tables (33.3%)
--   over-grant delta: +4 newly accessible: accounts, employees, transactions, wire_transfers
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_treasury`;

-- stable_classic_tz_catalog.finance_db | `team_wealth_mgmt` | SELECT
--   collapses 2 table grant(s) -> 1 schema grant
--   coverage: 2/6 known tables (33.3%)
--   over-grant delta: +4 newly accessible: accounts, employees, transactions, wire_transfers
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.finance_db TO `team_wealth_mgmt`;

-- stable_classic_tz_catalog.hr_db | `svc-aml-engine` | SELECT
--   collapses 3 table grant(s) -> 1 schema grant
--   coverage: 3/6 known tables (50.0%)
--   over-grant delta: +3 newly accessible: headcount, org_chart, payroll
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.hr_db TO `svc-aml-engine`;

-- stable_classic_tz_catalog.hr_db | `team_hr` | SELECT
--   collapses 4 table grant(s) -> 1 schema grant
--   coverage: 4/6 known tables (66.7%)
--   over-grant delta: +2 newly accessible: accounts, transactions
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.hr_db TO `team_hr`;

-- stable_classic_tz_catalog.sales_db | `svc-aml-engine` | SELECT
--   collapses 3 table grant(s) -> 1 schema grant
--   coverage: 3/7 known tables (42.9%)
--   over-grant delta: +4 newly accessible: customer_profiles, leads, opportunities, product_holdings
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.sales_db TO `svc-aml-engine`;

-- stable_classic_tz_catalog.sales_db | `svc-crm-prod` | MODIFY
--   collapses 2 table grant(s) -> 1 schema grant
--   coverage: 2/7 known tables (28.6%)
--   over-grant delta: +5 newly accessible: accounts, customer_profiles, employees, product_holdings, transactions
-- GRANT MODIFY ON SCHEMA stable_classic_tz_catalog.sales_db TO `svc-crm-prod`;

-- stable_classic_tz_catalog.sales_db | `svc-crm-prod` | SELECT
--   collapses 2 table grant(s) -> 1 schema grant
--   coverage: 2/7 known tables (28.6%)
--   over-grant delta: +5 newly accessible: accounts, customer_profiles, employees, product_holdings, transactions
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.sales_db TO `svc-crm-prod`;

-- stable_classic_tz_catalog.sales_db | `team_corp_banking` | MODIFY
--   collapses 2 table grant(s) -> 1 schema grant
--   coverage: 2/7 known tables (28.6%)
--   over-grant delta: +5 newly accessible: accounts, customer_profiles, employees, product_holdings, transactions
-- GRANT MODIFY ON SCHEMA stable_classic_tz_catalog.sales_db TO `team_corp_banking`;

-- stable_classic_tz_catalog.sales_db | `team_corp_banking` | SELECT
--   collapses 5 table grant(s) -> 1 schema grant
--   coverage: 5/7 known tables (71.4%)
--   over-grant delta: +2 newly accessible: employees, transactions
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.sales_db TO `team_corp_banking`;

-- stable_classic_tz_catalog.sales_db | `team_retail_banking` | MODIFY
--   collapses 2 table grant(s) -> 1 schema grant
--   coverage: 2/7 known tables (28.6%)
--   over-grant delta: +5 newly accessible: accounts, customer_profiles, employees, product_holdings, transactions
-- GRANT MODIFY ON SCHEMA stable_classic_tz_catalog.sales_db TO `team_retail_banking`;

-- stable_classic_tz_catalog.sales_db | `team_retail_banking` | SELECT
--   collapses 5 table grant(s) -> 1 schema grant
--   coverage: 5/7 known tables (71.4%)
--   over-grant delta: +2 newly accessible: employees, transactions
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.sales_db TO `team_retail_banking`;

-- stable_classic_tz_catalog.sales_db | `team_sales` | SELECT
--   collapses 3 table grant(s) -> 1 schema grant
--   coverage: 3/7 known tables (42.9%)
--   over-grant delta: +4 newly accessible: employees, leads, opportunities, transactions
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.sales_db TO `team_sales`;

-- stable_classic_tz_catalog.sales_db | `team_wealth_mgmt` | SELECT
--   collapses 3 table grant(s) -> 1 schema grant
--   coverage: 3/7 known tables (42.9%)
--   over-grant delta: +4 newly accessible: employees, leads, opportunities, transactions
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.sales_db TO `team_wealth_mgmt`;

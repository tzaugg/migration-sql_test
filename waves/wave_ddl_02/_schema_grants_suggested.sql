-- ==========================================================
-- SUGGESTED SCHEMA-LEVEL GRANTS (coalesced from table-level)
-- ADVISORY / NON-APPLIED — every GRANT below is commented out.
-- A reviewer accepts a recommendation by UNCOMMENTING its GRANT,
-- after confirming the over-grant delta is acceptable.
--
-- 'known tables' = tables Ranger has a policy on for the schema,
-- not the live metastore. Uncommenting a REVIEW/RISKY grant will
-- expose the listed over-grant delta tables to the principal.
-- Generated: 2026-07-22 13:47:25
-- ==========================================================

-- --------------------------------------------------------
-- TIER: SAFE  (principal already holds every known table — no new exposure)
-- --------------------------------------------------------

-- stable_classic_tz_catalog.hr_db | `svc-aml-engine` | SELECT
--   collapses 3 table grant(s) -> 1 schema grant
--   coverage: 3/3 known tables (100.0%)
--   over-grant delta: none
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.hr_db TO `svc-aml-engine`;

-- stable_classic_tz_catalog.hr_db | `team_compliance` | SELECT
--   collapses 3 table grant(s) -> 1 schema grant
--   coverage: 3/3 known tables (100.0%)
--   over-grant delta: none
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.hr_db TO `team_compliance`;

-- stable_classic_tz_catalog.sales_db | `svc-aml-engine` | SELECT
--   collapses 3 table grant(s) -> 1 schema grant
--   coverage: 3/3 known tables (100.0%)
--   over-grant delta: none
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.sales_db TO `svc-aml-engine`;

-- stable_classic_tz_catalog.sales_db | `team_compliance` | SELECT
--   collapses 3 table grant(s) -> 1 schema grant
--   coverage: 3/3 known tables (100.0%)
--   over-grant delta: none
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.sales_db TO `team_compliance`;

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

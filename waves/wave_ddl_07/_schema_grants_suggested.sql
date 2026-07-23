-- ==========================================================
-- SUGGESTED SCHEMA-LEVEL GRANTS (coalesced from table-level)
-- ADVISORY / NON-APPLIED — every GRANT below is commented out.
-- A reviewer accepts a recommendation by UNCOMMENTING its GRANT,
-- after confirming the over-grant delta is acceptable.
--
-- !! CAVEAT — READ BEFORE UNCOMMENTING A 'SAFE' GRANT:
--   Denominator is RANGER-ONLY and may under-count. 'Known tables' counts
--   only tables that appear in an in-scope Ranger policy; tables that exist
--   in the live metastore with no Ranger policy are invisible here. Coverage
--   can therefore be over-stated and a SAFE tier can be a FALSE SAFE (a real
--   over-grant hidden). Treat SAFE as PROVISIONAL until a live-metastore
--   cross-check (--metastore-crosscheck, not yet implemented) confirms the
--   denominator.
-- Generated: 2026-07-23 19:39:45
-- ==========================================================

-- --------------------------------------------------------
-- TIER: SAFE  (no over-grant vs Ranger-known tables — PROVISIONAL, see caveat)
--   NOTE: 'SAFE' = no over-grant among RANGER-KNOWN tables only; not verified against the live metastore.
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

-- stable_classic_tz_catalog.finance | `f47ac10b-58cc-4372-a567-0e02b2c3d479` | SELECT
--   collapses 3 table grant(s) -> 1 schema grant
--   coverage: 3/6 known tables (50.0%)
--   over-grant delta: +3 newly accessible: accounts, bond_positions, employees
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.finance TO `f47ac10b-58cc-4372-a567-0e02b2c3d479`;

-- stable_classic_tz_catalog.finance | `svc-aml-engine` | SELECT
--   collapses 3 table grant(s) -> 1 schema grant
--   coverage: 3/6 known tables (50.0%)
--   over-grant delta: +3 newly accessible: bond_positions, fx_positions, wire_transfers
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.finance TO `svc-aml-engine`;

-- stable_classic_tz_catalog.finance | `team_treasury` | SELECT
--   collapses 2 table grant(s) -> 1 schema grant
--   coverage: 2/6 known tables (33.3%)
--   over-grant delta: +4 newly accessible: accounts, employees, transactions, wire_transfers
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.finance TO `team_treasury`;

-- stable_classic_tz_catalog.finance | `team_wealth_mgmt` | SELECT
--   collapses 2 table grant(s) -> 1 schema grant
--   coverage: 2/6 known tables (33.3%)
--   over-grant delta: +4 newly accessible: accounts, employees, transactions, wire_transfers
-- GRANT SELECT ON SCHEMA stable_classic_tz_catalog.finance TO `team_wealth_mgmt`;

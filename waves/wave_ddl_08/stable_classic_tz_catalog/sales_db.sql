-- ============================================================
-- sales_db -> stable_classic_tz_catalog.sales_db
-- Generated: 2026-07-23 20:02:56
-- Policies: 1 grants, 0 masks, 0 row filters, 0 deny/revoke
-- ============================================================

-- GRANTS
-- ----------------------------------------------------------
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.transactions TO `svc-aml-engine`;  -- citi_aml_investigations
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.transactions TO `team_compliance`;  -- citi_aml_investigations
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.accounts TO `svc-aml-engine`;  -- citi_aml_investigations
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.accounts TO `team_compliance`;  -- citi_aml_investigations
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.employees TO `svc-aml-engine`;  -- citi_aml_investigations
GRANT SELECT ON TABLE stable_classic_tz_catalog.sales_db.employees TO `team_compliance`;  -- citi_aml_investigations

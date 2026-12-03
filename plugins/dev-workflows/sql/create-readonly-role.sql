-- Run as the owner of the application tables.
-- Usage: psql "<admin-dsn>" -f create-readonly-role.sql
-- Then set the password interactively: \password mcp_readonly
CREATE ROLE mcp_readonly LOGIN;
GRANT USAGE ON SCHEMA public TO mcp_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO mcp_readonly;
-- Covers tables created later by the role running this script
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO mcp_readonly;
ALTER ROLE mcp_readonly SET default_transaction_read_only = on;

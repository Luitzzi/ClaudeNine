---
name: setup
description: Guides the user through setting up the dev-workflows plugin and verifies the read-only Postgres access. Use after installing the plugin or when the database connection fails.
disable-model-invocation: true
---

# Setup

Guide the user one step at a time. Reply in the user's language.

## Rules
- Never ask for passwords or connection strings in the chat.
- Never print `.env` or the value of `DB_MCP_DSN`.
- Ask before running anything that changes the database.
- Use development databases only.

## 1. Explain (good to know)
- Query results are sent to the model. Do not connect data containing real personal information.
- Access is limited by a read-only database role and DBHub's read-only mode (100 rows, 15 s timeout).
- Skills: `/dev-workflows:implement-feature`, `/dev-workflows:fix-bug`. Agent: `dev-workflows:reviewer`.

## 2. Prerequisites
Check `node --version`, `npx --version`, `psql --version`. Report what is missing.

## 3. Database role
Show `${CLAUDE_PLUGIN_ROOT}/sql/create-readonly-role.sql`. The user runs it in their own terminal and sets the password with `\password mcp_readonly`.

## 4. Credentials
The user adds this line to the project's `.env` (or exports it in their shell):

    DB_MCP_DSN=postgres://mcp_readonly:<password>@localhost:5432/<database>?sslmode=disable

- Special characters in the password must be URL-encoded.
- `sslmode=disable` is for local databases only.
- Verify `.env` is ignored: `git check-ignore .env`.
- The variable must be in the environment that starts Claude Code. With mise (`_.file = ".env"`), restart from an activated shell in the project.
- Check presence without printing it: `test -n "$DB_MCP_DSN" && echo set || echo missing`.
- If missing, stop and have the user restart Claude Code.

## 5. Verify
1. The database is running (use the command from the project's AGENTS.md).
2. The user runs `/mcp`: the `postgres` server must be connected.
3. List tables with the `search_objects` tool.
4. Run with `execute_sql`:

       SELECT current_user, current_setting('transaction_read_only') AS read_only;

   Expected: `mcp_readonly`, `on`.
5. Must return no rows:

       SELECT schemaname, tablename FROM pg_tables
       WHERE schemaname = 'public'
       AND has_table_privilege(format('%I.%I', schemaname, tablename), 'INSERT,UPDATE,DELETE,TRUNCATE');

If the user is not `mcp_readonly` or step 5 returns rows, report setup as failed.

## 6. GitHub CLI
1. `gh --version`. If missing, install it (e.g. via the project's mise.toml).
2. The user logs in in their own terminal: `gh auth login` (or `! gh auth login` in Claude Code). Never handle tokens in the chat.
3. Verify with `gh auth status` and `gh repo view --json nameWithOwner`.

## 7. Report
List each check as passed or failed, with the next action for failures.

## Troubleshooting
- Server fails to start: variable missing, or npm registry not reachable.
- Authentication failed: password or URL encoding.
- Connection refused: database not running or wrong port.
- Permission denied on new tables: they were created by another role than the one that set the default privileges.

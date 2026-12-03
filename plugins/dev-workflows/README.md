    # dev-workflows

Workflows for features and bugfixes, a read-only reviewer agent and read-only Postgres access through DBHub.

## Setup
Requires Node.js and psql. Install the plugin, then run `/dev-workflows:setup`.
The setup explains how to create the read-only database role and where to set `DB_MCP_DSN`.
Query results are sent to the model, so use development data only.

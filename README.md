# ClaudeNine

Personal Claude Code plugin marketplace. Currently contains one plugin:

## dev-workflows

Generic development workflows for Claude Code. Project specific rules stay in the project:
the plugin reads the project's `AGENTS.md`, its linked conventions and its "Checks" sections.

| Component                         | Type  | Purpose                                                            |
|-----------------------------------|-------|--------------------------------------------------------------------|
| `/dev-workflows:implement-feature`| Skill | Plan → implement → test → checks → review                          |
| `/dev-workflows:fix-bug`          | Skill | Reproduce → failing test → root cause fix → checks → review        |
| `/dev-workflows:setup`            | Skill | Guided setup of the database access and GitHub CLI                 |
| `dev-workflows:reviewer`          | Agent | Read-only review for bugs, security issues, conventions and checks |
| `postgres`                        | MCP   | Read-only Postgres access through [DBHub](https://github.com/bytebase/dbhub) |

## Requirements

- Claude Code
- Node.js (`npx`) and `psql` for the database access
- [GitHub CLI](https://cli.github.com/) (`gh`) for GitHub access
- A project `AGENTS.md` that links its conventions and defines a `## Checks` section

## Install

In Claude Code:

```
/plugin marketplace add Luitzzi/ClaudeNine
/plugin install dev-workflows@ClaudeNine
```

Then restart Claude Code and run:

```
/dev-workflows:setup
```

The setup guides you through creating the read-only database role, setting `DB_MCP_DSN`
and logging in to GitHub.

### Enable for a whole project

Add this to the project's `.claude/settings.json`, so team members are asked to install the plugin
when they trust the project folder:

```json
{
  "extraKnownMarketplaces": {
    "ClaudeNine": { "source": { "source": "github", "repo": "Luitzzi/ClaudeNine" } }
  },
  "enabledPlugins": { "dev-workflows@ClaudeNine": true }
}
```

### Update

```
/plugin marketplace update ClaudeNine
```

## Security

- Database query results are sent to the model. Connect development databases only.
- The database role and DBHub are both read-only (max. 100 rows, 15 s timeout).
- Never paste passwords, connection strings or tokens into the chat.

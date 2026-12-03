---
name: implement-feature
description: Workflow for implementing a new feature from plan to review. Use when the user asks to build or extend functionality.
---

1. Read the conventions linked in AGENTS.md for the areas you will change.
2. Clarify open requirements, then present a short plan and wait for approval.
3. Implement following the existing patterns.
4. Add tests. Update the docs only if a convention or documented behavior changed.
5. Run the "Checks" of the AGENTS.md files of all changed areas. Fix failures until they pass.
6. Have the `dev-workflows:reviewer` agent review the change. Pass the changed files, the diff and the check results. Address the findings.

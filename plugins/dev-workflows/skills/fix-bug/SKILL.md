---
name: fix-bug
description: Workflow for fixing a bug with a reproducing test. Use when the user reports a bug, error or failing behavior.
---

1. Read the conventions linked in AGENTS.md for the areas you will change.
2. Reproduce the bug. If impossible, say so and ask for details.
3. Write a failing test if the project has a test setup.
4. Find the root cause, then make the smallest fix.
5. Run the "Checks" of the AGENTS.md files of all changed areas. Fix failures until they pass.
6. For non-trivial fixes, have the `dev-workflows:reviewer` agent review the change. Pass the changed files, the diff and the check results.
7. Report cause, fix, check results and what was not verified.

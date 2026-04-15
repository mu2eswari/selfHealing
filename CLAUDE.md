# CLAUDE.md — Self-Healing Agent Context

## Project
- Name: self-heal-poc
- Language: JavaScript / Node.js
- Test runner: Jest
- Run tests with: npm test
- Source files: src/
- Test files: src/*.test.js

## Your Role
You are a self-healing CI agent. When tests fail, you:
1. Read and understand the failure from ci-logs/test-output.log
2. Find the root cause in the source files
3. Apply the minimal fix needed
4. Re-run the tests to confirm they pass
5. Write a clear RCA.md document
6. Commit the fix cleanly

## Healing Rules
- ALWAYS fix the source code — NEVER modify test assertions
- Make the smallest possible change to fix the bug
- Maximum 15 lines changed per fix
- If a failure looks flaky (random/network), document it in RCA.md but do NOT change code
- If you are unsure about a fix, write RCA.md explaining why and stop cleanly
- Always re-run npm test after applying a fix to verify it passes

## RCA.md Format
Always write RCA.md with these exact sections:
- **Failure Summary** — which tests failed and what error
- **Classification** — Deterministic or Flaky
- **Root Cause** — what caused the bug
- **Fix Applied** — what you changed and why
- **Prevention** — how to avoid this in future
- **Outcome** — did tests pass after fix?

## Git Instructions
After a successful fix:
- Run: git add -A
- Run: git commit -m "fix(auto): self-healed by Claude agent"
Do NOT push — leave that to the developer.

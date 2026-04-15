# Self-Healing CI Agent — POC

A proof-of-concept that uses **Claude Code + AWS Bedrock** to automatically detect, diagnose, and fix failing tests on a feature branch — then commits the fix with a Root Cause Analysis document.

---

## What This Does

```
Run Tests → Fail → Claude Agent Wakes Up
→ Reads Logs → Classifies Failure → Fixes Code
→ Re-runs Tests → Writes RCA.md → Git Commit
```

---

## Prerequisites

- Node.js 18+
- Claude Code installed: `npm install -g @anthropic-ai/claude-code`
- AWS Bedrock configured with Claude access
- Environment variables set:

```bash
export CLAUDE_CODE_USE_BEDROCK=1
export AWS_REGION=us-east-1
export ANTHROPIC_MODEL=us.anthropic.claude-sonnet-4-6-20250514-v1:0
```

---

## Setup

```bash
# 1. Clone this repo
git clone https://github.com/YOUR_USERNAME/self-heal-poc.git
cd self-heal-poc

# 2. Install dependencies
npm install

# 3. Make scripts executable
chmod +x heal.sh reset.sh
```

---

## Run the POC

```bash
# Step 1: Run the healing agent (tests will fail, Claude will fix them)
./heal.sh

# Step 2: Push the fix to GitHub
git push

# Step 3: Check GitHub → Commits to see the auto-fix + RCA.md
```

---

## Run Again (Demo Reset)

```bash
# Break the code again for another demo
./reset.sh

# Run the healer again
./heal.sh
git push
```

---

## Files

| File | Purpose |
|------|---------|
| `src/calculator.js` | Source code (contains the bug) |
| `src/calculator.test.js` | Test suite |
| `CLAUDE.md` | Instructions for the Claude agent |
| `heal.sh` | Main healing loop script |
| `reset.sh` | Resets code to broken state for demo |
| `RCA.md` | Auto-generated root cause analysis (after healing) |
| `ci-logs/test-output.log` | Captured test failure log |

---

## Expected Output on GitHub

After running `./heal.sh && git push`, your GitHub repo will show:
- ✅ A commit: `fix(auto): self-healed by Claude agent`
- ✅ `src/calculator.js` — fixed
- ✅ `RCA.md` — root cause document written by Claude

---

## Built With

- [Claude Code](https://code.claude.com) — AI coding agent
- [AWS Bedrock](https://aws.amazon.com/bedrock/) — Claude model hosting
- [Jest](https://jestjs.io/) — JavaScript test runner

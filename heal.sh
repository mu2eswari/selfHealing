#!/bin/bash
# heal.sh — Self-Healing CI Agent Script
# Runs tests, detects failures, calls Claude to fix them
# Usage: ./heal.sh

set -e

echo ""
echo "============================================"
echo "   SELF-HEALING CI AGENT — POC"
echo "   Powered by Claude Code + AWS Bedrock"
echo "============================================"
echo ""

# Create logs directory
mkdir -p ci-logs

# Step 1: Run the tests and capture output
echo "▶  Step 1: Running test suite..."
echo ""

npm test 2>&1 | tee ci-logs/test-output.log
TEST_EXIT=${PIPESTATUS[0]}

echo ""

# Step 2: Check if tests passed
if [ $TEST_EXIT -eq 0 ]; then
  echo "✅ All tests passed! No healing needed."
  echo ""
  exit 0
fi

# Step 3: Tests failed — start the healing agent
echo "❌ Test failures detected."
echo "🤖 Starting Claude self-healing agent..."
echo ""

# Step 4: Call Claude Code to diagnose and fix
claude -p "
  You are a self-healing CI agent. Tests have failed on this branch.

  STEP 1: Read the failure log at ./ci-logs/test-output.log
  STEP 2: Read the relevant source files in ./src/ to understand the code
  STEP 3: Classify each failure:
    - Deterministic = logic bug, wrong operator, bad config, missing value
    - Flaky = random/network/timing issue
  STEP 4: For DETERMINISTIC failures only — apply the minimal fix to source code
  STEP 5: Run 'npm test' to verify your fix works
  STEP 6: Write RCA.md with these sections:
    ## Failure Summary
    ## Classification (Deterministic / Flaky)
    ## Root Cause
    ## Fix Applied
    ## Prevention
    ## Outcome
  STEP 7: Run 'git add -A' then 'git commit -m \"fix(auto): self-healed by Claude agent\"'

  IMPORTANT RULES:
  - Never modify test files or test assertions
  - Fix source code only
  - If unsure, write RCA.md explaining why and stop cleanly
  - Maximum 15 lines changed
" --allowedTools "Read,Write,Bash" --permission-mode acceptEdits

echo ""
echo "============================================"
echo "✅ Healing agent finished."
echo "   Check RCA.md for the full diagnosis."
echo "   Run 'git log --oneline -3' to see commit."
echo "   Run 'git push' to push to GitHub."
echo "============================================"
echo ""

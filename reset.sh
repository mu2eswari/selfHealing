#!/bin/bash
# reset.sh — Resets the POC back to broken state for demo
# Use this to run the demo again from scratch

echo ""
echo "🔄 Resetting POC to broken state for demo..."

# Re-introduce the bug
cat > src/calculator.js << 'EOF'
// calculator.js - Source file with intentional bug for POC demo

function add(a, b) {
  return a - b; // BUG: should be a + b
}

function subtract(a, b) {
  return a - b;
}

function multiply(a, b) {
  return a * b;
}

function divide(a, b) {
  if (b === 0) throw new Error("Cannot divide by zero");
  return a / b;
}

module.exports = { add, subtract, multiply, divide };
EOF

# Clear old logs and RCA
rm -f ci-logs/test-output.log
rm -f RCA.md

echo "✅ Reset complete. Code is broken again."
echo "   Run './heal.sh' to start the healing loop."
echo ""

#!/bin/bash
set -e

echo "ShopSavvy Homebrew Tap Tests"
echo "============================="
echo "Running structural checks..."
echo ""

echo "Checking required files..."
REQUIRED="Formula/shopsavvy.rb README.md"
MISSING=0
for f in $REQUIRED; do
  if [ ! -f "$f" ]; then
    echo "  Missing: $f"
    MISSING=$((MISSING + 1))
  fi
done
if [ $MISSING -eq 0 ]; then
  echo "  All required files present"
else
  echo "  $MISSING required files missing"
  exit 1
fi

echo "Checking formula structure..."
if grep -q "class Shopsavvy < Formula" Formula/shopsavvy.rb; then
  echo "  Formula class found"
else
  echo "  Formula class missing"
  exit 1
fi

if grep -q "shopsavvy-cli" Formula/shopsavvy.rb; then
  echo "  References shopsavvy-cli"
else
  echo "  Does not reference shopsavvy-cli"
  exit 1
fi

if grep -q 'depends_on' Formula/shopsavvy.rb; then
  echo "  Has dependencies"
else
  echo "  Missing dependencies"
  exit 1
fi

echo ""
echo "All unit checks passed"

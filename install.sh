#!/bin/bash
# Pi Agent Setup Script for Mac
# Works with Claude Pro/Max subscription — no API key needed!

set -e

echo ""
echo "🤖 Pi Agent Setup for Mac"
echo "=========================="
echo ""

# Check if pi is installed
if ! command -v pi &> /dev/null; then
    echo "📦 Installing pi..."
    npm install -g @mariozechner/pi-coding-agent
    echo "✅ Pi installed!"
    echo ""
fi

# Create directories
mkdir -p ~/.pi/agent/agents

# Copy files
echo "📁 Installing agent config files..."
cp .pi/agent/settings.json ~/.pi/agent/settings.json
cp .pi/agent/AGENTS.md ~/.pi/agent/AGENTS.md
cp .pi/agent/agents/scout.md ~/.pi/agent/agents/scout.md
cp .pi/agent/agents/coder.md ~/.pi/agent/agents/coder.md
cp .pi/agent/agents/analyst.md ~/.pi/agent/agents/analyst.md
cp .pi/agent/agents/reviewer.md ~/.pi/agent/agents/reviewer.md

echo ""
echo "✅ Done! Files installed to ~/.pi/agent/"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🚀 NEXT STEPS:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "  1. Run pi:"
echo "     pi"
echo ""
echo "  2. Inside pi, type:"
echo "     /login"
echo ""
echo "  3. Select: Claude Pro/Max"
echo "     (A browser will open — log in with your Claude account)"
echo ""
echo "  4. You're done! Start coding 🎉"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Agents installed:"
echo "  scout    — fast recon (Haiku model)"
echo "  coder    — write/edit code (auto model)"
echo "  analyst  — deep analysis (auto model)"
echo "  reviewer — code review (auto model)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

#!/bin/bash
# Gemini Bug Bounty — Installer for Gemini CLI

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}=============================================${NC}"
echo -e "${BLUE}  Gemini Bug Bounty — Setup for Gemini CLI   ${NC}"
echo -e "${BLUE}=============================================${NC}"

# Create Gemini CLI directories
mkdir -p .gemini/skills
mkdir -p .gemini/commands

echo -e "\n[*] Migrating skills to .gemini/skills/..."
for skill_dir in skills/*/; do
    skill_name=$(basename "$skill_dir")
    mkdir -p ".gemini/skills/${skill_name}"
    cp "${skill_dir}SKILL.md" ".gemini/skills/${skill_name}/SKILL.md"
    echo -e "  ${GREEN}✓${NC} Migrated skill: ${skill_name}"
done

echo -e "\n[*] Converting commands to .gemini/commands/*.toml..."
for cmd_file in commands/*.md; do
    cmd_name=$(basename "$cmd_file" .md)
    # Extract description from frontmatter or first line
    description=$(grep "description:" "$cmd_file" | head -n 1 | sed 's/description: //')
    if [ -z "$description" ]; then
        description="Run ${cmd_name} workflow"
    fi
    
    # Create TOML file
    echo "description = \"${description}\"" > ".gemini/commands/${cmd_name}.toml"
    echo "prompt = \"\"\"" >> ".gemini/commands/${cmd_name}.toml"
    cat "$cmd_file" >> ".gemini/commands/${cmd_name}.toml"
    echo "\"\"\"" >> ".gemini/commands/${cmd_name}.toml"
    
    echo -e "  ${GREEN}✓${NC} Converted command: ${cmd_name}"
done

echo -e "\n[*] Setting up HackerOne MCP tool..."
mkdir -p .gemini/tools
cat <<EOF > .gemini/commands/h1.toml
description = "HackerOne public intel (search, stats, policy)"
prompt = """
Use the HackerOne MCP tools to gather intelligence on a program or search for disclosed reports.
Example: /h1:stats shopify
Example: /h1:search ssrf
Example: /h1:policy shopify
"""
EOF

echo -e "\n[*] Verification..."
if [ -f "GEMINI.md" ]; then
    echo -e "  ${GREEN}✓${NC} GEMINI.md exists"
fi
if [ -f "brain.py" ]; then
    echo -e "  ${GREEN}✓${NC} brain.py (Gemini-ready) exists"
fi

echo -e "\n${GREEN}Done!${NC} Gemini Bug Bounty is ready."
echo -e "To start hunting, use Gemini CLI in this directory:"
echo -e "  ${BLUE}gemini${NC}"
echo -e "\nThen you can use commands like:"
echo -e "  ${BLUE}/recon target.com${NC}"
echo -e "  ${BLUE}/hunt target.com${NC}"
echo -e "\nMake sure your ${BLUE}GOOGLE_API_KEY${NC} is set in your environment."
echo -e "${BLUE}=============================================${NC}"

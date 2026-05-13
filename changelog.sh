#!/bin/bash

set -e

echo "🔄 Generating CHANGELOG from git history..."

LAST_TAG=$(git describe --tags --abbrev=0 2>/dev/null || git rev-list --max-parents=0 HEAD)
VERSION=""
if [ -f "package.json" ]; then
    VERSION=$(grep -o '"version": *"[^"]*"' package.json | sed 's/"version": "\(.*\)"/\1/')
fi

cat > CHANGELOG.md <<'EOF'
# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

EOF

CURRENT_DATE=$(date +"%Y-%m-%d")
cat >> CHANGELOG.md <<EOF
## [${VERSION:-Unreleased}] - ${CURRENT_DATE}

EOF

declare -A categories=(
    ["Added"]="feat|feature|add|create|new"
    ["Fixed"]="fix|bug|bugfix|hotfix|correct"
    ["Changed"]="change|update|improve|refactor|modify"
    ["Removed"]="remove|delete|drop|deprecate"
)

for category in "${!categories[@]}"; do
    pattern="${categories[$category]}"
    commits=$(git log "$LAST_TAG"..HEAD --oneline --grep="$pattern" -i 2>/dev/null | head -20)
    
    if [ -n "$commits" ]; then
        echo "- $category" >> CHANGELOG.md
        echo "$commits" | while read -r commit; do
            hash=$(echo "$commit" | awk '{print $1}')
            message=$(echo "$commit" | cut -d' ' -f2-)
            echo "  - $message ($hash)" >> CHANGELOG.md
        done
        echo "" >> CHANGELOG.md
    fi
done

echo "✅ CHANGELOG.md generated successfully!"

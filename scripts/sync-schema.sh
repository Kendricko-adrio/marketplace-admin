#!/bin/bash
# ═══════════════════════════════════════════════════════════════
# sync-schema.sh — Pull latest schema from marketplace-db
# ═══════════════════════════════════════════════════════════════
#
# USAGE:
#   From admin repo:  bash ../sync-schema.sh
#   From store repo:  bash ../sync-schema.sh
#
# This script detects which repo you're in and pulls the
# latest marketplace-db schema via git subtree.
#
# Prerequisites:
#   - You must have committed your local changes first
#   - marketplace-db repo must be committed and pushed (or local)
# ═══════════════════════════════════════════════════════════════

set -e

# Detect current repo
REPO_NAME=$(basename "$(git rev-parse --show-toplevel)")
DB_REPO_PATH="${HOME}/marketplace-db"

if [ "$REPO_NAME" = "marketplace-admin" ]; then
    PREFIX="src/db/marketplace-db"
elif [ "$REPO_NAME" = "marketplace" ]; then
    PREFIX="src/db/marketplace-db"
else
    echo "❌ Error: Must run from marketplace-admin or marketplace repo"
    exit 1
fi

echo "🔄 Syncing marketplace-db schema..."
echo "   Repo: $REPO_NAME"
echo "   Prefix: $PREFIX"
echo "   DB Source: $DB_REPO_PATH"
echo ""

# Check if db repo exists
if [ ! -d "$DB_REPO_PATH/.git" ]; then
    echo "❌ Error: marketplace-db repo not found at $DB_REPO_PATH"
    exit 1
fi

# Stash any uncommitted changes (optional — comment out if you prefer manual)
# git stash push -m "auto-stash before schema sync"

# Pull latest from marketplace-db
git subtree pull --prefix="$PREFIX" "$DB_REPO_PATH" main --squash

echo ""
echo "✅ Schema synced successfully!"
echo ""
echo "Next steps:"
echo "  1. Review changes: git status"
echo "  2. Commit: git add . && git commit -m 'sync: update schema from marketplace-db'"
echo ""

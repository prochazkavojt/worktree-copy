#!/bin/bash
# worktree-create.sh

# Použití: ./worktree-create.sh <cesta-k-novemu-worktree> <branch-name>

if [ $# -lt 2 ]; then
    echo "Použití: $0 <cesta> <branch>"
    echo "Příklad: $0 ../pov-feature feature/new-api"
    exit 1
fi

WORKTREE_PATH=$1
BRANCH_NAME=$2
MAIN_PROJECT=$(pwd)

echo "📁 Vytvářím worktree: $WORKTREE_PATH pro branch: $BRANCH_NAME"

# Vytvoř worktree
git worktree add "$WORKTREE_PATH" "$BRANCH_NAME"

if [ $? -ne 0 ]; then
    echo "❌ Chyba při vytváření worktree"
    exit 1
fi

echo "🔑 Kopíruji konfigurační soubory..."

# Zkopíruj master.key
if [ -f "$MAIN_PROJECT/config/master.key" ]; then
    cp "$MAIN_PROJECT/config/master.key" "$WORKTREE_PATH/config/"
    chmod 600 "$WORKTREE_PATH/config/master.key"
    echo "✓ master.key zkopírován"
fi

# Zkopíruj environment-specific keys pokud existují
if [ -d "$MAIN_PROJECT/config/credentials" ]; then
    mkdir -p "$WORKTREE_PATH/config/credentials"
    cp "$MAIN_PROJECT/config/credentials/"*.key "$WORKTREE_PATH/config/credentials/" 2>/dev/null
    chmod 600 "$WORKTREE_PATH/config/credentials/"*.key 2>/dev/null
    echo "✓ credentials keys zkopírovány"
fi

# Zkopíruj .env soubory pokud existují
for env_file in .env .env.local .env.development .env.development.local; do
    if [ -f "$MAIN_PROJECT/$env_file" ]; then
        cp "$MAIN_PROJECT/$env_file" "$WORKTREE_PATH/"
        echo "✓ $env_file zkopírován"
    fi
done

# Vytvoř potřebné adresáře
cd "$WORKTREE_PATH"
mkdir -p tmp/pids tmp/cache tmp/sockets log storage
echo "✓ Adresáře tmp/, log/, storage/ vytvořeny"

echo ""
echo "✅ Worktree připraven!"
echo "📂 Cesta: $WORKTREE_PATH"
echo "🌿 Branch: $BRANCH_NAME"
echo ""
echo "Pro spuštění:"
echo "  cd $WORKTREE_PATH"
echo "  bundle install"

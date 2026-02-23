#!/usr/bin/env bash
# CDK project — development environment setup script
# Idempotent: already-completed steps are skipped
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

# ANSI colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

step() { echo -e "\n${CYAN}==>${NC} $*"; }
ok()   { echo -e "  ${GREEN}✓${NC} $*"; }
skip() { echo -e "  ${YELLOW}–${NC} $* (skipped)"; }

# ─────────────────────────────────────────────
# 1. Install mise
# ─────────────────────────────────────────────
step "1. Install mise"

if command -v mise &>/dev/null; then
  skip "mise is already installed ($(mise --version))"
else
  curl https://mise.run | sh
  export PATH="$HOME/.local/bin:$PATH"
  ok "mise installed"
fi

MISE_BIN="$(command -v mise)"

# ─────────────────────────────────────────────
# 2. Activate mise (configure for login shell)
# ─────────────────────────────────────────────
step "2. Activate mise"

LOGIN_SHELL="$(basename "${SHELL:-}")"

case "$LOGIN_SHELL" in
  *zsh*)
    CONFIG_FILE="$HOME/.zshrc"
    ACTIVATION_LINE='eval "$(mise activate zsh)"'
    ACTIVATION_CHECK="mise activate zsh"
    ;;
  *bash*)
    # macOS uses ~/.bash_profile, Linux uses ~/.bashrc
    if [ -f "$HOME/.bash_profile" ]; then
      CONFIG_FILE="$HOME/.bash_profile"
    else
      CONFIG_FILE="$HOME/.bashrc"
    fi
    ACTIVATION_LINE='eval "$(mise activate bash)"'
    ACTIVATION_CHECK="mise activate bash"
    ;;
  *fish*)
    CONFIG_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/fish/config.fish"
    ACTIVATION_LINE='mise activate fish | source'
    ACTIVATION_CHECK="mise activate fish"
    ;;
  *)
    echo "  Unsupported shell: $LOGIN_SHELL"
    echo "  Please add the activation line manually."
    echo "  See: https://mise.jdx.dev/getting-started.html"
    CONFIG_FILE=""
    ;;
esac

if [ -n "${CONFIG_FILE:-}" ]; then
  # Create the file only if it does not exist (including parent directories)
  if [ ! -f "$CONFIG_FILE" ]; then
    mkdir -p "$(dirname "$CONFIG_FILE")"
    touch "$CONFIG_FILE"
  fi

  if grep -qF "$ACTIVATION_CHECK" "$CONFIG_FILE" 2>/dev/null; then
    skip "$CONFIG_FILE: activation already configured"
  else
    printf '\n# mise (dev tool version manager)\n%s\n' "$ACTIVATION_LINE" >> "$CONFIG_FILE"
    ok "Added activation to $CONFIG_FILE"
  fi
fi

# ─────────────────────────────────────────────
# 3. mise trust
# ─────────────────────────────────────────────
step "3. mise trust"
cd "$PROJECT_ROOT"
"$MISE_BIN" trust --yes
ok "mise trust done"

# ─────────────────────────────────────────────
# 4. mise install
# ─────────────────────────────────────────────
step "4. mise install"
"$MISE_BIN" install
ok "mise install done"

# ─────────────────────────────────────────────
# 5. pnpm install
# ─────────────────────────────────────────────
step "5. pnpm install"
"$MISE_BIN" exec -- pnpm install
ok "pnpm install done"

# ─────────────────────────────────────────────
# 6. prek install
# ─────────────────────────────────────────────
step "6. prek install"
"$MISE_BIN" exec -- prek install
ok "prek install done"

# ─────────────────────────────────────────────
echo ""
echo -e "${GREEN}✓ Setup complete!${NC}"
echo ""
echo "Next step: restart your shell or run:"
case "$LOGIN_SHELL" in
  bash) echo "  source ${CONFIG_FILE:-~/.bashrc}" ;;
  zsh)  echo "  source ${CONFIG_FILE:-~/.zshrc}" ;;
  fish) echo "  source ${CONFIG_FILE:-~/.config/fish/config.fish}" ;;
esac

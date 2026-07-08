#!/usr/bin/env bash
set -euo pipefail

# =============================================================================
# Agent-Dotfiles Installer
# =============================================================================
# Installs AI agent configurations (AGENTS.md, skills, configs) to the
# correct locations for OpenCode, Claude Code, Cursor, etc.
#
# Supports: Linux (including WSL), macOS
# For Windows native: use install.ps1 (PowerShell)
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/BlackBlazeXXX/Agent-Dotfiles/main/install.sh | bash
# =============================================================================

REPO="https://github.com/BlackBlazeXXX/Agent-Dotfiles.git"
CLONE_DIR="/tmp/agent-dotfiles-$(date +%s)"

# ── Colors ──────────────────────────────────────────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

info()  { echo -e "${CYAN}[INFO]${NC}  $1"; }
ok()    { echo -e "${GREEN}[OK]${NC}    $1"; }
warn()  { echo -e "${YELLOW}[WARN]${NC}  $1"; }
err()   { echo -e "${RED}[ERROR]${NC} $1"; }

# ── Detect OS ───────────────────────────────────────────────────────────────
detect_os() {
  case "$(uname -s)" in
    Linux*)   OS="linux" ;;
    Darwin*)  OS="macos" ;;
    *)        err "Unsupported OS: $(uname -s)"; exit 1 ;;
  esac
  info "Detected OS: ${OS}"
}

# ── Map config paths per OS ─────────────────────────────────────────────────
set_paths() {
  case "${OS}" in
    linux)
      OPENCODE_DIR="${HOME}/.config/opencode"
      CLAUDE_CODE_DIR="${HOME}/.claude"
      CURSOR_DIR="${HOME}/.cursor"
      ;;
    macos)
      OPENCODE_DIR="${HOME}/.config/opencode"
      CLAUDE_CODE_DIR="${HOME}/.claude"
      CURSOR_DIR="${HOME}/.cursor"
      ;;
  esac
}

# ── Check dependencies ──────────────────────────────────────────────────────
check_deps() {
  local missing=0
  for cmd in git; do
    if ! command -v "$cmd" &>/dev/null; then
      err "${cmd} is required but not installed."
      missing=1
    fi
  done
  if [ "$missing" -eq 1 ]; then
    err "Install missing dependencies and try again."
    exit 1
  fi
  ok "All dependencies satisfied"
}

# ── Clone repo ──────────────────────────────────────────────────────────────
clone_repo() {
  info "Cloning Agent-Dotfiles..."
  git clone --depth 1 "${REPO}" "${CLONE_DIR}" 2>/dev/null || {
    err "Failed to clone repository. Check your internet connection."
    exit 1
  }
  ok "Repository cloned"
}

# ── Install OpenCode config ─────────────────────────────────────────────────
install_opencode() {
  info "Installing OpenCode configuration..."

  mkdir -p "${OPENCODE_DIR}/skills"

  if [ -f "${CLONE_DIR}/opencode/AGENTS.md" ]; then
    cp "${CLONE_DIR}/opencode/AGENTS.md" "${OPENCODE_DIR}/AGENTS.md"
    ok "AGENTS.md installed ($(wc -l < "${OPENCODE_DIR}/AGENTS.md") lines)"
  fi

  if [ -f "${CLONE_DIR}/opencode/opencode.json" ]; then
    cp "${CLONE_DIR}/opencode/opencode.json" "${OPENCODE_DIR}/opencode.json"
    ok "opencode.json installed"
  fi

  if [ -f "${CLONE_DIR}/opencode/opencode.jsonc" ]; then
    cp "${CLONE_DIR}/opencode/opencode.jsonc" "${OPENCODE_DIR}/opencode.jsonc"
    ok "opencode.jsonc installed"
  fi

  # Copy skills
  if [ -d "${CLONE_DIR}/opencode/skills" ]; then
    cp -r "${CLONE_DIR}/opencode/skills/"* "${OPENCODE_DIR}/skills/"
    ok "Skills installed ($(find "${OPENCODE_DIR}/skills" -type f | wc -l) files)"
  fi

  # Handle env file
  if [ ! -f "${OPENCODE_DIR}/.env" ]; then
    if [ -f "${CLONE_DIR}/opencode/env.template" ]; then
      cp "${CLONE_DIR}/opencode/env.template" "${OPENCODE_DIR}/.env"
      warn "Created ${OPENCODE_DIR}/.env — OPEN IT and set your API key!"
    fi
  else
    ok ".env already exists, skipping"
  fi
}

# ── Install Claude Code config (placeholder) ────────────────────────────────
install_claude_code() {
  if [ -d "${CLONE_DIR}/claude-code" ]; then
    info "Installing Claude Code configuration..."
    mkdir -p "${CLAUDE_CODE_DIR}"
    cp -r "${CLONE_DIR}/claude-code/"* "${CLAUDE_CODE_DIR}/"
    ok "Claude Code config installed"
  fi
}

# ── Install Cursor config (placeholder) ─────────────────────────────────────
install_cursor() {
  if [ -d "${CLONE_DIR}/cursor" ]; then
    info "Installing Cursor configuration..."
    mkdir -p "${CURSOR_DIR}"
    cp -r "${CLONE_DIR}/cursor/"* "${CURSOR_DIR}/"
    ok "Cursor config installed"
  fi
}

# ── Verify installation ─────────────────────────────────────────────────────
verify_install() {
  local errors=0

  # Check OpenCode
  if [ ! -f "${OPENCODE_DIR}/AGENTS.md" ]; then
    err "AGENTS.md not found at ${OPENCODE_DIR}/AGENTS.md"
    errors=1
  fi
  if [ ! -f "${OPENCODE_DIR}/opencode.json" ]; then
    err "opencode.json not found at ${OPENCODE_DIR}/opencode.json"
    errors=1
  fi
  if [ ! -d "${OPENCODE_DIR}/skills" ]; then
    err "skills directory not found at ${OPENCODE_DIR}/skills"
    errors=1
  fi

  if [ "$errors" -eq 0 ]; then
    ok "Installation verified successfully!"
  else
    warn "Some files may be missing. Check the errors above."
  fi
}

# ── Cleanup ─────────────────────────────────────────────────────────────────
cleanup() {
  rm -rf "${CLONE_DIR}"
  info "Cleanup complete"
}

# ── Summary ─────────────────────────────────────────────────────────────────
print_summary() {
  echo ""
  echo -e "${GREEN}═══════════════════════════════════════════════${NC}"
  echo -e "${GREEN}  Agent-Dotfiles — Installation Complete! 🚀${NC}"
  echo -e "${GREEN}═══════════════════════════════════════════════${NC}"
  echo ""
  echo "  Installed to:"
  echo "    OpenCode:   ${OPENCODE_DIR}/"
  echo "    Skills:     ${OPENCODE_DIR}/skills/ (with gstack)"
  echo ""
  echo "  Next steps:"
  if [ ! -f "${OPENCODE_DIR}/.env" ] || [ ! -s "${OPENCODE_DIR}/.env" ]; then
    echo "    ⚠️  Edit ${OPENCODE_DIR}/.env and add your API key!"
    echo "       OPENCODE_API_KEY=your_key_here"
  fi
  echo ""
  echo "  To verify: opencode session → AI should read AGENTS.md"
  echo "───────────────────────────────────────────────"
}

# ═════════════════════════════════════════════════════════════════════════════
# MAIN
# ═════════════════════════════════════════════════════════════════════════════
main() {
  echo ""
  echo -e "${CYAN}╔═══════════════════════════════════════════╗${NC}"
  echo -e "${CYAN}║      Agent-Dotfiles Installer v1.0       ║${NC}"
  echo -e "${CYAN}╚═══════════════════════════════════════════╝${NC}"
  echo ""

  detect_os
  set_paths
  check_deps
  clone_repo
  install_opencode
  install_claude_code
  install_cursor
  verify_install
  cleanup
  print_summary
}

main "$@"

#!/usr/bin/env bash
# Install this agent configuration into a new session / machine.
#
#   ./install.sh            # auto-detect every supported agent and install
#   ./install.sh hermes     # install for one target
#   ./install.sh --link     # symlink skills instead of copying (edits track the repo)
#
# Targets: hermes, claude, codex, cursor, project
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MODE="copy"
TARGETS=()

for arg in "$@"; do
  case "$arg" in
    --link) MODE="link" ;;
    -h|--help) sed -n '2,9p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
    -*) echo "unknown flag: $arg" >&2; exit 2 ;;
    *) TARGETS+=("$arg") ;;
  esac
done

info() { printf '  %s\n' "$1"; }

place_dir() {  # src dst
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  rm -rf "$dst"
  if [ "$MODE" = "link" ]; then ln -s "$src" "$dst"; else cp -R "$src" "$dst"; fi
}

place_file() {  # src dst
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    cp "$dst" "$dst.bak.$(date +%Y%m%d%H%M%S)"
    info "backed up existing $(basename "$dst")"
  fi
  rm -f "$dst"
  if [ "$MODE" = "link" ]; then ln -s "$src" "$dst"; else cp "$src" "$dst"; fi
}

install_skills() {  # skills_root
  local root="$1" s
  for s in "$REPO_DIR"/skills/*/; do
    [ -d "$s" ] || continue
    place_dir "${s%/}" "$root/$(basename "${s%/}")"
    info "skill: $(basename "${s%/}")"
  done
}

install_hermes() {
  local home="${HERMES_HOME:-$HOME/.hermes}"
  [ -d "$home" ] || { info "skipped (no $home)"; return; }
  echo "hermes -> $home"
  install_skills "$home/skills"
  place_file "$REPO_DIR/AGENTS.md" "$home/AGENTS.md"
  info "AGENTS.md"
}

install_claude() {
  local home="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
  [ -d "$home" ] || { info "skipped (no $home)"; return; }
  echo "claude -> $home"
  install_skills "$home/skills"
  place_file "$REPO_DIR/AGENTS.md" "$home/CLAUDE.md"
  info "CLAUDE.md"
}

install_codex() {
  local home="$HOME/.codex"
  [ -d "$home" ] || { info "skipped (no $home)"; return; }
  echo "codex -> $home"
  install_skills "$home/skills"
  place_file "$REPO_DIR/AGENTS.md" "$home/AGENTS.md"
  info "AGENTS.md"
}

install_cursor() {
  local home="$HOME/.cursor"
  [ -d "$home" ] || { info "skipped (no $home)"; return; }
  echo "cursor -> $home"
  install_skills "$home/skills"
}

install_project() {  # current directory
  echo "project -> $PWD"
  install_skills "$PWD/.agents/skills"
  place_file "$REPO_DIR/AGENTS.md" "$PWD/AGENTS.md"
  info "AGENTS.md"
}

if [ ${#TARGETS[@]} -eq 0 ]; then
  TARGETS=(hermes claude codex cursor)
fi

for t in "${TARGETS[@]}"; do
  case "$t" in
    hermes)  install_hermes ;;
    claude)  install_claude ;;
    codex)   install_codex ;;
    cursor)  install_cursor ;;
    project) install_project ;;
    *) echo "unknown target: $t" >&2; exit 2 ;;
  esac
done

echo
echo "Done. Restart your agent — skills and context files are indexed at session start."

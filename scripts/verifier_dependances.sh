#!/usr/bin/env bash
# Check the kit dependencies (see DEPENDANCES.md). Read-only: installs nothing.
# Exit code: 0 if all required dependencies are present, 1 otherwise.

expected_rendercv="2.8"
missing=0

ok()   { printf '  [OK]       %s\n' "$1"; }
ko()   { printf '  [MANQUANT] %s\n' "$1"; }
warn() { printf '  [ATTENTION] %s\n' "$1"; }

echo "Obligatoires"

if command -v uv >/dev/null 2>&1; then
  ok "uv ($(uv --version | awk '{print $2}'))"
else
  ko "uv : voir DEPENDANCES.md"
  missing=1
fi

if command -v rendercv >/dev/null 2>&1; then
  version="$(rendercv --version 2>/dev/null | grep -oE '[0-9]+\.[0-9]+(\.[0-9]+)?' | head -n1)"
  if [[ "$version" == "$expected_rendercv"* ]]; then
    ok "rendercv ($version)"
  else
    warn "rendercv $version installé, le thème est testé avec $expected_rendercv"
  fi
else
  ko "rendercv : uv tool install \"rendercv[full]==$expected_rendercv\""
  missing=1
fi

echo "Optionnelles"

if [[ -f "$HOME/.claude/skills/hiring-panel/SKILL.md" ]] \
   || ls "$HOME"/.claude/plugins/*/*hiring-panel* >/dev/null 2>&1 \
   || grep -rqs "hiring-panel" "$HOME/.claude/plugins" 2>/dev/null; then
  ok "skill /hiring-panel"
else
  ko "skill /hiring-panel (optionnel) : voir DEPENDANCES.md"
fi

if command -v pdftotext >/dev/null 2>&1; then
  ok "pdftotext"
else
  ko "pdftotext (optionnel, inutile avec Claude Code)"
fi

if command -v git >/dev/null 2>&1; then
  ok "git"
else
  ko "git (optionnel)"
fi

exit "$missing"

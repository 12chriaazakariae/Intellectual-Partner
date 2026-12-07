#!/usr/bin/env bash
# Install the intellectual-partner skill for Antigravity, Gemini CLI, Claude Code, or OpenCode.
#
# Usage:
#   bash install.sh           # Symlink into ~/.gemini/config/skills (and any other detected agent dirs)
#   bash install.sh --copy    # Copy files instead of symlinking

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SRC="${REPO_DIR}/intellectual-partner"
SKILL_NAME="intellectual-partner"

MODE="link"
if [[ "${1:-}" == "--copy" ]]; then
  MODE="copy"
elif [[ -n "${1:-}" ]]; then
  echo "Usage: bash install.sh [--copy]" >&2
  exit 1
fi

if [[ ! -f "${SKILL_SRC}/SKILL.md" ]]; then
  echo "Error: ${SKILL_SRC}/SKILL.md not found." >&2
  exit 1
fi

TARGETS=(
  "${HOME}/.gemini/config/skills"
)

# Also install into other installed agent skill directories if their parent config exists
[[ -d "${HOME}/.agents" ]] && TARGETS+=("${HOME}/.agents/skills")
[[ -d "${HOME}/.claude" ]] && TARGETS+=("${HOME}/.claude/skills")
[[ -d "${HOME}/.config/opencode" ]] && TARGETS+=("${HOME}/.config/opencode/skills")

BACKUP_DIR=""

for target_root in "${TARGETS[@]}"; do
  mkdir -p "${target_root}"
  dest="${target_root}/${SKILL_NAME}"

  if [[ "${MODE}" == "link" ]]; then
    if [[ -L "${dest}" && "$(readlink -f "${dest}")" == "$(readlink -f "${SKILL_SRC}")" ]]; then
      echo "[ok]     ${dest} (already linked)"
      continue
    fi
    if [[ -L "${dest}" ]]; then
      rm -f "${dest}"
    elif [[ -e "${dest}" ]]; then
      if [[ -z "${BACKUP_DIR}" ]]; then
        BACKUP_DIR="${HOME}/.local/share/skills-backup-$(date +%Y%m%d-%H%M%S)"
      fi
      mkdir -p "${BACKUP_DIR}"
      mv "${dest}" "${BACKUP_DIR}/"
      echo "[backup] Moved existing ${dest} -> ${BACKUP_DIR}/"
    fi
    ln -s "${SKILL_SRC}" "${dest}"
    echo "[link]   ${dest} -> ${SKILL_SRC}"
  else
    if [[ -L "${dest}" ]]; then
      rm -f "${dest}"
    elif [[ -e "${dest}" ]]; then
      if [[ -z "${BACKUP_DIR}" ]]; then
        BACKUP_DIR="${HOME}/.local/share/skills-backup-$(date +%Y%m%d-%H%M%S)"
      fi
      mkdir -p "${BACKUP_DIR}"
      mv "${dest}" "${BACKUP_DIR}/"
      echo "[backup] Moved existing ${dest} -> ${BACKUP_DIR}/"
    fi
    cp -a "${SKILL_SRC}" "${dest}"
    echo "[copy]   ${dest}"
  fi
done

echo
echo "Done! Invoke it in chat with: /intellectual-partner"

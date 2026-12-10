#!/usr/bin/env bash
set -euo pipefail

MODE="copy"
if [[ "${1:-}" == "--link" || "${1:-}" == "-l" ]]; then
  MODE="link"
fi

KIT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GEMINI_DIR="${HOME}/.gemini"
TARGET_GEMINI_MD="${GEMINI_DIR}/GEMINI.md"
TARGET_SKILLS_DIR="${GEMINI_DIR}/antigravity/skills"

SOURCE_GEMINI_MD="${KIT_ROOT}/GEMINI.md"
SOURCE_SKILLS_DIR="${KIT_ROOT}/skills"

if [[ ! -f "${SOURCE_GEMINI_MD}" ]]; then
  echo "Error: Missing source file ${SOURCE_GEMINI_MD}" >&2
  exit 1
fi

if [[ ! -d "${SOURCE_SKILLS_DIR}" ]]; then
  echo "Error: Missing source directory ${SOURCE_SKILLS_DIR}" >&2
  exit 1
fi

# Create missing target directories automatically
mkdir -p "${GEMINI_DIR}"
mkdir -p "${TARGET_SKILLS_DIR}"

# Safely back up existing GEMINI.md if it exists as a regular file and differs
if [[ -f "${TARGET_GEMINI_MD}" && ! -L "${TARGET_GEMINI_MD}" ]]; then
  if ! cmp -s "${SOURCE_GEMINI_MD}" "${TARGET_GEMINI_MD}"; then
    cp -f "${TARGET_GEMINI_MD}" "${TARGET_GEMINI_MD}.bak"
    echo "[Backup] Existing GEMINI.md backed up to: ${TARGET_GEMINI_MD}.bak"
  fi
fi

# Install GEMINI.md
if [[ "${MODE}" == "link" ]]; then
  ln -sfn "${SOURCE_GEMINI_MD}" "${TARGET_GEMINI_MD}"
  echo "[Linked] ${TARGET_GEMINI_MD} -> ${SOURCE_GEMINI_MD}"
else
  rm -f "${TARGET_GEMINI_MD}"
  cp -f "${SOURCE_GEMINI_MD}" "${TARGET_GEMINI_MD}"
  echo "[Copied] ${SOURCE_GEMINI_MD} -> ${TARGET_GEMINI_MD}"
fi

# Install skills/*
for skill_path in "${SOURCE_SKILLS_DIR}"/*; do
  [[ -d "${skill_path}" ]] || continue
  skill_name="$(basename "${skill_path}")"
  dest_skill_path="${TARGET_SKILLS_DIR}/${skill_name}"

  if [[ "${MODE}" == "link" ]]; then
    rm -rf "${dest_skill_path}"
    ln -sfn "${skill_path}" "${dest_skill_path}"
    echo "[Linked] ${dest_skill_path} -> ${skill_path}"
  else
    if [[ -L "${dest_skill_path}" ]]; then
      rm -f "${dest_skill_path}"
    fi
    mkdir -p "${dest_skill_path}"
    cp -Rf "${skill_path}/." "${dest_skill_path}/"
    echo "[Copied] ${skill_name} -> ${dest_skill_path}"
  fi
done

echo ""
echo "Antigravity GAS Kit installation completed successfully."

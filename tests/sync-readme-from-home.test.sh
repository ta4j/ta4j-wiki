#!/usr/bin/env bash
set -uo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target_script="${repo_root}/scripts/sync-readme-from-home.sh"

sandbox="$(mktemp -d)"
trap 'rm -rf "${sandbox}"' EXIT
mkdir -p "${sandbox}/scripts"
cp "${target_script}" "${sandbox}/scripts/"
sync_script="${sandbox}/scripts/sync-readme-from-home.sh"

failures=0

check() {
  local name="$1"
  shift
  if "$@"; then
    echo "PASS: ${name}"
  else
    echo "FAIL: ${name}" >&2
    failures=$((failures + 1))
  fi
}

reset_sandbox() {
  rm -f "${sandbox}/Home.md" "${sandbox}/README.md"
}

synced() {
  cmp -s "${sandbox}/Home.md" "${sandbox}/README.md"
}

missing_home_fails() {
  reset_sandbox
  local output
  if output="$(bash "${sync_script}" 2>&1)"; then
    return 1
  fi
  [[ "${output}" == *"Missing source file: ${sandbox}/Home.md"* && ! -e "${sandbox}/README.md" ]]
}

copies_home() {
  reset_sandbox
  printf '# Title\nBody\n' >"${sandbox}/Home.md"
  bash "${sync_script}" && synced
}

overwrites_readme() {
  reset_sandbox
  echo "stale" >"${sandbox}/README.md"
  printf '# Updated\nspecial: * & @ # ! %% ^ ( ) $HOME `x`\n' >"${sandbox}/Home.md"
  bash "${sync_script}" && synced
}

runs_from_any_directory() {
  reset_sandbox
  echo "# From elsewhere" >"${sandbox}/Home.md"
  (cd / && bash "${sync_script}") && synced
}

copies_empty_home() {
  reset_sandbox
  : >"${sandbox}/Home.md"
  bash "${sync_script}" && [[ -f "${sandbox}/README.md" ]] && synced
}

check "fails without Home.md and leaves README.md absent" missing_home_fails
check "copies Home.md to README.md" copies_home
check "overwrites existing README.md verbatim" overwrites_readme
check "works from any working directory" runs_from_any_directory
check "copies an empty Home.md" copies_empty_home

if ((failures > 0)); then
  echo "${failures} test(s) failed" >&2
  exit 1
fi
echo "All tests passed"

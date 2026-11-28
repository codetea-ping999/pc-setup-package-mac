#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
available_profiles=(base dev cloud security ai)
selected_profiles=()
dry_run=false

usage() {
  printf 'Usage: %s [--dry-run] [base|dev|cloud|security|ai|all ...]\n' "$0"
}

for arg in "$@"; do
  case "$arg" in
    --dry-run) dry_run=true ;;
    --help|-h) usage; exit 0 ;;
    all) selected_profiles=("${available_profiles[@]}") ;;
    base|dev|cloud|security|ai)
      if [[ " ${selected_profiles[*]} " != *" $arg "* ]]; then
        selected_profiles+=("$arg")
      fi
      ;;
    *) printf 'Unknown argument: %s\n' "$arg" >&2; usage >&2; exit 2 ;;
  esac
done

if [[ ${#selected_profiles[@]} -eq 0 ]]; then
  selected_profiles=(base)
fi

for profile in "${selected_profiles[@]}"; do
  file="$script_dir/Brewfiles/$profile.Brewfile"
  if [[ ! -f "$file" ]]; then
    printf 'Missing Brewfile: %s\n' "$file" >&2
    exit 1
  fi
done

if [[ "$dry_run" == true ]]; then
  for profile in "${selected_profiles[@]}"; do
    printf 'Profile: %s\n' "$profile"
    sed '/^[[:space:]]*#/d; /^[[:space:]]*$/d' "$script_dir/Brewfiles/$profile.Brewfile"
    printf '[DRY RUN] brew bundle install --no-upgrade --file="%s/Brewfiles/%s.Brewfile"\n' "$script_dir" "$profile"
  done
  exit 0
fi

if ! command -v brew >/dev/null 2>&1; then
  printf 'Homebrew not found. Follow https://brew.sh/ and retry.\n' >&2
  exit 1
fi

for profile in "${selected_profiles[@]}"; do
  printf 'Installing profile: %s\n' "$profile"
  brew bundle install --no-upgrade --file="$script_dir/Brewfiles/$profile.Brewfile"
done

printf 'Setup completed.\n'

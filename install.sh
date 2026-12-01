#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
available_profiles=(base dev cloud security ai shell)
selected_profiles=()
dry_run=false
preset=""
list_only=false

usage() {
  printf 'Usage: %s [--dry-run|--list] [--preset minimal|fullstack|ai-lab] [base|dev|cloud|security|ai|shell|all ...]\n' "$0"
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run) dry_run=true; shift ;;
    --list) list_only=true; shift ;;
    --preset)
      if [[ $# -lt 2 ]]; then printf '%s\n' '--preset needs a value' >&2; exit 2; fi
      preset="$2"; shift 2 ;;
    --help|-h) usage; exit 0 ;;
    all) selected_profiles=("${available_profiles[@]}"); shift ;;
    base|dev|cloud|security|ai|shell)
      # `${arr[*]-}` keeps this safe under `set -u` on macOS's bundled Bash 3.2, where an empty array is "unbound".
      if [[ " ${selected_profiles[*]-} " != *" $1 "* ]]; then
        selected_profiles+=("$1")
      fi
      shift
      ;;
    *) printf 'Unknown argument: %s\n' "$1" >&2; usage >&2; exit 2 ;;
  esac
done

if [[ -n "$preset" && ${#selected_profiles[@]} -gt 0 ]]; then
  printf '%s\n' 'Use either --preset or profiles, not both.' >&2
  exit 2
fi

if [[ -n "$preset" ]]; then
  case "$preset" in
    minimal) selected_profiles=(base) ;;
    fullstack) selected_profiles=(base dev cloud shell) ;;
    ai-lab) selected_profiles=(base dev ai security shell) ;;
    *) printf 'Unknown preset: %s\n' "$preset" >&2; exit 2 ;;
  esac
fi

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

if [[ "$dry_run" == true || "$list_only" == true ]]; then
  for profile in "${selected_profiles[@]}"; do
    printf 'Profile: %s\n' "$profile"
    sed '/^[[:space:]]*#/d; /^[[:space:]]*$/d' "$script_dir/Brewfiles/$profile.Brewfile"
    if [[ "$dry_run" == true ]]; then
      printf '[DRY RUN] brew bundle install --no-upgrade --file="%s/Brewfiles/%s.Brewfile"\n' "$script_dir" "$profile"
    fi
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

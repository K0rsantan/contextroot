#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
ContextRoot installer

Usage:
  scripts/install.sh [options]

Options:
  --agent codex|opencode|openclaw|claude|hermes|generic
  --target PATH          Workspace folder to update. Default: current directory.
  --folder PATH          Create or repair a ContextRoot folder inside the target.
  --merge                Append ContextRoot guidance to existing agent files.
  --dry-run              Show planned changes without writing files.
  --backup               Back up existing files before editing.
  --help                 Show this help.

Examples:
  bash scripts/install.sh --agent codex --target ~/Projects/my-app --merge --backup
  bash scripts/install.sh --agent claude --target . --folder docs
USAGE
}

agent="generic"
target="$(pwd)"
folder=""
merge=0
dry_run=0
backup=0

while [ "$#" -gt 0 ]; do
  case "$1" in
    --agent)
      agent="${2:-}"
      shift 2
      ;;
    --target)
      target="${2:-}"
      shift 2
      ;;
    --folder)
      folder="${2:-}"
      shift 2
      ;;
    --merge)
      merge=1
      shift
      ;;
    --dry-run)
      dry_run=1
      shift
      ;;
    --backup)
      backup=1
      shift
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
done

case "$agent" in
  codex|opencode|openclaw|claude|hermes|generic) ;;
  *)
    echo "Unsupported agent: $agent" >&2
    exit 1
    ;;
esac

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target="$(cd "$target" && pwd)"

write_file() {
  local source="$1"
  local destination="$2"
  local label="$3"

  if [ -e "$destination" ] && [ "$merge" -eq 0 ]; then
    echo "skip existing $label: $destination"
    return
  fi

  if [ "$dry_run" -eq 1 ]; then
    if [ -e "$destination" ] && [ "$merge" -eq 1 ]; then
      echo "would append ContextRoot guidance to $destination"
    else
      echo "would create $destination"
    fi
    return
  fi

  mkdir -p "$(dirname "$destination")"

  if [ -e "$destination" ] && [ "$backup" -eq 1 ]; then
    local backup_dir="$target/.contextroot-backups/$(date +%Y%m%d%H%M%S)"
    mkdir -p "$backup_dir"
    cp "$destination" "$backup_dir/$(basename "$destination")"
  fi

  if [ -e "$destination" ] && [ "$merge" -eq 1 ]; then
    if grep -q "ContextRoot" "$destination"; then
      echo "already contains ContextRoot guidance: $destination"
    else
      {
        printf '\n\n'
        cat "$source"
      } >> "$destination"
      echo "updated $destination"
    fi
  else
    cp "$source" "$destination"
    echo "created $destination"
  fi
}

install_root() {
  case "$agent" in
    claude)
      write_file "$repo_root/templates/root/CLAUDE.md" "$target/CLAUDE.md" "Claude root instructions"
      ;;
    hermes)
      write_file "$repo_root/templates/root/AGENTS.md" "$target/AGENTS.md" "agent root instructions"
      write_file "$repo_root/templates/adapters/HERMES.md" "$target/HERMES.md" "Hermes root instructions"
      ;;
    codex|opencode|openclaw|generic)
      write_file "$repo_root/templates/root/AGENTS.md" "$target/AGENTS.md" "agent root instructions"
      ;;
  esac
}

install_folder() {
  local folder_path="$1"
  local include_folder_agent="${2:-1}"
  if [ "$dry_run" -eq 0 ]; then
    mkdir -p "$folder_path/.agent"
  fi
  if [ "$include_folder_agent" -eq 1 ]; then
    write_file "$repo_root/templates/folder/AGENTS.md" "$folder_path/AGENTS.md" "folder instructions"
  fi
  write_file "$repo_root/templates/folder/memory.md" "$folder_path/.agent/memory.md" "memory"
  write_file "$repo_root/templates/folder/protocols.md" "$folder_path/.agent/protocols.md" "protocols"
  write_file "$repo_root/templates/folder/handoffs.md" "$folder_path/.agent/handoffs.md" "handoffs"
  write_file "$repo_root/templates/folder/backlog.md" "$folder_path/.agent/backlog.md" "backlog"
  write_file "$repo_root/templates/folder/skills.md" "$folder_path/.agent/skills.md" "skills"
}

install_root

if [ -n "$folder" ]; then
  install_folder "$target/$folder" 1
else
  install_folder "$target" 0
fi

echo "ContextRoot setup complete."

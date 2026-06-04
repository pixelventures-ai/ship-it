#!/usr/bin/env bash
#
# install.sh — install the ship-it skill.
#
#   ./install.sh                  GLOBAL: symlink into ~/.claude/skills/ship-it
#                                 (available in every repo, every session)
#   ./install.sh --copy           copy the files instead of symlinking
#   ./install.sh --project [DIR]  PROJECT-ONLY: <DIR>/.claude/skills/ship-it
#                                 (DIR defaults to the current git repo / cwd)
#   ./install.sh --with-alias     also install the optional /push-commit alias
#                                 (WARNING: a global push-commit shadows any repo's
#                                  own push-commit skill — only use if none exist)
#   ./install.sh --force          replace an existing skill dir not installed by us
#   ./install.sh --uninstall      remove ship-it (and the push-commit alias if present)
#
# All steps are idempotent — safe to re-run to update.
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"

# Print the leading comment block as help — robust to line-number drift.
print_help() { awk 'NR==1{next} /^#/{l=$0; sub(/^# ?/,"",l); print l; next} {exit}' "$0"; }

scope="global"; proj_dir=""; mode="symlink"; with_alias=0; force=0; uninstall=0
while [ $# -gt 0 ]; do
  case "$1" in
    --global)     scope="global" ;;
    --project)    scope="project"
                  if [ -n "${2:-}" ] && [ "${2#-}" = "${2:-}" ]; then proj_dir="$2"; shift; fi ;;
    --copy)       mode="copy" ;;
    --symlink)    mode="symlink" ;;
    --with-alias) with_alias=1 ;;
    --force)      force=1 ;;
    --uninstall)  uninstall=1 ;;
    -h|--help)    print_help; exit 0 ;;
    *) echo "install: unknown option '$1' (try --help)" >&2; exit 2 ;;
  esac
  shift
done

# Resolve the skills directory for the chosen scope.
if [ "$scope" = "global" ]; then
  BASE="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
  where="globally (all repos, all sessions)"
else
  root="${proj_dir:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)}"
  root="$(cd "$root" && pwd)"
  BASE="$root/.claude"
  where="for project: $root"
fi
SKILLS="$BASE/skills"

# Refuse to clobber a dest that we didn't create (unless --force). Our own
# symlink pointing back at the source is always safe to refresh.
guard_dest() {  # $1 = dest path, $2 = our source dir
  local dest="$1" src="$2"
  [ "$force" -eq 1 ] && return 0
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then return 0; fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    echo "refusing to overwrite existing $dest" >&2
    echo "  (not a symlink this script created → $src)" >&2
    echo "  re-run with --force to replace it." >&2
    exit 1
  fi
}

install_one() {  # $1 = source dir, $2 = skill name
  local src="$1"
  local name="$2"
  local dest="$SKILLS/$name"
  mkdir -p "$SKILLS"
  guard_dest "$dest" "$src"
  rm -rf "$dest"
  if [ "$mode" = "copy" ]; then
    cp -R "$src" "$dest"
    echo "✓ copied  $name → $dest"
  else
    ln -s "$src" "$dest"
    echo "✓ linked  $name → $dest  (→ $src)"
  fi
}

uninstall_one() {  # $1 = skill name
  local dest="$SKILLS/$1"
  if [ -e "$dest" ] || [ -L "$dest" ]; then rm -rf "$dest"; echo "✓ removed $dest"; fi
}

if [ "$uninstall" -eq 1 ]; then
  uninstall_one "ship-it"
  uninstall_one "push-commit"   # always cleaned up, even if installed in a separate run
  exit 0
fi

install_one "$HERE/ship-it" "ship-it"

if [ "$with_alias" -eq 1 ]; then
  echo "⚠  installing the push-commit alias — it will shadow any repo's own"
  echo "   push-commit skill (personal skills override project ones)."
  install_one "$HERE/aliases/push-commit" "push-commit"
fi

echo ""
echo "Installed $where."
echo "Use it from any project with:  /ship-it   (or  /ship-it \"commit message\")"

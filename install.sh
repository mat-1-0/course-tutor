#!/bin/sh
# Installs course-tutor for Codex (user level). Pass --claude to also install for Claude Code.
set -e
src="$(cd "$(dirname "$0")" && pwd)/course-tutor"
for t in "$HOME/.agents/skills/course-tutor" $( [ "$1" = "--claude" ] && echo "$HOME/.claude/skills/course-tutor" ); do
  rm -rf "$t"; mkdir -p "$(dirname "$t")"; cp -R "$src" "$t"; echo "course-tutor -> $t"
done
echo "Done. Restart Codex, then try \$course-tutor."

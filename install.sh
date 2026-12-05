#!/bin/sh
# Installs the course-tutor skills for Codex (user level). Pass --claude to also install for Claude Code.
set -e
here="$(cd "$(dirname "$0")" && pwd)"
for s in course-tutor course-tutor-exam-prep; do
  for t in "$HOME/.agents/skills/$s" $( [ "$1" = "--claude" ] && echo "$HOME/.claude/skills/$s" ); do
    rm -rf "$t"; mkdir -p "$(dirname "$t")"; cp -R "$here/$s" "$t"; echo "$s -> $t"
  done
done
echo "Done. Restart Codex, then try \$course-tutor or \$course-tutor-exam-prep."

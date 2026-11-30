#!/bin/sh
# Resumes one Claude Code conversation under the profile it was held in.
# usage: claude-resume.sh PROFILE SESSION_ID   (default, or NAME for ~/.claude-NAME)
profile=$1
id=$2
[ -n "$id" ] || { echo "usage: claude-resume.sh PROFILE SESSION_ID" >&2; exit 2; }
if [ "$profile" = default ]; then
  unset CLAUDE_CONFIG_DIR ANTHROPIC_NO_KEYCHAIN
else
  export CLAUDE_CONFIG_DIR="$HOME/.claude-$profile" ANTHROPIC_NO_KEYCHAIN=1
fi

# Resume from the directory the conversation last ran in, not the pane's restored cwd:
# claude writes side files (tool-results/) next to the cwd's project folder.
file=$(ls "${CLAUDE_CONFIG_DIR:-$HOME/.claude}"/projects/*/"$id".jsonl 2>/dev/null | head -n 1)
if [ -n "$file" ]; then
  cwd=$(tail -c 300000 "$file" | grep -o '"cwd":"[^"]*"' | tail -n 1 | sed 's/^"cwd":"//; s/"$//')
  [ -d "$cwd" ] && cd "$cwd"
fi
exec "${CLAUDE_BIN:-$(command -v claude || echo "$HOME/.bun/bin/claude")}" --resume "$id"

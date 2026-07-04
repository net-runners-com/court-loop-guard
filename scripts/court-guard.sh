#!/bin/bash
# court-loop-guard: injects a guard reminder on every user prompt to prevent
# the Opus 4.8 malformed tool-call loop ("court-loop").
# See: https://zenn.dev/shotakada/articles/claude-code-opus48-court-loop
cat <<'JSON'
{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"[tool-call malformed guard / court-loop taisaku] When your reply uses ANY tool: (1) emit the tool call FIRST with NO prose before it; put explanations AFTER the tool call. (2) Never prefix an invocation with stray tokens like court/count/call. (3) When arguments are large or contain Japanese, prefer ONE tool call per turn and keep arguments minimal. This prevents the Opus 4.8 malformed-tool-call loop."}}
JSON

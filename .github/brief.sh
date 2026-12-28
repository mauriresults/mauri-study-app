#!/usr/bin/env bash
# Run from the same directory as the original command. No dependencies beyond Git Bash / Unix.
set -u
if [ "$#" -eq 0 ]; then echo 'Usage: bash .github/brief.sh COMMAND [ARG ...]' >&2; exit 2; fi
log=$(mktemp) || exit 1
trap 'rm -f "$log"' EXIT
"$@" >"$log" 2>&1
code=$?
if [ "$code" -eq 0 ]; then
  grep -Ei 'warn|error|deprecated|skipped|failed|^# (tests|pass|fail)' "$log" | head -n 10 | cut -c1-220
  echo "OK ($1) | $(wc -l < "$log") log lines"
else
  grep -Ein 'error|failed|exception|not ok|assertion|fatal' "$log" | head -n 8 | cut -c1-240
  tail -n 18 "$log" | cut -c1-240
  echo "FAILED ($1) | exit $code" >&2
fi
if [ "${BRIEF_KEEP:-0}" = 1 ]; then
  trap - EXIT
  echo "Full local log: $log" >&2
fi
exit "$code"

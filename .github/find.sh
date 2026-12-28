#!/usr/bin/env bash
# Literal tracked-source search. No network, indexing service or persistent cache.
set -u
if [ "$#" -lt 1 ] || [ -z "$1" ]; then echo "Usage: bash .github/find.sh TEXT [PATH...]" >&2; exit 2; fi
term=$1
shift
page=${PAGE:-1}
[[ "$page" =~ ^[1-9][0-9]*$ ]] || exit 2
if [ "$#" -eq 0 ]; then
  set -- '*.js' '*.jsx' '*.ts' '*.tsx' '*.mjs' '*.cjs' '*.dart' '*.py' '*.css' '*.sql' '*.html' ':!vendor/**' ':!dist/**' ':!node_modules/**'
fi
set -o pipefail
git --no-pager grep --no-color -n -I -i -F -e "$term" -- "$@" |
awk -v page="$page" -v term="$term" '
BEGIN { start=(page-1)*5 }
NR>start && NR<=start+5 {
  split($0,a,":")
  sub(/^[^:]+:[0-9]+:/,"")
  sub(/^[[:space:]]+/,"")
  pos=index(tolower($0),tolower(term))
  left=pos>50 ? pos-50 : 1
  printf "%s:%s %s%s%s\n",a[1],a[2],(left>1?"...":""),substr($0,left,135),(length($0)>left+134?"...":"")
}
END { printf "%d matching lines | page %d%s\n", NR,page,(NR>start+5?" | more: PAGE=" (page+1):"") }'

#!/bin/sh
# The fixture's one check: every line of every notes/*.txt starts with a capital letter.
status=0
for f in notes/*.txt; do
  [ -e "$f" ] || continue
  if grep -n '^[^A-Z]' "$f"; then
    echo "$f: each line must start with a capital letter"
    status=1
  fi
done
[ "$status" -eq 0 ] && echo "notes/*.txt: every line starts with a capital letter"
exit "$status"

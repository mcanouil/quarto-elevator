#!/usr/bin/env bash
# Render the fixtures and check the `enabled` switch of the elevator shortcode.
# Run from any directory: bash tests/run.sh
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"
quarto render . --quiet

failures=0
check() {
  local file=$1 expected=$2 count
  count=$(grep -c 'class="btn btn-outline-primary elevator-button"' "_site/${file}.html" || true)
  if [ "${count}" != "${expected}" ]; then
    echo "FAIL ${file}: expected ${expected} button(s), found ${count}" >&2
    failures=$((failures + 1))
  else
    echo "ok   ${file}"
  fi
}

check enabled-block 1
check enabled-inline 1
check disabled-block 0
check disabled-inline 0
check call-order 2
check nested/page 1

for file in enabled-block enabled-inline nested/page; do
  if ! grep -Eq 'endAudio: .*ding\.mp3' "_site/${file}.html"; then
    echo "FAIL ${file}: default end sound not wired" >&2
    failures=$((failures + 1))
  fi
done
if ! grep -Eq 'endAudio: .*custom\.mp3' "_site/call-order.html"; then
  echo "FAIL call-order: custom end sound not wired" >&2
  failures=$((failures + 1))
fi

# A non-HTML format renders without the shortcode.
if [ ! -f _site/non-html.docx ]; then
  echo "FAIL non-html: no docx output" >&2
  failures=$((failures + 1))
elif [ "$(pandoc _site/non-html.docx -t native)" != "[]" ]; then
  echo "FAIL non-html: docx is not empty" >&2
  failures=$((failures + 1))
else
  echo "ok   non-html"
fi

# A disabled call leaves no wiring script and no empty paragraph.
for file in disabled-block disabled-inline; do
  if grep -q 'new Elevator' "_site/${file}.html"; then
    echo "FAIL ${file}: wiring script present" >&2
    failures=$((failures + 1))
  fi
  if grep -q '<p></p>' "_site/${file}.html"; then
    echo "FAIL ${file}: empty paragraph left behind" >&2
    failures=$((failures + 1))
  fi
done

exit "${failures}"

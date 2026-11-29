#!/usr/bin/env bash
# Case prerequisites, executed inside this case's container image.
set -euo pipefail
fail() { echo "missing: $*" >&2; exit 1; }
need() { command -v "$1" >/dev/null 2>&1 || fail "$1"; }
need gcc; need make; need autoconf; need bison; need flex; need re2c; need perl; need pkg-config
pkg-config --exists libxml-2.0 || fail 'libxml2 development files'
echo ok php84-dom

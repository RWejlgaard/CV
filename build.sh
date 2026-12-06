#!/bin/bash
set -euo pipefail

# Compile the CVs with Typst, using only the bundled fonts so local and CI builds match
for name in cv cv-detailed; do
  typst compile --ignore-system-fonts --font-path fonts "$name.typ" "$name.pdf"
done

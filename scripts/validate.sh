#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
python -m unittest discover -s tests -v
python -m py_compile app/src/main/python/runner.py app/src/main/python/pip_manager.py
python - <<'PY'
from pathlib import Path
import xml.etree.ElementTree as ET
root = Path('.')
for path in sorted(root.glob('app/src/main/**/*.xml')):
    ET.parse(path)
    print(f'XML OK: {path}')
PY
echo "Gradle wrapper detected; Android SDK availability will be checked by Gradle."
"$ROOT/gradlew" --no-daemon assembleDebug

#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ANTT_ROOT="${1:-$HOME/projects/rattle-financial-lab/rattle/antt}"
ANTT_ROOT="$(realpath "$ANTT_ROOT")"

if [ ! -d "$ANTT_ROOT/lib/native" ]; then
    echo "Invalid AnTT directory: $ANTT_ROOT"
    exit 1
fi

python3 - "$ROOT" "$ANTT_ROOT" <<'PY'
import json
import sys
from pathlib import Path

root = Path(sys.argv[1])
antt = Path(sys.argv[2])

for experiment, name in [
    ("profit", "finance"),
    ("bank-transfer", "bank"),
    ("codex", "bank")
]:
    config = {
        "name": name,
        "mounts": {
            "std": str(antt / "lib"),
            "native": str(antt / "lib/native")
        },
        "native-extensions": ["nat"]
    }

    path = root / "experiments" / experiment / "antt-project.json"
    path.write_text(json.dumps(config, indent=2) + "\n")
    print(f"Configured {experiment}")
PY

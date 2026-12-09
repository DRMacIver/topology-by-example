#!/usr/bin/env python3
"""Mine candidate open-problem batches for agent triage and admit hard survivors."""

from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from topology_by_example.expand_open_problems import main

if __name__ == "__main__":
    raise SystemExit(main())

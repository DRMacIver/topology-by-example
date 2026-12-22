#!/usr/bin/env python3
"""Thin wrapper: see topology_by_example.redundant_values for the documentation."""

from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from topology_by_example.redundant_values import main

if __name__ == "__main__":
    raise SystemExit(main())

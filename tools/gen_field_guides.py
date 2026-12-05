# /// script
# requires-python = ">=3.12"
# dependencies = ["pyyaml>=6.0", "python-sat>=1.9.dev25"]
# ///
"""CLI wrapper for topology_by_example.field_guides."""
from __future__ import annotations

import sys

from topology_by_example.field_guides import main

if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))

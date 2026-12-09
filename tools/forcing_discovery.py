# /// script
# requires-python = ">=3.12"
# dependencies = ["pyyaml>=6.0"]
# ///
"""CLI wrapper for topology_by_example.forcing_discovery."""
from __future__ import annotations

import sys

from topology_by_example.forcing_discovery import main

if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))

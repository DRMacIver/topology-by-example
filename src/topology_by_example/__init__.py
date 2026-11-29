"""Topology by Example: data and tooling."""

from pathlib import Path

#: Repository root (assumes the package is used from a source checkout).
REPO_ROOT = Path(__file__).resolve().parents[2]

#: Directory holding the source-faithful extraction layers.
SOURCES_DIR = REPO_ROOT / "data" / "sources"

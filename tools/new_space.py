# /// script
# requires-python = ">=3.12"
# dependencies = ["pyyaml>=6.0", "python-sat>=1.9.dev25"]
# ///
"""Prepare a new space in staging/spaces/<id>/, check it, and promote it into content/.

    uv run tools/new_space.py <id> --name "…" [--pibase S…] [--book N] [--lean-type "…"] [--construction "op(a, b)"]
    uv run tools/new_space.py <id> --check
    uv run tools/new_space.py <id> --promote

The work is done by topology_by_example.staging (imported from src/); the workflow is described in
content/README.md, "Adding a space".
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from topology_by_example.staging import main  # noqa: E402

if __name__ == "__main__":
    sys.exit(main())

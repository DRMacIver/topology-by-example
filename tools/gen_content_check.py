# /// script
# requires-python = ">=3.12"
# dependencies = ["pyyaml>=6.0", "python-sat>=1.9.dev25"]
# ///
"""Generate lean/TopologyByExample/Generated/ContentCheck.lean from content/.

The Markdown files in content/ are the source of truth; this script validates them and writes
the Lean file that `lake build` (from lean/) uses to check every theorem and asserted value
whose status is `lean`. `--check` only verifies that the committed Lean file is up to date.

    uv run tools/gen_content_check.py [--check]

The work is done by topology_by_example.content_lean (imported from src/).
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from topology_by_example.content_lean import main  # noqa: E402

if __name__ == "__main__":
    sys.exit(main())

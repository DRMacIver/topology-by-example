# /// script
# requires-python = ">=3.12"
# dependencies = ["pyyaml>=6.0"]
# ///
"""Generate lean/TopologyByExample/Crosswalk/MathlibCheck.lean from the Mathlib crosswalk.

The YAML in data/crosswalks/steen-seebach--mathlib/ is the source of truth; this
script validates it and writes the Lean file that `lake build` (from lean/) uses
to check it. `--check` only verifies that the committed Lean file is up to date.

    uv run tools/gen_mathlib_crosswalk_check.py [--check]

The work is done by topology_by_example.mathlib_crosswalk (imported from src/,
so the script also runs outside the project environment).
"""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from topology_by_example.mathlib_crosswalk import main  # noqa: E402

if __name__ == "__main__":
    sys.exit(main())

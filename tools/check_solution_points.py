"""Check that open-problem awards stay pinned at the time of solving.

    uv run tools/check_solution_points.py --base <git-ref>

Compares the solution records in the working tree with those at ``<git-ref>`` (read-only git:
``git ls-tree`` and ``git show``). It fails if

* a record that exists at the base has a different award now (its ``points`` pin, the 0 of
  ``points_waived``, or its frozen ``legacy_points`` award in the catalogue); or
* a new record's award differs from the rating formula applied to the catalogue *at the base*
  (so re-rating a problem and solving it in the same change gains nothing). A new record may
  instead waive its points (award 0). A problem absent from the base catalogue cannot be solved
  in the change that admits it.

A base record without a pin (written before awards were pinned) counts as pinning the base
catalogue's rating. Records deleted since the base are reported but do not fail the check.
"""

from __future__ import annotations

import argparse
import json
import subprocess
import sys
from pathlib import Path
from typing import Any, Mapping

import yaml

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from topology_by_example.open_problems import problem_points  # noqa: E402

REPO_ROOT = Path(__file__).resolve().parents[1]
SOLUTIONS = "data/open-problems/solutions"
CATALOGUE = "notes/open-problems-survey/catalogue.json"


def award(record: Mapping[str, Any], catalogue: Mapping[str, Any]) -> int | None:
    """The award a record pins, or ``None`` if it pins none."""
    if record.get("points_waived") is True:
        return 0
    if record.get("points") is not None:
        return record["points"]
    return catalogue.get("legacy_points", {}).get(str(record.get("problem_id")))


def rating(pid: str, catalogue: Mapping[str, Any]) -> int | None:
    """The live award formula for ``pid`` in ``catalogue`` (``None`` if it has no such problem)."""
    index = catalogue.get("_by_id")
    if index is None:
        index = {p["id"]: p for p in catalogue.get("problems", [])}
        if isinstance(catalogue, dict):
            catalogue["_by_id"] = index
    p = index.get(pid)
    if p is None:
        return None
    return problem_points(str(p.get("tier") or "B").strip(), p.get("difficulty", "unknown"))


def check(
    base_records: Mapping[str, Mapping[str, Any]],
    base_catalogue: Mapping[str, Any],
    records: Mapping[str, Mapping[str, Any]],
    catalogue: Mapping[str, Any],
) -> tuple[list[str], list[str]]:
    """Return (errors, notes) for records keyed by file stem."""
    errors, notes = [], []
    for stem in sorted(set(base_records) - set(records)):
        notes.append(f"{stem}: solution record removed since the base")
    for stem, rec in sorted(records.items()):
        now = award(rec, catalogue)
        if stem in base_records:
            before = award(base_records[stem], base_catalogue)
            if before is None:
                # Recorded before awards were pinned: it earned the base catalogue's rating.
                before = rating(stem, base_catalogue)
            if now != before:
                errors.append(f"{stem}: pinned award changed from {before} to {now}")
            continue
        if rec.get("points_waived") is True:
            if rec.get("points") not in (None, 0):
                errors.append(f"{stem}: a waived record must pin 0 points")
            continue
        if stem in base_catalogue.get("legacy_points", {}):
            expected = base_catalogue["legacy_points"][stem]
        else:
            expected = rating(stem, base_catalogue)
        if expected is None:
            errors.append(f"{stem}: problem is not in the base catalogue, so it has no rating to pin")
        elif now != expected:
            errors.append(f"{stem}: new record pins {now} points; the base catalogue rates it {expected}")
    return errors, notes


def _git(*args: str) -> str:
    return subprocess.run(["git", *args], cwd=REPO_ROOT, check=True, capture_output=True,
                          text=True).stdout


def load_base(ref: str) -> tuple[dict[str, dict[str, Any]], dict[str, Any]]:
    catalogue = json.loads(_git("show", f"{ref}:{CATALOGUE}"))
    paths = [p for p in _git("ls-tree", "--name-only", ref, f"{SOLUTIONS}/").split() if p.endswith(".yaml")]
    # One `git cat-file --batch` process reads every blob.
    out = subprocess.run(["git", "cat-file", "--batch"], cwd=REPO_ROOT, check=True, capture_output=True,
                         input="".join(f"{ref}:{p}\n" for p in paths).encode()).stdout
    records, pos = {}, 0
    for path in paths:
        header_end = out.index(b"\n", pos)
        size = int(out[pos:header_end].split()[2])
        blob = out[header_end + 1:header_end + 1 + size]
        pos = header_end + 1 + size + 1
        records[Path(path).stem] = yaml.safe_load(blob.decode("utf-8")) or {}
    return records, catalogue


def load_working_tree() -> tuple[dict[str, dict[str, Any]], dict[str, Any]]:
    catalogue = json.loads((REPO_ROOT / CATALOGUE).read_text(encoding="utf-8"))
    records = {
        p.stem: yaml.safe_load(p.read_text(encoding="utf-8")) or {}
        for p in sorted((REPO_ROOT / SOLUTIONS).glob("*.yaml"))
    }
    return records, catalogue


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--base", required=True, help="git ref to compare against (e.g. the PR base)")
    args = ap.parse_args(argv)
    errors, notes = check(*load_base(args.base), *load_working_tree())
    for line in notes:
        print(f"note: {line}")
    for line in errors:
        print(f"error: {line}")
    if errors:
        print(f"{len(errors)} solution award(s) not pinned correctly against {args.base}.")
        return 1
    print(f"All solution awards are pinned consistently with {args.base}.")
    return 0


if __name__ == "__main__":
    sys.exit(main())

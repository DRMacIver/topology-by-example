"""Report stored space values that the other stored values already derive.

Derived values are never stored (``docs/agents/content.md``). A value file
``content/spaces/<space>/<property>.md`` with value ``true`` or ``false`` is *redundant* when,
with it removed, the derivation of the space's row (ZFC, plus the axioms the space itself
requires) still gives the property the same value, at a status at least as strong as the stored
one. The report names the theorem the derivation then uses (``family value ...`` for a value
inherited from a family).

Each candidate is tested on its own by default, so two values that derive each other are both
reported although only one of them can go; ``--greedy`` removes each redundant value before
testing the next, so the reported set can be deleted together (the result depends on the order,
which is by space and property id).

Run with ``uv run tools/redundant_values.py [SPACE ...] [--all] [--changed-since REF] [--greedy]``.
The exit status is 1 when anything is redundant, so the tool can serve as a check.
"""

from __future__ import annotations

import argparse
import json
import subprocess
import sys
from collections.abc import Iterable, Sequence
from dataclasses import asdict, dataclass
from pathlib import Path

from . import REPO_ROOT


@dataclass(frozen=True)
class Redundant:
    space: str
    property: str
    value: bool
    theorem: str | None
    status: str
    path: str


def stored_candidates(c, sids: Iterable[str] | None = None) -> list[tuple[str, str]]:
    """The ``(space, property)`` of every stored true/false value (of ``sids``, default all)."""
    sids = sorted(c.spaces) if sids is None else list(sids)
    return [(sid, pid) for sid in sids for pid, v in sorted(c.spaces[sid].values.items())
            if v.bool_value is not None]


def candidates_from_paths(c, paths: Iterable[str | Path], root: Path = REPO_ROOT) -> list[tuple[str, str]]:
    """The stored true/false values among ``paths`` (relative to ``root``, or absolute). Paths
    that are not value files (``index.md``, ``results/``, deleted files, other files) are ignored."""
    by_path = {v.path.resolve(): (sid, pid) for sid, sp in c.spaces.items()
               for pid, v in sp.values.items() if v.bool_value is not None}
    out = {by_path[p] for x in paths if (p := (root / x).resolve()) in by_path}
    return sorted(out)


def changed_value_paths(ref: str, root: Path = REPO_ROOT, sub: str = "content/spaces") -> list[str]:
    """Files under ``sub`` added or modified relative to ``ref``, plus untracked ones (read-only git)."""
    def git(*args: str) -> list[str]:
        r = subprocess.run(["git", *args], cwd=root, capture_output=True, text=True, check=True)
        return r.stdout.split()

    return sorted(set(git("diff", "--name-only", "--diff-filter=AM", ref, "--", sub))
                  | set(git("ls-files", "--others", "--exclude-standard", sub)))


def find_redundant(c, candidates: Sequence[tuple[str, str]], greedy: bool = False) -> list[Redundant]:
    """The candidates the rest of the stored content derives (see the module docstring).

    The content is left as it was found (with its row cache cleared)."""
    from .content import STATUS_RANK, space_row

    removed: list[tuple[str, str, object]] = []
    out: list[Redundant] = []
    try:
        for sid, pid in candidates:
            sp = c.spaces[sid]
            v = sp.values.get(pid)
            if v is None or v.bool_value is None:
                continue
            del sp.values[pid]
            c._rows.clear()
            d = space_row(c, sid).derivations.get(pid)
            ok = (d is not None and d.value == v.bool_value
                  and STATUS_RANK.get(d.status, -1) >= STATUS_RANK.get(v.status, 0))
            if ok:
                theorem = d.theorem or (f"family value {d.family}" if d.family else None)
                out.append(Redundant(sid, pid, v.bool_value, theorem, d.status, _rel(v.path)))
            if ok and greedy:
                removed.append((sid, pid, v))
            else:
                sp.values[pid] = v
    finally:
        for sid, pid, v in removed:
            c.spaces[sid].values[pid] = v
        c._rows.clear()
    return out


def _rel(path: Path) -> str:
    try:
        return str(path.resolve().relative_to(REPO_ROOT))
    except ValueError:
        return str(path)


def main(argv: Sequence[str] | None = None) -> int:
    from .content import load_content

    ap = argparse.ArgumentParser(prog="tools/redundant_values.py", description=__doc__.split("\n\n")[0])
    ap.add_argument("spaces", nargs="*", metavar="SPACE", help="test every stored value of these spaces")
    ap.add_argument("--all", action="store_true", help="test every stored value of every space")
    ap.add_argument("--changed-since", metavar="REF",
                    help="test value files added or modified since REF, and untracked ones")
    ap.add_argument("--greedy", action="store_true",
                    help="remove each redundant value before testing the next (the set can go together)")
    ap.add_argument("--json", type=Path, metavar="FILE", help="write the redundant values as JSON")
    args = ap.parse_args(argv)
    if not (args.spaces or args.all or args.changed_since):
        ap.error("give space ids, --all or --changed-since REF")

    c = load_content()
    if bad := [s for s in args.spaces if s not in c.spaces]:
        ap.error(f"unknown space(s): {', '.join(bad)}")
    cands: set[tuple[str, str]] = set()
    if args.all:
        cands.update(stored_candidates(c))
    if args.spaces:
        cands.update(stored_candidates(c, args.spaces))
    if args.changed_since:
        cands.update(candidates_from_paths(c, changed_value_paths(args.changed_since)))
    cands_list = sorted(cands)

    found = find_redundant(c, cands_list, greedy=args.greedy)
    print(f"tested {len(cands_list)} stored true/false values; {len(found)} redundant"
          + ("" if args.greedy else " (each tested alone: values that derive each other are all listed;"
             " use --greedy for a set that can be deleted together)"))
    for r in found:
        print(f"REDUNDANT {r.path} = {str(r.value).lower()} via {r.theorem} ({r.status})")
    if args.json:
        args.json.write_text(json.dumps([asdict(r) for r in found], indent=1) + "\n", encoding="utf-8")
    return 1 if found else 0


if __name__ == "__main__":
    sys.exit(main())

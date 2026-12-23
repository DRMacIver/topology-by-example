"""Recompute the recorded bounds history without the properties dropped from the bounds.

    uv run tools/rewrite_bounds_history.py plan
    uv run tools/rewrite_bounds_history.py measure <SNAPSHOT-ID> --work DIR [--control]
    uv run tools/rewrite_bounds_history.py assemble --work DIR

This was a one-off (December 2026): 39 properties were marked ``counted: false`` and every
snapshot since 29 November was measured again without them, so that the chart follows one set of
properties throughout. ``data/bounds-history/original-snapshots.yaml`` keeps the measurements as
first recorded, which still decide every award ending in that period. The dropped properties stay
in each theory and are projected away, as for any other uncounted property.

A snapshot is measured in a checkout of its own commit, by that commit's own
``capture_bounds_snapshot`` restricted to the remaining properties. With ``--control`` nothing is
dropped, and the result should equal the original record. Seven commits get the small later fix
``SUBSET_SUMS``, without which their conditional sums refuse a restricted set. The first 24 snapshots predate that
function. As in the original reconstruction, they use the code of ``RECONSTRUCTION``, its fixed
roster of properties, and the Lean-verified pi-Base implications; the script for that
reconstruction was not kept, and controls match it exactly at the last of them and are
within 0.12 bits on the upper bound at the others tried.

Many of these commits, ``RECONSTRUCTION`` among them, were on branches and are not in the history of
``main``. Fetch a missing one first by its full id, which GitHub still serves: ``git fetch origin ID``.

Each measurement takes several minutes and is independent of the others: run them in parallel, for
example with ``plan | xargs -P 3 -I{} ... measure {} --work DIR``. Finished ones are skipped.
Exact counts are shared between runs: a count is reused when a SAT solver proves that the two
formulas are equivalent, so take neighbouring snapshots in order. Projecting properties away
needs a copy of the formula for each axiom context, so counts of a theory are divided into cubes.
"""

from __future__ import annotations

import argparse
import ast
import hashlib
import inspect
import json
import os
import pickle
import shutil
import subprocess
import sys
from dataclasses import replace
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[1]
HISTORY = ROOT / "data/bounds-history"
ORIGINAL = HISTORY / "original-snapshots.yaml"
RECONSTRUCTION = "4ecafee92"
RECONSTRUCTED = 24
#: Taught the conditional sum counts to work on part of the properties.
SUBSET_SUMS = "44cd3f968"
#: ``before_recount`` is in the one snapshot that began to count pending rows.
SCOPES = ("main", "all", "before_recount")
CHECKOUT = ("content", "src", "data", "tools", "rust", "notes", "lean")


def _load(path: Path) -> dict:
    return yaml.load(path.read_text(encoding="utf-8"), Loader=yaml.CSafeLoader)


def dropped_properties() -> list[str]:
    """Properties the original history measured that are no longer in the scoring set."""
    roster = {p.stem for p in (ROOT / "content/properties").glob("*.md")}
    raw = _load(HISTORY / "properties.yaml")
    scored = set(raw["initial"]) | {e["property"] for e in raw["admissions"]}
    uncounted = {p for p in roster if "\ncounted: false\n" in
                 (ROOT / f"content/properties/{p}.md").read_text(encoding="utf-8").split("\n---\n")[0] + "\n"}
    return sorted(uncounted - scored)


def _git(*args: str, cwd: Path = ROOT) -> None:
    subprocess.run(["git", *args], cwd=cwd, check=True)


def _checkout(commit: str, work: Path) -> Path:
    tree = work / "trees" / commit
    if not tree.exists():
        _git("worktree", "add", "-q", "--no-checkout", "--detach", str(tree), commit)
        _git("sparse-checkout", "set", *CHECKOUT, cwd=tree)
        _git("checkout", "-q", cwd=tree)
        sums = tree / "src/topology_by_example/finite_sums.py"
        if sums.exists() and "requires the full verified alphabet" in sums.read_text(encoding="utf-8"):
            patch = subprocess.run(
                ["git", "diff", f"{SUBSET_SUMS}~1", SUBSET_SUMS, "--", "src/topology_by_example/finite_sums.py",
                 "src/topology_by_example/sum_witnesses.py"], cwd=ROOT, check=True, capture_output=True).stdout
            subprocess.run(["git", "apply"], cwd=tree, input=patch, check=True)
    return tree


def measure(sid: str, work: Path, control: bool) -> None:
    out = work / ("control" if control else "measured") / f"{sid}.json"
    if out.exists():
        return
    out.parent.mkdir(parents=True, exist_ok=True)
    snaps = _load(ORIGINAL)["snapshots"]
    index = next(i for i, s in enumerate(snaps) if s["id"] == sid)
    early = index < RECONSTRUCTED
    tree = _checkout(RECONSTRUCTION if early else snaps[index]["commit"], work)
    content = tree / "content"
    if early:
        content = work / "early" / sid / "content"
        if not content.exists():
            content.parent.mkdir(parents=True, exist_ok=True)
            tar = subprocess.run(["git", "archive", snaps[index]["commit"], "content"], cwd=ROOT, check=True,
                                 capture_output=True).stdout
            subprocess.run(["tar", "x", "-C", str(content.parent)], input=tar, check=True)
            shutil.rmtree(content / "properties")
            shutil.copytree(tree / "content/properties", content / "properties")
    job = {"record": snaps[index], "previous": snaps[index - 1] if index else None, "early": early, "counts": str(work / "counts"),
           "divide": _dividing_source(),
           "content": str(content), "dropped": [] if control else dropped_properties(), "out": str(out)}
    env = {k: v for k, v in os.environ.items() if k != "VIRTUAL_ENV"}
    subprocess.run(["uv", "run", "-q", "--locked", "--no-dev", "--python", "3.13", "--with", "pyganak",
                    "python", str(Path(__file__).resolve()), "worker"],
                   cwd=tree, env=env, input=json.dumps(job), text=True, check=True)


def worker() -> None:
    """Runs inside the old checkout, importing that commit's package."""
    from topology_by_example import scoring
    from topology_by_example.content import load_content

    job = json.load(sys.stdin)
    rec, dropped = job["record"], frozenset(job["dropped"])
    c = load_content(Path(job["content"]))
    source = inspect.getsource(scoring.capture_bounds_snapshot)

    def patch(old: str, new: str) -> None:
        nonlocal source
        if source.count(old) != 1:
            raise SystemExit(f"{rec['id']}: cannot restrict its measurement at {old!r}")
        source = source.replace(old, new)

    measured = set(c.properties) - dropped
    if hasattr(scoring, "SnapshotMeasurement"):
        # These versions already project uncounted properties away.
        counted = type(c).counted_properties.fget
        measured &= set(counted(c))
        type(c).counted_properties = property(
            lambda self: {pid: p for pid, p in counted(self).items() if pid not in dropped})
    else:
        patch("tuple(sorted(c.properties))", "tuple(sorted(p for p in c.properties if p not in DROPPED))")
    if "c.properties.items() if p.main" in source:
        patch("c.properties.items() if p.main", "c.properties.items() if p.main and pid not in DROPPED")
        patch("None, extra_clauses=all_blocks", "all_props_list, extra_clauses=all_blocks")
    scoring.DROPPED = dropped
    _share_counts(Path(job["counts"]), job["divide"])
    exec(source, scoring.__dict__)
    if job["early"]:
        extract = scoring.extract_theory_cnf
        scoring.extract_theory_cnf = lambda c, **kw: _with_pi_base(extract(c, **kw), c)
    extra = {}
    if "previous" in inspect.signature(scoring.capture_bounds_snapshot).parameters:
        # Only its choice of columns for the lower bound is used, as a starting point.
        previous = job["previous"]
        previous["all"]["n_props"] = len(measured)
        extra["previous"] = scoring.BoundsSnapshot.from_dict(previous)
    snap = scoring.capture_bounds_snapshot(
        c, snapshot_id=rec["id"], date=rec["date"], commit=rec["commit"], label=rec["label"],
        include_studies=False, **extra).to_dict()
    out = Path(job["out"])
    partial = out.with_suffix(".tmp")
    partial.write_text(json.dumps({"id": rec["id"], **{k: snap[k] for k in SCOPES if k in snap}}, indent=1))
    partial.rename(out)


def _dividing_source() -> str:
    """The current library's functions for counting by cubes, for use inside older checkouts."""
    source = (ROOT / "src/topology_by_example/profile_dag.py").read_text(encoding="utf-8")
    wanted = {"_ganak_count", "split_cubes", "SPLIT_COUNT_OPEN"}
    found = [node for node in ast.parse(source).body
             if getattr(node, "name", None) in wanted
             or isinstance(node, ast.AnnAssign) and getattr(node.target, "id", None) in wanted
             or isinstance(node, ast.Assign) and getattr(node.targets[0], "id", None) in wanted]
    if len(found) != len(wanted):
        raise SystemExit("cannot find the functions that divide a count into cubes")
    return "from __future__ import annotations\n" + "\n".join(ast.unparse(node) for node in found)


def _share_counts(cache: Path, dividing: str) -> None:
    import pyganak
    from pysat.solvers import Solver
    from topology_by_example import profile_dag

    divide = {"_pyganak": pyganak, "Solver": Solver}
    exec(dividing, divide)

    cache.mkdir(exist_ok=True)
    real, seen = profile_dag.exact_model_count, {}

    def entails(formula, clauses) -> bool:
        with Solver(name="cadical153", bootstrap_with=[list(c) for c in formula]) as solver:
            return all(not solver.solve(assumptions=[-x for x in c]) for c in clauses)

    def count(nvars, clauses, sampling_set=None, *, prefer_pyganak=True, **options):
        formula = frozenset(tuple(sorted(set(c), key=abs)) for c in clauses)
        if len(formula) < 500:
            return real(nvars, clauses, sampling_set, prefer_pyganak=prefer_pyganak, **options)
        projection = None if sampling_set is None else tuple(sorted(set(sampling_set)))
        kind = hashlib.sha256(repr((nvars, projection)).encode()).hexdigest()[:20]
        for path in sorted(cache.glob(f"{kind}-*.pickle")):
            if path not in seen:
                seen[path] = pickle.loads(path.read_bytes())
            old, result = seen[path]
            if entails(formula, old - formula) and entails(old, formula - old):
                return result
        # Only counts of a theory divide well, not those of the finite sums.
        # Later versions ask for it themselves (``split=True``).
        caller = sys._getframe(1).f_code.co_name
        if not options and projection and len(projection) > 200 and caller in ("count_zfc", "count_all_conditional_union"):
            listed = [tuple(c) for c in clauses]
            result = sum(divide["_ganak_count"](nvars, listed, projection, cube)
                         for cube in divide["split_cubes"](nvars, listed, projection)), "pyganak"
        else:
            result = real(nvars, clauses, sampling_set, prefer_pyganak=prefer_pyganak, **options)
        name = hashlib.sha256(repr(sorted(formula)).encode()).hexdigest()[:20]
        partial = cache / f"{name}.{os.getpid()}"
        partial.write_bytes(pickle.dumps((formula, result)))
        partial.rename(cache / f"{kind}-{name}.pickle")
        return result

    profile_dag.exact_model_count = count


def _with_pi_base(theory, c):
    names = {}
    for pid, prop in c.properties.items():
        if uid := prop.cross_ids.get("pi-base"):
            names[uid.lstrip("~")] = (pid, not uid.startswith("~"))

    def atoms(formula: dict) -> list:
        return [a for part in formula["and"] for a in atoms(part)] if "and" in formula else list(formula.items())

    def lit(uid: str, value: bool) -> int:
        pid, sign = names[uid]
        return theory.var[pid] if value == sign else -theory.var[pid]

    clauses = set(theory.zfc_clauses)
    for t in _load(Path("data/sources/pi-base/theorems.yaml")):
        given = atoms(t["if"])
        if all(uid in names for uid, _ in given):
            for uid, value in atoms(t["then"]):
                if uid in names:
                    clause = {-lit(*a) for a in given} | {lit(uid, value)}
                    if not any(-x in clause for x in clause):
                        clauses.add(tuple(sorted(clause, key=abs)))
    return replace(theory, zfc_clauses=tuple(sorted(clauses)))


def assemble(work: Path) -> None:
    from topology_by_example.scoring import ScopeBounds, load_bounds_history, save_bounds_history

    history = []
    for snap in load_bounds_history(ORIGINAL):
        new = json.loads((work / "measured" / f"{snap.id}.json").read_text())
        scopes = {}
        for key in SCOPES:
            if key not in new:
                continue
            b = ScopeBounds.from_dict(new[key])
            if b.l_zfc_closure is not None and b.l_zfc_closure < b.l_zfc_named:
                b = replace(b, l_zfc_closure=b.l_zfc_named)
            scopes[key] = b
        if ("before_recount" in scopes) != (snap.before_recount is not None):
            raise SystemExit(f"{snap.id}: before_recount differs from the original record")
        # An expansion that only added properties since dropped is no longer one.
        grew = bool(history) and history[-1].all_props.n_props < scopes["all"].n_props
        history.append(replace(snap, main=scopes["main"], all_props=scopes["all"],
                               before_recount=scopes.get("before_recount"),
                               legacy_change=snap.legacy_change and grew))
    save_bounds_history(history, HISTORY / "snapshots.yaml")
    print(f"Rewrote {len(history)} snapshots.")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("command", choices=("plan", "measure", "assemble", "worker"))
    parser.add_argument("snapshot", nargs="?")
    parser.add_argument("--work", type=Path)
    parser.add_argument("--control", action="store_true", help="drop nothing, to compare with the original record")
    args = parser.parse_args()
    if args.command == "worker":
        return worker()
    if args.command == "plan":
        print("\n".join(s["id"] for s in _load(ORIGINAL)["snapshots"]))
        return None
    if args.work is None or (args.command == "measure") != bool(args.snapshot):
        parser.error("measure needs a snapshot and --work; assemble needs --work")
    if args.command == "measure":
        return measure(args.snapshot, args.work.resolve(), args.control)
    return assemble(args.work.resolve())


if __name__ == "__main__":
    main()

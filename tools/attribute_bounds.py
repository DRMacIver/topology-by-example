"""Plan cumulative measurements and write a single shared row award to stdout."""

from __future__ import annotations

import argparse
import datetime as dt
import json
import re
import subprocess
from pathlib import Path

import yaml

from topology_by_example.bounds_credit import (
    CREDIT,
    apportion,
    boundary,
    measurement,
    ordered_prs,
    parse_shared_award,
)
from topology_by_example.scoring import (
    DEFAULT_SNAPSHOTS_REL,
    ORIGINAL_SNAPSHOTS_REL,
    BoundsSnapshot,
    award_history,
    load_bounds_history,
)


def plan(records: list[dict]) -> list[dict]:
    """Accept a reviewed manifest or the relevant fields of gh pr list --json."""
    if not isinstance(records, list) or not records or not all(isinstance(r, dict) for r in records):
        raise ValueError("expected a nonempty list of PRs")
    steps = []
    heads = {}
    for record in records:
        step = {k: record[k] for k in ("number", "createdAt", "depends_on", *CREDIT) if k in record}
        # YAML readers can decode unquoted GitHub timestamps as datetimes.
        stamp = step.get("createdAt")
        if isinstance(stamp, dt.datetime) and stamp.utcoffset() == dt.timedelta(0):
            step["createdAt"] = stamp.strftime("%Y-%m-%dT%H:%M:%SZ")
        if author := record.get("author"):
            step.setdefault("github", author["login"])
            step.setdefault("contributor", author.get("name"))
        if "headRefOid" in record:
            sha = record["headRefOid"]
            if not re.fullmatch("[0-9a-f]{40}", sha):
                raise ValueError(f"invalid head SHA {sha!r}")
            heads[step["number"]] = sha
        steps.append(step)

    ordered = ordered_prs(steps)  # validate before matching by PR number
    if not heads:
        return ordered
    if len(heads) != len(steps):
        raise ValueError("supply fetched heads for every PR or list dependencies explicitly")
    if len(set(heads.values())) != len(heads):
        raise ValueError("duplicate head: keep only its earliest valid submission")
    # Walk the graph once, passing the set of dependent PRs down to each parent.
    graph = subprocess.run(["git", "rev-list", "--parents", "--topo-order", *heads.values()],
                           text=True, capture_output=True)
    if graph.returncode:
        raise ValueError("fetch the reviewed PR heads before comparing dependencies")
    numbers = {sha: n for n, sha in heads.items()}
    dependants = {}
    ancestors = {n: set() for n in heads}
    remaining = set(numbers)
    for line in graph.stdout.splitlines():
        sha, *parents = line.split()
        children = dependants.pop(sha, set())
        if sha in remaining:
            n = numbers[sha]
            for child in children:
                ancestors[child].add(n)
            remaining.remove(sha)
            if not remaining:
                break
            children.add(n)
        for parent in parents:
            dependants.setdefault(parent, set()).update(children)
    for step in steps:
        deps = set(step.get("depends_on", [])) | ancestors[step["number"]]
        if deps:
            step["depends_on"] = sorted(deps)
    return ordered_prs(steps)


def build_award(history, steps, *, base, head, award_id, measurements, notes):
    steps = [dict(s) for s in steps]
    snapshots = {s.id: s for s in history}
    if not {base, head} <= snapshots.keys():
        raise ValueError("unknown base or head snapshot")
    for step in steps:
        if step["number"] in measurements:
            step["after"] = measurement(measurements[step["number"]])
    if measurements.keys() - {s["number"] for s in steps}:
        raise ValueError("measurement for a PR outside the batch")
    report, shares = apportion(history, base, head, steps)
    for step, _, _, points in shares:
        step["points"] = points
    raw = dict(id=award_id, date=snapshots[head].date, scope="all", base_snapshot=base,
               head_snapshot=head, delta_bits_mature=report.effective_delta_bits,
               points=report.points, steps=steps, notes=notes)
    parse_shared_award(raw, history, source=award_id, expected_id=award_id)
    return raw


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("manifest", type=Path, help="reviewed JSON or YAML list of contributing PRs")
    parser.add_argument("--plan", action="store_true", help="list the merge order and required checkpoints")
    parser.add_argument("--base")
    parser.add_argument("--head")
    parser.add_argument("--id")
    parser.add_argument("--notes", default="")
    parser.add_argument("--after", action="append", default=[], metavar="PR=FILE",
                        help="cumulative snapshot JSON after this PR, repeat at each credit boundary")
    args = parser.parse_args()
    try:
        steps = plan(yaml.safe_load(args.manifest.read_text()))
        if args.plan:
            for i, pr in enumerate(steps):
                measure = i + 1 < len(steps) and boundary(pr, steps[i + 1])
                print(f"#{pr['number']} {pr['contributor']}" + ("  [measure]" if measure else ""))
            return
        if not (args.base and args.head and args.id):
            parser.error("provide --base, --head and --id to issue an award")
        measurements = {}
        for item in args.after:
            n, filename = item.split("=", 1)
            if int(n) in measurements:
                raise ValueError(f"duplicate measurement for #{n}")
            measurements[int(n)] = BoundsSnapshot.from_dict(json.loads(Path(filename).read_text()))
        history = award_history(load_bounds_history(DEFAULT_SNAPSHOTS_REL),
                                load_bounds_history(ORIGINAL_SNAPSHOTS_REL), args.head)
        raw = build_award(history, steps, base=args.base,
                          head=args.head, award_id=args.id, measurements=measurements, notes=args.notes)
    except (OSError, ValueError, TypeError, KeyError, yaml.YAMLError) as exc:
        parser.error(str(exc))
    print(yaml.safe_dump(raw, sort_keys=False, allow_unicode=True, width=100), end="")


if __name__ == "__main__":
    main()

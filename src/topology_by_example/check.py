"""Command-line check of a source layer.

Usage: ``uv run python -m topology_by_example.check [--source steen-seebach-2e] [--strict] [--fill-in]``

The check depends on the layer's ``kind`` in ``data/sources/index.yaml``: a
``charts`` layer is validated and its charts cross-checked (below); a
``pi-base`` layer is validated and every space's traits are run through the
deduction engine, which must find no contradiction (``--strict`` and
``--fill-in`` do not apply).

Exit status: 0 if valid (or not yet populated), 1 on validation problems.
With ``--strict``, also 1 on any cross-chart disagreement not listed in the
source's ``known_inconsistencies.yaml``, or on a listed one that no longer
occurs exactly as listed.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

from . import SOURCES_DIR
from .pibase import load_pibase, validate_pibase
from .sources import CHARTS_KIND, INDEX_FILES, PIBASE_KIND, load_source, source_kind
from .validate import (
    classify_disagreements,
    cross_chart_report,
    format_disagreement,
    format_fill_in,
    format_known,
    validate,
)


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(prog="python -m topology_by_example.check", description=__doc__.splitlines()[0])
    parser.add_argument("--source", default="steen-seebach-2e", help="source id (directory under data/sources)")
    parser.add_argument("--sources-dir", type=Path, default=SOURCES_DIR, help=argparse.SUPPRESS)
    parser.add_argument(
        "--strict",
        action="store_true",
        help="fail on unexpected cross-chart disagreements and on stale known_inconsistencies.yaml entries",
    )
    parser.add_argument(
        "--fill-in",
        action="store_true",
        help="list every fill-in candidate (definite in one chart, blank or ? in another)",
    )
    args = parser.parse_args(argv)

    kind = source_kind(args.sources_dir, args.source)
    if kind == PIBASE_KIND:
        return check_pibase(args.sources_dir / args.source)
    if kind not in (None, CHARTS_KIND):
        print(f"Source {args.source!r} has kind {kind!r} in index.yaml: there is no layer to check.")
        return 1

    source = load_source(args.sources_dir / args.source)
    print(f"Source: {args.source} ({source.path})")
    problems = validate(source)

    if source.is_empty:
        missing = f" (missing: {', '.join(source.missing_files)})" if source.missing_files else ""
        print(f"Data not yet populated: {', '.join(INDEX_FILES)} contain no entries{missing}.")
    else:
        print(f"Loaded {len(source.properties)} properties, {len(source.spaces)} spaces, {len(source.charts)} charts.")
        if source.missing_files:
            print(f"Note: missing index files: {', '.join(source.missing_files)}")

    if problems:
        print(f"\n{len(problems)} validation problem(s):")
        for p in problems:
            print(f"  - {p}")
    else:
        print("\nValidation: OK")

    if source.is_empty:
        return 1 if problems else 0

    report = cross_chart_report(source)
    print(
        f"\nCross-chart consistency: {report.overlapping} (space, property) pair(s) have a definite mark "
        f"(1/0/-) in more than one chart; {len(report.disagreements)} disagreement(s)."
    )
    status = classify_disagreements(source, report)
    print(f"  known (as printed; known_inconsistencies.yaml): {len(status.known)}")
    for d, k in status.known:
        print(f"    - {format_disagreement(d)}  [{k.note}]")
    print(f"  unexpected: {len(status.unexpected)}")
    for d in status.unexpected:
        print(f"    - {format_disagreement(d)}")
    if status.stale:
        print(f"  listed in known_inconsistencies.yaml but no longer occurring as listed: {len(status.stale)}")
        for k in status.stale:
            print(f"    - {format_known(k)}")
    print(
        f"\nFill-in candidates (definite in one chart, blank or ? in another): {len(report.fill_in_candidates)}"
        + ("" if args.fill_in or not report.fill_in_candidates else " (use --fill-in to list)")
    )
    if args.fill_in:
        for f in report.fill_in_candidates:
            print(f"  - {format_fill_in(f)}")

    failed = bool(problems) or (args.strict and not status.ok)
    return 1 if failed else 0


def check_pibase(path: Path) -> int:
    pb = load_pibase(path)
    print(f"Source: {path.name} ({path}; kind {PIBASE_KIND!r})")
    if pb.snapshot is not None:
        print(f"Snapshot of {pb.snapshot.repository} at {pb.snapshot.commit} ({pb.snapshot.commit_date})")
    print(
        f"Loaded {len(pb.properties)} properties, {len(pb.spaces)} spaces, {len(pb.theorems)} theorems, "
        f"{len(pb.traits)} asserted traits."
    )
    problems = validate_pibase(pb)
    if problems:
        print(f"\n{len(problems)} validation problem(s):")
        for p in problems:
            print(f"  - {p}")
    else:
        print("\nValidation: OK")
    contradictions = []
    known = 0
    for uid in sorted(pb.spaces):
        d = pb.deduce(uid)
        known += len(d.values)
        if not d.ok:
            proof = d.contradiction_proof()
            contradictions.append(f"{uid}: theorems {', '.join(proof.theorems)} from {', '.join(proof.assumptions)}")
    total = len(pb.spaces) * len(pb.properties)
    print(
        f"\nDeduction: {known} of {total} (space, property) values known "
        f"({len(pb.traits)} asserted, {known - len(pb.traits)} deduced); {len(contradictions)} contradiction(s)."
    )
    for c in contradictions:
        print(f"  - {c}")
    if pb.snapshot is not None and pb.snapshot.import_notes:
        print(f"\nImport notes ({len(pb.snapshot.import_notes)}):")
        for n in pb.snapshot.import_notes:
            print(f"  - {n}")
    return 1 if problems or contradictions else 0


if __name__ == "__main__":
    sys.exit(main())

"""Compare two source layers (e.g. two editions) chart cell by chart cell.

Usage: ``uv run python -m topology_by_example.compare <source-a> <source-b> [--format text|csv|json] [-o FILE]``

Cells are compared where chart id, space number and property id coincide.
Each compared cell gets one kind (first match wins):

* ``unreadable``: ``?`` on either side (counted separately per side);
* ``same``: identical marks;
* ``dash``: a change involving ``-``;
* ``blank-to-mark``: blank in A, 1/0 in B;
* ``mark-to-blank``: 1/0 in A, blank in B;
* ``flip``: 1 <-> 0.

Also reported: cells present in only one source, chart ids present in only
one, spaces-index differences (id/name/page per number) and properties-index
differences (ids present in only one; ``defined`` page changes).

This is a report: neither layer is ever patched from the other.
"""

from __future__ import annotations

import argparse
import csv
import io
import json
import sys
from collections import Counter
from dataclasses import asdict, dataclass, field
from pathlib import Path

from . import SOURCES_DIR
from .sources import CHARTS_KIND, Source, load_source

KINDS = ("same", "blank-to-mark", "mark-to-blank", "flip", "dash", "unreadable")


def cell_kind(a: str, b: str) -> str:
    if a == "?" or b == "?":
        return "unreadable"
    if a == b:
        return "same"
    if a == "-" or b == "-":
        return "dash"
    if a == "":
        return "blank-to-mark"
    if b == "":
        return "mark-to-blank"
    return "flip"


@dataclass(frozen=True)
class CellChange:
    chart: str
    space: int
    property: str
    a: str
    b: str
    kind: str


@dataclass
class ChartComparison:
    chart: str
    counts: Counter = field(default_factory=Counter)
    unreadable_a: int = 0  # compared cells with ? in A
    unreadable_b: int = 0  # compared cells with ? in B
    only_a: int = 0  # cells in A whose (space, property) is not in B's chart
    only_b: int = 0
    changes: list[CellChange] = field(default_factory=list)  # every compared cell that is not "same"


@dataclass(frozen=True)
class IndexChange:
    kind: str  # "space" or "property"
    key: str  # space number or property id
    field: str  # e.g. "name", "page", "defined.page", "present"
    a: object
    b: object


@dataclass
class Comparison:
    a: str
    b: str
    charts: list[ChartComparison]
    charts_only_a: list[str]
    charts_only_b: list[str]
    index_changes: list[IndexChange]


def _cells(source: Source) -> dict[str, dict[tuple[int, str], str]]:
    return {c.id: {(x.space, x.property): x.mark for x in c.long_form()} for c in source.charts}


def compare_sources(a: Source, b: Source) -> Comparison:
    ca, cb = _cells(a), _cells(b)
    charts = []
    for chart_id in [c.id for c in a.charts if c.id in cb]:
        cmp = ChartComparison(chart_id)
        xa, xb = ca[chart_id], cb[chart_id]
        for key in sorted(xa.keys() & xb.keys()):
            ma, mb = xa[key], xb[key]
            kind = cell_kind(ma, mb)
            cmp.counts[kind] += 1
            cmp.unreadable_a += ma == "?"
            cmp.unreadable_b += mb == "?"
            if kind != "same":
                cmp.changes.append(CellChange(chart_id, key[0], key[1], ma, mb, kind))
        cmp.only_a = len(xa.keys() - xb.keys())
        cmp.only_b = len(xb.keys() - xa.keys())
        charts.append(cmp)

    changes: list[IndexChange] = []
    sa, sb = {s.number: s for s in a.spaces}, {s.number: s for s in b.spaces}
    for n in sorted(sa.keys() | sb.keys()):
        if n not in sb or n not in sa:
            changes.append(IndexChange("space", str(n), "present", n in sa, n in sb))
            continue
        for f in ("id", "name", "page"):
            va, vb = getattr(sa[n], f), getattr(sb[n], f)
            if va != vb:
                changes.append(IndexChange("space", str(n), f, va, vb))
    pa, pb = {p.id: p for p in a.properties}, {p.id: p for p in b.properties}
    for pid in [p.id for p in a.properties] + [p.id for p in b.properties if p.id not in pa]:
        if pid not in pb or pid not in pa:
            changes.append(IndexChange("property", pid, "present", pid in pa, pid in pb))
            continue
        va = pa[pid].defined.page if pa[pid].defined else None
        vb = pb[pid].defined.page if pb[pid].defined else None
        if va != vb:
            changes.append(IndexChange("property", pid, "defined.page", va, vb))

    return Comparison(
        a=a.id,
        b=b.id,
        charts=charts,
        charts_only_a=[c.id for c in a.charts if c.id not in cb],
        charts_only_b=[c.id for c in b.charts if c.id not in ca],
        index_changes=changes,
    )


def _show(mark: str) -> str:
    return "blank" if mark == "" else mark


def summary_line(c: ChartComparison) -> str:
    counts = ", ".join(f"{k}={c.counts.get(k, 0)}" for k in KINDS)
    return (
        f"{c.chart}: {sum(c.counts.values())} compared: {counts} "
        f"(? in A: {c.unreadable_a}, ? in B: {c.unreadable_b}); only in A: {c.only_a}, only in B: {c.only_b}"
    )


def to_text(cmp: Comparison) -> str:
    out = [f"A = {cmp.a}, B = {cmp.b}", "", "Charts (cells where chart, space and property coincide):"]
    out += [f"  {summary_line(c)}" for c in cmp.charts]
    if cmp.charts_only_a or cmp.charts_only_b:
        out.append(f"  charts only in A: {cmp.charts_only_a}; only in B: {cmp.charts_only_b}")
    out += ["", "Changed cells (A -> B):"]
    for c in cmp.charts:
        for ch in c.changes:
            out.append(f"  {ch.chart} space {ch.space}, {ch.property}: {_show(ch.a)} -> {_show(ch.b)} ({ch.kind})")
    out += ["", f"Index differences: {len(cmp.index_changes)}"]
    for ic in cmp.index_changes:
        if ic.field == "present":
            where = "A only" if ic.a else "B only"
            out.append(f"  {ic.kind} {ic.key}: {where}")
        else:
            out.append(f"  {ic.kind} {ic.key}: {ic.field}: {ic.a!r} -> {ic.b!r}")
    return "\n".join(out) + "\n"


def to_csv(cmp: Comparison) -> str:
    buf = io.StringIO()
    w = csv.writer(buf, lineterminator="\n")
    w.writerow(["section", "chart", "space", "property", "field", "a", "b", "kind"])
    for c in cmp.charts:
        for ch in c.changes:
            w.writerow(["cell", ch.chart, ch.space, ch.property, "mark", _show(ch.a), _show(ch.b), ch.kind])
    for ic in cmp.index_changes:
        space, prop = (ic.key, "") if ic.kind == "space" else ("", ic.key)
        w.writerow([ic.kind, "", space, prop, ic.field, ic.a, ic.b, ""])
    return buf.getvalue()


def to_json(cmp: Comparison) -> str:
    data = {
        "a": cmp.a,
        "b": cmp.b,
        "charts": [
            {
                "chart": c.chart,
                "counts": {k: c.counts.get(k, 0) for k in KINDS},
                "unreadable_a": c.unreadable_a,
                "unreadable_b": c.unreadable_b,
                "only_a": c.only_a,
                "only_b": c.only_b,
                "changes": [asdict(ch) for ch in c.changes],
            }
            for c in cmp.charts
        ],
        "charts_only_a": cmp.charts_only_a,
        "charts_only_b": cmp.charts_only_b,
        "index_changes": [asdict(ic) for ic in cmp.index_changes],
    }
    return json.dumps(data, indent=1, ensure_ascii=False) + "\n"


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(prog="python -m topology_by_example.compare", description=__doc__.splitlines()[0])
    parser.add_argument("a", help="first source id (e.g. steen-seebach)")
    parser.add_argument("b", help="second source id (e.g. steen-seebach-2e)")
    parser.add_argument("--sources-dir", type=Path, default=SOURCES_DIR, help=argparse.SUPPRESS)
    parser.add_argument("--format", choices=["text", "csv", "json"], default="text")
    parser.add_argument("-o", "--output", type=Path, help="write to FILE instead of stdout")
    args = parser.parse_args(argv)

    sources = []
    for sid in (args.a, args.b):
        src = load_source(args.sources_dir / sid)
        if src.kind not in (None, CHARTS_KIND):
            print(f"compare: source {sid!r} has kind {src.kind!r}, not a chart layer", file=sys.stderr)
            return 1
        if not src.path.is_dir() or src.is_empty:
            print(f"compare: source {sid!r} is missing or not populated", file=sys.stderr)
            return 1
        if src.problems:
            print(f"compare: warning: {sid} has load problems; run the check CLI", file=sys.stderr)
        sources.append(src)
    cmp = compare_sources(*sources)
    text = {"text": to_text, "csv": to_csv, "json": to_json}[args.format](cmp)
    if args.output:
        args.output.write_text(text, encoding="utf-8")
    else:
        sys.stdout.write(text)
    if args.format != "text":
        for c in cmp.charts:
            print(summary_line(c), file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())

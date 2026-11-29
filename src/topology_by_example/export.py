"""Export the merged (all-charts) view of a source layer in long form.

Usage: ``uv run python -m topology_by_example.export [--source steen-seebach-2e] [--format csv|json] [-o FILE]``

One record per (space, property) pair appearing in at least one chart, with
the merged status and each chart's raw mark. Output goes to stdout, or to
FILE with ``-o``; a summary of status counts goes to stderr. The export is
derived data: do not write it into ``data/``.

CSV columns: ``space, space_id, space_name, property, status, unknown_reason,
mark_<chart>...`` (one ``mark_`` column per chart, in charts.yaml order). In a
mark column, ``blank`` means the cell is blank in that chart and an empty
field means the pair does not appear in that chart. JSON is a list of objects
with the same fields, ``marks`` being a mapping chart id -> raw mark (``""``
for blank; charts where the pair does not appear are omitted).
"""

from __future__ import annotations

import argparse
import csv
import io
import json
import sys
from pathlib import Path

from . import SOURCES_DIR
from .merged import format_counts, merged_view, status_counts
from .sources import CHARTS_KIND, load_source
from .validate import validate


def to_csv(claims, chart_ids: list[str]) -> str:
    buf = io.StringIO()
    w = csv.writer(buf, lineterminator="\n")
    w.writerow(["space", "space_id", "space_name", "property", "status", "unknown_reason"] + [f"mark_{c}" for c in chart_ids])
    for c in claims:
        marks = [("blank" if c.marks[ch] == "" else c.marks[ch]) if ch in c.marks else "" for ch in chart_ids]
        w.writerow([c.space, c.space_id or "", c.space_name or "", c.property, c.status, c.unknown_reason or ""] + marks)
    return buf.getvalue()


def to_json(claims) -> str:
    records = [
        {
            "space": c.space,
            "space_id": c.space_id,
            "space_name": c.space_name,
            "property": c.property,
            "status": str(c.status),
            "unknown_reason": str(c.unknown_reason) if c.unknown_reason else None,
            "marks": c.marks,
        }
        for c in claims
    ]
    return json.dumps(records, indent=1, ensure_ascii=False) + "\n"


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(prog="python -m topology_by_example.export", description=__doc__.splitlines()[0])
    parser.add_argument("--source", default="steen-seebach-2e", help="source id (directory under data/sources)")
    parser.add_argument("--sources-dir", type=Path, default=SOURCES_DIR, help=argparse.SUPPRESS)
    parser.add_argument("--format", choices=["csv", "json"], default="csv")
    parser.add_argument("-o", "--output", type=Path, help="write to FILE instead of stdout")
    args = parser.parse_args(argv)

    source = load_source(args.sources_dir / args.source)
    if source.kind not in (None, CHARTS_KIND):
        print(f"export: source {args.source!r} has kind {source.kind!r}, not a chart layer", file=sys.stderr)
        return 1
    problems = validate(source)
    if problems:
        print(
            f"export: {len(problems)} validation problem(s) in {args.source}; "
            "run `python -m topology_by_example.check` and fix them first.",
            file=sys.stderr,
        )
        return 1

    claims = merged_view(source)
    chart_ids = [c.id for c in source.charts]
    text = to_csv(claims, chart_ids) if args.format == "csv" else to_json(claims)
    if args.output:
        args.output.write_text(text, encoding="utf-8")
    else:
        sys.stdout.write(text)

    print(f"all charts: {format_counts(status_counts(claims))}", file=sys.stderr)
    for chart_id in chart_ids:
        sub = [c for c in claims if chart_id in c.marks]
        print(f"pairs in {chart_id}: {format_counts(status_counts(sub))}", file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())

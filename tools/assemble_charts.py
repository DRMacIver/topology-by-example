# /// script
# requires-python = ">=3.11"
# dependencies = []
# ///
"""Assemble the final chart CSVs of a source layer from the two raw readings and the
adjudications.

Inputs (under ``data/sources/<source>/transcription/``, default source
``steen-seebach``):

* ``vision/<key>.csv``   reading A (vision transcription), one wide CSV per page (half)
* ``cv/<key>.csv``       reading B (template matching), same shape
* ``adjudications.csv``  ``chart,pdf_page[,half],space,property,vision,cv,final,note``

where ``<key>`` is ``<chart>-pNNN`` or ``<chart>-pNNN-<L|R>`` (NNN = PDF page; the
L/R half is used when a PDF page holds two printed pages, as in the first edition's
scan). The page keys are taken from the files present. ``adjudications.csv`` has a
``half`` column exactly when the source's keys carry a half. For every cell the final
value is the adjudicated value if there is an adjudication, otherwise the value both
readings agree on. The script fails loudly if

* the two readings of a page differ in shape (rows / columns),
* a cell where the readings differ has no adjudication,
* an adjudication names a cell that does not exist, is duplicated, or records
  ``vision``/``cv`` values that no longer match the raw readings,
* any value is outside the cell alphabet ``1 0 - (empty) ?``.

Output: ``charts/<chart>.csv`` for every chart. Pages are taken in order (PDF page,
then L before R). Consecutive pages of a chart that have the same rows and disjoint
columns (the General Reference Chart, split by columns across a spread) are joined
column-wise; otherwise pages are stacked row-wise and must have identical columns.

Usage::

    uv run tools/assemble_charts.py [--source ID] [--check]   # --check: verify outputs are up to date
"""

from __future__ import annotations

import argparse
import csv
import re
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCES = ROOT / "data" / "sources"
DEFAULT_SOURCE = "steen-seebach"
ALPHABET = {"1", "0", "-", "", "?"}
KEY_RE = re.compile(r"^(?P<chart>[a-z0-9-]+?)-p(?P<page>\d{3})(?:-(?P<half>[LR]))?$")


class AssemblyError(Exception):
    pass


def read_half(path: Path) -> tuple[list[int], list[str], dict[tuple[int, str], str]]:
    with path.open(newline="") as f:
        rows = list(csv.reader(f))
    if not rows or rows[0][0] != "space":
        raise AssemblyError(f"{path}: bad header")
    props = rows[0][1:]
    spaces, cells = [], {}
    for r in rows[1:]:
        if len(r) != len(props) + 1:
            raise AssemblyError(f"{path}: row {r[:1]} has {len(r) - 1} cells, expected {len(props)}")
        s = int(r[0])
        spaces.append(s)
        for p, v in zip(props, r[1:]):
            if v not in ALPHABET:
                raise AssemblyError(f"{path}: space {s} {p}: bad cell {v!r}")
            cells[(s, p)] = v
    return spaces, props, cells


def read_adjudications(path: Path, halves: bool) -> dict[tuple[str, int, str], dict]:
    adj = {}
    with path.open(newline="") as f:
        reader = csv.DictReader(f)
        expected = ["chart", "pdf_page"] + (["half"] if halves else []) + [
            "space", "property", "vision", "cv", "final", "note"]
        if reader.fieldnames != expected:
            raise AssemblyError(f"{path}: header {reader.fieldnames} != {expected}")
        for i, r in enumerate(reader, start=2):
            key = f"{r['chart']}-p{int(r['pdf_page']):03d}" + (f"-{r['half']}" if halves else "")
            k = (key, int(r["space"]), r["property"])
            if k in adj:
                raise AssemblyError(f"{path}:{i}: duplicate adjudication for {k}")
            for col in ("vision", "cv", "final"):
                if r[col] not in ALPHABET:
                    raise AssemblyError(f"{path}:{i}: bad {col} value {r[col]!r}")
            if not r["note"].strip():
                raise AssemblyError(f"{path}:{i}: adjudication without a note")
            adj[k] = r
    return adj


def assemble(tr: Path) -> dict[str, tuple[list[str], list[list[str]]]]:
    keys = sorted(p.stem for p in (tr / "vision").glob("*.csv"))
    cv_keys = sorted(p.stem for p in (tr / "cv").glob("*.csv"))
    if not keys:
        raise AssemblyError(f"no readings in {tr / 'vision'}")
    if keys != cv_keys:
        raise AssemblyError(f"vision and cv pages differ: {set(keys) ^ set(cv_keys)}")
    matches = {}
    for key in keys:
        m = KEY_RE.match(key)
        if not m:
            raise AssemblyError(f"bad page key {key!r}")
        matches[key] = m
    has_half = {m["half"] is not None for m in matches.values()}
    if len(has_half) != 1:
        raise AssemblyError("page keys mix <chart>-pNNN and <chart>-pNNN-<L|R> forms")
    with_halves = has_half.pop()
    adj = read_adjudications(tr / "adjudications.csv", with_halves)
    used = set()
    missing = []
    halves: dict[str, list[tuple[int, str, list[int], list[str], dict]]] = defaultdict(list)
    for key in keys:
        m = matches[key]
        sa, pa, a = read_half(tr / "vision" / f"{key}.csv")
        sb, pb, b = read_half(tr / "cv" / f"{key}.csv")
        if sa != sb or pa != pb:
            raise AssemblyError(f"{key}: vision and cv readings differ in rows or columns")
        final = {}
        for cell, va in a.items():
            vb = b[cell]
            k = (key, *cell)
            if k in adj:
                r = adj[k]
                if (r["vision"], r["cv"]) != (va, vb):
                    raise AssemblyError(
                        f"stale adjudication {k}: records vision={r['vision']!r} cv={r['cv']!r}, "
                        f"raw readings are vision={va!r} cv={vb!r}")
                final[cell] = r["final"]
                used.add(k)
            elif va == vb:
                final[cell] = va
            else:
                missing.append(f"{key} space {cell[0]} {cell[1]}: vision={va!r} cv={vb!r}")
        halves[m["chart"]].append((int(m["page"]), m["half"] or "", sa, pa, final))
    if missing:
        raise AssemblyError(f"{len(missing)} differing cell(s) without an adjudication:\n  "
                            + "\n  ".join(missing))
    unknown = set(adj) - used
    if unknown:
        raise AssemblyError(f"adjudications for cells not in any page: {sorted(unknown)}")

    charts = {}
    for chart, hs in halves.items():
        hs.sort(key=lambda h: (h[0], h[1]))
        # join consecutive pages with identical rows and disjoint columns
        # (a block of the chart split by columns across a page or spread)
        blocks: list[tuple[list[int], list[str], dict, int]] = []
        for page, half, spaces, props, cells in hs:
            if blocks and blocks[-1][0] == spaces and not set(blocks[-1][1]) & set(props):
                bs, bp, bc, _ = blocks[-1]
                blocks[-1] = (bs, bp + props, {**bc, **cells}, page)
            else:
                blocks.append((spaces, list(props), dict(cells), page))
        header = blocks[0][1]
        rows, seen = [], set()
        for spaces, props, cells, page in blocks:
            if props != header:
                raise AssemblyError(f"{chart}: column mismatch between pages ({page})")
            for s in spaces:
                if s in seen:
                    raise AssemblyError(f"{chart}: space {s} appears twice")
                seen.add(s)
                rows.append([str(s)] + [cells[(s, p)] for p in header])
        charts[chart] = (header, rows)
    return charts


def render(header: list[str], rows: list[list[str]]) -> str:
    import io
    buf = io.StringIO()
    w = csv.writer(buf, lineterminator="\n")
    w.writerow(["space"] + header)
    w.writerows(rows)
    return buf.getvalue()


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--source", default=DEFAULT_SOURCE,
                    help=f"source layer under data/sources/ (default: {DEFAULT_SOURCE})")
    ap.add_argument("--check", action="store_true", help="only verify the outputs are up to date")
    args = ap.parse_args()
    src = SOURCES / args.source
    if not src.is_dir():
        sys.exit(f"assemble_charts: ERROR: no source layer {src}")
    out = src / "charts"
    try:
        charts = assemble(src / "transcription")
    except AssemblyError as e:
        sys.exit(f"assemble_charts: ERROR: {e}")
    stale = []
    if not args.check:
        out.mkdir(parents=True, exist_ok=True)
    for chart, (header, rows) in sorted(charts.items()):
        text = render(header, rows)
        dest = out / f"{chart}.csv"
        counts = defaultdict(int)
        for r in rows:
            for v in r[1:]:
                counts[v or "blank"] += 1
        summary = " ".join(f"{k}={counts[k]}" for k in ("1", "0", "-", "blank", "?"))
        if args.check:
            if not dest.exists() or dest.read_text() != text:
                stale.append(dest.name)
        else:
            dest.write_text(text)
        print(f"{chart}: {len(rows)} rows x {len(header)} columns  {summary}")
    if stale:
        sys.exit(f"assemble_charts: out of date: {', '.join(stale)}")


if __name__ == "__main__":
    main()

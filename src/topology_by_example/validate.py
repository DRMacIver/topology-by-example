"""Validation of a loaded source layer, and the cross-chart consistency report."""

from __future__ import annotations

import re
from collections import Counter, defaultdict
from dataclasses import dataclass

from .sources import (
    BIBLIOGRAPHY_FILE,
    CHARTS_KIND,
    CELL_MARKS,
    DEFINITE_MARKS,
    KNOWN_INCONSISTENCIES_FILE,
    KnownInconsistency,
    Source,
)

SLUG_RE = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")


def _duplicates(values) -> list:
    return sorted((v for v, n in Counter(values).items() if n > 1), key=str)


def validate(source: Source) -> list[str]:
    """Return human-readable problems with ``source`` (empty list if none).

    Cross-chart disagreements are *not* included; see :func:`cross_chart_report`.
    """
    problems = list(source.problems)

    # --- bibliography link -------------------------------------------------
    if source.path.is_dir():
        if source.bibliography_ids is None:
            problems.append(f"bibliography {source.path.parent / BIBLIOGRAPHY_FILE} does not exist")
        elif source.id not in source.bibliography_ids:
            problems.append(f"source {source.id!r} has no entry with that id in {BIBLIOGRAPHY_FILE}")
        elif source.kind != CHARTS_KIND:
            problems.append(
                f"source {source.id!r} has kind {source.kind!r} in {BIBLIOGRAPHY_FILE}; "
                f"only {CHARTS_KIND!r} layers can be loaded as chart sources"
            )

    # --- ids and numbers -------------------------------------------------
    for kind, ids in (
        ("property", [p.id for p in source.properties]),
        ("space", [s.id for s in source.spaces]),
        ("chart", [c.id for c in source.charts]),
    ):
        for i in ids:
            if not SLUG_RE.match(i):
                problems.append(f"{kind} id {i!r} is not a kebab-case slug")
        for d in _duplicates(ids):
            problems.append(f"duplicate {kind} id {d!r}")
    for d in _duplicates(s.number for s in source.spaces):
        problems.append(f"duplicate space number {d}")

    property_ids = {p.id for p in source.properties}
    space_numbers = {s.number for s in source.spaces}

    # --- charts ----------------------------------------------------------
    for chart in source.charts:
        name = f"chart {chart.id!r}"
        where = f"{name} ({chart.file})"
        columns = chart.property_ids
        for col in chart.columns:
            if col.property not in property_ids:
                problems.append(f"{name}: column {col.property!r} in charts.yaml is not a known property id")
            if not col.label.strip():
                problems.append(f"{name}: column {col.property!r} has an empty label")
        for d in _duplicates(columns):
            problems.append(f"{name}: column {d!r} listed more than once in charts.yaml")

        for layout in chart.page_layout:
            at = f"{name}: page_layout entry for page {layout.page}"
            if layout.page not in chart.pages:
                problems.append(f"{at}: page is not among the chart's pages {list(chart.pages)}")
            for number in layout.rows:
                if number not in space_numbers:
                    problems.append(f"{at}: space {number} is not in spaces.yaml")
            for pid in layout.columns:
                if pid not in columns:
                    problems.append(f"{at}: property {pid!r} is not a column of this chart")

        if not chart.file_exists:
            problems.append(f"{where}: file does not exist")
            continue
        if chart.header is None:
            problems.append(f"{where}: file is empty (no header row)")
            continue
        if chart.header[0] != "space":
            problems.append(f"{where}: first header column should be 'space', got {chart.header[0]!r}")
        csv_columns = chart.header[1:]
        if tuple(csv_columns) != columns:
            problems.append(
                f"{where}: CSV header columns {list(csv_columns)} do not match charts.yaml columns "
                f"{list(columns)} (must be identical and in the same order)"
            )
        for col in csv_columns:
            if col not in property_ids and col not in columns:
                problems.append(f"{where}: CSV column {col!r} is not a known property id")

        seen: dict[int, int] = {}
        previous: int | None = None
        for row in chart.rows:
            at = f"{where} line {row.line}"
            if len(row.cells) != len(csv_columns):
                problems.append(f"{at}: expected {len(csv_columns)} cells after the space number, got {len(row.cells)}")
            try:
                number = int(row.space)
            except ValueError:
                problems.append(f"{at}: space number {row.space!r} is not an integer")
                continue
            if number not in space_numbers:
                problems.append(f"{at}: space {number} is not in spaces.yaml")
            if previous is not None and number < previous:
                problems.append(f"{at}: space {number} comes after space {previous} (rows must be in ascending order)")
            previous = number
            if number in seen:
                problems.append(f"{at}: duplicate row for space {number} (first at line {seen[number]})")
            else:
                seen[number] = row.line
            for col, raw in zip(csv_columns, row.cells):
                if raw not in CELL_MARKS:
                    problems.append(
                        f"{at}: space {number}, {col}: invalid cell mark {raw!r} (expected 1, 0, -, ? or empty)"
                    )

        if chart.complete:
            missing = sorted(space_numbers - seen.keys())
            if missing:
                problems.append(f"{where}: marked complete but has no row for space(s) {_ranges(missing)}")

    problems.extend(_validate_known(source, property_ids, space_numbers))
    return problems


def _validate_known(source: Source, property_ids: set[str], space_numbers: set[int]) -> list[str]:
    problems = []
    charts = {c.id: c for c in source.charts}
    keys = [(k.space, k.property) for k in source.known_inconsistencies]
    for space, prop in _duplicates(keys):
        problems.append(f"{KNOWN_INCONSISTENCIES_FILE}: space {space}, {prop} listed more than once")
    for k in source.known_inconsistencies:
        at = f"{KNOWN_INCONSISTENCIES_FILE}: space {k.space}, {k.property}"
        if k.space not in space_numbers:
            problems.append(f"{at}: space {k.space} is not in spaces.yaml")
        if k.property not in property_ids:
            problems.append(f"{at}: {k.property!r} is not a known property id")
        for chart_id, mark in k.marks.items():
            if chart_id not in charts:
                problems.append(f"{at}: {chart_id!r} is not a chart id")
            elif k.property not in charts[chart_id].property_ids:
                problems.append(f"{at}: {k.property!r} is not a column of chart {chart_id!r}")
            if mark not in DEFINITE_MARKS:
                problems.append(f"{at}: mark {mark!r} for {chart_id!r} is not a definite mark (1, 0 or -)")
        if len(k.marks) < 2 or len(set(k.marks.values())) < 2:
            problems.append(f"{at}: marks {k.marks} do not describe a disagreement (need 2+ charts with differing marks)")
        if not k.note.strip():
            problems.append(f"{at}: empty note")
    return problems


def _ranges(numbers: list[int]) -> str:
    """Compact rendering of sorted ints: [1, 2, 3, 7] -> '1-3, 7'."""
    parts: list[str] = []
    start = prev = None
    for n in numbers + [None]:
        if start is not None and (n is None or n != prev + 1):
            parts.append(str(start) if start == prev else f"{start}-{prev}")
            start = None
        if n is not None and start is None:
            start = n
        prev = n
    return ", ".join(parts)


@dataclass(frozen=True)
class Disagreement:
    space: int
    property: str
    #: chart id -> definite mark (1, 0 or -), for every chart giving one.
    marks: dict[str, str]


@dataclass(frozen=True)
class FillInCandidate:
    """A pair definite in some chart but blank or unreadable in another."""

    space: int
    property: str
    #: chart id -> definite mark (1, 0 or -).
    definite: dict[str, str]
    #: chart id -> "" (blank) or "?" (unreadable).
    missing: dict[str, str]


@dataclass(frozen=True)
class CrossChartReport:
    #: Number of (space, property) pairs with a definite mark (1, 0, -) in 2+ charts.
    overlapping: int
    disagreements: list[Disagreement]
    fill_in_candidates: list[FillInCandidate]


def cross_chart_report(source: Source) -> CrossChartReport:
    """Compare (space, property) pairs that appear in more than one chart.

    Pairs where two or more charts give a definite mark (1, 0, -) are compared,
    and any difference among those marks is a disagreement. A blank or ``?``
    is never compared; pairs definite in one chart and blank/``?`` in another
    are listed separately as fill-in candidates.
    """
    seen: dict[tuple[int, str], dict[str, str]] = defaultdict(dict)
    for chart in source.charts:
        for cell in chart.long_form():
            seen[(cell.space, cell.property)][chart.id] = cell.mark
    overlapping = 0
    disagreements: list[Disagreement] = []
    fill_ins: list[FillInCandidate] = []
    for (space, prop), marks in sorted(seen.items()):
        definite = {c: m for c, m in marks.items() if m in DEFINITE_MARKS}
        missing = {c: m for c, m in marks.items() if c not in definite}
        if len(definite) > 1:
            overlapping += 1
            if len(set(definite.values())) > 1:
                disagreements.append(Disagreement(space, prop, definite))
        if definite and missing:
            fill_ins.append(FillInCandidate(space, prop, definite, missing))
    return CrossChartReport(overlapping, disagreements, fill_ins)


def _show(mark: str) -> str:
    return "blank" if mark == "" else mark


def format_disagreement(d: Disagreement) -> str:
    marks = ", ".join(f"{chart}={_show(m)}" for chart, m in sorted(d.marks.items()))
    return f"space {d.space}, {d.property}: {marks}"


def format_fill_in(f: FillInCandidate) -> str:
    marks = ", ".join(f"{chart}={_show(m)}" for chart, m in sorted({**f.definite, **f.missing}.items()))
    return f"space {f.space}, {f.property}: {marks}"


@dataclass(frozen=True)
class DisagreementStatus:
    #: Disagreements that are listed in known_inconsistencies.yaml with the same marks.
    known: list[tuple[Disagreement, KnownInconsistency]]
    #: Disagreements not listed (or listed with different marks).
    unexpected: list[Disagreement]
    #: Listed inconsistencies that no longer occur exactly as listed.
    stale: list[KnownInconsistency]

    @property
    def ok(self) -> bool:
        return not self.unexpected and not self.stale


def classify_disagreements(source: Source, report: CrossChartReport | None = None) -> DisagreementStatus:
    """Split cross-chart disagreements into known (as printed) and unexpected.

    A listed inconsistency matches a disagreement only if space, property and
    the mark in every chart are all identical.
    """
    report = report or cross_chart_report(source)
    listed = {(k.space, k.property): k for k in source.known_inconsistencies}
    known, unexpected, matched = [], [], set()
    for d in report.disagreements:
        k = listed.get((d.space, d.property))
        if k is not None and k.marks == d.marks:
            known.append((d, k))
            matched.add((d.space, d.property))
        else:
            unexpected.append(d)
    stale = [k for key, k in listed.items() if key not in matched]
    return DisagreementStatus(known, unexpected, stale)


def format_known(k: KnownInconsistency) -> str:
    marks = ", ".join(f"{chart}={_show(m)}" for chart, m in sorted(k.marks.items()))
    return f"space {k.space}, {k.property}: {marks}"

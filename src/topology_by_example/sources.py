"""Loading a source layer (e.g. ``data/sources/steen-seebach-2e``) into typed structures.

The loader is deliberately tolerant: structurally malformed entries are skipped
and recorded in :attr:`Source.problems` rather than raising, so that the
validator can report every problem in one pass. Chart CSVs are kept close to
their raw form (strings) so the validator can check them; use
:meth:`Chart.long_form` for interpreted values.
"""

from __future__ import annotations

import csv
from dataclasses import dataclass, field
from enum import StrEnum
from pathlib import Path
from typing import Any

import yaml

from .yaml_load import safe_load_yaml

PROPERTIES_FILE = "properties.yaml"
SPACES_FILE = "spaces.yaml"
CHARTS_FILE = "charts.yaml"
#: Optional: genuine cross-chart disagreements in the print.
KNOWN_INCONSISTENCIES_FILE = "known_inconsistencies.yaml"
INDEX_FILES = (PROPERTIES_FILE, SPACES_FILE, CHARTS_FILE)
#: Bibliography, in the parent of the source directory.
BIBLIOGRAPHY_FILE = "index.yaml"

#: Kinds of entry in the bibliography (its ``kind`` field). Only ``charts``
#: layers are loaded by this module; ``pi-base`` layers are loaded by
#: :mod:`topology_by_example.pibase`; ``reference`` entries have no layer.
CHARTS_KIND = "charts"
PIBASE_KIND = "pi-base"
REFERENCE_KIND = "reference"
SOURCE_KINDS = (CHARTS_KIND, PIBASE_KIND, REFERENCE_KIND)
#: Kinds that have a directory under data/sources/.
LAYER_KINDS = (CHARTS_KIND, PIBASE_KIND)


class CellStatus(StrEnum):
    HAS = "has"  # mark 1
    LACKS = "lacks"  # mark 0
    INAPPLICABLE = "inapplicable"  # mark -  (printed dash)
    BLANK = "blank"  # empty: blank in the book (not discussed/determined)
    UNREADABLE = "unreadable"  # mark ?  (printed, but unreadable/absent in our scan)


#: Raw cell mark -> status.
CELL_MARKS: dict[str, CellStatus] = {
    "1": CellStatus.HAS,
    "0": CellStatus.LACKS,
    "-": CellStatus.INAPPLICABLE,
    "": CellStatus.BLANK,
    "?": CellStatus.UNREADABLE,
}

#: Marks that record something the book definitely says.
DEFINITE_MARKS = frozenset({"1", "0", "-"})


@dataclass(frozen=True)
class Definition:
    section: str
    page: int


@dataclass(frozen=True)
class Property:
    id: str
    name: str
    aliases: tuple[str, ...]
    defined: Definition | None
    summary: str
    notes: str | None = None


@dataclass(frozen=True)
class Space:
    number: int
    id: str
    name: str
    page: int
    notes: str | None = None


@dataclass(frozen=True)
class ChartColumn:
    property: str  # property id
    label: str  # header text as printed in this chart


@dataclass(frozen=True)
class PageLayout:
    """Which block of a chart is printed on one page (provenance/errata aid)."""

    page: int
    rows: tuple[int, int]  # first and last space number on the page
    columns: tuple[str, str]  # first and last property id on the page


@dataclass(frozen=True)
class KnownInconsistency:
    """A cross-chart disagreement that is genuinely in the print."""

    space: int
    property: str
    marks: dict[str, str]  # chart id -> mark as printed
    note: str


@dataclass(frozen=True)
class ChartRow:
    line: int  # 1-based line number in the CSV file
    space: str  # raw first-column value
    cells: tuple[str, ...]  # raw cell marks, stripped of surrounding whitespace


@dataclass(frozen=True)
class ChartCell:
    space: int
    property: str
    mark: str  # raw mark: one of "1", "0", "-", "", "?"
    status: CellStatus

    @property
    def value(self) -> bool | None:
        """True for 1, False for 0, None otherwise (inapplicable/blank/unreadable)."""
        if self.status is CellStatus.HAS:
            return True
        if self.status is CellStatus.LACKS:
            return False
        return None

    @property
    def definite(self) -> bool:
        return self.mark in DEFINITE_MARKS


@dataclass
class Chart:
    id: str
    title: str
    pages: tuple[int, ...]
    file: str
    columns: tuple[ChartColumn, ...]
    complete: bool = False
    page_layout: tuple[PageLayout, ...] = ()
    notes: str | None = None
    #: CSV header row (including the leading ``space`` column), or None if the
    #: file is missing/empty.
    header: tuple[str, ...] | None = None
    rows: list[ChartRow] = field(default_factory=list)
    file_exists: bool = False

    @property
    def property_ids(self) -> tuple[str, ...]:
        return tuple(c.property for c in self.columns)

    def long_form(self) -> list[ChartCell]:
        """Every cell of the chart as (space number, property id, mark, status).

        Rows whose space number is not an integer, and cells whose mark is not
        in the cell alphabet, are skipped (the validator reports them). Cells
        are matched to the CSV header, not to ``columns``.
        """
        if self.header is None:
            return []
        props = self.header[1:]
        out: list[ChartCell] = []
        for row in self.rows:
            try:
                number = int(row.space)
            except ValueError:
                continue
            for prop, raw in zip(props, row.cells):
                if raw in CELL_MARKS:
                    out.append(ChartCell(number, prop, raw, CELL_MARKS[raw]))
        return out


@dataclass
class Source:
    id: str
    path: Path
    properties: list[Property] = field(default_factory=list)
    spaces: list[Space] = field(default_factory=list)
    charts: list[Chart] = field(default_factory=list)
    #: Entries of the optional known_inconsistencies.yaml (empty if absent).
    known_inconsistencies: list[KnownInconsistency] = field(default_factory=list)
    #: Ids in the bibliography (``../index.yaml``), or None if it is missing.
    bibliography_ids: set[str] | None = None
    #: The ``kind`` of this source's bibliography entry (None if absent).
    kind: str | None = None
    #: Index files (properties/spaces/charts.yaml) that do not exist.
    missing_files: list[str] = field(default_factory=list)
    #: Problems found while loading (malformed YAML/CSV, bad field types, ...).
    problems: list[str] = field(default_factory=list)

    @property
    def is_empty(self) -> bool:
        """True when no properties, spaces or charts have been recorded yet."""
        return not (self.properties or self.spaces or self.charts) and not self.problems

    def charts_for_property(self) -> dict[str, list[str]]:
        """Map every property id (known or merely charted) to the ids of the
        charts it appears in as a column, in chart order."""
        out: dict[str, list[str]] = {p.id: [] for p in self.properties}
        for chart in self.charts:
            for pid in dict.fromkeys(chart.property_ids):
                out.setdefault(pid, []).append(chart.id)
        return out


# ---------------------------------------------------------------------------
# Field helpers


class _EntryError(Exception):
    pass


def _check(value: Any, key: str, typ: type | tuple[type, ...], nullable: bool) -> Any:
    bad_bool = isinstance(value, bool) and typ is int
    if not isinstance(value, typ) or bad_bool:
        null = " or null" if nullable else ""
        raise _EntryError(f"field {key!r} should be {_typename(typ)}{null}, got {value!r}")
    return value


def _req(entry: dict, key: str, typ: type | tuple[type, ...]) -> Any:
    if key not in entry:
        raise _EntryError(f"missing required field {key!r}")
    return _check(entry[key], key, typ, nullable=False)


def _opt(entry: dict, key: str, typ: type | tuple[type, ...]) -> Any:
    value = entry.get(key)
    if value is None:
        return None
    return _check(value, key, typ, nullable=True)


def _typename(typ: type | tuple[type, ...]) -> str:
    if isinstance(typ, tuple):
        return " or ".join(t.__name__ for t in typ)
    return typ.__name__


def _is_int(v: Any) -> bool:
    return isinstance(v, int) and not isinstance(v, bool)


def _int_list(entry: dict, key: str) -> tuple[int, ...]:
    value = _req(entry, key, list)
    if not all(_is_int(v) for v in value):
        raise _EntryError(f"field {key!r} should be a list of ints, got {value!r}")
    return tuple(value)


def _str_list(entry: dict, key: str) -> tuple[str, ...]:
    value = _opt(entry, key, list) or []
    if not all(isinstance(v, str) for v in value):
        raise _EntryError(f"field {key!r} should be a list of strings, got {value!r}")
    return tuple(value)


def _pair(value: Any, key: str, check) -> tuple:
    if not (isinstance(value, list) and len(value) == 2 and all(check(v) for v in value)):
        raise _EntryError(f"page_layout field {key!r} should be a two-element list [first, last], got {value!r}")
    return tuple(value)


#: Allowed keys for each kind of mapping; anything else is reported.
PROPERTY_KEYS = frozenset({"id", "name", "aliases", "defined", "summary", "notes"})
DEFINITION_KEYS = frozenset({"section", "page"})
SPACE_KEYS = frozenset({"number", "id", "name", "page", "notes"})
CHART_KEYS = frozenset({"id", "title", "pages", "file", "columns", "complete", "page_layout", "notes"})
COLUMN_KEYS = frozenset({"property", "label"})
PAGE_LAYOUT_KEYS = frozenset({"page", "rows", "columns"})
KNOWN_INCONSISTENCY_KEYS = frozenset({"space", "property", "marks", "note"})


def _unknown_keys(mapping: dict, allowed: frozenset[str], where: str, warnings: list[str]) -> None:
    extra = sorted(str(k) for k in mapping if k not in allowed)
    if extra:
        warnings.append(f"{where}unknown field(s) {', '.join(map(repr, extra))} (allowed: {', '.join(sorted(allowed))})")


def _label(entry: Any, index: int) -> str:
    if isinstance(entry, dict):
        if "space" in entry and "property" in entry:
            return f"entry {index} (space={entry['space']!r}, property={entry['property']!r})"
        for key in ("id", "number"):
            if key in entry:
                return f"entry {index} ({key}={entry[key]!r})"
    return f"entry {index}"


# ---------------------------------------------------------------------------
# Parsers for individual entries


def _parse_property(e: dict, warnings: list[str]) -> Property:
    _unknown_keys(e, PROPERTY_KEYS, "", warnings)
    defined_raw = _opt(e, "defined", dict)
    defined = None
    if defined_raw is not None:
        _unknown_keys(defined_raw, DEFINITION_KEYS, "defined: ", warnings)
        defined = Definition(
            section=str(_req(defined_raw, "section", (str, int, float))),
            page=_req(defined_raw, "page", int),
        )
    return Property(
        id=_req(e, "id", str),
        name=_req(e, "name", str),
        aliases=_str_list(e, "aliases"),
        defined=defined,
        summary=_req(e, "summary", str),
        notes=_opt(e, "notes", str),
    )


def _parse_space(e: dict, warnings: list[str]) -> Space:
    _unknown_keys(e, SPACE_KEYS, "", warnings)
    return Space(
        number=_req(e, "number", int),
        id=_req(e, "id", str),
        name=_req(e, "name", str),
        page=_req(e, "page", int),
        notes=_opt(e, "notes", str),
    )


def _parse_column(c: Any, warnings: list[str]) -> ChartColumn:
    if not isinstance(c, dict):
        raise _EntryError(f"each column should be a mapping {{property, label}}, got {c!r}")
    _unknown_keys(c, COLUMN_KEYS, f"column {c.get('property')!r}: ", warnings)
    return ChartColumn(property=_req(c, "property", str), label=_req(c, "label", str))


def _parse_layout(item: Any, warnings: list[str]) -> PageLayout:
    if not isinstance(item, dict):
        raise _EntryError(f"each page_layout entry should be a mapping, got {item!r}")
    _unknown_keys(item, PAGE_LAYOUT_KEYS, f"page_layout entry for page {item.get('page')!r}: ", warnings)
    return PageLayout(
        page=_req(item, "page", int),
        rows=_pair(item.get("rows"), "rows", _is_int),
        columns=_pair(item.get("columns"), "columns", lambda v: isinstance(v, str)),
    )


def _parse_chart(e: dict, warnings: list[str]) -> Chart:
    _unknown_keys(e, CHART_KEYS, "", warnings)
    return Chart(
        id=_req(e, "id", str),
        title=_req(e, "title", str),
        pages=_int_list(e, "pages"),
        file=_req(e, "file", str),
        columns=tuple(_parse_column(c, warnings) for c in _req(e, "columns", list)),
        complete=bool(_opt(e, "complete", bool)),
        page_layout=tuple(_parse_layout(item, warnings) for item in (_opt(e, "page_layout", list) or [])),
        notes=_opt(e, "notes", str),
    )


def _parse_known(e: dict, warnings: list[str]) -> KnownInconsistency:
    _unknown_keys(e, KNOWN_INCONSISTENCY_KEYS, "", warnings)
    marks = _req(e, "marks", dict)
    if not all(isinstance(k, str) and isinstance(v, str) for k, v in marks.items()):
        raise _EntryError(f"field 'marks' should map chart ids to marks (strings), got {marks!r}")
    return KnownInconsistency(
        space=_req(e, "space", int),
        property=_req(e, "property", str),
        marks=dict(marks),
        note=_req(e, "note", str),
    )


# ---------------------------------------------------------------------------
# File loading


def _load_list(path: Path, source: Source, label: str | None = None) -> list[Any] | None:
    """Load a YAML list; None if the file is missing."""
    label = label or path.name
    if not path.exists():
        return None
    try:
        data = safe_load_yaml(path.read_text(encoding="utf-8"))
    except yaml.YAMLError as exc:
        source.problems.append(f"{label}: invalid YAML: {exc}")
        return []
    if data is None:
        return []
    if not isinstance(data, list):
        source.problems.append(f"{label}: top level should be a list, got {type(data).__name__}")
        return []
    return data


def _load_entries(path: Path, parser, source: Source, optional: bool = False) -> list:
    raw = _load_list(path, source)
    if raw is None:
        if not optional:
            source.missing_files.append(path.name)
        return []
    out = []
    for i, entry in enumerate(raw):
        if not isinstance(entry, dict):
            source.problems.append(f"{path.name}: entry {i} is not a mapping: {entry!r}")
            continue
        warnings: list[str] = []
        try:
            out.append(parser(entry, warnings))
        except _EntryError as exc:
            source.problems.append(f"{path.name}: {_label(entry, i)}: {exc}")
        # Unknown keys are reported even when the entry is otherwise usable.
        source.problems.extend(f"{path.name}: {_label(entry, i)}: {w}" for w in warnings)
    return out


def _load_bibliography(path: Path, source: Source) -> set[str] | None:
    # Read-only and lenient: only entry ids and this source's kind matter here.
    raw = _load_list(path, source, label=f"bibliography {path}")
    if raw is None:
        return None
    for e in raw:
        if isinstance(e, dict) and e.get("id") == source.id and isinstance(e.get("kind"), str):
            source.kind = e["kind"]
    return {e["id"] for e in raw if isinstance(e, dict) and isinstance(e.get("id"), str)}


# ---------------------------------------------------------------------------
# The bibliography as an index of layers


def load_index(sources_dir: Path | str) -> list[dict]:
    """The bibliography entries (``<sources_dir>/index.yaml``), as raw mappings.

    Raises ``FileNotFoundError`` if it is missing and ``ValueError`` if it is
    not a YAML list.
    """
    path = Path(sources_dir) / BIBLIOGRAPHY_FILE
    data = safe_load_yaml(path.read_text(encoding="utf-8"))
    if data is None:
        return []
    if not isinstance(data, list):
        raise ValueError(f"{path}: top level should be a list")
    return [e for e in data if isinstance(e, dict)]


def source_kind(sources_dir: Path | str, source_id: str) -> str | None:
    """The ``kind`` of ``source_id`` in the bibliography, or None if it has no entry/kind."""
    try:
        entries = load_index(sources_dir)
    except (FileNotFoundError, ValueError):
        return None
    for e in entries:
        if e.get("id") == source_id:
            kind = e.get("kind")
            return kind if isinstance(kind, str) else None
    return None


def source_ids(sources_dir: Path | str, kind: str) -> list[str]:
    """Ids of bibliography entries of ``kind`` that have a directory, sorted."""
    sources_dir = Path(sources_dir)
    return sorted(
        e["id"]
        for e in load_index(sources_dir)
        if e.get("kind") == kind and isinstance(e.get("id"), str) and (sources_dir / e["id"]).is_dir()
    )


def validate_index(sources_dir: Path | str) -> list[str]:
    """Problems with the bibliography as an index of layers.

    Every entry has a known ``kind``; ids are unique; every directory under
    ``sources_dir`` has an entry of a layer kind; every layer-kind entry has a
    directory and every ``reference`` entry has none.
    """
    sources_dir = Path(sources_dir)
    try:
        entries = load_index(sources_dir)
    except (FileNotFoundError, ValueError, yaml.YAMLError) as exc:
        return [f"bibliography: {exc}"]
    problems = []
    seen: set[str] = set()
    for i, e in enumerate(entries):
        sid = e.get("id")
        if not isinstance(sid, str):
            problems.append(f"bibliography entry {i} has no string id")
            continue
        if sid in seen:
            problems.append(f"bibliography: duplicate id {sid!r}")
        seen.add(sid)
        kind = e.get("kind")
        if kind not in SOURCE_KINDS:
            problems.append(f"bibliography entry {sid!r}: kind should be one of {', '.join(SOURCE_KINDS)}, got {kind!r}")
            continue
        has_dir = (sources_dir / sid).is_dir()
        if kind in LAYER_KINDS and not has_dir:
            problems.append(f"bibliography entry {sid!r} has kind {kind!r} but no directory {sources_dir / sid}")
        if kind == REFERENCE_KIND and has_dir:
            problems.append(f"bibliography entry {sid!r} has kind 'reference' but a directory {sources_dir / sid} exists")
    by_id = {e.get("id"): e for e in entries}
    for d in sorted(p.name for p in sources_dir.iterdir() if p.is_dir()):
        kind = by_id.get(d, {}).get("kind")
        if d not in by_id:
            problems.append(f"directory {sources_dir / d} has no bibliography entry")
        elif kind not in LAYER_KINDS:
            problems.append(f"directory {sources_dir / d} has bibliography kind {kind!r}, not a layer kind")
    return problems


def _load_csv(chart: Chart, source_dir: Path) -> None:
    path = source_dir / chart.file
    if not path.is_file():
        return
    chart.file_exists = True
    with path.open(newline="", encoding="utf-8") as f:
        lines = list(csv.reader(f))
    # Ignore completely empty lines. A row of empty cells ("5,,,") is kept.
    numbered = [(i + 1, [c.strip() for c in row]) for i, row in enumerate(lines) if row]
    if not numbered:
        return
    _, header = numbered[0]
    chart.header = tuple(header)
    for line, row in numbered[1:]:
        chart.rows.append(ChartRow(line=line, space=row[0], cells=tuple(row[1:])))


def load_source(path: Path | str) -> Source:
    """Load a source directory. Never raises for malformed content."""
    path = Path(path)
    source = Source(id=path.name, path=path)
    if not path.is_dir():
        source.problems.append(f"source directory {path} does not exist")
        return source
    source.bibliography_ids = _load_bibliography(path.parent / BIBLIOGRAPHY_FILE, source)
    source.properties = _load_entries(path / PROPERTIES_FILE, _parse_property, source)
    source.spaces = _load_entries(path / SPACES_FILE, _parse_space, source)
    source.charts = _load_entries(path / CHARTS_FILE, _parse_chart, source)
    source.known_inconsistencies = _load_entries(
        path / KNOWN_INCONSISTENCIES_FILE, _parse_known, source, optional=True
    )
    for chart in source.charts:
        _load_csv(chart, path)
    return source

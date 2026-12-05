"""The crosswalk between Steen & Seebach and pi-Base (``data/crosswalks/steen-seebach--pi-base``).

The crosswalk is our own work, kept apart from the faithful source layers:

* ``spaces.yaml``: for each of the book's example numbers, the pi-Base
  space(s) it corresponds to and how;
* ``properties.yaml``: for each of the book's property ids (second edition), the
  pi-Base formula (a conjunction of literals) equivalent *by concept*.

See the header comments of those files for the schema. The pinned list of
disagreements, ``disagreements.yaml``, is produced and checked by
:mod:`topology_by_example.compare_pibase`.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Iterable

import yaml

from . import REPO_ROOT
from .pibase import PiBase
from .sources import Source
from .yaml_load import safe_load_yaml

CROSSWALKS_DIR = REPO_ROOT / "data" / "crosswalks"
STEEN_SEEBACH_PIBASE = CROSSWALKS_DIR / "steen-seebach--pi-base"

SPACES_FILE = "spaces.yaml"
PROPERTIES_FILE = "properties.yaml"

SPACE_KINDS = ("counterexamples-id", "alias-or-text", "family", "uncertain", "none")
#: Correspondences whose spaces are compared by default.
COMPARABLE_SPACE_KINDS = frozenset({"counterexamples-id", "alias-or-text", "family"})
RELATIONS = ("same", "same-under-different-name", "conjunction", "negation", "different-concept", "absent")
#: Relations under which values are compared.
COMPARABLE_RELATIONS = frozenset({"same", "same-under-different-name", "conjunction", "negation"})

SPACE_KEYS = frozenset({"number", "name", "correspondence", "pibase", "not_compared", "upstream_corrections", "note"})
NOT_COMPARED_KEYS = frozenset({"space", "reason"})
CORRECTION_KEYS = frozenset({"space", "field", "upstream", "corrected", "reason"})
PROPERTY_KEYS = frozenset({"book", "relation", "pibase", "pibase_names", "warning", "reading", "note"})
LITERAL_RE = re.compile(r"^(~?)(P[0-9]{6})$")


@dataclass(frozen=True)
class NotCompared:
    space: str
    reason: str


@dataclass(frozen=True)
class UpstreamCorrection:
    space: str
    field: str
    upstream: Any
    corrected: Any
    reason: str


@dataclass(frozen=True)
class SpaceMapping:
    number: int
    name: str
    correspondence: str
    pibase: tuple[str, ...]
    note: str
    not_compared: tuple[NotCompared, ...] = ()
    upstream_corrections: tuple[UpstreamCorrection, ...] = ()

    @property
    def comparable(self) -> bool:
        return self.correspondence in COMPARABLE_SPACE_KINDS and bool(self.pibase)


@dataclass(frozen=True)
class PropertyMapping:
    book: str
    relation: str
    #: The pi-Base formula: a conjunction of (property uid, value) literals.
    pibase: tuple[tuple[str, bool], ...]
    pibase_names: tuple[str, ...]
    note: str
    warning: str | None = None
    reading: str | None = None

    @property
    def comparable(self) -> bool:
        return self.relation in COMPARABLE_RELATIONS and bool(self.pibase)

    @property
    def formula_text(self) -> str:
        return " & ".join(("" if v else "~") + p for p, v in self.pibase)


@dataclass
class Crosswalk:
    path: Path
    spaces: dict[int, SpaceMapping] = field(default_factory=dict)
    properties: dict[str, PropertyMapping] = field(default_factory=dict)
    problems: list[str] = field(default_factory=list)


class _Bad(Exception):
    pass


def _req(e: dict, key: str, typ) -> Any:
    if key not in e:
        raise _Bad(f"missing required field {key!r}")
    v = e[key]
    if not isinstance(v, typ) or (typ is int and isinstance(v, bool)):
        raise _Bad(f"field {key!r} has the wrong type: {v!r}")
    return v


def _opt_str(e: dict, key: str) -> str | None:
    v = e.get(key)
    if v is not None and not isinstance(v, str):
        raise _Bad(f"field {key!r} should be a string, got {v!r}")
    return v


def _str_list(e: dict, key: str) -> tuple[str, ...]:
    v = e.get(key) or []
    if not isinstance(v, list) or not all(isinstance(x, str) for x in v):
        raise _Bad(f"field {key!r} should be a list of strings, got {v!r}")
    return tuple(v)


def _unknown(e: dict, allowed: frozenset[str], where: str) -> list[str]:
    extra = sorted(str(k) for k in e if k not in allowed)
    return [f"{where}: unknown field(s) {', '.join(map(repr, extra))}"] if extra else []


def _parse_space(e: dict, problems: list[str], where: str) -> SpaceMapping:
    problems.extend(_unknown(e, SPACE_KEYS, where))
    nc = []
    for item in e.get("not_compared") or []:
        if not isinstance(item, dict):
            raise _Bad(f"not_compared entries should be mappings, got {item!r}")
        problems.extend(_unknown(item, NOT_COMPARED_KEYS, f"{where} not_compared"))
        nc.append(NotCompared(_req(item, "space", str), _req(item, "reason", str)))
    corr = []
    for item in e.get("upstream_corrections") or []:
        if not isinstance(item, dict):
            raise _Bad(f"upstream_corrections entries should be mappings, got {item!r}")
        problems.extend(_unknown(item, CORRECTION_KEYS, f"{where} upstream_corrections"))
        corr.append(
            UpstreamCorrection(
                _req(item, "space", str),
                _req(item, "field", str),
                item.get("upstream"),
                item.get("corrected"),
                _req(item, "reason", str),
            )
        )
    return SpaceMapping(
        number=_req(e, "number", int),
        name=_req(e, "name", str),
        correspondence=_req(e, "correspondence", str),
        pibase=_str_list(e, "pibase"),
        note=_req(e, "note", str),
        not_compared=tuple(nc),
        upstream_corrections=tuple(corr),
    )


def _parse_property(e: dict, problems: list[str], where: str) -> PropertyMapping:
    problems.extend(_unknown(e, PROPERTY_KEYS, where))
    literals = []
    for lit in _str_list(e, "pibase"):
        m = LITERAL_RE.match(lit)
        if not m:
            raise _Bad(f"pi-Base literal {lit!r} should look like P000016 or ~P000056")
        literals.append((m.group(2), m.group(1) != "~"))
    return PropertyMapping(
        book=_req(e, "book", str),
        relation=_req(e, "relation", str),
        pibase=tuple(literals),
        pibase_names=_str_list(e, "pibase_names"),
        note=_req(e, "note", str),
        warning=_opt_str(e, "warning"),
        reading=_opt_str(e, "reading"),
    )


def _load(path: Path, parser, cw: Crosswalk, key) -> dict:
    out: dict = {}
    if not path.is_file():
        cw.problems.append(f"{path.name}: missing")
        return out
    try:
        raw = safe_load_yaml(path.read_text(encoding="utf-8"))
    except yaml.YAMLError as exc:
        cw.problems.append(f"{path.name}: invalid YAML: {exc}")
        return out
    if not isinstance(raw, list):
        cw.problems.append(f"{path.name}: top level should be a list")
        return out
    for i, e in enumerate(raw):
        where = f"{path.name}: entry {i}"
        if not isinstance(e, dict):
            cw.problems.append(f"{where} is not a mapping")
            continue
        try:
            item = parser(e, cw.problems, where)
        except _Bad as exc:
            cw.problems.append(f"{where}: {exc}")
            continue
        k = key(item)
        if k in out:
            cw.problems.append(f"{path.name}: duplicate entry for {k!r}")
        out[k] = item
    return out


def load_crosswalk(path: Path | str = STEEN_SEEBACH_PIBASE) -> Crosswalk:
    """Load a crosswalk directory. Never raises for malformed content."""
    path = Path(path)
    cw = Crosswalk(path=path)
    cw.spaces = _load(path / SPACES_FILE, _parse_space, cw, lambda m: m.number)
    cw.properties = _load(path / PROPERTIES_FILE, _parse_property, cw, lambda m: m.book)
    return cw


def _pibase_name(pb: PiBase, prop: str, value: bool) -> str:
    name = pb.properties[prop].name
    return name if value else f"not {name}"


def validate_crosswalk(cw: Crosswalk, books: Iterable[Source], pb: PiBase) -> list[str]:
    """Check that the crosswalk is complete and that every id resolves on both sides.

    ``books`` are the chart layers whose examples and properties must all be
    covered (the second edition of the book).
    """
    books = list(books)
    problems = list(cw.problems)
    book_names: dict[int, set[str]] = {}
    book_props: set[str] = set()
    for b in books:
        for s in b.spaces:
            book_names.setdefault(s.number, set()).add(s.name)
        book_props.update(p.id for p in b.properties)

    # --- spaces ----------------------------------------------------------
    corrected: dict[tuple[str, str], UpstreamCorrection] = {}
    for n, m in sorted(cw.spaces.items()):
        where = f"spaces.yaml #{n}"
        if n not in book_names:
            problems.append(f"{where}: no example with that number in {', '.join(b.id for b in books)}")
        elif m.name not in book_names[n]:
            problems.append(f"{where}: name {m.name!r} is not the book's name ({' / '.join(sorted(book_names[n]))})")
        if m.correspondence not in SPACE_KINDS:
            problems.append(f"{where}: correspondence {m.correspondence!r} is not one of {', '.join(SPACE_KINDS)}")
        if m.correspondence == "none" and m.pibase:
            problems.append(f"{where}: correspondence 'none' but pi-Base spaces are listed")
        if m.correspondence in COMPARABLE_SPACE_KINDS and not m.pibase:
            problems.append(f"{where}: correspondence {m.correspondence!r} needs at least one pi-Base space")
        if m.correspondence in ("counterexamples-id", "alias-or-text") and len(m.pibase) != 1:
            problems.append(f"{where}: correspondence {m.correspondence!r} should list exactly one space")
        if len(set(m.pibase)) != len(m.pibase):
            problems.append(f"{where}: a pi-Base space is listed twice")
        for c in m.upstream_corrections:
            corrected[(c.space, c.field)] = c
            if c.space not in pb.spaces:
                problems.append(f"{where}: upstream correction names unknown space {c.space}")
            elif c.field == "counterexamples_id" and pb.spaces[c.space].counterexamples_id != c.upstream:
                problems.append(
                    f"{where}: upstream correction says {c.space} has counterexamples_id {c.upstream!r}, "
                    f"but the snapshot has {pb.spaces[c.space].counterexamples_id!r} (fixed upstream?)"
                )
        for s in list(m.pibase) + [x.space for x in m.not_compared]:
            if s not in pb.spaces:
                problems.append(f"{where}: unknown pi-Base space {s}")
        for x in m.not_compared:
            if x.space in m.pibase:
                problems.append(f"{where}: {x.space} is both listed and not_compared")
    missing = sorted(set(book_names) - set(cw.spaces))
    if missing:
        problems.append(f"spaces.yaml: no mapping for example(s) {missing}")

    def effective_ce(uid: str) -> int | None:
        c = corrected.get((uid, "counterexamples_id"))
        return c.corrected if c else pb.spaces[uid].counterexamples_id

    for n, m in sorted(cw.spaces.items()):
        if m.correspondence == "counterexamples-id":
            for s in m.pibase:
                if s in pb.spaces and effective_ce(s) != n:
                    problems.append(
                        f"spaces.yaml #{n}: correspondence 'counterexamples-id' but {s} has counterexamples_id "
                        f"{effective_ce(s)!r}"
                    )
    for uid, sp in sorted(pb.spaces.items()):
        ce = effective_ce(uid)
        if ce is None:
            continue
        m = cw.spaces.get(ce)
        if m is None or uid not in m.pibase:
            problems.append(
                f"pi-Base {uid} has counterexamples_id {ce} but the crosswalk row #{ce} does not list it "
                "(map it there or record an upstream correction)"
            )

    # --- properties --------------------------------------------------------
    for pid, m in sorted(cw.properties.items()):
        where = f"properties.yaml {pid}"
        if pid not in book_props:
            problems.append(f"{where}: not a property id of {', '.join(b.id for b in books)}")
        if m.relation not in RELATIONS:
            problems.append(f"{where}: relation {m.relation!r} is not one of {', '.join(RELATIONS)}")
            continue
        n = len(m.pibase)
        if m.relation in ("absent", "different-concept") and n:
            problems.append(f"{where}: relation {m.relation!r} should have an empty pibase formula")
        if m.relation in ("same", "same-under-different-name") and not (n == 1 and m.pibase[0][1]):
            problems.append(f"{where}: relation {m.relation!r} should map to exactly one positive literal")
        if m.relation == "negation" and not (n == 1 and not m.pibase[0][1]):
            problems.append(f"{where}: relation 'negation' should map to exactly one negative literal")
        if m.relation == "conjunction" and n < 2:
            problems.append(f"{where}: relation 'conjunction' should map to at least two literals")
        if len({p for p, _ in m.pibase}) != n:
            problems.append(f"{where}: a pi-Base property appears twice in the formula")
        unknown = [p for p, _ in m.pibase if p not in pb.properties]
        for p in unknown:
            problems.append(f"{where}: unknown pi-Base property {p}")
        if not unknown:
            expected = tuple(_pibase_name(pb, p, v) for p, v in m.pibase)
            if m.pibase_names != expected:
                problems.append(f"{where}: pibase_names {list(m.pibase_names)} should be {list(expected)}")
    missing_p = sorted(book_props - set(cw.properties))
    if missing_p:
        problems.append(f"properties.yaml: no mapping for book propert(y/ies) {missing_p}")
    return problems

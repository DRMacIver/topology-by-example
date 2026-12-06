"""The crosswalk between Steen & Seebach and Mathlib (``data/crosswalks/steen-seebach--mathlib``).

Our own work, kept apart from the source layers:

* ``snapshot.yaml``: the Mathlib commit and toolchain the crosswalk describes;
* ``properties.yaml``: for each book property id (second edition), the Mathlib
  declarations, a Lean expression for the property, variants and warnings;
* ``implications.yaml``: implications among book properties that Mathlib proves,
  with the proving declaration, and notable missing ones;
* ``spaces.yaml``: the book's examples that Mathlib constructs, with the facts it
  proves about them.

See the header comments of those files for the schema. The YAML is the source of
truth. :func:`render_lean` turns it into the Lean file
``lean/TopologyByExample/Crosswalk/MathlibCheck.lean`` (written by
``tools/gen_mathlib_crosswalk_check.py``); ``lake build`` then checks every
declaration's kind and module, elaborates every expression and proves every
implication and fact marked ``checked: full``. Declarations in Mathlib's
``Counterexamples`` library (which has no prebuilt cache) are checked textually
by :func:`check_counterexamples_source` instead.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Iterable

import yaml

from . import REPO_ROOT
from .yaml_load import safe_load_yaml

MATHLIB_CROSSWALK = REPO_ROOT / "data" / "crosswalks" / "steen-seebach--mathlib"
LEAN_DIR = REPO_ROOT / "lean"
GENERATED_LEAN = LEAN_DIR / "TopologyByExample" / "Crosswalk" / "MathlibCheck.lean"
GENERATED_MODULE = "TopologyByExample.Crosswalk.MathlibCheck"
GENERATOR = "tools/gen_mathlib_crosswalk_check.py"

RELATIONS = ("same", "different-concept", "absent-expressible", "absent-needs-theory")
DECL_KINDS = ("class", "structure", "abbrev", "def", "theorem", "instance")
IMPLICATION_KINDS = ("instance", "theorem")
CHECKED = ("full", "name-only")
PIBASE_LEAN_DEFINES = ("mathlib", "own", "not-inspected")
LIBRARIES = ("Mathlib", "Counterexamples")

SNAPSHOT_KEYS = frozenset({"repository", "commit", "date", "toolchain"})
PROPERTY_KEYS = frozenset(
    {
        "book",
        "relation",
        "declarations",
        "building_blocks",
        "expression",
        "variants",
        "warnings",
        "reading",
        "pibase_lean",
        "equivalent_forms",
        "note",
    }
)
EQUIVALENT_FORM_KEYS = frozenset({"expression", "declaration", "proof"})
DECL_KEYS = frozenset({"name", "kind", "module", "at_univ"})
VARIANT_KEYS = frozenset({"name", "kind", "module", "difference"})
PIBASE_LEAN_KEYS = frozenset({"pibase", "path", "defines", "name"})
IMPLICATION_KEYS = frozenset(
    {
        "hypotheses",
        "side_conditions",
        "conclusion",
        "conclusion_negated",
        "declaration",
        "kind",
        "module",
        "proof",
        "checked",
        "instance_search",
        "note",
    }
)
MISSING_KEYS = frozenset({"hypotheses", "side_conditions", "conclusion", "note"})
SPACE_KEYS = frozenset({"number", "name", "realisations", "note"})
REALISATION_KEYS = frozenset({"lean", "topology", "library", "module", "declarations", "facts", "note"})
FACT_KEYS = frozenset({"property", "holds", "declarations", "proof", "hypotheses"})
CX_DECL_KEYS = frozenset({"name", "source", "module"})

NAME_RE = re.compile(r"^[A-Za-z_][\w'.₀-₉ₐ-ₜ]*$")
MODULE_RE = re.compile(r"^(Mathlib|Counterexamples)(\.[A-Za-z][\w]*)+$")
PIBASE_ID_RE = re.compile(r"^P([0-9]{6})$")
#: A property expression that is a single class applied to the space, usable as
#: an instance binder.
CLASS_EXPR_RE = re.compile(r"^[A-Z][\w.]*\s+X$")


class _Bad(Exception):
    pass


@dataclass(frozen=True)
class Decl:
    name: str
    kind: str | None
    module: str
    at_univ: bool = False


@dataclass(frozen=True)
class Variant:
    name: str
    kind: str
    module: str
    difference: str


@dataclass(frozen=True)
class PibaseLeanPointer:
    pibase: str
    path: str
    defines: str
    name: str | None


@dataclass(frozen=True)
class EquivalentForm:
    """Another statement of the property, proved equivalent to ``expression`` by Mathlib."""

    expression: str
    declaration: Decl
    proof: str


@dataclass(frozen=True)
class PropertyMapping:
    book: str
    relation: str
    expression: str | None
    note: str
    declarations: tuple[Decl, ...] = ()
    building_blocks: tuple[Decl, ...] = ()
    variants: tuple[Variant, ...] = ()
    warnings: tuple[str, ...] = ()
    reading: str | None = None
    pibase_lean: tuple[PibaseLeanPointer, ...] = ()
    equivalent_forms: tuple[EquivalentForm, ...] = ()


@dataclass(frozen=True)
class Implication:
    hypotheses: tuple[str, ...]
    conclusion: str
    declaration: str
    kind: str
    module: str
    checked: str
    side_conditions: tuple[str, ...] = ()
    conclusion_negated: bool = False
    proof: str | None = None
    #: For instances: whether instance search alone finds the conclusion.
    instance_search: bool = True
    note: str | None = None


@dataclass(frozen=True)
class MissingImplication:
    hypotheses: tuple[str, ...]
    conclusion: str
    side_conditions: tuple[str, ...] = ()
    note: str | None = None


@dataclass(frozen=True)
class CxDecl:
    """A declaration in Mathlib's Counterexamples library, checked textually."""

    module: str
    name: str | None = None
    source: str | None = None


@dataclass(frozen=True)
class Fact:
    property: str
    holds: bool
    declarations: tuple[Decl | CxDecl, ...]
    proof: str | None = None
    hypotheses: tuple[str, ...] = ()


@dataclass(frozen=True)
class Realisation:
    lean: str
    library: str
    module: str
    topology: str | None = None
    declarations: tuple[Decl, ...] = ()
    facts: tuple[Fact, ...] = ()
    note: str | None = None


@dataclass(frozen=True)
class SpaceMapping:
    number: int
    name: str
    realisations: tuple[Realisation, ...]
    note: str | None = None


@dataclass
class MathlibCrosswalk:
    path: Path
    snapshot: dict[str, Any] = field(default_factory=dict)
    properties: dict[str, PropertyMapping] = field(default_factory=dict)
    implications: list[Implication] = field(default_factory=list)
    missing: list[MissingImplication] = field(default_factory=list)
    spaces: dict[int, SpaceMapping] = field(default_factory=dict)
    problems: list[str] = field(default_factory=list)


# --- parsing -------------------------------------------------------------------


def _unknown(e: dict, allowed: frozenset[str], where: str) -> list[str]:
    extra = sorted(str(k) for k in e if k not in allowed)
    return [f"{where}: unknown field(s) {', '.join(map(repr, extra))}"] if extra else []


def _req(e: dict, key: str, typ) -> Any:
    if key not in e:
        raise _Bad(f"missing required field {key!r}")
    v = e[key]
    if not isinstance(v, typ) or (typ is int and isinstance(v, bool)):
        raise _Bad(f"field {key!r} has the wrong type: {v!r}")
    return v


def _opt(e: dict, key: str, typ) -> Any:
    v = e.get(key)
    if v is not None and (not isinstance(v, typ) or (typ is int and isinstance(v, bool))):
        raise _Bad(f"field {key!r} has the wrong type: {v!r}")
    return v


def _list(e: dict, key: str) -> list:
    v = e.get(key)
    if v is None:
        return []
    if not isinstance(v, list):
        raise _Bad(f"field {key!r} should be a list, got {v!r}")
    return v


def _str_list(e: dict, key: str) -> tuple[str, ...]:
    v = _list(e, key)
    if not all(isinstance(x, str) for x in v):
        raise _Bad(f"field {key!r} should be a list of strings, got {v!r}")
    return tuple(v)


def _mapping(item: Any, what: str) -> dict:
    if not isinstance(item, dict):
        raise _Bad(f"{what} entries should be mappings, got {item!r}")
    return item


def _decl(item: Any, problems: list[str], where: str, *, kind_required: bool = True) -> Decl:
    item = _mapping(item, "declaration")
    problems.extend(_unknown(item, DECL_KEYS, where))
    kind = _req(item, "kind", str) if kind_required else _opt(item, "kind", str)
    return Decl(
        name=_req(item, "name", str),
        kind=kind,
        module=_req(item, "module", str),
        at_univ=bool(_opt(item, "at_univ", bool) or False),
    )


def _parse_property(e: dict, problems: list[str], where: str) -> PropertyMapping:
    problems.extend(_unknown(e, PROPERTY_KEYS, where))
    variants = []
    for item in _list(e, "variants"):
        item = _mapping(item, "variants")
        problems.extend(_unknown(item, VARIANT_KEYS, f"{where} variants"))
        variants.append(
            Variant(_req(item, "name", str), _req(item, "kind", str), _req(item, "module", str), _req(item, "difference", str))
        )
    pointers = []
    for item in _list(e, "pibase_lean"):
        item = _mapping(item, "pibase_lean")
        problems.extend(_unknown(item, PIBASE_LEAN_KEYS, f"{where} pibase_lean"))
        pointers.append(
            PibaseLeanPointer(
                _req(item, "pibase", str), _req(item, "path", str), _req(item, "defines", str), _opt(item, "name", str)
            )
        )
    forms = []
    for item in _list(e, "equivalent_forms"):
        item = _mapping(item, "equivalent_forms")
        problems.extend(_unknown(item, EQUIVALENT_FORM_KEYS, f"{where} equivalent_forms"))
        forms.append(
            EquivalentForm(
                _req(item, "expression", str),
                _decl(_req(item, "declaration", dict), problems, f"{where} equivalent_forms"),
                _req(item, "proof", str),
            )
        )
    if "expression" not in e:
        raise _Bad("missing required field 'expression' (use null for absent-needs-theory)")
    return PropertyMapping(
        book=_req(e, "book", str),
        relation=_req(e, "relation", str),
        expression=_opt(e, "expression", str),
        note=_req(e, "note", str),
        declarations=tuple(_decl(d, problems, f"{where} declarations") for d in _list(e, "declarations")),
        building_blocks=tuple(_decl(d, problems, f"{where} building_blocks") for d in _list(e, "building_blocks")),
        variants=tuple(variants),
        warnings=_str_list(e, "warnings"),
        reading=_opt(e, "reading", str),
        pibase_lean=tuple(pointers),
        equivalent_forms=tuple(forms),
    )


def _parse_implication(e: dict, problems: list[str], where: str) -> Implication:
    problems.extend(_unknown(e, IMPLICATION_KEYS, where))
    hyps = _str_list(e, "hypotheses")
    if not hyps:
        raise _Bad("field 'hypotheses' should list at least one book property")
    return Implication(
        hypotheses=hyps,
        conclusion=_req(e, "conclusion", str),
        declaration=_req(e, "declaration", str),
        kind=_req(e, "kind", str),
        module=_req(e, "module", str),
        checked=_req(e, "checked", str),
        side_conditions=_str_list(e, "side_conditions"),
        conclusion_negated=bool(_opt(e, "conclusion_negated", bool) or False),
        proof=_opt(e, "proof", str),
        instance_search=_opt(e, "instance_search", bool) is not False,
        note=_opt(e, "note", str),
    )


def _parse_missing(e: dict, problems: list[str], where: str) -> MissingImplication:
    problems.extend(_unknown(e, MISSING_KEYS, where))
    return MissingImplication(
        hypotheses=_str_list(e, "hypotheses"),
        conclusion=_req(e, "conclusion", str),
        side_conditions=_str_list(e, "side_conditions"),
        note=_opt(e, "note", str),
    )


def _parse_fact(e: Any, library: str, problems: list[str], where: str) -> Fact:
    e = _mapping(e, "facts")
    problems.extend(_unknown(e, FACT_KEYS, where))
    decls: list[Decl | CxDecl] = []
    for item in _list(e, "declarations"):
        if library != "Mathlib":
            item = _mapping(item, "declaration")
            problems.extend(_unknown(item, CX_DECL_KEYS, f"{where} declarations"))
            d = CxDecl(module=_req(item, "module", str), name=_opt(item, "name", str), source=_opt(item, "source", str))
            if (d.name is None) == (d.source is None):
                raise _Bad("a Counterexamples declaration needs exactly one of 'name' and 'source'")
            decls.append(d)
        else:
            decls.append(_decl(item, problems, f"{where} declarations"))
    return Fact(
        property=_req(e, "property", str),
        holds=_req(e, "holds", bool),
        declarations=tuple(decls),
        proof=_opt(e, "proof", str),
        hypotheses=_str_list(e, "hypotheses"),
    )


def _parse_space(e: dict, problems: list[str], where: str) -> SpaceMapping:
    problems.extend(_unknown(e, SPACE_KEYS, where))
    reals = []
    for i, r in enumerate(_list(e, "realisations")):
        r = _mapping(r, "realisations")
        rw = f"{where} realisation {i}"
        problems.extend(_unknown(r, REALISATION_KEYS, rw))
        library = _req(r, "library", str)
        reals.append(
            Realisation(
                lean=_req(r, "lean", str),
                library=library,
                module=_req(r, "module", str),
                topology=_opt(r, "topology", str),
                declarations=tuple(_decl(d, problems, f"{rw} declarations") for d in _list(r, "declarations")),
                facts=tuple(_parse_fact(f, library, problems, f"{rw} fact") for f in _list(r, "facts")),
                note=_opt(r, "note", str),
            )
        )
    if not reals:
        raise _Bad("field 'realisations' should list at least one construction")
    return SpaceMapping(
        number=_req(e, "number", int), name=_req(e, "name", str), realisations=tuple(reals), note=_opt(e, "note", str)
    )


def _read(path: Path, cw: MathlibCrosswalk) -> Any:
    if not path.is_file():
        cw.problems.append(f"{path.name}: missing")
        return None
    try:
        return safe_load_yaml(path.read_text(encoding="utf-8"))
    except yaml.YAMLError as exc:
        cw.problems.append(f"{path.name}: invalid YAML: {exc}")
        return None


def _entries(raw: Any, fname: str, parser, cw: MathlibCrosswalk) -> list:
    if raw is None:
        return []
    if not isinstance(raw, list):
        cw.problems.append(f"{fname}: should be a list")
        return []
    out = []
    for i, e in enumerate(raw):
        where = f"{fname}: entry {i}"
        if not isinstance(e, dict):
            cw.problems.append(f"{where} is not a mapping")
            continue
        try:
            out.append(parser(e, cw.problems, where))
        except _Bad as exc:
            cw.problems.append(f"{where}: {exc}")
    return out


def load_mathlib_crosswalk(path: Path | str = MATHLIB_CROSSWALK) -> MathlibCrosswalk:
    """Load the crosswalk directory. Never raises for malformed content."""
    path = Path(path)
    cw = MathlibCrosswalk(path=path)

    snap = _read(path / "snapshot.yaml", cw)
    if snap is not None:
        if not isinstance(snap, dict):
            cw.problems.append("snapshot.yaml: should be a mapping")
        else:
            cw.problems.extend(_unknown(snap, SNAPSHOT_KEYS, "snapshot.yaml"))
            for k in sorted(SNAPSHOT_KEYS):
                if not isinstance(snap.get(k), str):
                    cw.problems.append(f"snapshot.yaml: field {k!r} should be a string")
            cw.snapshot = snap

    for m in _entries(_read(path / "properties.yaml", cw), "properties.yaml", _parse_property, cw):
        if m.book in cw.properties:
            cw.problems.append(f"properties.yaml: duplicate entry for {m.book!r}")
        cw.properties[m.book] = m

    raw = _read(path / "implications.yaml", cw)
    if raw is not None:
        if not isinstance(raw, dict) or set(raw) - {"proved", "missing"}:
            cw.problems.append("implications.yaml: should be a mapping with keys 'proved' and 'missing'")
        else:
            cw.implications = _entries(raw.get("proved") or [], "implications.yaml proved", _parse_implication, cw)
            cw.missing = _entries(raw.get("missing") or [], "implications.yaml missing", _parse_missing, cw)

    for s in _entries(_read(path / "spaces.yaml", cw), "spaces.yaml", _parse_space, cw):
        if s.number in cw.spaces:
            cw.problems.append(f"spaces.yaml: duplicate entry for example {s.number}")
        cw.spaces[s.number] = s
    return cw


# --- validation ----------------------------------------------------------------


def _check_decl(d: Decl, where: str, problems: list[str], seen: dict[str, tuple[str | None, str]]) -> None:
    if not NAME_RE.match(d.name):
        problems.append(f"{where}: {d.name!r} is not a Lean name")
    if d.kind not in DECL_KINDS:
        problems.append(f"{where}: kind {d.kind!r} of {d.name} is not one of {', '.join(DECL_KINDS)}")
    if not MODULE_RE.match(d.module) or not d.module.startswith("Mathlib."):
        problems.append(f"{where}: module {d.module!r} of {d.name} is not a Mathlib module name")
    if d.at_univ and d.kind != "def":
        problems.append(f"{where}: at_univ is only for set predicates (kind def), not {d.kind}")
    prev = seen.setdefault(d.name, (d.kind, d.module))
    if prev != (d.kind, d.module):
        problems.append(
            f"{where}: {d.name} is recorded as {d.kind} in {d.module} here but as {prev[0]} in {prev[1]} elsewhere"
        )


def _lean_lakefile_rev(lean_dir: Path) -> str | None:
    lf = lean_dir / "lakefile.toml"
    if not lf.is_file():
        return None
    m = re.search(r'^rev\s*=\s*"([^"]+)"', lf.read_text(encoding="utf-8"), re.M)
    return m.group(1) if m else None


def validate_mathlib_crosswalk(
    cw: MathlibCrosswalk,
    books: Iterable,
    *,
    pibase_crosswalk=None,
    lean_dir: Path | None = None,
) -> list[str]:
    """Check the crosswalk: completeness, vocabulary, ids resolving on the book side.

    ``books`` are the book layers (the second edition) whose property ids must all be
    covered. If ``pibase_crosswalk`` (a :class:`topology_by_example.crosswalk.Crosswalk`)
    is given, every ``pibase_lean`` pointer must name a pi-Base property of the
    pi-Base crosswalk's formula for the same book property. If ``lean_dir`` is
    given, ``snapshot.yaml`` must agree with its ``lakefile.toml`` and
    ``lean-toolchain``.
    """
    books = list(books)
    problems = list(cw.problems)
    book_props: set[str] = set()
    book_names: dict[int, set[str]] = {}
    for b in books:
        book_props.update(p.id for p in b.properties)
        for s in b.spaces:
            book_names.setdefault(s.number, set()).add(s.name)
    seen: dict[str, tuple[str | None, str]] = {}

    # --- snapshot ---
    if lean_dir is not None and cw.snapshot:
        rev = _lean_lakefile_rev(lean_dir)
        if rev is not None and rev != cw.snapshot.get("commit"):
            problems.append(f"snapshot.yaml: commit {cw.snapshot.get('commit')} but lean/lakefile.toml pins {rev}")
        tc = lean_dir / "lean-toolchain"
        if tc.is_file() and tc.read_text(encoding="utf-8").strip() != cw.snapshot.get("toolchain"):
            problems.append(
                f"snapshot.yaml: toolchain {cw.snapshot.get('toolchain')} but lean/lean-toolchain has "
                f"{tc.read_text(encoding='utf-8').strip()}"
            )

    # --- properties ---
    for pid, m in cw.properties.items():
        where = f"properties.yaml {pid}"
        if pid not in book_props:
            problems.append(f"{where}: not a property id of {', '.join(b.id for b in books)}")
        if m.relation not in RELATIONS:
            problems.append(f"{where}: relation {m.relation!r} is not one of {', '.join(RELATIONS)}")
        if m.relation in ("same", "different-concept") and not m.declarations:
            problems.append(f"{where}: relation {m.relation!r} needs at least one declaration")
        if m.relation.startswith("absent") and m.declarations:
            problems.append(f"{where}: relation {m.relation!r} should list building_blocks, not declarations")
        if m.relation == "absent-needs-theory":
            if m.expression is not None:
                problems.append(f"{where}: relation 'absent-needs-theory' should have expression null")
        elif not m.expression:
            problems.append(f"{where}: relation {m.relation!r} needs a Lean expression")
        for d in m.declarations + m.building_blocks:
            _check_decl(d, where, problems, seen)
        for v in m.variants:
            _check_decl(Decl(v.name, v.kind, v.module), f"{where} variant", problems, seen)
        for f in m.equivalent_forms:
            _check_decl(f.declaration, f"{where} equivalent form", problems, seen)
            if m.expression is None:
                problems.append(f"{where}: equivalent_forms need an expression to be equivalent to")
        for p in m.pibase_lean:
            mm = PIBASE_ID_RE.match(p.pibase)
            if not mm:
                problems.append(f"{where}: pibase_lean id {p.pibase!r} should look like P000016")
            elif p.path != f"PiBaseLean/Properties/P{int(mm.group(1))}/Defs.lean":
                problems.append(f"{where}: pibase_lean path {p.path!r} does not match {p.pibase}")
            if p.defines not in PIBASE_LEAN_DEFINES:
                problems.append(f"{where}: pibase_lean defines {p.defines!r} is not one of {', '.join(PIBASE_LEAN_DEFINES)}")
            elif (p.name is None) != (p.defines == "not-inspected"):
                problems.append(f"{where}: pibase_lean needs a name exactly when defines is not 'not-inspected'")
            if pibase_crosswalk is not None and pid in pibase_crosswalk.properties:
                literals = {uid for uid, _ in pibase_crosswalk.properties[pid].pibase}
                if p.pibase not in literals:
                    problems.append(
                        f"{where}: pibase_lean names {p.pibase}, which is not in the pi-Base crosswalk's formula "
                        f"for {pid} ({', '.join(sorted(literals)) or 'empty'})"
                    )
    missing = sorted(book_props - set(cw.properties))
    if missing:
        problems.append(f"properties.yaml: no mapping for book propert(y/ies) {missing}")

    def lean_ready(pid: str, where: str) -> None:
        if pid not in book_props:
            problems.append(f"{where}: {pid!r} is not a book property id")
        elif pid in cw.properties and cw.properties[pid].expression is None:
            problems.append(f"{where}: {pid} has no Lean expression, so it cannot be used here")

    # --- implications ---
    for i, imp in enumerate(cw.implications):
        where = f"implications.yaml proved {i} ({', '.join(imp.hypotheses)} -> {imp.conclusion})"
        for pid in imp.hypotheses + (imp.conclusion,):
            lean_ready(pid, where)
        if imp.kind not in IMPLICATION_KINDS:
            problems.append(f"{where}: kind {imp.kind!r} is not one of {', '.join(IMPLICATION_KINDS)}")
        else:
            _check_decl(Decl(imp.declaration, imp.kind, imp.module), where, problems, seen)
        if imp.checked not in CHECKED:
            problems.append(f"{where}: checked {imp.checked!r} is not one of {', '.join(CHECKED)}")
        if not imp.instance_search and imp.kind != "instance":
            problems.append(f"{where}: instance_search is only meaningful for instances")
        if len(set(imp.hypotheses)) != len(imp.hypotheses):
            problems.append(f"{where}: a hypothesis is listed twice")
    for i, mi in enumerate(cw.missing):
        where = f"implications.yaml missing {i}"
        for pid in mi.hypotheses + (mi.conclusion,):
            if pid not in book_props:
                problems.append(f"{where}: {pid!r} is not a book property id")

    # --- spaces ---
    for n, s in sorted(cw.spaces.items()):
        where = f"spaces.yaml #{n}"
        if n not in book_names:
            problems.append(f"{where}: no example with that number")
        elif s.name not in book_names[n]:
            problems.append(f"{where}: name {s.name!r} is not the book's name ({' / '.join(sorted(book_names[n]))})")
        for r in s.realisations:
            if r.library not in LIBRARIES:
                problems.append(f"{where}: library {r.library!r} is not one of {', '.join(LIBRARIES)}")
                continue
            if not MODULE_RE.match(r.module) or not r.module.startswith(r.library + "."):
                problems.append(f"{where}: module {r.module!r} is not a {r.library} module name")
            if r.library == "Counterexamples" and r.declarations:
                problems.append(f"{where}: Counterexamples realisations record facts only")
            for d in r.declarations:
                _check_decl(d, where, problems, seen)
            for f in r.facts:
                lean_ready(f.property, f"{where} fact")
                if not f.declarations:
                    problems.append(f"{where}: fact {f.property} names no declaration")
                for d in f.declarations:
                    if isinstance(d, Decl):
                        _check_decl(d, f"{where} fact {f.property}", problems, seen)
                    elif not MODULE_RE.match(d.module) or not d.module.startswith("Counterexamples."):
                        problems.append(f"{where}: {d.module!r} is not a Counterexamples module")
    return problems


def check_counterexamples_source(cw: MathlibCrosswalk, mathlib_root: Path) -> list[str]:
    """Check the Counterexamples declarations against a Mathlib checkout's sources.

    A named declaration's last component must be declared (``theorem``, ``lemma``,
    ``instance``, ``def``, ...) in the module's file; a ``source`` snippet must occur
    in it verbatim.
    """
    problems = []
    for n, s in sorted(cw.spaces.items()):
        for r in s.realisations:
            for f in r.facts:
                for d in f.declarations:
                    if not isinstance(d, CxDecl):
                        continue
                    path = mathlib_root / (d.module.replace(".", "/") + ".lean")
                    if not path.is_file():
                        problems.append(f"spaces.yaml #{n}: {d.module} not found at {path}")
                        continue
                    text = path.read_text(encoding="utf-8")
                    if d.source is not None:
                        if d.source not in text:
                            problems.append(f"spaces.yaml #{n}: {d.source!r} does not occur in {d.module}")
                    else:
                        last = re.escape(d.name.rsplit(".", 1)[-1])
                        pat = rf"^\s*(?:@\[[^\]]*\]\s*)?(?:protected\s+|noncomputable\s+)*(?:theorem|lemma|instance|def|abbrev)\s+(?:[\w.]+\.)?{last}\b"
                        if not re.search(pat, text, re.M):
                            problems.append(f"spaces.yaml #{n}: no declaration {d.name} in {d.module}")
    return problems


# --- Lean generation --------------------------------------------------------------

_HEADER = """\
/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

{imports}
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of the Steen & Seebach ↔ Mathlib crosswalk

GENERATED by `{generator}` from `data/crosswalks/steen-seebach--mathlib/`
(`properties.yaml`, `implications.yaml`, `spaces.yaml`). Do not edit by hand: change the YAML
and regenerate. The Python tests fail if this file is out of date.

The crosswalk records, for each property and example of *Counterexamples in Topology*, the
Mathlib declarations that correspond to it. This file makes that record fail loudly when it
stops being true at the pinned Mathlib commit ({commit}):

* `assert_decl` checks that each declaration exists, has the recorded kind and lives in the
  recorded module;
* each property's Lean expression is elaborated as a `Prop` about an arbitrary space, and
  proved equivalent to each recorded equivalent form;
* each implication marked `checked: full` is proved by the recorded proof term (and, for
  instances, also by instance search);
* each fact about an example space is proved.

It says nothing about whether Mathlib's definitions agree with the book's: that judgement is
the `relation`, `variants` and `warnings` recorded in the YAML.

Declarations in Mathlib's `Counterexamples` library are not checked here (that library has
no prebuilt cache); the Python tests check them against the Mathlib sources.

The generator and the crosswalk were written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews them and is responsible for them.
-/

open Set Filter Topology Cardinal

-- Generated lines are not wrapped.
set_option linter.style.longLine false

universe u

namespace TopologyByExample.Crosswalk.MathlibCheck

variable (X : Type u) [t : TopologicalSpace X]
"""


def _substitute_x(expr: str, term: str) -> str:
    return re.sub(r"(?<![\w.'])X(?![\w'])", lambda _: _wrap(term), expr)


def _binders(cw: MathlibCrosswalk, hyps: Iterable[str]) -> list[str]:
    out = []
    for i, pid in enumerate(hyps, start=1):
        e = cw.properties[pid].expression
        assert e is not None
        out.append(f"[{e}]" if CLASS_EXPR_RE.match(e) else f"(h{i} : {e})")
    return out


def _example(binders: list[str], statement: str, proof: str) -> list[str]:
    head = "example " + " ".join(binders) + (" " if binders else "") + f": {statement} :="
    return [head, f"    {proof}"]


def _all_decls(cw: MathlibCrosswalk) -> dict[str, Decl]:
    out: dict[str, Decl] = {}
    for m in cw.properties.values():
        for d in m.declarations + m.building_blocks:
            out.setdefault(d.name, d)
        for v in m.variants:
            out.setdefault(v.name, Decl(v.name, v.kind, v.module))
        for f in m.equivalent_forms:
            out.setdefault(f.declaration.name, f.declaration)
    for imp in cw.implications:
        out.setdefault(imp.declaration, Decl(imp.declaration, imp.kind, imp.module))
    for s in cw.spaces.values():
        for r in s.realisations:
            if r.library != "Mathlib":
                continue
            for d in r.declarations:
                out.setdefault(d.name, d)
            for f in r.facts:
                for d in f.declarations:
                    if isinstance(d, Decl):
                        out.setdefault(d.name, d)
    return out


def render_lean(cw: MathlibCrosswalk) -> str:
    """The Lean check file for a (valid) crosswalk. Deterministic."""
    decls = _all_decls(cw)
    extra_mods = sorted(
        {d.module for d in decls.values() if d.module.startswith("Mathlib.")}
        | {
            r.module
            for s in cw.spaces.values()
            for r in s.realisations
            if r.library == "Mathlib" and r.module and r.module.startswith("Mathlib.")
        }
    )
    import_lines = ["public import TopologyByExample.Prelude", *(f"public import {m}" for m in extra_mods)]
    lines = _HEADER.format(
        imports="\n".join(dict.fromkeys(import_lines)),
        generator=GENERATOR,
        commit=cw.snapshot.get("commit", "?"),
    ).splitlines()

    lines += ["", "/-! ## Declarations: existence, kind and module -/", ""]
    for name, d in sorted(decls.items()):
        lines.append(f'assert_decl {name} "{d.kind}" {d.module}')

    lines += ["", "/-! ## Properties: each expression is a `Prop` about `X` -/", ""]
    for pid, m in cw.properties.items():
        if m.expression is None:
            lines.append(f"-- {pid} ({m.relation}): no expression")
            continue
        lines.append(f"-- {pid} ({m.relation})")
        lines += _example([], "Prop", m.expression)
        for f in m.equivalent_forms:
            lines += _example([], f"({m.expression}) ↔ ({f.expression})", f.proof)

    lines += ["", "/-! ## Implications proved in Mathlib -/", ""]
    for imp in cw.implications:
        concl = cw.properties[imp.conclusion].expression
        assert concl is not None
        statement = f"¬ ({concl})" if imp.conclusion_negated else concl
        title = f"-- {', '.join(imp.hypotheses)} ⇒ {'not ' if imp.conclusion_negated else ''}{imp.conclusion}"
        title += f" ({imp.declaration})"
        if imp.checked == "name-only":
            lines.append(title + ": name only, see assert_decl above")
            continue
        lines.append(title)
        binders = _binders(cw, imp.hypotheses) + list(imp.side_conditions)
        lines += _example(binders, statement, imp.proof or imp.declaration)
        all_classes = all(b.startswith("[") for b in binders)
        if (
            imp.kind == "instance"
            and imp.instance_search
            and not imp.conclusion_negated
            and all_classes
            and CLASS_EXPR_RE.match(concl)
        ):
            lines += _example(binders, statement, "inferInstance")

    lines += ["", "/-! ## Facts about the book's examples -/", ""]
    for n, s in sorted(cw.spaces.items()):
        for r in s.realisations:
            if r.library != "Mathlib":
                lines.append(f"-- #{n} {s.name}: {r.lean} ({r.library}; checked by the Python tests)")
                continue
            lines.append(f"-- #{n} {s.name}: {r.lean}")
            space = r.lean
            if r.topology is not None:
                # A fresh carrier, so that the ambient instance `t` cannot interfere.
                space = _substitute_x(r.lean, "Y")
                lines += _example(["(Y : Type u)"], f"TopologicalSpace {_wrap(space)}", r.topology)
            else:
                lines += _example([], "Type _", space)
            for f in r.facts:
                expr = cw.properties[f.property].expression
                assert expr is not None
                stmt = _substitute_x(expr, space)
                if not f.holds:
                    stmt = f"¬ ({stmt})"
                proof = f.proof or "inferInstance"
                binders = list(f.hypotheses)
                if r.topology is not None:
                    stmt = f"letI : TopologicalSpace {_wrap(space)} := {r.topology}; {stmt}"
                    proof = _substitute_x(proof, "Y") if "X" in proof else proof
                    binders = ["(Y : Type u)"] + binders
                lines.append(f"-- {f.property}: {'holds' if f.holds else 'fails'}")
                lines += _example(binders, stmt, proof)

    lines += ["", "end TopologyByExample.Crosswalk.MathlibCheck", ""]
    return "\n".join(lines)


def _wrap(term: str) -> str:
    return term if re.fullmatch(r"[\w.]+", term) else f"({term})"


def main(argv: list[str] | None = None) -> int:
    import argparse

    from .crosswalk import load_crosswalk
    from . import SOURCES_DIR
    from .sources import load_source

    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--check", action="store_true", help="only check that the Lean file is up to date")
    ap.add_argument("--crosswalk", type=Path, default=MATHLIB_CROSSWALK)
    ap.add_argument("--output", type=Path, default=GENERATED_LEAN)
    args = ap.parse_args(argv)

    cw = load_mathlib_crosswalk(args.crosswalk)
    books = [load_source(SOURCES_DIR / s) for s in ("steen-seebach-2e",)]
    problems = validate_mathlib_crosswalk(cw, books, pibase_crosswalk=load_crosswalk(), lean_dir=LEAN_DIR)
    if problems:
        for p in problems:
            print(p)
        print(f"{len(problems)} problem(s); not generating.")
        return 1
    text = render_lean(cw)
    if args.check:
        current = args.output.read_text(encoding="utf-8") if args.output.is_file() else None
        if current != text:
            print(f"{args.output} is out of date; run `uv run {GENERATOR}`.")
            return 1
        print(f"{args.output} is up to date.")
        return 0
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(text, encoding="utf-8")
    print(f"wrote {args.output}")
    return 0

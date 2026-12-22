"""The pi-Base source layer (``data/sources/pi-base``): loading, validation, deduction.

The layer is a pinned snapshot of https://github.com/pi-base/data written by
``tools/import_pibase.py`` (see the layer's README.md). Its files are
``properties.yaml``, ``spaces.yaml``, ``theorems.yaml``, ``traits.yaml`` and
``snapshot.yaml``.

Like :mod:`topology_by_example.sources`, the loader is tolerant: malformed
records are skipped and reported in :attr:`PiBase.problems` so that the
validator can report everything in one pass.

Deduction (:func:`deduce`, :func:`refute`) reimplements upstream's engine
(``pi-base/web``, ``packages/core/src/Logic/Prover.ts``): for one space, start
from its asserted traits and repeatedly apply every theorem ``when => then``
whose properties have changed. If ``when`` is true and ``then`` false the traits
are contradictory; if ``when`` is true, ``then`` is forced; if ``then`` is false,
``not when`` is forced (contrapositive). Forcing an atom sets it; forcing an
``and`` forces each part; forcing an ``or`` whose parts are all false but one
unknown forces that one. Each derived value records the theorem and the
properties it was derived from.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Iterable, Mapping

import yaml

from .records import compact
from .yaml_load import safe_load_yaml

try:  # the compiled kernels, where the extension is built
    from . import _query
except ImportError:  # pragma: no cover
    _query = None  # type: ignore[assignment]

PROPERTIES_FILE = "properties.yaml"
SPACES_FILE = "spaces.yaml"
THEOREMS_FILE = "theorems.yaml"
TRAITS_FILE = "traits.yaml"
SNAPSHOT_FILE = "snapshot.yaml"

PROPERTY_ID_RE = re.compile(r"^P[0-9]{6}$")
SPACE_ID_RE = re.compile(r"^S[0-9]{6}$")
THEOREM_ID_RE = re.compile(r"^T[0-9]{6}$")
COMMIT_RE = re.compile(r"^[0-9a-f]{40}$")

#: Keys allowed in each record (``extra`` holds upstream fields we do not model).
_COMMON = {"refs", "extra", "front_matter_comments"}
PROPERTY_KEYS = frozenset({"uid", "name", "aliases", "description"} | _COMMON)
SPACE_KEYS = frozenset(
    {"uid", "name", "aliases", "counterexamples_id", "ambiguous_construction", "description"} | _COMMON
)
THEOREM_KEYS = frozenset({"uid", "if", "then", "proof"} | _COMMON)
TRAIT_KEYS = frozenset({"space", "property", "value", "proof"} | _COMMON)
SNAPSHOT_KEYS = frozenset(
    {"repository", "live_site", "commit", "commit_date", "import_date", "importer", "licence", "counts", "import_notes"}
)
COUNT_KEYS = ("properties", "spaces", "theorems", "traits")


# ---------------------------------------------------------------------------
# Formulas


@dataclass(frozen=True)
class Atom:
    property: str
    value: bool

    def __str__(self) -> str:
        return ("" if self.value else "~") + self.property


@dataclass(frozen=True)
class And:
    subs: tuple[Formula, ...]

    def __str__(self) -> str:
        return "(" + " & ".join(map(str, self.subs)) + ")"


@dataclass(frozen=True)
class Or:
    subs: tuple[Formula, ...]

    def __str__(self) -> str:
        return "(" + " | ".join(map(str, self.subs)) + ")"


Formula = Atom | And | Or


class FormulaError(ValueError):
    pass


def parse_formula(raw: Any) -> Formula:
    """Parse upstream's serialised formula: ``{and: [..]}``, ``{or: [..]}`` or ``{P: bool}``."""
    if not isinstance(raw, Mapping):
        raise FormulaError(f"formula should be a mapping, got {raw!r}")
    if set(raw) in ({"and"}, {"or"}):
        (op,) = raw
        subs = raw[op]
        if not isinstance(subs, list) or not subs:
            raise FormulaError(f"{op!r} should hold a non-empty list, got {subs!r}")
        parsed = tuple(parse_formula(s) for s in subs)
        return And(parsed) if op == "and" else Or(parsed)
    if len(raw) != 1:
        raise FormulaError(f"an atom should have exactly one key, got {dict(raw)!r}")
    ((prop, value),) = raw.items()
    if not isinstance(value, bool):
        raise FormulaError(f"atom {prop!r} should have a boolean value, got {value!r}")
    return Atom(str(prop), value)


def negate(f: Formula) -> Formula:
    if isinstance(f, Atom):
        return Atom(f.property, not f.value)
    if isinstance(f, And):
        return Or(tuple(negate(s) for s in f.subs))
    return And(tuple(negate(s) for s in f.subs))


def formula_properties(f: Formula) -> list[str]:
    """Property ids in ``f``, in order of first occurrence."""
    if isinstance(f, Atom):
        return [f.property]
    out: dict[str, None] = {}
    for s in f.subs:
        out.update(dict.fromkeys(formula_properties(s)))
    return list(out)


def evaluate(f: Formula, values: Mapping[str, bool]) -> bool | None:
    """Three-valued evaluation: True, False, or None (unknown)."""
    # (the deduction asks this of each theorem over and over: the atoms of a conjunction or a
    # disjunction are read in place, and a formula of the plain classes is told by its class)
    kind = f.__class__
    if kind is Atom:
        v = values.get(f.property)
        return None if v is None else v == f.value
    if kind is And:
        has_none = False
        for s in f.subs:
            if s.__class__ is Atom:
                v = values.get(s.property)
                r = None if v is None else v == s.value
            else:
                r = evaluate(s, values)
            if r is False:
                return False
            if r is None:
                has_none = True
        return None if has_none else True
    if kind is Or:
        has_none = False
        for s in f.subs:
            if s.__class__ is Atom:
                v = values.get(s.property)
                r = None if v is None else v == s.value
            else:
                r = evaluate(s, values)
            if r is True:
                return True
            if r is None:
                has_none = True
        return None if has_none else False
    return _evaluate(f, values)


def _evaluate(f: Formula, values: Mapping[str, bool]) -> bool | None:
    """:func:`evaluate`, for any formula (a subclass of the formula classes too)."""
    if isinstance(f, Atom):
        v = values.get(f.property)
        return None if v is None else v == f.value
    if isinstance(f, And):
        has_none = False
        for s in f.subs:
            r = evaluate(s, values)
            if r is False:
                return False
            if r is None:
                has_none = True
        return None if has_none else True
    has_none = False
    for s in f.subs:
        r = evaluate(s, values)
        if r is True:
            return True
        if r is None:
            has_none = True
    return None if has_none else False


# ---------------------------------------------------------------------------
# Records


@dataclass(frozen=True)
class Ref:
    kind: str  # e.g. zb, doi, mr, mathse, mo, wikipedia
    id: str
    name: str | None = None

    def __str__(self) -> str:
        return f"{self.kind}:{self.id}"


@dataclass(frozen=True)
class PiProperty:
    uid: str
    name: str
    aliases: tuple[str, ...]
    refs: tuple[Ref, ...]
    description: str
    extra: dict = field(default_factory=dict, compare=False)
    front_matter_comments: tuple[str, ...] = ()


@dataclass(frozen=True)
class PiSpace:
    uid: str
    name: str
    aliases: tuple[str, ...]
    counterexamples_id: int | None
    ambiguous_construction: bool | None
    refs: tuple[Ref, ...]
    description: str
    extra: dict = field(default_factory=dict, compare=False)
    front_matter_comments: tuple[str, ...] = ()


@dataclass(frozen=True)
class PiTheorem:
    uid: str
    when: Formula
    then: Formula
    refs: tuple[Ref, ...]
    proof: str
    extra: dict = field(default_factory=dict, compare=False)
    front_matter_comments: tuple[str, ...] = ()

    def __str__(self) -> str:
        return f"{self.uid}: {self.when} => {self.then}"


@dataclass(frozen=True)
class PiTrait:
    space: str
    property: str
    value: bool
    refs: tuple[Ref, ...]
    proof: str
    extra: dict = field(default_factory=dict, compare=False)
    front_matter_comments: tuple[str, ...] = ()

    @property
    def upstream_path(self) -> str:
        """Path of the trait's file in the upstream repository."""
        return f"spaces/{self.space}/properties/{self.property}.md"


@dataclass(frozen=True)
class Snapshot:
    repository: str
    commit: str
    commit_date: str
    import_date: str
    counts: dict[str, int]
    import_notes: tuple[str, ...]
    raw: dict = field(default_factory=dict, compare=False)


@dataclass
class PiBase:
    path: Path
    properties: dict[str, PiProperty] = field(default_factory=dict)
    spaces: dict[str, PiSpace] = field(default_factory=dict)
    theorems: dict[str, PiTheorem] = field(default_factory=dict)
    #: (space uid, property uid) -> trait
    traits: dict[tuple[str, str], PiTrait] = field(default_factory=dict)
    snapshot: Snapshot | None = None
    #: Records read per file (before de-duplication), for count checks.
    record_counts: dict[str, int] = field(default_factory=dict)
    problems: list[str] = field(default_factory=list)
    _deductions: dict[str, Deduction] = field(default_factory=dict, repr=False)
    _deduced_values: dict[str, dict[str, bool]] = field(default_factory=dict, init=False, repr=False, compare=False)
    _asserted_index: tuple[int, dict[str, dict[str, bool]]] | None = field(default=None, init=False, repr=False, compare=False)
    _prover_index: tuple[int, list[PiTheorem], dict[str, list[PiTheorem]]] | None = field(default=None, init=False, repr=False, compare=False)
    #: what the provers of this snapshot's theorems share (``Prover.parts``)
    _prover_parts: dict = field(default_factory=dict, init=False, repr=False, compare=False)
    #: the Rust prover of the theorems of ``_prover_index`` (:class:`_NativeProver`)
    _native_prover: Any = field(default=None, init=False, repr=False, compare=False)

    def asserted(self, space: str) -> dict[str, bool]:
        """The asserted traits of ``space``: property uid -> value."""
        cached = self._asserted_index
        if cached is None or cached[0] != len(self.traits):
            by_space: dict[str, dict[str, bool]] = {}
            for (s, p), t in self.traits.items():
                by_space.setdefault(s, {})[p] = t.value
            cached = (len(self.traits), by_space)
            self._asserted_index = cached
        return dict(cached[1].get(space, ()))

    def _get_prover_index(self) -> tuple[list[PiTheorem], dict[str, list[PiTheorem]]]:
        cached = self._prover_index
        if cached is None or cached[0] != len(self.theorems):
            theorems = [self.theorems[k] for k in sorted(self.theorems)]
            by_property = _build_by_property(theorems)
            cached = (len(self.theorems), theorems, by_property)
            self._prover_index = cached
        return cached[1], cached[2]

    def theorem_list(self) -> list[PiTheorem]:
        return list(self._get_prover_index()[0])

    def _deduce(self, given: Mapping[str, bool]) -> Deduction:
        """Everything the theorems derive from ``given``, or the first contradiction."""
        theorems, by_property = self._get_prover_index()
        if NATIVE_PROVER:
            native = self._native_prover
            if native is None or native.theorems is not theorems:
                native = self._native_prover = _NativeProver(theorems)
            if native.kernel is not None:
                return native.run(given)
        return Prover(theorems, given, by_property=by_property, parts=self._prover_parts).run()

    def deduce(self, space: str) -> Deduction:
        """Deduce every trait of ``space`` (cached)."""
        if space not in self._deductions:
            self._deductions[space] = self._deduce(self.asserted(space))
        return self._deductions[space]

    def deduce_values_batch(self, spaces: Iterable[str]) -> dict[str, dict[str, bool]]:
        """Deduce truth-value maps for ``spaces`` (in parallel via Rust when available)."""
        out: dict[str, dict[str, bool]] = {}
        missing: list[str] = []
        deductions = self._deductions
        val_cache = self._deduced_values
        for s in spaces:
            if s in out:
                continue
            d = deductions.get(s)
            if d is not None:
                out[s] = d.values
                continue
            v = val_cache.get(s)
            if v is not None:
                out[s] = v
                continue
            missing.append(s)
        if not missing:
            return out
        theorems, _by_property = self._get_prover_index()
        if NATIVE_PROVER:
            native = self._native_prover
            if native is None or native.theorems is not theorems:
                native = self._native_prover = _NativeProver(theorems)
            if native.kernel is not None and hasattr(native.kernel, "run_values_batch"):
                givens = [self.asserted(s) for s in missing]
                batch = native.run_values_batch(givens)
                for s, vals in zip(missing, batch, strict=True):
                    val_cache[s] = vals
                    out[s] = vals
                return out
        for s in missing:
            vals = self.deduce(s).values
            val_cache[s] = vals
            out[s] = vals
        return out

    def refute(self, literals: Mapping[str, bool]) -> Proof | None:
        """If the theorems refute the conjunction ``literals``, the proof; else None."""
        return self._deduce(literals).contradiction_proof()


# ---------------------------------------------------------------------------
# Loading


class _RecordError(Exception):
    pass


def _str(e: dict, key: str, required: bool = True) -> str | None:
    v = e.get(key)
    if v is None:
        if required:
            raise _RecordError(f"missing required field {key!r}")
        return None
    if not isinstance(v, str):
        raise _RecordError(f"field {key!r} should be a string, got {v!r}")
    return v


def _str_tuple(e: dict, key: str) -> tuple[str, ...]:
    v = e.get(key) or []
    if not isinstance(v, list) or not all(isinstance(x, str) for x in v):
        raise _RecordError(f"field {key!r} should be a list of strings, got {v!r}")
    return tuple(v)


def _refs(e: dict) -> tuple[Ref, ...]:
    raw = e.get("refs") or []
    if not isinstance(raw, list):
        raise _RecordError(f"field 'refs' should be a list, got {raw!r}")
    out = []
    for r in raw:
        if not isinstance(r, dict):
            raise _RecordError(f"each ref should be a mapping, got {r!r}")
        keys = [k for k in r if k != "name"]
        if len(keys) != 1:
            raise _RecordError(f"each ref should have exactly one identifier key besides 'name', got {r!r}")
        kind = keys[0]
        name = r.get("name")
        if not isinstance(r[kind], str) or (name is not None and not isinstance(name, str)):
            raise _RecordError(f"ref values should be strings, got {r!r}")
        out.append(Ref(str(kind), r[kind], name))
    return tuple(out)


def _common(e: dict) -> dict:
    extra = e.get("extra") or {}
    if not isinstance(extra, dict):
        raise _RecordError(f"field 'extra' should be a mapping, got {extra!r}")
    return {"extra": dict(extra), "front_matter_comments": _str_tuple(e, "front_matter_comments")}


def _unknown(e: dict, allowed: frozenset[str]) -> list[str]:
    extra = sorted(str(k) for k in e if k not in allowed)
    return [f"unknown field(s) {', '.join(map(repr, extra))}"] if extra else []


def _parse_property(e: dict) -> PiProperty:
    return PiProperty(
        uid=_str(e, "uid"),
        name=_str(e, "name"),
        aliases=_str_tuple(e, "aliases"),
        refs=_refs(e),
        description=_str(e, "description"),
        **_common(e),
    )


def _parse_space(e: dict) -> PiSpace:
    ce = e.get("counterexamples_id")
    if ce is not None and (not isinstance(ce, int) or isinstance(ce, bool)):
        raise _RecordError(f"field 'counterexamples_id' should be an int or null, got {ce!r}")
    amb = e.get("ambiguous_construction")
    if amb is not None and not isinstance(amb, bool):
        raise _RecordError(f"field 'ambiguous_construction' should be a boolean or null, got {amb!r}")
    return PiSpace(
        uid=_str(e, "uid"),
        name=_str(e, "name"),
        aliases=_str_tuple(e, "aliases"),
        counterexamples_id=ce,
        ambiguous_construction=amb,
        refs=_refs(e),
        description=_str(e, "description"),
        **_common(e),
    )


def _parse_theorem(e: dict) -> PiTheorem:
    for key in ("if", "then"):
        if key not in e:
            raise _RecordError(f"missing required field {key!r}")
    try:
        when, then = parse_formula(e["if"]), parse_formula(e["then"])
    except FormulaError as exc:
        raise _RecordError(f"malformed formula: {exc}") from exc
    return PiTheorem(
        uid=_str(e, "uid"), when=when, then=then, refs=_refs(e), proof=_str(e, "proof"), **_common(e)
    )


def _parse_trait(e: dict) -> PiTrait:
    value = e.get("value")
    if not isinstance(value, bool):
        raise _RecordError(f"field 'value' should be a boolean, got {value!r}")
    return PiTrait(
        space=_str(e, "space"),
        property=_str(e, "property"),
        value=value,
        refs=_refs(e),
        proof=_str(e, "proof"),
        **_common(e),
    )


def _label(e: Any, i: int) -> str:
    if isinstance(e, dict):
        if "space" in e and "property" in e:
            return f"record {i} ({e['space']}/{e['property']})"
        if "uid" in e:
            return f"record {i} ({e['uid']})"
    return f"record {i}"


def _load_yaml(path: Path, pb: PiBase) -> Any:
    if not path.is_file():
        pb.problems.append(f"{path.name}: missing")
        return None
    try:
        return safe_load_yaml(path.read_text(encoding="utf-8"))
    except yaml.YAMLError as exc:
        pb.problems.append(f"{path.name}: invalid YAML: {exc}")
        return None


def _load_records(path: Path, parser, allowed: frozenset[str], pb: PiBase) -> list:
    raw = _load_yaml(path, pb)
    if raw is None:
        return []
    if not isinstance(raw, list):
        pb.problems.append(f"{path.name}: top level should be a list")
        return []
    pb.record_counts[path.stem] = len(raw)
    out = []
    for i, e in enumerate(raw):
        if not isinstance(e, dict):
            pb.problems.append(f"{path.name}: {_label(e, i)} is not a mapping")
            continue
        pb.problems.extend(f"{path.name}: {_label(e, i)}: {w}" for w in _unknown(e, allowed))
        try:
            out.append(parser(e))
        except _RecordError as exc:
            pb.problems.append(f"{path.name}: {_label(e, i)}: {exc}")
    return out


def _load_snapshot(path: Path, pb: PiBase) -> Snapshot | None:
    raw = _load_yaml(path, pb)
    if raw is None:
        return None
    if not isinstance(raw, dict):
        pb.problems.append(f"{path.name}: top level should be a mapping")
        return None
    pb.problems.extend(f"{path.name}: {w}" for w in _unknown(raw, SNAPSHOT_KEYS))
    counts = raw.get("counts")
    notes = raw.get("import_notes") or []
    if not isinstance(counts, dict) or not all(isinstance(counts.get(k), int) for k in COUNT_KEYS):
        pb.problems.append(f"{path.name}: 'counts' should map {', '.join(COUNT_KEYS)} to ints")
        counts = {}
    if not isinstance(notes, list):
        pb.problems.append(f"{path.name}: 'import_notes' should be a list")
        notes = []
    return Snapshot(
        repository=str(raw.get("repository", "")),
        commit=str(raw.get("commit", "")),
        commit_date=str(raw.get("commit_date", "")),
        import_date=str(raw.get("import_date", "")),
        counts={k: counts[k] for k in COUNT_KEYS if k in counts},
        import_notes=tuple(str(n) for n in notes),
        raw=raw,
    )


def load_pibase(path: Path | str) -> PiBase:
    """Load a pi-Base layer directory. Never raises for malformed content."""
    path = Path(path)
    pb = PiBase(path=path)
    if not path.is_dir():
        pb.problems.append(f"pi-Base layer {path} does not exist")
        return pb
    pb.snapshot = _load_snapshot(path / SNAPSHOT_FILE, pb)
    dup: list[str] = []
    for p in _load_records(path / PROPERTIES_FILE, _parse_property, PROPERTY_KEYS, pb):
        if p.uid in pb.properties:
            dup.append(f"duplicate property uid {p.uid}")
        pb.properties[p.uid] = p
    for s in _load_records(path / SPACES_FILE, _parse_space, SPACE_KEYS, pb):
        if s.uid in pb.spaces:
            dup.append(f"duplicate space uid {s.uid}")
        pb.spaces[s.uid] = s
    for t in _load_records(path / THEOREMS_FILE, _parse_theorem, THEOREM_KEYS, pb):
        if t.uid in pb.theorems:
            dup.append(f"duplicate theorem uid {t.uid}")
        pb.theorems[t.uid] = t
    for t in _load_records(path / TRAITS_FILE, _parse_trait, TRAIT_KEYS, pb):
        if (t.space, t.property) in pb.traits:
            dup.append(f"duplicate trait {t.space}/{t.property}")
        pb.traits[(t.space, t.property)] = t
    pb.problems.extend(dup)
    return pb


# ---------------------------------------------------------------------------
# Validation


def validate_pibase(pb: PiBase) -> list[str]:
    """Return human-readable problems with a loaded layer (empty if none)."""
    problems = list(pb.problems)
    for kind, ids, rx in (
        ("property", pb.properties, PROPERTY_ID_RE),
        ("space", pb.spaces, SPACE_ID_RE),
        ("theorem", pb.theorems, THEOREM_ID_RE),
    ):
        for i in sorted(ids):
            if not rx.match(i):
                problems.append(f"{kind} uid {i!r} is not well-formed")
    for (s, p), t in sorted(pb.traits.items()):
        if s not in pb.spaces:
            problems.append(f"trait {s}/{p}: unknown space {s!r}")
        if p not in pb.properties:
            problems.append(f"trait {s}/{p}: unknown property {p!r}")
    for uid, t in sorted(pb.theorems.items()):
        for part, f in (("if", t.when), ("then", t.then)):
            for p in formula_properties(f):
                if p not in pb.properties:
                    problems.append(f"theorem {uid}: unknown property {p!r} in {part!r}")
    if pb.snapshot is None:
        problems.append(f"{SNAPSHOT_FILE}: missing or unreadable")
    else:
        snap = pb.snapshot
        if not COMMIT_RE.match(snap.commit):
            problems.append(f"{SNAPSHOT_FILE}: commit {snap.commit!r} is not a 40-digit hex hash")
        for k in COUNT_KEYS:
            if k not in snap.counts:
                continue
            if pb.record_counts.get(k) != snap.counts[k]:
                problems.append(
                    f"{SNAPSHOT_FILE}: counts.{k} is {snap.counts[k]} but {k}.yaml has {pb.record_counts.get(k)} records"
                )
    return problems


# ---------------------------------------------------------------------------
# Deduction


@compact
@dataclass(frozen=True, slots=True)
class Derivation:
    """How one value was obtained: asserted (``theorem is None``) or from a theorem.

    ``support`` lists the properties whose (already known) values the theorem
    was applied to: the ``if`` side for a forward step, the ``then`` side (and
    any already-false alternatives) for a contrapositive step.
    """

    property: str
    value: bool
    theorem: str | None
    support: tuple[str, ...] = ()

    @property
    def asserted(self) -> bool:
        return self.theorem is None


@dataclass(frozen=True)
class Proof:
    """A full justification: the theorems used (in order of use) and the
    asserted/given properties they start from."""

    theorems: tuple[str, ...]
    assumptions: tuple[str, ...]


@dataclass(frozen=True)
class Contradiction:
    theorem: str
    properties: tuple[str, ...]


@dataclass
class Deduction:
    values: dict[str, bool]
    derivations: dict[str, Derivation]
    contradiction: Contradiction | None = None

    @property
    def ok(self) -> bool:
        return self.contradiction is None

    def proof(self, properties: Iterable[str], theorem: str | None = None) -> Proof:
        """Expand the derivations of ``properties`` back to asserted values
        (as upstream's ``Derivations.expand``)."""
        theorems: dict[str, None] = {}
        assumptions: dict[str, None] = {}
        seen: set[str] = set()
        queue = list(properties)
        while queue:
            p = queue.pop(0)
            if p in seen:
                continue
            seen.add(p)
            d = self.derivations.get(p)
            if d is None:
                continue
            if d.asserted:
                assumptions[p] = None
            else:
                theorems[d.theorem] = None
                queue.extend(d.support)
        ordered = list(reversed(list(theorems)))
        if theorem is not None:
            ordered = [t for t in ordered if t != theorem] + [theorem]
        return Proof(tuple(ordered), tuple(sorted(assumptions)))

    def contradiction_proof(self) -> Proof | None:
        if self.contradiction is None:
            return None
        return self.proof(self.contradiction.properties, self.contradiction.theorem)


class _Contradicted(Exception):
    def __init__(self, c: Contradiction):
        self.c = c


def _build_by_property(theorems: Sequence[PiTheorem]) -> dict[str, list[PiTheorem]]:
    by_property: dict[str, list[PiTheorem]] = {}
    for t in theorems:
        for p in dict.fromkeys(formula_properties(t.when) + formula_properties(t.then)):
            by_property.setdefault(p, []).append(t)
    return by_property


class Prover:
    def __init__(self, theorems: Iterable[PiTheorem], given: Mapping[str, bool], *,
                 by_property: Mapping[str, list[PiTheorem]] | None = None, parts: dict | None = None):
        #: for a theorem applied before, by ``id``: the theorem, the properties of its two sides
        #: and the negation of its hypothesis (the same each time it is applied: several provers
        #: of the same theorems may share them)
        self.parts: dict[int, tuple] = {} if parts is None else parts
        self.theorems = list(theorems)
        self.by_property = by_property if by_property is not None else _build_by_property(self.theorems)
        self.values: dict[str, bool] = dict(given)
        self.derivations = {p: Derivation(p, v, None) for p, v in given.items()}
        self.queue: dict[str, PiTheorem] = {}
        for p in given:
            self._mark(p)

    def _mark(self, prop: str) -> None:
        for t in self.by_property.get(prop, ()):
            self.queue[t.uid] = t

    def run(self) -> Deduction:
        try:
            while self.queue:
                uid = next(iter(self.queue))
                self._apply(self.queue.pop(uid))
        except _Contradicted as exc:
            return Deduction(self.values, self.derivations, exc.c)
        return Deduction(self.values, self.derivations)

    def _apply(self, t: PiTheorem) -> None:
        av = evaluate(t.when, self.values)
        cv = evaluate(t.then, self.values)
        if av is True and cv is False:
            raise _Contradicted(
                Contradiction(t.uid, tuple(dict.fromkeys(formula_properties(t.when) + formula_properties(t.then))))
            )
        if av is True or cv is False:
            parts = self.parts.get(id(t))
            if parts is None or parts[0] is not t:
                parts = self.parts[id(t)] = (t, formula_properties(t.when), formula_properties(t.then),
                                             negate(t.when))
            # (the lists of properties are read, never changed)
            if av is True:
                self._force(t.uid, t.then, parts[1])
            else:
                self._force(t.uid, parts[3], parts[2])

    def _force(self, uid: str, f: Formula, support: list[str]) -> None:
        if isinstance(f, Atom):
            known = self.values.get(f.property)
            if known is None:
                self.values[f.property] = f.value
                self.derivations[f.property] = Derivation(f.property, f.value, uid, tuple(support))
                self._mark(f.property)
            elif known != f.value:
                raise _Contradicted(Contradiction(uid, tuple(dict.fromkeys(support + [f.property]))))
        elif isinstance(f, And):
            for s in f.subs:
                self._force(uid, s, support)
        else:
            falses: list[Formula] = []
            unknown: Formula | None = None
            for s in f.subs:
                v = evaluate(s, self.values)
                if v is True:
                    return
                if v is False:
                    falses.append(s)
                elif unknown is not None:
                    return  # two unknown alternatives: nothing to force
                else:
                    unknown = s
            false_props = [p for s in falses for p in formula_properties(s)]
            if unknown is None:
                raise _Contradicted(Contradiction(uid, tuple(dict.fromkeys(support + false_props))))
            self._force(uid, unknown, support + false_props)


#: Whether :meth:`PiBase.deduce` and :meth:`PiBase.refute` run the Rust kernel
#: (``_query.PiProver``) rather than :class:`Prover`, its reference implementation. The two give
#: the same deductions (``tests/test_native_pibase.py``).
NATIVE_PROVER = hasattr(_query, "PiProver")


class _NativeProver:
    """The theorems numbered for the Rust kernel, which derives what :class:`Prover` does: the
    same values and derivations in the same order, and the same contradiction."""

    def __init__(self, theorems: list[PiTheorem]):
        self.theorems = theorems
        self.uids = [t.uid for t in theorems]
        self.index: dict[str, int] = {}
        self.names: list[str] = []
        #: (None where two theorems have one id: the reference takes them for one in its queue)
        self.kernel = (_query.PiProver([(self._formula(t.when), self._formula(t.then)) for t in theorems])
                       if len(set(self.uids)) == len(self.uids) else None)

    def __reduce__(self) -> tuple:
        return type(self), (self.theorems,)  # (the kernel is in Rust's memory: made again)

    def _number(self, prop: str) -> int:
        k = self.index.get(prop)
        if k is None:
            k = self.index[prop] = len(self.names)
            self.names.append(prop)
        return k

    def _formula(self, f: Formula) -> tuple:
        if isinstance(f, Atom):
            return (self._number(f.property), bool(f.value))
        return ("and" if isinstance(f, And) else "or", [self._formula(s) for s in f.subs])

    def run(self, given: Mapping[str, bool]) -> Deduction:
        derived, contradiction = self.kernel.run([(self._number(p), bool(v)) for p, v in given.items()])
        names, uids = self.names, self.uids
        values = dict(given)
        derivations = {p: Derivation(p, v, None) for p, v in given.items()}
        for k, value, t, support in derived:
            p = names[k]
            values[p] = value
            derivations[p] = Derivation(p, value, uids[t], tuple([names[q] for q in support]))
        if contradiction is None:
            return Deduction(values, derivations)
        t, props = contradiction
        return Deduction(values, derivations, Contradiction(uids[t], tuple([names[q] for q in props])))

    def run_values_batch(self, givens: list[Mapping[str, bool]]) -> list[dict[str, bool]]:
        number = self._number
        encoded = [[(number(p), bool(v)) for p, v in g.items()] for g in givens]
        derived_batch = self.kernel.run_values_batch(encoded)
        names = self.names
        out: list[dict[str, bool]] = []
        for given, derived in zip(givens, derived_batch, strict=True):
            values = dict(given)
            for k, value in derived:
                values[names[k]] = value
            out.append(values)
        return out


def deduce(theorems: Iterable[PiTheorem], given: Mapping[str, bool]) -> Deduction:
    """All values derivable from ``given`` by the theorems, or the first contradiction."""
    return Prover(theorems, given).run()


def refute(theorems: Iterable[PiTheorem], literals: Mapping[str, bool]) -> Proof | None:
    """If the conjunction of ``literals`` contradicts the theorems, the proof; else None.

    Like upstream's search ("no space can be ..."), this is propagation, not a
    complete SAT procedure: ``None`` means *not refuted by propagation*.
    """
    d = deduce(theorems, literals)
    return d.contradiction_proof()

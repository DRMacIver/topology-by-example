"""Enumerate the complete theory of a set of properties over the pi-Base snapshot.

For a chosen set S of properties (each a pi-Base formula: a pi-Base property, or
a book property mapped through the crosswalk), this works out which of the 2^|S|
true/false assignments ("rows") to S are consistent with pi-Base's theorems,
which are witnessed by pi-Base spaces, and which are open (consistent but
unwitnessed: they need a new space or a new theorem).

Projection (the owner's table-refinement algorithm). Every theorem is encoded
as a clause over *all* pi-Base properties, guarded by a selector variable, and
handed to a SAT solver (python-sat). Each column of S is a solver literal (a
Tseitin variable when the column is a compound formula). Testing a row means
solving under the row's literals plus every selector as assumptions:

* SAT: the row extends to a model of the theorems, so it is consistent;
* UNSAT: the solver's core is shrunk by deletion to a minimal sub-assignment of
  the row that is already impossible (a prime implicate of the projected theory)
  and then to a minimal set of theorem selectors that refutes it. The negated
  sub-assignment is recorded as a clause over S, citing those theorems, and every
  remaining row that violates it is deleted from the table.

For larger S the columns are split in halves, each half is solved recursively,
the product of the surviving rows is formed and refined again (split and merge).
Constraints that arise only by chaining through properties outside S are found,
because the solver sees all theorems; and refutations that need case splits
(which pi-Base's unit propagation, :func:`topology_by_example.pibase.refute`,
misses) are found, because the solver is complete.

Witnesses use each space's asserted and deduced values (pi-Base's engine) and,
for columns still unknown, values the SAT solver forces from the asserted
traits. Constructions (disjoint sums and binary products) are EXPLORATORY and
UNVERIFIED: their preservation rules come from pi-Base's "Meta-properties"
prose plus a few facts stated in :data:`EXTRA_RULES`.

CLI::

    uv run python -m topology_by_example.enumerate --properties P28,P27,second-countable
    uv run python -m topology_by_example.enumerate --preset A [--format text|json] [-o FILE]
    uv run python -m topology_by_example.enumerate --summary [--preset A --preset B ...] [-o FILE]
"""

from __future__ import annotations

import argparse
import itertools
import json
import re
import sys
import time
from collections import Counter, defaultdict
from dataclasses import dataclass, field
from pathlib import Path
from typing import Iterable, Mapping, Sequence

from pysat.solvers import Solver

from . import REPO_ROOT, SOURCES_DIR
from .modelcount import Propagator
from .pibase import And, Atom, Formula, PiBase, PiProperty, PiTheorem, deduce, evaluate, formula_properties, load_pibase
from .yaml_load import safe_load_yaml

PIBASE_DIR = SOURCES_DIR / "pi-base"
CROSSWALK_PIBASE = REPO_ROOT / "data" / "crosswalks" / "steen-seebach--pi-base"
CROSSWALK_MATHLIB = REPO_ROOT / "data" / "crosswalks" / "steen-seebach--mathlib"
BOOK_2E = SOURCES_DIR / "steen-seebach-2e"

#: Spaces never used as witnesses or factors: their existence needs CH (pi-Base
#: hides this by recording them as if they were ZFC spaces).
DEFAULT_EXCLUDED_SPACES = ("S000147", "S000148")

EMPTY = "P000137"
CONNECTED = "P000036"
MULTIPLE_POINTS = "P000125"

# ---------------------------------------------------------------------------
# SAT encoding of a theory


class Theory:
    """pi-Base theorems as guarded clauses in an incremental SAT solver.

    Theorem ``when => then`` becomes the clause ``~sel | ~when | then`` with
    ``when``/``then`` Tseitin-encoded (definitional clauses are unguarded). All
    selectors are assumed in every call unless a subset is given, so a core
    names the theorems used.
    """

    def __init__(self, theorems: Iterable[PiTheorem], solver: str = "g4"):
        self.theorems: dict[str, PiTheorem] = {t.uid: t for t in theorems}
        self._top = 0
        self.prop_var: dict[str, int] = {}
        self._formula_lit: dict[Formula, int] = {}
        self.sel: dict[str, int] = {}
        self.sel_uid: dict[int, str] = {}
        self.solver = Solver(name=solver)
        self.calls = 0
        for uid in sorted(self.theorems):
            t = self.theorems[uid]
            s = self._new()
            self.sel[uid] = s
            self.sel_uid[s] = uid
            self.solver.add_clause([-s, -self.lit(t.when), self.lit(t.then)])
        self.selectors = [self.sel[u] for u in sorted(self.sel)]

    def _new(self) -> int:
        self._top += 1
        return self._top

    def var(self, prop: str) -> int:
        if prop not in self.prop_var:
            self.prop_var[prop] = self._new()
        return self.prop_var[prop]

    def lit(self, f: Formula) -> int:
        if isinstance(f, Atom):
            v = self.var(f.property)
            return v if f.value else -v
        if f in self._formula_lit:
            return self._formula_lit[f]
        subs = [self.lit(s) for s in f.subs]
        if len(subs) == 1:
            out = subs[0]
        else:
            out = self._new()
            if isinstance(f, And):
                for s in subs:
                    self.solver.add_clause([-out, s])
                self.solver.add_clause([out] + [-s for s in subs])
            else:
                for s in subs:
                    self.solver.add_clause([out, -s])
                self.solver.add_clause([-out] + subs)
        self._formula_lit[f] = out
        return out

    def solve(self, lits: Iterable[int], selectors: Iterable[int] | None = None) -> tuple[bool, set[int]]:
        """Solve under ``lits`` and the selectors; on UNSAT also return the core."""
        sels = self.selectors if selectors is None else list(selectors)
        self.calls += 1
        ok = self.solver.solve(assumptions=list(lits) + sels)
        return ok, (set() if ok else set(self.solver.get_core() or ()))

    def minimal_theorems(self, lits: Sequence[int], core: set[int]) -> list[str]:
        """A minimal set of theorems refuting ``lits`` (deletion over the core's selectors)."""
        sels = [s for s in self.selectors if s in core]
        for s in list(sels):
            if s not in sels:
                continue
            trial = [x for x in sels if x != s]
            ok, c = self.solve(lits, trial)
            if not ok:
                sels = [x for x in trial if x in c]
        return sorted(self.sel_uid[s] for s in sels)

    def forced(self, given: Sequence[int], lit: int) -> bool:
        """True iff ``given`` entails ``lit`` under the theorems."""
        ok, _ = self.solve(list(given) + [-lit])
        return not ok


# ---------------------------------------------------------------------------
# Projection onto the columns: table refinement with split and merge


@dataclass(frozen=True)
class Clause:
    """A derived clause over the columns: NOT (all of ``literals``).

    ``literals`` is a minimal impossible sub-assignment ((column index, value),
    sorted); ``theorems`` a minimal set of theorems refuting it; ``unit`` whether
    pi-Base's unit propagation also refutes it (None: not expressible as literals).
    """

    literals: tuple[tuple[int, bool], ...]
    theorems: tuple[str, ...]
    unit: bool | None = None

    @property
    def mask(self) -> int:
        return sum(1 << i for i, _ in self.literals)

    @property
    def value(self) -> int:
        return sum(1 << i for i, v in self.literals if v)

    def violated_by(self, row: int) -> bool:
        return row & self.mask == self.value


@dataclass
class Projection:
    n: int
    consistent: list[int]
    clauses: list[Clause]  # irredundant set
    all_clauses: list[Clause]  # every clause found during refinement
    sat_calls: int = 0


class Enumerator:
    def __init__(self, theory: Theory, columns: Sequence[Formula]):
        self.theory = theory
        self.columns = list(columns)
        self.col_lit = [theory.lit(f) for f in self.columns]
        if len(set(map(abs, self.col_lit))) != len(self.col_lit):
            raise ValueError("columns must be distinct formulas (no column may equal another or its negation)")
        self.clauses: list[Clause] = []

    def _lits(self, row: int, idx: Sequence[int]) -> dict[int, int]:
        return {i: (self.col_lit[i] if row >> i & 1 else -self.col_lit[i]) for i in idx}

    def test(self, row: int, idx: Sequence[int]) -> Clause | None:
        """None if the row (restricted to ``idx``) is consistent, else a minimal clause it violates."""
        lits = self._lits(row, idx)
        ok, core = self.theory.solve(lits.values())
        if ok:
            return None
        keep = [i for i in idx if lits[i] in core]
        for i in list(keep):
            if i not in keep:
                continue
            trial = [k for k in keep if k != i]
            ok, c = self.theory.solve([lits[k] for k in trial])
            if not ok:
                keep = [k for k in trial if lits[k] in c]
        if not keep:
            raise ValueError("the theorems are inconsistent on their own")
        final = [lits[k] for k in keep]
        _, core = self.theory.solve(final)
        theorems = self.theory.minimal_theorems(final, core)
        return Clause(tuple((k, bool(row >> k & 1)) for k in sorted(keep)), tuple(theorems))

    def refine(self, rows: Iterable[int], idx: Sequence[int]) -> list[int]:
        pending = sorted(set(rows))
        consistent: list[int] = []
        i = 0
        while i < len(pending):
            row = pending[i]
            clause = self.test(row, idx)
            if clause is None:
                consistent.append(row)
                i += 1
            else:
                self.clauses.append(clause)
                pending = [r for r in pending[i + 1 :] if not clause.violated_by(r)]
                i = 0
        return consistent

    def solve(self, idx: Sequence[int] | None = None, leaf_size: int = 10) -> list[int]:
        idx = list(range(len(self.columns))) if idx is None else list(idx)
        if len(idx) <= leaf_size:
            rows = [sum(1 << idx[j] for j in range(len(idx)) if m >> j & 1) for m in range(1 << len(idx))]
        else:
            mid = len(idx) // 2
            left = self.solve(idx[:mid], leaf_size)
            right = self.solve(idx[mid:], leaf_size)
            rows = [a | b for a in left for b in right]
        return self.refine(rows, idx)


def irredundant(clauses: Sequence[Clause], n: int) -> list[Clause]:
    """Drop clauses implied (over the columns alone) by the others; larger clauses go first."""
    kept = sorted(set(clauses), key=lambda c: (len(c.literals), c.literals))

    def cnf(c: Clause) -> list[int]:
        return [-(i + 1) if v else (i + 1) for i, v in c.literals]

    for c in sorted(list(kept), key=lambda c: (-len(c.literals), c.literals)):
        others = [d for d in kept if d != c]
        with Solver(name="g4", bootstrap_with=[cnf(d) for d in others]) as s:
            assumptions = [(i + 1) if v else -(i + 1) for i, v in c.literals]
            if not s.solve(assumptions=assumptions):
                kept = others
    return sorted(kept, key=lambda c: (len(c.literals), c.literals))


def project(theorems: Iterable[PiTheorem], columns: Sequence[Formula], leaf_size: int = 10) -> Projection:
    """The rows of ``columns`` consistent with ``theorems``, and a clause set that cuts out exactly them."""
    theory = Theory(theorems)
    en = Enumerator(theory, columns)
    consistent = en.solve(leaf_size=leaf_size)
    unique = list(dict.fromkeys(en.clauses))
    return Projection(len(columns), sorted(consistent), irredundant(unique, len(columns)), unique, theory.calls)


# ---------------------------------------------------------------------------
# Columns


@dataclass(frozen=True)
class Column:
    token: str  # as given on the command line
    formula: Formula
    label: str  # pi-Base names
    book: tuple[str, ...] = ()  # book property ids with this formula
    short: str = ""

    @property
    def properties(self) -> list[str]:
        return formula_properties(self.formula)


def _strip_tex(name: str) -> str:
    out = name.replace("$", "").replace("\\frac{1}{2}", "1/2").replace("\\sigma", "σ").replace("\\leq", "≤")
    out = out.replace("\\lt", "<").replace("\\mathfrak c", "c").replace("\\aleph_0", "ℵ0").replace("\\aleph_1", "ℵ1")
    return re.sub(r"[{}\\]", "", out)


def _formula_label(pb: PiBase, f: Formula) -> str:
    if isinstance(f, Atom):
        name = _strip_tex(pb.properties[f.property].name) if f.property in pb.properties else f.property
        return name if f.value else f"not {name}"
    sep = " & " if isinstance(f, And) else " | "
    return "(" + sep.join(_formula_label(pb, s) for s in f.subs) + ")"


def _norm_pid(token: str) -> str | None:
    m = re.fullmatch(r"(~?)P?0*([0-9]+)", token.strip())
    if not m:
        return None
    return m.group(1) + f"P{int(m.group(2)):06d}"


def book_formulas(crosswalk_dir: Path = CROSSWALK_PIBASE) -> dict[str, Formula]:
    """Book property id -> pi-Base formula, for comparable crosswalk rows."""
    from .crosswalk import load_crosswalk

    cw = load_crosswalk(crosswalk_dir)
    out: dict[str, Formula] = {}
    for book, m in cw.properties.items():
        if m.comparable:
            atoms = tuple(Atom(p, v) for p, v in m.pibase)
            out[book] = atoms[0] if len(atoms) == 1 else And(atoms)
    return out


def resolve_columns(
    pb: PiBase, tokens: Sequence[str], books: Mapping[str, Formula], strict: bool = True
) -> tuple[list[Column], list[str]]:
    """Columns for ``tokens`` (pi-Base ids like P28/P000028/~P56, or book ids). Returns (columns, notes).

    With ``strict=False`` a book id without a comparable crosswalk mapping is skipped with a note."""
    by_formula: dict[Formula, list[str]] = defaultdict(list)
    for b, f in books.items():
        by_formula[f].append(b)
    cols: list[Column] = []
    notes: list[str] = []
    seen: dict[Formula, str] = {}
    for tok in tokens:
        tok = tok.strip()
        if not tok:
            continue
        pid = _norm_pid(tok)
        if pid is not None:
            neg = pid.startswith("~")
            pid = pid.lstrip("~")
            if pid not in pb.properties:
                raise ValueError(f"unknown pi-Base property {tok!r}")
            f: Formula = Atom(pid, not neg)
        elif tok in books:
            f = books[tok]
        elif not strict:
            notes.append(f"{tok}: no comparable pi-Base mapping in the crosswalk; dropped")
            continue
        else:
            raise ValueError(f"{tok!r} is neither a pi-Base property id nor a comparable book property id")
        neg_f = Atom(f.property, not f.value) if isinstance(f, Atom) else None
        if f in seen or (neg_f is not None and neg_f in seen):
            notes.append(f"{tok}: same formula as {seen.get(f) or seen.get(neg_f)}; dropped")
            continue
        seen[f] = tok
        cols.append(Column(tok, f, _formula_label(pb, f), tuple(sorted(by_formula.get(f, ())))))
    return cols, notes


# ---------------------------------------------------------------------------
# Context: Mathlib, the book, preferences


#: pi-Base property -> Mathlib declaration with the same concept. From the
#: project's Mathlib concordance summary (book chart properties), plus R0/R1
#: and the strong local compactness (our reading of Mathlib, unverified).
MATHLIB_PROPERTIES: dict[str, str] = {
    "P000001": "T0Space", "P000002": "T1Space", "P000003": "T2Space", "P000004": "T25Space",
    "P000011": "RegularSpace", "P000012": "CompletelyRegularSpace", "P000013": "NormalSpace",
    "P000014": "CompletelyNormalSpace", "P000015": "PerfectlyNormalSpace",
    "P000005": "T3Space", "P000006": "T35Space", "P000007": "T4Space", "P000008": "T5Space", "P000067": "T6Space",
    "P000016": "CompactSpace", "P000017": "SigmaCompactSpace", "P000018": "LindelofSpace",
    "P000019": "countably compact (Mathlib)", "P000020": "SeqCompactSpace", "P000023": "WeaklyLocallyCompactSpace",
    "P000130": "LocallyCompactSpace", "P000026": "SeparableSpace", "P000027": "SecondCountableTopology",
    "P000028": "FirstCountableTopology", "P000030": "ParacompactSpace", "P000036": "ConnectedSpace",
    "P000037": "PathConnectedSpace", "P000039": "PreirreducibleSpace", "P000041": "LocallyConnectedSpace",
    "P000042": "LocPathConnectedSpace", "P000047": "TotallyDisconnectedSpace", "P000048": "TotallySeparatedSpace",
    "P000050": "zero-dimensional (Mathlib)", "P000052": "DiscreteTopology", "P000053": "MetrizableSpace",
    "P000055": "IsCompletelyMetrizableSpace", "P000057": "Countable", "P000049": "ExtremallyDisconnected",
    "P000134": "R1Space", "P000135": "R0Space", "P000064": "BaireSpace",
}

#: pi-Base spaces Mathlib already has (tier "mathlib") or that are immediate
#: products/sums/subtypes of Mathlib spaces ("mathlib-built"). Our judgement,
#: unverified at the pinned Mathlib commit.
MATHLIB_SPACES: dict[str, tuple[str, str]] = {
    "S000001": ("mathlib", "discrete Fin 2"), "S000189": ("mathlib", "discrete Fin 3"),
    "S000162": ("mathlib", "Unit"), "S000163": ("mathlib", "Empty"), "S000002": ("mathlib", "ℕ"),
    "S000003": ("mathlib", "⊥ topology on ℝ"), "S000219": ("mathlib", "⊥ topology on Set ℝ"),
    "S000004": ("mathlib", "⊤ topology"), "S000190": ("mathlib", "⊤ topology"), "S000193": ("mathlib", "⊤ topology"),
    "S000194": ("mathlib", "⊤ topology"), "S000015": ("mathlib", "CofiniteTopology ℕ"),
    "S000016": ("mathlib", "CofiniteTopology ℝ"), "S000010": ("mathlib", "Sierpiński space (Prop)"),
    "S000025": ("mathlib", "ℝ"), "S000027": ("mathlib", "ℚ"), "S000028": ("mathlib", "ℕ → ℕ / irrationals"),
    "S000026": ("mathlib", "ℕ → Bool / Cantor set"), "S000032": ("mathlib", "Hilbert cube ℕ → I"),
    "S000030": ("mathlib", "ℕ → ℝ"), "S000158": ("mathlib", "unitInterval"),
    "S000029": ("mathlib", "OnePoint ℚ"), "S000154": ("mathlib", "OnePoint (discrete ℝ)"),
    "S000020": ("mathlib", "OnePoint ℕ"), "S000108": ("mathlib", "StoneCech ℕ"),
    "S000033": ("mathlib", "ordinal ω+ω"), "S000034": ("mathlib", "ordinal ω+ω+1"),
    "S000035": ("mathlib", "ordinal ω₁"), "S000036": ("mathlib", "ordinal ω₁+1"),
    "S000043": ("mathlib", "Sorgenfrey line (Counterexamples)"),
    "S000076": ("mathlib", "Sorgenfrey plane (Counterexamples)"),
    "S000113": ("mathlib", "topologist's sine curve (Counterexamples)"),
    "S000176": ("mathlib-built", "ℝ × ℝ"), "S000170": ("mathlib-built", "Circle"),
    "S000169": ("mathlib-built", "sphere in EuclideanSpace ℝ (Fin 3)"), "S000224": ("mathlib-built", "Circle × Circle"),
    "S000227": ("mathlib-built", "ℝ × ℕ"), "S000210": ("mathlib-built", "Set.Ico 0 1"),
    "S000101": ("mathlib-built", "ℝ → ℕ"), "S000222": ("mathlib-built", "Set ℝ → ℕ"),
    "S000103": ("mathlib-built", "ℝ → I"), "S000146": ("mathlib-built", "ℕ → ℚ"),
    "S000031": ("mathlib-built", "OnePoint ℚ × OnePoint ℚ"), "S000198": ("mathlib-built", "ℝ ⊕ Unit"),
    "S000218": ("mathlib-built", "ω₁ × (ω₁+1)"), "S000104": ("mathlib-built", "ω₁ × (ℝ → I)"),
    "S000041": ("mathlib-built", "Lex (I × I) with the order topology"),
    "S000184": ("mathlib-built", "sum of two indiscrete 2-point spaces"),
    "S000164": ("mathlib-built", "Unit ⊕ indiscrete 2-point"), "S000188": ("mathlib-built", "Unit ⊕ Sierpiński"),
}

#: Construction factors: the preferred witnesses of each row (limits the pairs tried).
POOL_PER_ROW = 3
POOL_CAP = 180

TIERS = ("mathlib", "mathlib-built", "book", "simple", "other")

SET_THEORY_RE = re.compile(
    r"\bCH\b|continuum hypothesis|Martin's axiom|\bMA\b|\bPFA\b|\bZFC\b|diamond principle|\\diamondsuit|"
    r"independent of|consistent with|\bV\s*=\s*L\b|Suslin line|large cardinal|measurable cardinal",
    re.IGNORECASE,
)


def load_mathlib_properties() -> tuple[dict[str, str], str]:
    """pi-Base id -> Mathlib name. Uses the Mathlib crosswalk when it parses, else the built-in table."""
    path = CROSSWALK_MATHLIB / "properties.yaml"
    try:
        raw = safe_load_yaml(path.read_text(encoding="utf-8"))
        books = book_formulas()
    except Exception as exc:  # absent or mid-edit
        return dict(MATHLIB_PROPERTIES), f"built-in table ({path.name} not usable: {type(exc).__name__})"
    out = dict(MATHLIB_PROPERTIES)
    used = 0
    for e in raw or []:
        if not isinstance(e, dict) or e.get("relation") != "same":
            continue
        f = books.get(e.get("book"))
        decls = e.get("declarations") or []
        if isinstance(f, Atom) and f.value and decls:
            out.setdefault(f.property, decls[0].get("name", "?"))
            used += 1
    return out, f"{path.relative_to(REPO_ROOT)} ({used} same rows) + built-in table"


def book_spaces() -> dict[str, int]:
    """pi-Base space -> book example number (comparable crosswalk rows)."""
    from .crosswalk import load_crosswalk

    cw = load_crosswalk(CROSSWALK_PIBASE)
    out: dict[str, int] = {}
    for n, m in cw.spaces.items():
        if m.comparable:
            for s in m.pibase:
                out.setdefault(s, n)
    return out


# ---------------------------------------------------------------------------
# Construction rules (EXPLORATORY, UNVERIFIED)

_SUM_UP = re.compile(r"preserved by (finite|countable|arbitrary) disjoint unions")
_SUM_DOWN = re.compile(
    r"^this property is hereditary( since|\.|\s*\)|\s*$)|hereditary with respect to (closed|open|clopen|locally closed|"
    r"cozero|g_\\delta) (sets|subspaces)|hereditary with respect to retracts|preserved by retractions|"
    r"preserved by (continuous images|quotient maps)|continuous image of a"
)
_PROD_UP = re.compile(
    r"preserved by (finite|countable|arbitrary) products|preserved by products of at most|"
    r"arbitrary product of nonempty spaces satisfies this property iff"
)
_PROD_DOWN = re.compile(
    r"^this property is hereditary( since|\.|\s*\)|\s*$)|hereditary with respect to retracts|preserved by retractions|"
    r"preserved by (continuous images|quotient maps)|continuous image of a|"
    r"product of nonempty spaces satisfies this property iff each|product (of (nonempty )?spaces( \$x_i\$)? )?"
    r"(space )?satisf(ies|y) (this|the) property, (then )?so does (each|every)"
)


def meta_lines(prop: PiProperty) -> list[str]:
    d = prop.description
    i = d.find("eta-properties")
    if i < 0:
        return []
    out = []
    for line in d[i:].splitlines()[1:]:
        if line.startswith("- "):
            l = re.sub(r"\(\[[^\]]*\]\([^)]*\)\)|\{\{[^}]*\}\}|\[\d+\]|\^\{?\[\d+\]\}?", "", line[2:])
            out.append(l.strip())
    return out


@dataclass(frozen=True)
class Rules:
    """For one property: which construction facts apply, with the prose they come from."""

    sum_up: str | None = None  # P(X), P(Y) => P(X + Y)
    sum_down: str | None = None  # P(X + Y) => P(X), P(Y)   (X, Y nonempty)
    prod_up: str | None = None  # P(X), P(Y) => P(X x Y)
    prod_down: str | None = None  # P(X x Y) => P(X), P(Y)  (X, Y nonempty)


def construction_rules(pb: PiBase) -> dict[str, Rules]:
    out: dict[str, Rules] = {}
    for uid, p in pb.properties.items():
        found: dict[str, str] = {}
        for line in meta_lines(p):
            low = line.lower()
            if " not " in low or low.startswith("not "):
                continue
            for key, rx in (("sum_up", _SUM_UP), ("sum_down", _SUM_DOWN), ("prod_up", _PROD_UP), ("prod_down", _PROD_DOWN)):
                if key not in found and rx.search(low):
                    found[key] = f"pi-Base {uid} meta-property: {line}"
        if uid in SUM_TABLE and SUM_TABLE[uid][0] == "and":
            why = SUM_TABLE[uid][1]
            found.setdefault("sum_up", f"ours: {why}")
            found.setdefault("sum_down", f"ours: {why}")
        if found:
            out[uid] = Rules(**found)
    return out


_CLOPEN = "standard: X and Y are clopen in X + Y; the property passes to clopen subspaces and to a union of two disjoint clopen pieces"
_UNSURE = " (UNSURE: our own argument, not checked against a reference)"
_SUMFALSE = "standard: X + Y with X, Y nonempty splits into two disjoint nonempty clopen sets"

#: Disjoint sums of two NONEMPTY spaces, per pi-Base property: ("and", basis) means
#: P(X + Y) iff P(X) and P(Y); ("false", basis) means P(X + Y) is false. Ours;
#: pi-Base's meta-property notes, where they state a direction, are cited first
#: by :func:`sum_basis`.
SUM_TABLE: dict[str, tuple[str, str]] = {
    **{p: ("and", _CLOPEN) for p in (
        "P000001", "P000002", "P000003", "P000004", "P000005", "P000006", "P000007", "P000008", "P000009",
        "P000011", "P000012", "P000013", "P000014", "P000015", "P000067", "P000134", "P000135",
        "P000016", "P000017", "P000018", "P000019", "P000020", "P000021", "P000023", "P000024", "P000130",
        "P000026", "P000027", "P000028", "P000029", "P000030", "P000031", "P000032", "P000033",
        "P000041", "P000042", "P000043", "P000046", "P000047", "P000048", "P000049", "P000050", "P000051",
        "P000052", "P000053", "P000054", "P000055", "P000056", "P000057", "P000058", "P000059", "P000064",
        "P000078", "P000163",
    )},
    **{p: ("and", _CLOPEN + _UNSURE) for p in ("P000010", "P000022", "P000025", "P000034", "P000035")},
    **{p: ("false", _SUMFALSE + "; " + why) for p, why in (
        ("P000036", "so it is not connected"),
        ("P000037", "points in different pieces are joined by no path"),
        ("P000038", "points in different pieces are joined by no path"),
        ("P000095", "points in different pieces are joined by no arc"),
        ("P000039", "the pieces are disjoint nonempty open sets"),
        ("P000040", "the pieces are disjoint nonempty closed sets"),
        ("P000044", "biconnected spaces are connected"),
        ("P000045", "a space with a dispersion point is connected"),
    )},
}

#: Product facts we are confident of, for NONEMPTY X, Y (the analogue of sums for
#: connectedness-type properties): P(X x Y) iff P(X) and P(Y).
PRODUCT_IFF: dict[str, str] = {
    "P000036": "standard: products of connected spaces are connected; projections are continuous surjections",
    "P000037": "standard: paths in each coordinate give a path; projections are continuous surjections",
}


def sum_kind(f: Formula) -> str | None:
    """How a column behaves under sums of nonempty spaces: 'and', 'or', 'false' or None (unknown)."""
    if isinstance(f, Atom):
        k = SUM_TABLE.get(f.property, (None,))[0]
        if f.value:
            return k
        return {"and": "or", "false": "true"}.get(k) if k else None
    if isinstance(f, And) and all(isinstance(a, Atom) and a.value for a in f.subs):
        kinds = {sum_kind(a) for a in f.subs}
        if kinds == {"and"}:
            return "and"
        if "false" in kinds and kinds <= {"and", "false"}:
            return "false"
    return None


def sum_basis(pb: PiBase, f: Formula) -> str:
    parts = []
    for p in formula_properties(f):
        kind, why = SUM_TABLE.get(p, (None, "no rule"))
        meta = [l for l in meta_lines(pb.properties[p]) if "disjoint union" in l.lower() or "hereditary" in l.lower()] if p in pb.properties else []
        parts.append(f"{p}: {kind or 'unknown'}: {why}" + (f"; pi-Base meta: {' / '.join(meta)}" if meta else ""))
    return " || ".join(parts)


#: Facts we add ourselves (op, property, value, reason): for nonempty X, Y.
EXTRA_RULES: tuple[tuple[str, str, bool, str], ...] = (
    ("sum", EMPTY, False, "a sum of nonempty spaces is nonempty"),
    ("sum", MULTIPLE_POINTS, True, "a sum of two nonempty spaces has at least two points"),
    ("sum", CONNECTED, False, "X and Y are disjoint nonempty clopen sets of X + Y (definition of connected)"),
    ("product", EMPTY, False, "a product of nonempty spaces is nonempty"),
)


def construct(op: str, x: Mapping[str, bool], y: Mapping[str, bool], rules: Mapping[str, Rules]) -> dict[str, bool]:
    """Values of X + Y or X x Y given by the rules (before closing under theorems)."""
    out: dict[str, bool] = {}
    up, down = ("sum_up", "sum_down") if op == "sum" else ("prod_up", "prod_down")
    for p, r in rules.items():
        a, b = x.get(p), y.get(p)
        if getattr(r, up) and a is True and b is True:
            out[p] = True
        elif getattr(r, down) and (a is False or b is False):
            out[p] = False
    for o, p, v, _ in EXTRA_RULES:
        if o == op:
            out[p] = v
    if op == "sum":
        for p, (kind, _) in SUM_TABLE.items():
            if kind == "false":
                out[p] = False
    if op == "product":
        a, b = x.get(MULTIPLE_POINTS), y.get(MULTIPLE_POINTS)
        if a is True or b is True:
            out[MULTIPLE_POINTS] = True
        elif a is False and b is False:
            out[MULTIPLE_POINTS] = False
    return out


# ---------------------------------------------------------------------------
# Analysis of one column set


@dataclass
class SpaceRow:
    space: str
    values: list[bool | None]  # per column
    sat_forced: list[int]  # columns whose value only the SAT solver forces
    inconsistent: bool = False  # asserted traits contradict the theorems (SAT)

    @property
    def known(self) -> bool:
        return all(v is not None for v in self.values)

    def row(self) -> int:
        return sum(1 << i for i, v in enumerate(self.values) if v)


@dataclass
class Analysis:
    name: str
    columns: list[Column]
    notes: list[str]
    projection: Projection
    witnesses: dict[int, list[str]]
    open_rows: list[int]
    candidates: dict[int, list[tuple[str, list[int]]]]  # open row -> (space, unknown columns)
    space_rows: dict[str, SpaceRow]
    chosen: dict[int, str]  # witnessed row -> chosen witness
    tiers: dict[str, str]
    derivations: dict[int, list[tuple[str, str, str]]]  # row -> (op, X, Y)
    base_sum: list[str]
    base_sum_product: list[str]
    mathlib_props: list[str]
    disagreements: dict[str, list[dict]]
    set_theory: dict[str, list[str]]
    excluded: tuple[str, ...]
    seconds: float
    rule_problems: list[str] = field(default_factory=list)
    sums: SumStructure | None = None


# ---------------------------------------------------------------------------
# Sum structure: AND-closure, Horn clauses, meet-irreducible base rows


def compress(row: int, idx: Sequence[int]) -> int:
    return sum(1 << j for j, i in enumerate(idx) if row >> i & 1)


def is_horn(c: Clause) -> bool:
    """At most one positive literal in the clause NOT(forbidden), i.e. at most one forbidden False."""
    return sum(1 for _, v in c.literals if not v) <= 1


def and_closure_failures(rows: Iterable[int], limit: int = 10) -> list[tuple[int, int, int]]:
    rs = sorted(set(rows))
    present = set(rs)
    out = []
    for a, b in itertools.combinations(rs, 2):
        if a & b not in present:
            out.append((a, b, a & b))
            if len(out) >= limit:
                break
    return out


def meet_base(rows: Iterable[int], k: int) -> list[int]:
    """Rows not the AND of the rows strictly above them (meet-irreducible), plus the top row if present."""
    full = (1 << k) - 1
    rs = sorted(set(rows))
    base = []
    for x in rs:
        meet = full
        for y in rs:
            if y != x and y & x == x:
                meet &= y
        if meet != x or x == full:
            base.append(x)
    return base


def generated_by(base: Sequence[int], rows: Iterable[int], k: int) -> list[int]:
    """Rows that are NOT the AND of the base rows above them (empty when the base generates every row)."""
    full = (1 << k) - 1
    bad = []
    for x in rows:
        meet = full
        for b in base:
            if b & x == x:
                meet &= b
        if meet != x:
            bad.append(x)
    return bad


def sum_row(a: int, b: int, kinds: Sequence[str]) -> int:
    out = 0
    for i, k in enumerate(kinds):
        x, y = a >> i & 1, b >> i & 1
        v = {"and": x & y, "or": x | y, "false": 0, "true": 1}[k]
        out |= v << i
    return out


@dataclass
class SumStructure:
    kinds: list[str | None]  # per column
    conj: list[int]  # sum-conjunctive column indices
    rows: list[int]  # consistent rows projected onto conj (compressed)
    clauses: list[Clause]  # projected irredundant clauses over conj (indices into conj)
    failures: list[tuple[int, int, int]]
    non_horn: list[Clause]
    base: list[int]
    base_witnesses: dict[int, list[str]]
    ungenerated: list[int]
    generators: list[int] | None  # full rows needing their own base space under sums (None: some column has no rule)
    sum_closure_open: dict[int, tuple[int, int]]  # open full row -> (row a, row b) witnessed-or-derived rows summing to it
    sum_inconsistent: list[tuple[int, int, int]]  # sums of consistent rows giving an excluded row (rule error)

    @property
    def and_closed(self) -> bool:
        return not self.failures

    @property
    def horn(self) -> bool:
        return not self.non_horn


def sum_structure(theorems, cols: Sequence[Column], consistent: Sequence[int], space_rows: Mapping[str, SpaceRow],
                  witnessed: Iterable[int], preference) -> SumStructure:
    kinds = [sum_kind(c.formula) for c in cols]
    conj = [i for i, k in enumerate(kinds) if k == "and"]
    rows = sorted({compress(r, conj) for r in consistent})
    sub = project(theorems, [cols[i].formula for i in conj]) if conj else None
    clauses = sub.clauses if sub else []
    failures = and_closure_failures(rows)
    base = meet_base(rows, len(conj))
    bw: dict[int, list[str]] = {b: [] for b in base}
    for s, sr in space_rows.items():
        vals = [sr.values[i] for i in conj]
        if sr.inconsistent or any(v is None for v in vals):
            continue
        r = sum(1 << j for j, v in enumerate(vals) if v)
        if r in bw:
            bw[r].append(s)
    for b in bw:
        bw[b].sort(key=preference)
    generators = None
    closure_open: dict[int, tuple[int, int]] = {}
    bad: list[tuple[int, int, int]] = []
    if all(k is not None for k in kinds):
        cons = set(consistent)
        made: set[int] = set()
        for a, b in itertools.combinations_with_replacement(consistent, 2):
            r = sum_row(a, b, kinds)
            if r != a and r != b:
                made.add(r)
        generators = [x for x in consistent if x not in made]
        reached = set(witnessed)
        frontier = set(reached)
        while frontier:
            new = set()
            for a in frontier:
                for b in reached | frontier:
                    r = sum_row(a, b, kinds)
                    if r not in cons:
                        bad.append((a, b, r))
                    elif r not in reached and r not in new:
                        new.add(r)
                        closure_open[r] = (a, b)
            reached |= new
            frontier = new
    return SumStructure(kinds, conj, rows, clauses, failures, [c for c in clauses if not is_horn(c)], base, bw,
                        generated_by(base, rows, len(conj)), generators, closure_open, bad[:10])


class Context:
    """Everything shared between analyses of different column sets."""

    def __init__(self, pb: PiBase, excluded: Sequence[str] = DEFAULT_EXCLUDED_SPACES):
        self.pb = pb
        self.excluded = tuple(excluded)
        self.theorems = pb.theorem_list()
        self.theory = Theory(self.theorems)
        self.books = book_formulas()
        self.book_spaces = book_spaces()
        self.mathlib_props, self.mathlib_source = load_mathlib_properties()
        self.rules = construction_rules(pb)
        self.propagator = Propagator(self.theorems, sorted(pb.properties))
        self.values = {s: pb.deduce(s).values for s in pb.spaces}
        self._constructed: dict[tuple[str, str, str], dict[str, bool] | None] = {}
        self.rule_problems: list[str] = []
        path = CROSSWALK_PIBASE / "disagreements.yaml"
        self.disagreements = [e for e in safe_load_yaml(path.read_text(encoding="utf-8")) or [] if e.get("edition") == "steen-seebach-2e"]

    def tier(self, space: str) -> str:
        if space in MATHLIB_SPACES:
            return MATHLIB_SPACES[space][0]
        if space in self.book_spaces or self.pb.spaces[space].counterexamples_id is not None:
            return "book"
        if self.values[space].get("P000078") is True:
            return "simple"
        return "other"

    def preference(self, space: str) -> tuple:
        v = self.values[space]
        size = 0 if v.get("P000078") else 1 if v.get("P000057") else 2
        return (TIERS.index(self.tier(space)), size, len(self.pb.spaces[space].name), space)

    def constructed(self, op: str, a: str, b: str) -> dict[str, bool] | None:
        key = (op, min(a, b), max(a, b))
        if key not in self._constructed:
            given = construct(op, self.values[key[1]], self.values[key[2]], self.rules)
            closed = self.propagator.close(given)
            if closed is None:
                self.rule_problems.append(f"{op}({key[1]}, {key[2]}): rule values contradict the theorems")
            self._constructed[key] = closed
        return self._constructed[key]

    def sat_values(self, given: Mapping[str, bool], cols: Sequence[Column], col_lits: Sequence[int]) -> tuple[list[bool | None], list[int], bool]:
        """Column values from ``given`` (pi-Base deduction values), completed by SAT forcing."""
        values = [evaluate(c.formula, given) for c in cols]
        lits = [self.theory.lit(Atom(p, v)) for p, v in given.items()]
        ok, _ = self.theory.solve(lits)
        if not ok:
            return values, [], True
        forced = []
        for i, v in enumerate(values):
            if v is not None:
                continue
            if self.theory.forced(lits, col_lits[i]):
                values[i] = True
            elif self.theory.forced(lits, -col_lits[i]):
                values[i] = False
            else:
                continue
            forced.append(i)
        return values, forced, False

    # -- the analysis --------------------------------------------------------

    def analyse(self, name: str, columns: Sequence[Column], notes: Sequence[str] = (), leaf_size: int = 10, constructions: bool = True) -> Analysis:
        t0 = time.time()
        cols = list(columns)
        proj = project(self.theorems, [c.formula for c in cols], leaf_size)
        proj = Projection(proj.n, proj.consistent, [self._with_unit(c, cols) for c in proj.clauses], proj.all_clauses, proj.sat_calls)
        col_lits = [self.theory.lit(c.formula) for c in cols]
        consistent = set(proj.consistent)

        space_rows: dict[str, SpaceRow] = {}
        witnesses: dict[int, list[str]] = defaultdict(list)
        for s in sorted(self.pb.spaces):
            if s in self.excluded:
                continue
            vals, forced, bad = self.sat_values(self.values[s], cols, col_lits)
            sr = SpaceRow(s, vals, forced, bad)
            space_rows[s] = sr
            if sr.known and not bad:
                witnesses[sr.row()].append(s)
        for r in witnesses:
            witnesses[r].sort(key=self.preference)
        bad_witness = [r for r in witnesses if r not in consistent]
        if bad_witness:
            notes = list(notes) + [f"space(s) {witnesses[r]} realise row {row_str(r, len(cols))} that the theorems exclude"]

        open_rows = sorted(r for r in consistent if r not in witnesses)
        candidates: dict[int, list[tuple[str, list[int]]]] = {}
        for r in open_rows:
            cands = []
            for s, sr in space_rows.items():
                if sr.known or sr.inconsistent:
                    continue
                if any(v is not None and v != bool(r >> i & 1) for i, v in enumerate(sr.values)):
                    continue
                unknown = [i for i, v in enumerate(sr.values) if v is None]
                lits = [self.theory.lit(Atom(p, v)) for p, v in self.values[s].items()]
                lits += [col_lits[i] if r >> i & 1 else -col_lits[i] for i in unknown]
                if self.theory.solve(lits)[0]:
                    cands.append((s, unknown))
            cands.sort(key=lambda c: (len(c[1]), self.preference(c[0])))
            candidates[r] = cands

        chosen = {r: ws[0] for r, ws in witnesses.items() if r in consistent}
        tiers = {s: self.tier(s) for ws in witnesses.values() for s in ws}

        derivations: dict[int, list[tuple[str, str, str]]] = defaultdict(list)
        base_sum: list[str] = []
        base_both: list[str] = []
        if constructions:
            pool = self._pool(witnesses, consistent)
            results: dict[tuple[str, str, str], int] = {}
            for op in ("sum", "product"):
                for a, b in itertools.combinations_with_replacement(pool, 2):
                    v = self.constructed(op, a, b)
                    if v is None:
                        continue
                    vals = [evaluate(c.formula, v) for c in cols]
                    if any(x is None for x in vals):
                        vals, _, bad = self.sat_values(v, cols, col_lits)
                        if bad or any(x is None for x in vals):
                            continue
                    r = sum(1 << i for i, x in enumerate(vals) if x)
                    results[(op, a, b)] = r
                    if r in chosen and r != space_rows[a].row() and r != space_rows[b].row():
                        derivations[r].append((op, a, b))
            for r in derivations:
                derivations[r].sort(key=lambda d: (d[0] != "sum", self.preference(d[1]), self.preference(d[2])))
            base_sum = self._greedy_base(chosen, witnesses, results, ("sum",))
            base_both = self._greedy_base(chosen, witnesses, results, ("sum", "product"))

        sums = sum_structure(self.theorems, cols, proj.consistent, space_rows, chosen, self.preference)
        mathlib_props = [c.token for c in cols if self._in_mathlib(c.formula)]
        dis = self._disagreements(cols, set(chosen.values()))
        st = self._set_theory(cols, set(chosen.values()) | {s for cs in candidates.values() for s, _ in cs})
        return Analysis(
            name, cols, list(notes), proj, dict(witnesses), open_rows, candidates, space_rows, chosen, tiers,
            dict(derivations), base_sum, base_both, mathlib_props, dis, st, self.excluded, time.time() - t0,
            list(self.rule_problems), sums,
        )

    def _in_mathlib(self, f: Formula) -> bool:
        """A positive atom, or a conjunction of them, all defined in Mathlib."""
        atoms = [f] if isinstance(f, Atom) else list(f.subs) if isinstance(f, And) else []
        return bool(atoms) and all(isinstance(a, Atom) and a.value and a.property in self.mathlib_props for a in atoms)

    def _with_unit(self, c: Clause, cols: Sequence[Column]) -> Clause:
        lits: dict[str, bool] = {}
        for i, v in c.literals:
            f = cols[i].formula
            if isinstance(f, Atom):
                new = {f.property: f.value == v}
            elif isinstance(f, And) and v and all(isinstance(a, Atom) for a in f.subs):
                new = {a.property: a.value for a in f.subs}
            else:
                return c
            if any(lits.get(p, x) != x for p, x in new.items()):
                return Clause(c.literals, c.theorems, True)  # contradictory by the column definitions alone
            lits.update(new)
        d = deduce(self.theorems, lits)
        if d.ok:
            return Clause(c.literals, c.theorems, False)
        # pi-Base's own propagation proof is often shorter than the solver's minimal core: minimise it
        # too and cite the smaller of the two (both are minimal sets of theorems refuting the literals).
        proof = d.contradiction_proof().theorems
        sel = {self.theory.sel[t] for t in proof}
        clits = [self.theory.lit(cols[i].formula) if v else -self.theory.lit(cols[i].formula) for i, v in c.literals]
        alt = tuple(self.theory.minimal_theorems(clits, sel))
        best = alt if len(alt) < len(c.theorems) else c.theorems
        return Clause(c.literals, best, True)

    def _pool(self, witnesses, consistent, per_row: int = POOL_PER_ROW, cap: int = POOL_CAP) -> list[str]:
        """Factors for constructions: the ``per_row`` preferred nonempty witnesses of each row, at most ``cap``."""
        lists = [[s for s in ws if self.values[s].get(EMPTY) is False][:per_row] for r, ws in sorted(witnesses.items()) if r in consistent]
        pool: list[str] = []
        for k in range(per_row):
            for ws in lists:
                if k < len(ws) and len(pool) < cap:
                    pool.append(ws[k])
        return pool

    def _greedy_base(self, chosen, witnesses, results, ops) -> list[str]:
        """Greedy set of base spaces whose one-step constructions cover every witnessed row."""
        target = set(chosen)
        row_of = {s: r for r, ws in witnesses.items() for s in ws}
        cand = sorted({s for r in target for s in witnesses[r]}, key=self.preference)
        rank = {s: i for i, s in enumerate(cand)}
        base: list[str] = []
        covered: set[int] = set()

        def gain(z: str) -> set[int]:
            new = {row_of[z]}
            for y in base + [z]:
                for op in ops:
                    r = results.get((op, min(y, z), max(y, z)))
                    if r is not None:
                        new.add(r)
            return (new & target) - covered

        while covered != target:
            best = max(cand, key=lambda z: (len(gain(z)), -rank[z]))
            g = gain(best)
            if not g:
                break
            base.append(best)
            covered |= g
            cand.remove(best)
        return base

    def _disagreements(self, cols: Sequence[Column], spaces: set[str]) -> dict[str, list[dict]]:
        props = {p for c in cols for p in c.properties}
        books = {b for b, f in self.books.items() if set(formula_properties(f)) <= props}
        by_prop = [e for e in self.disagreements if e["property"] in books]
        by_space = [e for e in self.disagreements if e.get("pibase_space") in spaces]
        both = [e for e in by_prop if e.get("pibase_space") in spaces]
        return {"properties": by_prop, "witnesses": by_space, "both": both}

    def _set_theory(self, cols: Sequence[Column], spaces: set[str]) -> dict[str, list[str]]:
        """Spaces whose description, or the asserted traits behind their values on the columns, mention set theory."""
        props = [p for c in cols for p in c.properties]
        out: dict[str, list[str]] = {}
        for s in sorted(spaces):
            hits = []
            sp = self.pb.spaces[s]
            for m in SET_THEORY_RE.finditer(sp.name + " " + sp.description):
                hits.append(f"description: ...{(sp.name + ' ' + sp.description)[max(0, m.start() - 50): m.end() + 50]}...")
                break
            proof = self.pb.deduce(s).proof([p for p in props if p in self.values[s]])
            for p in proof.assumptions:
                t = self.pb.traits.get((s, p))
                if t and SET_THEORY_RE.search(t.proof):
                    m = SET_THEORY_RE.search(t.proof)
                    hits.append(f"trait {p}: ...{t.proof[max(0, m.start() - 50): m.end() + 50]}...")
            if hits:
                out[s] = [h.replace("\n", " ") for h in hits]
        return out


# ---------------------------------------------------------------------------
# Presets


PRESETS: dict[str, tuple[str, list[str]]] = {
    "S1": ("First slice: A plus T2", ["P28", "P27", "P26", "P18", "P53", "P3"]),
    "A": ("Countability and metrizability", ["P28", "P27", "P26", "P18", "P53"]),
    "A+": ("A plus T2 and compact", ["P28", "P27", "P26", "P18", "P53", "P3", "P16"]),
    "B": ("Separation, unbundled", ["P1", "P2", "P3", "P4", "P11", "P12", "P13", "P14", "P15"]),
    "B+": ("B plus functionally Hausdorff, R0, R1", ["P1", "P2", "P3", "P4", "P11", "P12", "P13", "P14", "P15", "P9", "P135", "P134"]),
    "C": ("Compactness", ["P16", "P17", "P18", "P19", "P20", "P21", "P22", "P23", "P130"]),
    "C+": ("C plus T2", ["P16", "P17", "P18", "P19", "P20", "P21", "P22", "P23", "P130", "P3"]),
    "D": ("Connectedness (both arc notions)", ["P36", "P37", "P38", "P95", "P41", "P42", "P39", "P40", "P47", "P48", "P50"]),
    "D-": ("Connectedness, book's arc notion only", ["P36", "P37", "P38", "P41", "P42", "P39", "P40", "P47", "P48", "P50"]),
}

E_CHARTS = ("separation", "compactness", "paracompactness", "connectedness", "disconnectedness", "metrizability")


def chart_presets(books: Mapping[str, Formula]) -> dict[str, tuple[str, list[str]]]:
    raw = safe_load_yaml((BOOK_2E / "charts.yaml").read_text(encoding="utf-8"))
    out = {}
    for chart in raw:
        if chart["id"] in E_CHARTS:
            props = [c["property"] for c in chart["columns"]]
            out[f"E-{chart['id']}"] = (f"Book chart '{chart['title']}' (2nd ed.)", props)
    return out


# ---------------------------------------------------------------------------
# Output


def row_str(row: int, n: int) -> str:
    return "".join("1" if row >> i & 1 else "0" for i in range(n))


def _short(i: int) -> str:
    return "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"[i]


def clause_str(c: Clause, cols: Sequence[Column]) -> str:
    """The clause as an implication-ish disjunction of column literals."""
    return " | ".join(("~" if v else "") + cols[i].token for i, v in c.literals)


def space_label(ctx: Context, s: str) -> str:
    return f"{s} {_strip_tex(ctx.pb.spaces[s].name)}"


def open_rows_to_show(a: Analysis, limit: int = 30) -> list[int]:
    if len(a.open_rows) <= limit:
        return a.open_rows
    return sorted(a.open_rows, key=lambda r: (-len(a.candidates[r]), r))[:limit]


def summary(a: Analysis, ctx: Context) -> dict:
    n = len(a.columns)
    sizes = Counter(len(c.literals) for c in a.projection.clauses)
    witness_set = sorted(set(a.chosen.values()))
    return {
        "name": a.name,
        "properties": n,
        "rows": 2**n,
        "consistent": len(a.projection.consistent),
        "witnessed": len(a.chosen),
        "open": len(a.open_rows),
        "clauses": len(a.projection.clauses),
        "clauses_found": len(a.projection.all_clauses),
        "clause_sizes": dict(sorted(sizes.items())),
        "clauses_unit_propagation_misses": sum(1 for c in a.projection.clauses if c.unit is False),
        "witness_set": len(witness_set),
        "base_under_sums": len(a.base_sum),
        "base_under_sums_products": len(a.base_sum_product),
        "rows_constructible": len(a.derivations),
        "mathlib_properties": len(a.mathlib_props),
        "mathlib_witnesses": sum(1 for s in witness_set if ctx.tier(s) in ("mathlib", "mathlib-built")),
        "mathlib_witnesses_direct": sum(1 for s in witness_set if ctx.tier(s) == "mathlib"),
        "disagreements_properties": len(a.disagreements["properties"]),
        "disagreements_witnesses": len(a.disagreements["witnesses"]),
        "disagreements_both": len(a.disagreements["both"]),
        "set_theory_flags": len(a.set_theory),
        "sum_conjunctive": len(a.sums.conj) if a.sums else None,
        "and_closed": a.sums.and_closed if a.sums else None,
        "horn": a.sums.horn if a.sums else None,
        "base_rows": len(a.sums.base) if a.sums else None,
        "sum_generators": None if not a.sums or a.sums.generators is None else len(a.sums.generators),
        "open_realised_by_sums": len(a.sums.sum_closure_open) if a.sums else None,
        "sat_calls": a.projection.sat_calls,
        "seconds": round(a.seconds, 2),
    }


def to_text(a: Analysis, ctx: Context) -> str:
    n = len(a.columns)
    s = summary(a, ctx)
    out: list[str] = []
    w = out.append
    w(f"# {a.name}")
    w("")
    w("Columns (letter = position in each row string):")
    for i, c in enumerate(a.columns):
        ml = "Mathlib: " + ", ".join(ctx.mathlib_props[p] for p in c.properties) if c.token in a.mathlib_props else "not in Mathlib"
        book = f"; book: {', '.join(c.book)}" if c.book else ""
        w(f"  {_short(i)}  {c.token:<26} = {c.formula}  {c.label}  [{ml}{book}]")
    for note in a.notes:
        w(f"  note: {note}")
    w("")
    w(f"2^{n} = {2**n} rows; {s['consistent']} consistent with the theorems; {s['witnessed']} witnessed; {s['open']} open.")
    w(f"Derived clauses (irredundant): {s['clauses']} (found {s['clauses_found']}); sizes {s['clause_sizes']}; "
      f"{s['clauses_unit_propagation_misses']} not refuted by pi-Base's unit propagation.")
    w(f"Witness set: {s['witness_set']} spaces ({s['mathlib_witnesses_direct']} in Mathlib, {s['mathlib_witnesses']} incl. Mathlib-built). "
      f"Base under one-step sums: {s['base_under_sums']}; under sums and products: {s['base_under_sums_products']}.")
    w(f"Mathlib defines {s['mathlib_properties']}/{n} columns. Disagreements (2e): {s['disagreements_properties']} on these properties, "
      f"{s['disagreements_witnesses']} on the witness set, {s['disagreements_both']} both.")
    w(f"Excluded as witnesses: {', '.join(a.excluded)} (CH spaces). SAT calls {s['sat_calls']}; {s['seconds']} s.")
    w("")
    w("## Clauses over the columns (each: a minimal impossible combination; pi-Base theorems refuting it)")
    for c in a.projection.clauses:
        flag = "" if c.unit is not False else "   [needs case split: pi-Base unit propagation misses it]"
        w(f"  {clause_str(c, a.columns):<60} by {', '.join(c.theorems)}{flag}")
    w("")
    w("## Consistent rows")
    w("  row" + " " * max(0, n - 3) + "  witnesses (chosen first; tier)")
    for r in a.projection.consistent:
        ws = a.witnesses.get(r, [])
        if ws:
            only = " [only witness]" if len(ws) == 1 else ""
            more = f" (+{len(ws) - 1} more)" if len(ws) > 1 else ""
            w(f"  {row_str(r, n)}  {space_label(ctx, ws[0])} ({ctx.tier(ws[0])}){only}{more}")
            for op, x, y in a.derivations.get(r, [])[:2]:
                sym = "+" if op == "sum" else "x"
                w(f"  {' ' * n}    = {op}: {space_label(ctx, x)}  {sym}  {space_label(ctx, y)}  (unverified)")
        else:
            w(f"  {row_str(r, n)}  OPEN ({len(a.candidates[r])} partially known candidates)")
    w("")
    w(f"## Open rows ({len(a.open_rows)}; showing {len(open_rows_to_show(a))})")
    for r in open_rows_to_show(a):
        true = [a.columns[i].token for i in range(n) if r >> i & 1]
        false = [a.columns[i].token for i in range(n) if not r >> i & 1]
        w(f"  {row_str(r, n)}  true: {', '.join(true) or '-'}; false: {', '.join(false) or '-'}")
        for sp, unknown in a.candidates[r][:6]:
            w(f"      candidate {space_label(ctx, sp)}: settle {', '.join(a.columns[i].token + '=' + str(int(bool(r >> i & 1))) for i in unknown)}")
        if len(a.candidates[r]) > 6:
            w(f"      ... {len(a.candidates[r]) - 6} more candidates")
    w("")
    w("## Small witness set (one per witnessed row, by preference: mathlib, mathlib-built, book, simple, other)")
    by_space: dict[str, list[int]] = defaultdict(list)
    for r, sp in a.chosen.items():
        by_space[sp].append(r)
    for sp in sorted(by_space, key=ctx.preference):
        rows = by_space[sp]
        only = [row_str(r, n) for r in rows if len(a.witnesses[r]) == 1]
        ml = MATHLIB_SPACES.get(sp, (None, ""))[1]
        bk = ctx.book_spaces.get(sp)
        extra = "; ".join(x for x in (f"Mathlib: {ml}" if ml else "", f"book #{bk}" if bk else "") if x)
        w(f"  {space_label(ctx, sp)} [{ctx.tier(sp)}{'; ' + extra if extra else ''}] row {', '.join(row_str(r, n) for r in rows)}"
          f"{'; only witness for ' + ', '.join(only) if only else ''}")
    w("")
    w("## Constructions (EXPLORATORY, UNVERIFIED; one step from other rows' witnesses)")
    w(f"  rows obtainable: {len(a.derivations)}/{len(a.chosen)}")
    w(f"  base under sums ({len(a.base_sum)}): {', '.join(space_label(ctx, x) for x in a.base_sum)}")
    w(f"  base under sums and products ({len(a.base_sum_product)}): {', '.join(space_label(ctx, x) for x in a.base_sum_product)}")
    props = sorted({p for c in a.columns for p in c.properties})
    for p in props:
        r = ctx.rules.get(p, Rules())
        w(f"  rule {p}: sum {'up' if r.sum_up else '--'}/{'down' if r.sum_down else '----'}, "
          f"product {'up' if r.prod_up else '--'}/{'down' if r.prod_down else '----'}")
    for op, p, v, why in EXTRA_RULES:
        w(f"  extra rule ({op}): {p}={v}: {why}")
    for prob in a.rule_problems:
        w(f"  RULE PROBLEM: {prob}")
    w("")
    w("## Disagreements (data/crosswalks/steen-seebach--pi-base/disagreements.yaml, 2nd edition)")
    for e in a.disagreements["both"]:
        w(f"  both: #{e['example']} {e['property']} ({e['pibase_space']}): book {e['book']} vs pi-Base {e['pibase_value']}")
    w(f"  on these properties: {len(a.disagreements['properties'])}; on witness spaces: {len(a.disagreements['witnesses'])}")
    w("")
    w("## Set-theoretic flags (witnesses and open-row candidates)")
    if not a.set_theory:
        w("  none")
    for sp, hits in a.set_theory.items():
        w(f"  {space_label(ctx, sp)}:")
        for h in hits[:3]:
            w(f"      {h[:220]}")
    w("")
    out.append(sums_text(a, ctx))
    return "\n".join(out) + "\n"


def sums_text(a: Analysis, ctx: Context) -> str:
    st = a.sums
    n = len(a.columns)
    out: list[str] = []
    w = out.append
    w("## Sum structure (disjoint sums of nonempty spaces; rules UNVERIFIED)")
    for i, c in enumerate(a.columns):
        w(f"  {_short(i)} {c.token:<26} {st.kinds[i] or 'unknown':<8} {sum_basis(ctx.pb, c.formula)[:300]}")
    conj = st.conj
    k = len(conj)
    w(f"  sum-conjunctive columns ({k}): {', '.join(a.columns[i].token for i in conj) or '-'}")
    if k:
        def cr(r: int) -> str:
            return row_str(r, k)

        w(f"  consistent rows projected onto them: {len(st.rows)}; closed under AND: {st.and_closed}")
        for x, y, z in st.failures:
            w(f"    NOT CLOSED: {cr(x)} AND {cr(y)} = {cr(z)} is excluded")
        w(f"  projected clauses ({len(st.clauses)}), Horn: {st.horn}")
        sub = [a.columns[i] for i in conj]
        for c in st.clauses:
            prem = [sub[i].token for i, v in c.literals if v]
            concl = [sub[i].token for i, v in c.literals if not v]
            text = f"{' & '.join(prem) or 'true'} => {' | '.join(concl) or 'false'}"
            w(f"    {text:<50} by {', '.join(c.theorems)}{'' if is_horn(c) else '   [NOT HORN]'}")
        w(f"  base rows (meet-irreducible, plus the top row if consistent): {len(st.base)}; every consistent row is the AND of "
          f"the base rows above it: {not st.ungenerated}")
        for b in st.base:
            ws = st.base_witnesses.get(b, [])
            if ws:
                w(f"    {cr(b)}  {space_label(ctx, ws[0])} [{ctx.tier(ws[0])}]  ({len(ws)} witnesses"
                  f"{'; next: ' + ', '.join(space_label(ctx, x) for x in ws[1:3]) if len(ws) > 1 else ''})")
            else:
                w(f"    {cr(b)}  NO WITNESS (open base row)")
        for x in st.ungenerated:
            w(f"    NOT GENERATED: {cr(x)}")
        full = (1 << k) - 1
        w("  every consistent row as the AND of base rows above it:")
        for x in st.rows:
            above = [b for b in st.base if b & x == x]
            w(f"    {cr(x)} = AND{{{', '.join(cr(b) for b in above)}}}" if x != full else f"    {cr(x)} = top")
    if st.generators is not None:
        w(f"  full rows that are not a sum of two other consistent rows (base spaces needed with sums only): {len(st.generators)}")
        w(f"    {', '.join(row_str(r, n) for r in st.generators)}")
    else:
        w("  (some column has no sum rule, so sums of full rows are not computed)")
    if st.sum_closure_open:
        w(f"  open rows realised by iterated sums of witnessed rows ({len(st.sum_closure_open)}):")
        for r, (x, y) in sorted(st.sum_closure_open.items()):
            w(f"    {row_str(r, n)} = {row_str(x, n)} + {row_str(y, n)}")
    for x, y, z in st.sum_inconsistent:
        w(f"  RULE ERROR: {row_str(x, n)} + {row_str(y, n)} = {row_str(z, n)}, which the theorems exclude")
    return "\n".join(out) + "\n"


def to_json_obj(a: Analysis, ctx: Context) -> dict:
    n = len(a.columns)

    def row_obj(r: int) -> dict:
        return {c.token: bool(r >> i & 1) for i, c in enumerate(a.columns)}

    return {
        "summary": summary(a, ctx),
        "columns": [{"token": c.token, "formula": str(c.formula), "label": c.label, "book": list(c.book),
                     "mathlib": c.token in a.mathlib_props} for c in a.columns],
        "notes": a.notes,
        "clauses": [{"forbidden": {a.columns[i].token: v for i, v in c.literals}, "text": clause_str(c, a.columns),
                     "theorems": list(c.theorems), "unit_propagation_refutes": c.unit} for c in a.projection.clauses],
        "rows": [{"row": row_str(r, n), "values": row_obj(r), "witnesses": a.witnesses.get(r, []),
                  "chosen": a.chosen.get(r), "constructions": [list(d) for d in a.derivations.get(r, [])][:10],
                  "candidates": [{"space": s, "settle": [a.columns[i].token for i in u]} for s, u in a.candidates.get(r, [])]}
                 for r in a.projection.consistent],
        "witness_set": sorted(set(a.chosen.values())),
        "base_under_sums": a.base_sum,
        "base_under_sums_products": a.base_sum_product,
        "disagreements": {k: [{x: e.get(x) for x in ("example", "property", "pibase_space", "pibase_value", "book")} for e in v]
                          for k, v in a.disagreements.items()},
        "set_theory": a.set_theory,
        "excluded": list(a.excluded),
        "sums": None if not a.sums else {
            "kinds": {c.token: a.sums.kinds[i] for i, c in enumerate(a.columns)},
            "conjunctive": [a.columns[i].token for i in a.sums.conj],
            "and_closed": a.sums.and_closed, "horn": a.sums.horn,
            "clauses": [{"if": [a.columns[a.sums.conj[i]].token for i, v in c.literals if v],
                         "then": [a.columns[a.sums.conj[i]].token for i, v in c.literals if not v],
                         "theorems": list(c.theorems)} for c in a.sums.clauses],
            "base": [{"row": row_str(b, len(a.sums.conj)), "witnesses": a.sums.base_witnesses.get(b, [])} for b in a.sums.base],
            "ungenerated": [row_str(x, len(a.sums.conj)) for x in a.sums.ungenerated],
            "generators": None if a.sums.generators is None else [row_str(r, n) for r in a.sums.generators],
            "open_realised_by_sums": {row_str(r, n): [row_str(x, n), row_str(y, n)] for r, (x, y) in a.sums.sum_closure_open.items()},
        },
    }


def summary_table(analyses: Sequence[Analysis], ctx: Context) -> str:
    keys = [("properties", "n"), ("rows", "2^n"), ("consistent", "cons"), ("witnessed", "wit"), ("open", "open"),
            ("clauses", "cl"), ("clause_sizes", "sizes"), ("clauses_unit_propagation_misses", "UPmiss"),
            ("witness_set", "wset"), ("base_under_sums", "b+"), ("base_under_sums_products", "b+x"),
            ("mathlib_properties", "MLprop"), ("mathlib_witnesses_direct", "MLsp"), ("mathlib_witnesses", "MLsp*"),
            ("disagreements_properties", "dis-P"), ("disagreements_witnesses", "dis-W"), ("disagreements_both", "dis-PW"),
            ("set_theory_flags", "ST"), ("sum_conjunctive", "conj"), ("and_closed", "AND"), ("horn", "Horn"),
            ("base_rows", "base"), ("sum_generators", "gen+"), ("open_realised_by_sums", "open+"), ("seconds", "sec")]
    lines = ["| set | " + " | ".join(h for _, h in keys) + " |", "|" + "---|" * (len(keys) + 1)]
    for a in analyses:
        s = summary(a, ctx)
        cells = []
        for k, _ in keys:
            v = s[k]
            cells.append(" ".join(f"{a}:{b}" for a, b in v.items()) if isinstance(v, dict) else str(v))
        lines.append(f"| {a.name} | " + " | ".join(cells) + " |")
    return "\n".join(lines) + "\n"


# ---------------------------------------------------------------------------
# Model counting report


GROWTH_POINTS = (25, 50, 100, 150, 200, 251)


def count_report(ctx: Context, presets: Mapping[str, tuple[str, list[str]]], analyses: Sequence[Analysis] = ()) -> str:
    """Exact counts of rows consistent with all pi-Base theorems: full, projected, growth curve, spaces."""
    from .modelcount import formulas_count, project_count, theory_cnf

    pb = ctx.pb
    props = sorted(pb.properties)
    out: list[str] = []
    w = out.append
    clauses, _ = theory_cnf(ctx.theorems, props)
    in_theorems = {p for t in ctx.theorems for p in formula_properties(t.when) + formula_properties(t.then)}
    w("# Model counts of the pi-Base theory (exact; component-caching #SAT, topology_by_example.modelcount)")
    w(f"theorems {len(ctx.theorems)} -> {len(clauses)} CNF clauses over {len(props)} properties "
      f"({len(props) - len(in_theorems & set(props))} properties occur in no theorem)")
    t = time.time()
    full, st = project_count(ctx.theorems, props)
    w(f"full theory: {full} models ({full:.3e}) of 2^{len(props)} = {2 ** len(props):.3e}; freedom {full ** (1 / len(props)):.4f}/property; "
      f"{time.time() - t:.1f}s, {st.nodes} components, {st.cache_hits} cache hits")
    w("")
    w("growth curve (projected onto the first n properties by pi-Base id):")
    w("  n    count               2^n          count^(1/n)  seconds")
    for n in GROWTH_POINTS:
        t = time.time()
        c, _ = project_count(ctx.theorems, props, props[:n])
        w(f"  {n:<4} {c:<19} {2.0 ** n:<12.3e} {c ** (1 / n):<12.4f} {time.time() - t:.1f}")
    w("")
    raw = safe_load_yaml((BOOK_2E / "charts.yaml").read_text(encoding="utf-8"))
    general = [c["property"] for ch in raw if ch["id"] == "general" for c in ch["columns"]]
    mapped = [b for b in general if b in ctx.books]
    under = sorted({p for b in mapped for p in formula_properties(ctx.books[b])})
    t = time.time()
    c_under, _ = project_count(ctx.theorems, props, under)
    t_under = time.time() - t
    t = time.time()
    forms = list(dict.fromkeys(ctx.books[b] for b in mapped))
    c_forms, _ = formulas_count(ctx.theorems, props, forms)
    w(f"book General Reference Chart: {len(general)} columns, {len(mapped)} mapped to pi-Base, {len(forms)} distinct formulas "
      f"over {len(under)} pi-Base properties")
    w(f"  distinct restrictions to those {len(under)} pi-Base properties: {c_under} ({c_under:.3e}; 2^{len(under)} = {2.0 ** len(under):.3e}; "
      f"freedom {c_under ** (1 / len(under)):.4f}; {t_under:.1f}s)")
    w(f"  distinct value vectors of the {len(forms)} book columns themselves: {c_forms} ({c_forms:.3e}; freedom "
      f"{c_forms ** (1 / len(forms)):.4f}; {time.time() - t:.1f}s)")
    w("")
    w("candidate sets (count over the set's columns; cross-checked against the enumeration's consistent rows):")
    w("  set                 n   2^n     count   enumerated  freedom")
    by_name = {a.name.split(":")[0]: a for a in analyses}
    for key, (_, tokens) in presets.items():
        cols, _ = resolve_columns(pb, tokens, ctx.books, strict=False)
        c, _ = formulas_count(ctx.theorems, props, [col.formula for col in cols])
        a = by_name.get(key)
        en = len(a.projection.consistent) if a else "-"
        w(f"  {key:<19} {len(cols):<3} {2 ** len(cols):<7} {c:<7} {en!s:<11} {c ** (1 / len(cols)):.4f}")
    w("")
    known_full = [s for s in pb.spaces if all(p in ctx.values[s] for p in props)]
    rows_full = {tuple(ctx.values[s][p] for p in props) for s in known_full}
    partial = {tuple(sorted(ctx.values[s].items())) for s in pb.spaces}
    coverage = Counter(len(ctx.values[s]) for s in pb.spaces)
    w(f"spaces: {len(pb.spaces)}; fully known on all {len(props)} properties: {len(known_full)} ({len(rows_full)} distinct full rows); "
      f"distinct partial rows (asserted + deduced value sets): {len(partial)}")
    known = sorted(len(ctx.values[s]) for s in pb.spaces)
    w(f"  known values per space: min {known[0]}, median {known[len(known) // 2]}, max {known[-1]} of {len(props)}")
    del coverage
    return "\n".join(out) + "\n"


# ---------------------------------------------------------------------------
# CLI


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(prog="python -m topology_by_example.enumerate", description=__doc__.splitlines()[0])
    parser.add_argument("--properties", help="comma-separated pi-Base ids (P28, P000028, ~P56) and/or book property ids")
    parser.add_argument("--preset", action="append", default=[], help="named set (A, A+, B, B+, C, C+, D, D-, E-<chart>); repeatable")
    parser.add_argument("--summary", action="store_true", help="print only the summary table (all presets if none given)")
    parser.add_argument("--format", choices=["text", "json"], default="text")
    parser.add_argument("-o", "--output", type=Path, help="write to FILE instead of stdout")
    parser.add_argument("--leaf-size", type=int, default=10, help="split column sets larger than this (default 10)")
    parser.add_argument("--no-constructions", action="store_true", help="skip the sum/product exploration")
    parser.add_argument("--count", action="store_true", help="exact model counts of the pi-Base theory (full, projected, growth)")
    parser.add_argument("--lattice", action="store_true", help="print only the sum structure (Horn check, base rows)")
    parser.add_argument("--exclude", default=",".join(DEFAULT_EXCLUDED_SPACES), help="spaces never used as witnesses")
    args = parser.parse_args(argv)

    pb = load_pibase(PIBASE_DIR)
    ctx = Context(pb, [s.strip() for s in args.exclude.split(",") if s.strip()])
    presets = dict(PRESETS) | chart_presets(ctx.books)
    jobs: list[tuple[str, list[str]]] = []
    if args.properties:
        jobs.append(("custom", args.properties.split(",")))
    for p in args.preset:
        if p not in presets:
            parser.error(f"unknown preset {p!r}; known: {', '.join(presets)}")
        jobs.append((f"{p}: {presets[p][0]}", presets[p][1]))
    if args.count and not jobs:
        analyses = [ctx.analyse(f"{k}: {v[0]}", *resolve_columns(pb, v[1], ctx.books, strict=False), args.leaf_size, False) for k, v in presets.items()]
        text = count_report(ctx, presets, analyses)
        if args.output:
            args.output.parent.mkdir(parents=True, exist_ok=True)
            args.output.write_text(text, encoding="utf-8")
        else:
            sys.stdout.write(text)
        return 0
    if not jobs:
        if not args.summary:
            parser.error("give --properties or --preset (or --summary for all presets)")
        jobs = [(f"{k}: {v[0]}", v[1]) for k, v in presets.items()]

    analyses = []
    for name, tokens in jobs:
        try:
            cols, notes = resolve_columns(pb, tokens, ctx.books, strict=name == "custom")
        except ValueError as exc:
            parser.error(str(exc))
        analyses.append(ctx.analyse(name, cols, notes, args.leaf_size, not args.no_constructions))
        print(f"{name}: {analyses[-1].seconds:.1f}s", file=sys.stderr)

    if args.summary:
        text = summary_table(analyses, ctx) if args.format == "text" else json.dumps([summary(a, ctx) for a in analyses], indent=2) + "\n"
    elif args.format == "json":
        objs = [to_json_obj(a, ctx) for a in analyses]
        text = json.dumps(objs[0] if len(objs) == 1 else objs, indent=2, ensure_ascii=False) + "\n"
    elif args.lattice:
        text = "\n".join(f"# {a.name}\n" + sums_text(a, ctx) for a in analyses)
    else:
        text = "\n".join(to_text(a, ctx) for a in analyses)
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(text, encoding="utf-8")
    else:
        sys.stdout.write(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())

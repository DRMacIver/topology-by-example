"""What remains to settle a space: the worklist for adding a space, and the phase's progress report.

    uv run python -m topology_by_example.remaining <space-id>               # in content/ or staged
    uv run python -m topology_by_example.remaining --pibase S000063 [--book 64] [--assume compact,~t2]
    uv run python -m topology_by_example.remaining --book 51 --construction "product(a, b)"
    uv run python -m topology_by_example.remaining --all [--format json]   # progress report
    uv run python -m topology_by_example.remaining --gaps [--properties compact,P000022]

For one space (in ``content/``, staged under ``staging/spaces/``, or not yet anywhere, named by its
π-Base id and/or book example number) the report gives

* the row our theory derives from what is recorded (and ``--assume``d), per main property, with
  status and how it is obtained;
* for each main property: what π-Base says (asserted, or deduced: the last theorem, the values it
  starts from and the whole chain of theorem ids) and what the book's charts say (through the
  properties' cross-ids, so by concept; a property without one says so), whether the sources
  disagree with each other or with us, and the *prediction* (the sources' common value);
* a suggested set of values to assert: a small set of predicted values of main or secondary
  properties from which *our* theorems derive every predicted value we do not have. It is greedy
  (most new predicted values first, then pruned to an irredundant set), so not always minimum;
* the cells that no other predicted value gives under our theorems (so any set of assertions must
  include them); where π-Base deduces such a value, the π-Base theorems it uses (those that none of
  our theorems cites marked): a *theory gap*, a theorem we lack;
* for a space built by one of our constructions, what the transfer theorems already give.

**Sources are claims.** Every source value here is a prediction to verify; nothing is written into
``content/``. ``--gaps`` ranks, over every source space, the π-Base theorems that would make the
most of those necessarily direct cells derivable, and lists the implications between single main
properties that π-Base proves and our theorems do not give.
"""

from __future__ import annotations

import argparse
import dataclasses
import json
import shutil
import sys
import tempfile
from collections import Counter, defaultdict
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Iterable, Mapping, Sequence

from .content import (
    CONTENT_DIR,
    STAGING_DIR,
    STATUS_RANK,
    STATUSES,
    Content,
    Space,
    SpaceCondition,
    Value,
    _implication_ground,
    _transfer_ground,
    derived_cases,
    established_conditions,
    evaluate,
    expr_str,
    induced_implications,
    load_content,
    load_staged_spaces,
    parse_expr,
    space_row,
)
from .frontier import Sources, load_sources

try:
    from ._query import UnitPropagator as _NATIVE_UNIT_PROP
except ImportError:  # pragma: no cover
    _NATIVE_UNIT_PROP = None

Literal = tuple[str, bool]

#: The side conditions a space not yet in the content is assumed to have (every source space but
#: the empty one is nonempty); ``--conditions`` changes it.
DEFAULT_CONDITIONS = ("nonempty",)

#: The status a value given by ``--assume`` is treated as having.
ASSUMED_STATUS = "claimed"

BOOK_VALUES = {"has": True, "lacks": False}
#: how the book's merged statuses predict our values (a dash: the property is inapplicable, so false)
BOOK_VALUES_COMPARED = {**BOOK_VALUES, "inapplicable": False}


def _signed(x: dict, positive: bool) -> dict:
    """π-Base's value for a property whose cross-id is negated (``~P…``): the opposite."""
    if positive or x.get("value") not in ("true", "false"):
        return x
    return {**x, "value": "false" if x["value"] == "true" else "true"}


def _positive_pibase(c: Content) -> dict[str, str]:
    """Our property ids by their π-Base ids, for the properties with a positive π-Base cross-id (a
    negated one, ``~P…``, is left out of the theory-gap analyses, which translate π-Base's theorems
    literal by literal)."""
    return {pr.pibase_literal[0]: pid for pid, pr in c.properties.items()
            if pr.pibase_literal is not None and pr.pibase_literal[1]}


def _lit(p: str, v: bool) -> str:
    return p if v else f"~{p}"


def _tf(v: bool | None) -> str:
    return "unknown" if v is None else ("true" if v else "false")


def parse_literals(text: str | None) -> dict[str, bool]:
    out: dict[str, bool] = {}
    for x in (text or "").split(","):
        x = x.strip()
        if x:
            out[x.lstrip("~")] = not x.startswith("~")
    return out


# ---------------------------------------------------------------------------
# Fast propagation over one space's clauses


class SpaceTheory:
    """Ground clauses about one space (disjunctions of ``(property, value)``), with unit
    propagation that is cheap to run many times (watched counters, no derivations)."""

    def __init__(self, clauses: Iterable[tuple[str, Sequence[Literal]]]):
        self.clauses: list[tuple[str, tuple[Literal, ...]]] = []
        for tid, lits in clauses:
            d: dict[str, bool] = {}
            taut = False
            for p, v in lits:
                if d.get(p, v) != v:
                    taut = True
                    break
                d[p] = v
            if not taut:
                self.clauses.append((tid, tuple(d.items())))
        self.occ: dict[str, list[tuple[int, bool]]] = defaultdict(list)
        for i, (_, lits) in enumerate(self.clauses):
            for p, v in lits:
                self.occ[p].append((i, v))
        self.lens = [len(lits) for _, lits in self.clauses]
        self.units = [i for i, n in enumerate(self.lens) if n <= 1]
        self._native = None
        self._prop_to_var: dict[str, int] = {}
        self._var_to_prop: list[str] = [""]
        self._base_vals: dict[str, bool] = {}
        if _NATIVE_UNIT_PROP is not None and self.clauses and all(n > 0 for n in self.lens):
            p2v: dict[str, int] = {}
            v2p: list[str] = [""]
            int_clauses: list[list[int]] = []
            for _, lits in self.clauses:
                c_lits: list[int] = []
                for p, v in lits:
                    vi = p2v.get(p)
                    if vi is None:
                        vi = len(v2p)
                        p2v[p] = vi
                        v2p.append(p)
                    c_lits.append(vi if v else -vi)
                int_clauses.append(c_lits)
            native = _NATIVE_UNIT_PROP(int_clauses)
            # Determine base unit-clause consequences once so propagate() matches SpaceTheory.
            base_vals: dict[str, bool] = {}
            ok = True
            if self.units:
                base_vals, bad = self._closure_python({}, ())
                ok = bad is None
            if ok:
                self._native = native
                self._prop_to_var = p2v
                self._var_to_prop = v2p
                self._base_vals = base_vals

    def closure(self, given: Mapping[str, bool], extra: Sequence[tuple[str, Sequence[Literal]]] = ()
                ) -> tuple[dict[str, bool], str | None]:
        """Everything unit propagation derives from ``given`` (with the clauses ``extra`` added),
        and the id of a violated clause (then the values are partial), or None."""
        if not extra and self._native is not None:
            p2v = self._prop_to_var
            assumps: list[int] = []
            for p, val in given.items():
                vi = p2v.get(p)
                if vi is not None:
                    assumps.append(vi if val else -vi)
            ok, lits = self._native.propagate(assumps)
            if ok:
                vals = dict(self._base_vals)
                vals.update(given)
                v2p = self._var_to_prop
                for lit in lits:
                    if lit > 0:
                        vals[v2p[lit]] = True
                    else:
                        vals[v2p[-lit]] = False
                return vals, None
        return self._closure_python(given, extra)

    def _closure_python(self, given: Mapping[str, bool], extra: Sequence[tuple[str, Sequence[Literal]]] = ()
                        ) -> tuple[dict[str, bool], str | None]:
        vals = dict(given)
        remaining = list(self.lens)
        done = bytearray(len(self.clauses))
        queue = list(vals)

        def settle(lits: Sequence[Literal]) -> tuple[bool, Literal | None]:
            """(violated?, the literal to force)"""
            open_lit = None
            n = 0
            for p, v in lits:
                x = vals.get(p)
                if x is None:
                    n += 1
                    open_lit = (p, v)
                elif x == v:
                    return False, None
            if n == 0:
                return True, None
            return False, (open_lit if n == 1 else None)

        def visit(i: int) -> str | None:
            bad, force = settle(self.clauses[i][1])
            if bad:
                return self.clauses[i][0]
            if force is not None:
                vals[force[0]] = force[1]
                queue.append(force[0])
                done[i] = 1
            return None

        for i in self.units:
            bad = visit(i)
            if bad:
                return vals, bad
        while True:
            while queue:
                p = queue.pop()
                pv = vals[p]
                for i, v in self.occ.get(p, ()):
                    if done[i]:
                        continue
                    if v == pv:
                        done[i] = 1
                        continue
                    remaining[i] -= 1
                    if remaining[i] <= 1:
                        bad = visit(i)
                        if bad:
                            return vals, bad
            changed = False
            for tid, lits in extra:
                bad, force = settle(lits)
                if bad:
                    return vals, tid
                if force is not None:
                    vals[force[0]] = force[1]
                    queue.append(force[0])
                    changed = True
            if not changed:
                return vals, None


# ---------------------------------------------------------------------------
# Targets


@dataclass
class Target:
    """A space to report on. ``sid`` is its id in the augmented content (its own id for a space
    in content/ or staged; a made-up id for one that is not yet anywhere)."""

    sid: str
    name: str
    where: str  # content / staged / new
    pibase: tuple[str, ...] = ()
    book: tuple[int, ...] = ()
    construction: Any = None  # Expr, for a new space built by an operator
    assumed: dict[str, bool] = field(default_factory=dict)
    #: for a source space not yet ours that is an instance of a book example one of our families
    #: stands for: [(book example, family, [members])] (see :func:`family_instance`)
    family_instance: list[tuple[int, str, list[str]]] = field(default_factory=list)

    @property
    def label(self) -> str:
        if self.where != "new":
            return self.sid
        parts = [f"π-Base {', '.join(self.pibase)}"] if self.pibase else []
        if self.book:
            parts.append("book #" + ", #".join(str(n) for n in self.book))
        return " / ".join(parts) or self.sid


def _virtual_id(pibase: Sequence[str], book: Sequence[int]) -> str:
    if pibase:
        return "new-" + pibase[0].lower()
    if book:
        return f"new-book-{book[0]}"
    return "new-space"


def book_numbers_for(sources: Sources, pibase: str) -> tuple[int, ...]:
    """The book examples the crosswalk maps to this π-Base space alone, and the one π-Base records."""
    out = {n for n, m in sources.book_to_pibase.items() if tuple(m) == (pibase,)}
    pb = sources.pibase
    if pb is not None and pibase in pb.spaces and pb.spaces[pibase].counterexamples_id:
        out.add(pb.spaces[pibase].counterexamples_id)
    return tuple(sorted(out))


def ours_by_source(c: Content, sources: Sources) -> tuple[dict[str, str], dict[int, str]]:
    """π-Base space -> our space, book example -> our space (through cross-ids, and a book
    example's single π-Base counterpart)."""
    by_pb = {}
    by_book = {}
    for sid, sp in c.spaces.items():
        for s in sp.pibase_ids:
            by_pb.setdefault(s, sid)
        for n in sp.book_numbers:
            by_book.setdefault(n, sid)
    for n, sid in by_book.items():
        mapped = tuple(sources.book_to_pibase.get(n, ()))
        if len(mapped) == 1:
            by_pb.setdefault(mapped[0], sid)
    return by_pb, by_book


def family_instance(c: Content, sources: Sources, pibase: str) -> list[tuple[int, str, list[str]]]:
    """Is the π-Base space ``pibase`` (not yet ours) an instance of a family we have? For each book
    example whose crosswalk lists it among the example's instances (a parametrised example) and
    that a member of one of our families carries as a cross-id: (the example, the family, the
    family's members). Whether the space satisfies a member's hypothesis is for the reader to
    decide: the crosswalk records instances, not the conditions on their parameters."""
    out = []
    for n, mapped in sorted(sources.book_to_pibase.items()):
        if pibase not in mapped:
            continue
        fams = sorted({sp.family for sp in c.spaces.values()
                       if sp.family is not None and n in sp.book_numbers})
        out += [(n, f, c.members(f)) for f in fams]
    return out


def content_target(c: Content, sid: str, where: str, sources: Sources, assumed: Mapping[str, bool] = ()) -> Target:
    sp = c.spaces[sid]
    return Target(sid, sp.name, where, sp.pibase_ids, sp.book_numbers, assumed=dict(assumed or {}))


def new_target(sources: Sources, pibase: str | None, book: int | None, construction: str | None = None,
               assumed: Mapping[str, bool] = (), c: Content | None = None) -> Target:
    pbs: tuple[str, ...] = (pibase,) if pibase else ()
    books: tuple[int, ...] = (book,) if book is not None else ()
    pb = sources.pibase
    if pibase and pb is not None and pibase not in pb.spaces:
        raise ValueError(f"no π-Base space {pibase}")
    if pibase and book is None:
        books = book_numbers_for(sources, pibase)
    if book is not None and not pibase:
        mapped = tuple(sources.book_to_pibase.get(book, ()))
        pbs = mapped
    name = ""
    if pibase and pb is not None:
        name = pb.spaces[pibase].name
    elif books:
        name = sources.book_names.get(books[0], "")
    expr = parse_expr(construction) if construction else None
    if expr is not None and not name:
        name = expr_str(expr)
    fam = [x for pb_id in pbs for x in family_instance(c, sources, pb_id)] if c is not None else []
    return Target(_virtual_id(pbs, books), name, "new", pbs, books, expr, dict(assumed or {}), fam)


def augment(c: Content, targets: Sequence[Target], conditions: Sequence[str] = DEFAULT_CONDITIONS) -> Content:
    """A copy of the content with each target's assumed values added (and each new target added as
    a space with them, its construction and the assumed side conditions)."""
    spaces = dict(c.spaces)
    for t in targets:
        def value(p: str, v: bool, sid: str = t.sid) -> Value:
            return Value(sid, p, _tf(v), (), ASSUMED_STATUS, None, None, (), "", Path(f"{sid}/{p}.md"))
        assumed = {p: value(p, v) for p, v in t.assumed.items()}
        if t.where == "new":
            if t.sid in spaces:
                raise ValueError(f"{t.sid} is already a space")
            op, args = (None, ()) if t.construction is None else (
                (t.construction[0], tuple(expr_str(a) for a in t.construction[1])))
            for a in args:
                if a not in spaces:
                    raise ValueError(f"the construction's argument {a!r} is not a space of the content "
                                     "(nested constructions must be spaces of their own)")
            conds = {cid: SpaceCondition(cid, ASSUMED_STATUS) for cid in conditions if cid in c.conditions}
            spaces[t.sid] = Space(t.sid, t.name or t.sid, (), {}, op, args, (), None, "", Path(t.sid),
                                  values=assumed, conditions=conds)
        elif assumed:
            sp = spaces[t.sid]
            spaces[t.sid] = dataclasses.replace(sp, values={**sp.values, **assumed})
    return dataclasses.replace(c, spaces=spaces)


def theory_for(c: Content, sid: str, min_status: str) -> tuple[SpaceTheory, dict[str, bool]]:
    """Our theory about the space ``sid`` as clauses about it alone (implications, the clauses
    characterisations induce, and its construction's transfer theorems with its arguments' values
    filled in), at least ``min_status``; and the values its arguments' rows give it outright."""
    rank = STATUS_RANK[min_status]
    theorems = c.implications() + induced_implications(c, (), sid)
    clauses = [(tid, [(p, v) for _, p, v in lits]) for tid, st, lits in _implication_ground(theorems, sid, c)
               if STATUS_RANK.get(st, -1) >= rank]
    sp = c.spaces[sid]
    if sp.operator is not None:
        argvals = {a: space_row(c, a).values for a in sp.args if a in c.spaces}
        for tid, st, lits in _transfer_ground(c.transfers(sp.operator), sid, list(sp.args), c):
            if STATUS_RANK.get(st, -1) < rank:
                continue
            res = []
            ok = True
            for s, p, v in lits:
                if s == sid:
                    res.append((p, v))
                    continue
                x = argvals.get(s, {}).get(p)
                if x is None:
                    ok = False  # depends on an unknown value of an argument: not usable alone
                    break
                if x == v:
                    ok = False  # satisfied by the argument
                    break
            if ok:
                clauses.append((tid, res))
    return SpaceTheory(clauses), {}


# ---------------------------------------------------------------------------
# Source values


@dataclass
class SourceIndex:
    """The sources, prepared: π-Base deductions per space, which π-Base theorems our theorems cite."""

    sources: Sources
    imported: frozenset[str]

    @classmethod
    def build(cls, c: Content, sources: Sources) -> "SourceIndex":
        imported = frozenset(x for t in c.theorems.values() for x in (t.cross_ids.get("pi-base") or []))
        return cls(sources, imported)

    def pibase_value(self, s: str, q: str) -> dict:
        pb = self.sources.pibase
        d = pb.deduce(s)
        v = d.values.get(q)
        out: dict[str, Any] = {"space": s, "value": _tf(v)}
        if not d.ok:
            out["contradictory"] = True
        if v is None:
            return out
        der = d.derivations[q]
        if der.asserted:
            out["asserted"] = True
            return out
        out["asserted"] = False
        out["theorem"] = der.theorem
        out["from"] = list(der.support)
        proof = d.proof([q])
        out["chain"] = list(proof.theorems)
        out["assumptions"] = list(proof.assumptions)
        return out


@dataclass
class Cell:
    """One property of the target: ours, the sources', the prediction."""

    property: str
    main: bool
    ours: str  # true / false / independent / unknown
    status: str | None = None
    how: str | None = None  # asserted / assumed / theorem id
    pibase: list[dict] | None = None  # None: the property has no π-Base id
    book: list[dict] | None = None  # None: the property has no book id
    prediction: bool | None = None
    note: str | None = None  # sources disagree, or disagree with us
    #: an open cell that a recorded open problem asks (nothing to settle)
    explained: bool = False

    @property
    def settled(self) -> bool:
        return self.ours != "unknown"


def source_cells(c: Content, idx: SourceIndex, target: Target, props: Sequence[str],
                 extra_pibase: Sequence[str] = ()) -> dict[str, Cell]:
    """The sources' values of each property (and of the π-Base properties ``extra_pibase``, as
    pseudo-properties named by their π-Base ids), with the prediction where they agree."""
    out: dict[str, Cell] = {}
    src = idx.sources
    for p in list(props) + list(extra_pibase):
        rec = c.properties.get(p)
        cell = Cell(p, rec.main if rec else True, "unknown")
        lit = rec.pibase_literal if rec else (p, True)
        if lit and src.pibase is not None:
            cell.pibase = [_signed(idx.pibase_value(s, lit[0]), lit[1]) for s in target.pibase if s in src.pibase.spaces]
        bp = rec.cross_ids.get("steen-seebach") if rec else None
        if bp and src.book is not None:
            cell.book = []
            for n in target.book:
                m = src.book.get((n, bp))
                cell.book.append({"number": n, "value": str(m.status) if m is not None else "blank"})
        definite = [x["value"] == "true" for x in cell.pibase or [] if x["value"] in ("true", "false")]
        # the book's dash reads as false (a property of a subclass of spaces is false outside it); where
        # the book bundles other properties into its notion, only its "has" predicts our property
        book_values = {"has": True} if rec is not None and rec.book_bundles else BOOK_VALUES_COMPARED
        definite += [book_values[x["value"]] for x in cell.book or [] if x["value"] in book_values]
        if definite and len(set(definite)) == 1:
            cell.prediction = definite[0]
        elif definite:
            cell.note = "the sources disagree"
        out[p] = cell
    return out


# ---------------------------------------------------------------------------
# The report


@dataclass
class Necessary:
    property: str
    value: bool
    pibase: list[dict]  # π-Base's derivations of it (if deduced): theorem chains
    missing: list[str]  # π-Base theorems in those chains that none of our theorems cites
    #: π-Base properties outside our vocabulary that π-Base's deductions start from
    outside: list[str] = field(default_factory=list)

    @property
    def gap(self) -> bool:
        """π-Base deduces it: a theorem we lack would derive it."""
        return any(not x.get("asserted", True) for x in self.pibase)


@dataclass
class Report:
    target: Target
    cells: dict[str, Cell]  # main properties first, then secondary ones with a source value
    construction: str | None = None
    construction_gives: dict[str, bool] = field(default_factory=dict)
    contradictions: list[dict] = field(default_factory=list)  # predicted values our theorems refute
    disagreements: list[str] = field(default_factory=list)
    suggestion: list[Literal] = field(default_factory=list)
    necessary: list[Necessary] = field(default_factory=list)
    unpredicted: list[str] = field(default_factory=list)  # unsettled main cells with no prediction
    conditions: list[str] = field(default_factory=list)
    # internal, for --gaps
    _theory: SpaceTheory | None = field(default=None, repr=False)
    _given: dict = field(default_factory=dict, repr=False)
    _candidates: dict = field(default_factory=dict, repr=False)
    _target: dict = field(default_factory=dict, repr=False)

    @property
    def main(self) -> list[Cell]:
        return [x for x in self.cells.values() if x.main]

    @property
    def settled(self) -> int:
        return sum(1 for x in self.main if x.settled)

    @property
    def to_settle(self) -> list[Cell]:
        """Main cells with no value and no open problem asking them."""
        return [x for x in self.main if not x.settled and not x.explained]

    @property
    def explained_open(self) -> list[Cell]:
        return [x for x in self.main if x.explained]

    @property
    def gaps(self) -> list[Necessary]:
        return [n for n in self.necessary if n.gap]


def _greedy(th: SpaceTheory, given: dict[str, bool], cands: dict[str, bool], target: dict[str, bool],
            prefer: Mapping[str, int]) -> list[Literal]:
    """A small set of candidate literals from which (with ``given``) propagation derives every
    literal of ``target``: forward greedy (most new target literals, then most values derived, then
    ``prefer``), then backward pruning to an irredundant set."""
    def covered(vals: Mapping[str, bool]) -> int:
        return sum(1 for p, v in target.items() if vals.get(p) == v)

    chosen: dict[str, bool] = {}
    vals, _ = th.closure(given)
    while covered(vals) < len(target):
        best = None
        for p, v in cands.items():
            if p in chosen or p in vals:
                continue
            vs, bad = th.closure({**given, **chosen, p: v})
            if bad:
                continue
            key = (covered(vs), len(vs), -prefer.get(p, len(prefer)))
            if best is None or key > best[0]:
                best = (key, p, v, vs)
        if best is None or best[0][0] <= covered(vals):
            break
        chosen[best[1]] = best[2]
        vals = best[3]
    for p in list(chosen)[::-1]:
        trial = {q: w for q, w in chosen.items() if q != p}
        vs, bad = th.closure({**given, **trial})
        if not bad and covered(vs) == len(target):
            chosen = trial
    return list(chosen.items())


def _core(th: SpaceTheory, given: dict[str, bool], cands: dict[str, bool]) -> tuple[dict[str, bool], str]:
    """A minimal subset of ``cands`` that propagation refutes together with ``given``, and the
    clause it violates (deletion-based)."""
    core = dict(cands)
    for p in list(core):
        trial = {q: w for q, w in core.items() if q != p}
        _, bad = th.closure({**given, **trial})
        if bad:
            core = trial
    _, bad = th.closure({**given, **core})
    return core, bad or "?"


def analyse(c: Content, idx: SourceIndex, target: Target, min_status: str = "lean",
            extra_pibase: Sequence[str] = ()) -> Report:
    """The report on one target; ``c`` must contain it (see :func:`augment`)."""
    sid = target.sid
    sp = c.spaces[sid]
    main = list(c.main_properties)
    secondary = list(c.secondary_properties)
    row = space_row(c, sid)
    cells = source_cells(c, idx, target, main + secondary, extra_pibase)
    order = {p: i for i, p in enumerate(c.property_order or main)}
    rep = Report(target, {}, conditions=sorted(established_conditions(c, sid)))
    for p, cell in cells.items():
        d = row.derivations.get(p)
        v = sp.values.get(p)
        if v is not None and v.value == "independent":
            cell.ours, cell.status, cell.how = "independent", v.status, "asserted"
        elif d is not None:
            cell.ours, cell.status = _tf(d.value), d.status
            cell.how = (("assumed" if p in target.assumed else
                         f"family value {d.family}" if getattr(d, "family", None) else "asserted")
                        if d.asserted else d.theorem)
        elif v is None and (cases := derived_cases(c, sid, p)):
            cell.ours = "independent"
            cell.status = min((cs.status for cs in cases), key=STATUS_RANK.get)
            cell.how = "derived conditional cases"
        elif v is not None and v.value == "unknown":
            cell.how = "recorded open" + (f" (problem {v.problem})" if v.problem else "")
            cell.explained = v.problem is not None
        if cell.prediction is not None and cell.ours in ("true", "false") and cell.prediction != (cell.ours == "true"):
            cell.note = f"the sources say {_tf(cell.prediction)}, we say {cell.ours}"
            rep.disagreements.append(p)
        if cell.main or cell.settled or cell.prediction is not None:
            rep.cells[p] = cell
    # what the construction gives
    if sp.operator is not None:
        e = (sp.operator, tuple(sp.args))
        rep.construction = expr_str(e)
        # an argument that did not load (e.g. a staged space with a malformed index) gives nothing
        if all(a in c.spaces for a in sp.args):
            er = evaluate(c, e)
            rep.construction_gives = {p: d.value for p, d in er.derivations.items() if p in c.properties}
    # the suggestion
    th, _ = theory_for(c, sid, min_status)
    given = {p: d.value for p, d in row.derivations.items()
             if d.asserted and STATUS_RANK.get(d.status, -1) >= 0}
    # values the construction gives count as given (the theory has the reduced transfer clauses too)
    cands = {p: x.prediction for p, x in rep.cells.items()
             if x.prediction is not None and not x.settled and not x.explained and x.note is None}
    target_lits = {p: v for p, v in cands.items() if rep.cells[p].main}
    while True:
        vals, bad = th.closure({**given, **cands})
        if not bad:
            break
        core, tid = _core(th, given, cands)
        rep.contradictions.append({"values": [_lit(p, v) for p, v in core.items()], "theorem": tid})
        for p in core:
            cands.pop(p, None)
            target_lits.pop(p, None)
        if not core:
            break
    vocabulary = {pr.pibase_literal[0] for pr in c.properties.values() if pr.pibase_literal is not None}
    vocabulary |= set(extra_pibase)
    rep.unpredicted = [x.property for x in rep.to_settle if x.prediction is None]
    prefer = {p: (0 if rep.cells[p].main else 1) * 1000 + order.get(p, len(order)) for p in cands}
    rep.suggestion = _greedy(th, given, cands, target_lits, prefer)
    for p, v in target_lits.items():
        others = {q: w for q, w in cands.items() if q != p}
        vs, _ = th.closure({**given, **others})
        if vs.get(p) != v:
            pbs = [x for x in rep.cells[p].pibase or [] if x.get("value") == _tf(v)]
            missing = sorted({t for x in pbs for t in x.get("chain", []) if t not in idx.imported})
            outside = sorted({q for x in pbs for q in x.get("assumptions", []) if q not in vocabulary})
            rep.necessary.append(Necessary(p, v, pbs, missing, outside))
    rep._theory, rep._given, rep._candidates, rep._target = th, given, cands, target_lits
    return rep


def report_json(c: Content, rep: Report) -> dict:
    t = rep.target
    return {
        "space": t.sid, "name": t.name, "where": t.where, "pibase": list(t.pibase), "book": list(t.book),
        "family": getattr(c.spaces.get(t.sid), "family", None),
        "hypothesis": list(getattr(c.spaces.get(t.sid), "hypothesis", ())),
        "family_instance": [{"book": n, "family": f, "members": ms} for n, f, ms in t.family_instance],
        "assumed": [_lit(p, v) for p, v in t.assumed.items()],
        "conditions": rep.conditions,
        "main_properties": len(rep.main), "settled": rep.settled,
        "cells": [dataclasses.asdict(x) for x in rep.cells.values()],
        "construction": rep.construction,
        "construction_gives": [_lit(p, v) for p, v in rep.construction_gives.items()],
        "contradictions": rep.contradictions,
        "disagreements": rep.disagreements,
        "suggestion": {"greedy": True, "values": [_lit(p, v) for p, v in rep.suggestion],
                       "main": sum(1 for p, _ in rep.suggestion if c.properties.get(p) and c.properties[p].main)},
        "necessary": [{"value": _lit(n.property, n.value), "pibase_deduces": n.gap, "pibase": n.pibase,
                       "not_cited_by_us": n.missing, "pibase_properties_not_ours": n.outside}
                      for n in rep.necessary],
        "unpredicted": rep.unpredicted,
    }


# ---------------------------------------------------------------------------
# Text


def _name(c: Content, idx: SourceIndex, p: str) -> str:
    if p in c.properties:
        return p
    pb = idx.sources.pibase
    return f"{p} ({pb.properties[p].name})" if pb is not None and p in pb.properties else p


def _pb_brief(c: Content, idx: SourceIndex, x: dict) -> str:
    v = x["value"]
    if v == "unknown":
        return f"{x['space']}: unknown"
    if x.get("asserted"):
        return f"{x['space']}: {v} (asserted)"
    back = _positive_pibase(c)
    frm = ", ".join(back.get(q, q) for q in x.get("from", []))
    chain = " ".join(x.get("chain", []))
    return f"{x['space']}: {v} ({x.get('theorem')} from {frm}; chain {chain})"


def _hypothesis_text(c: Content, sid: str) -> str:
    from .content import hypothesis_text

    return hypothesis_text(c, sid)


def family_instance_lines(c: Content, t: Target) -> list[str]:
    """What a not-yet-imported source space that is an instance of one of our families should become."""
    out = []
    for n, fid, members in t.family_instance:
        out.append(f"AN INSTANCE OF A FAMILY: the crosswalk lists it among the instances of book example #{n}, "
                   f"for which we have the family {fid}. Its members:")
        out += [f"  {m}: every parameter such that {_hypothesis_text(c, m)}" for m in members]
        out.append("  If the space satisfies a member's hypothesis, that member's row already covers it and no new "
                   "space is needed: once the predictions below agree with that row, add the id to the member's "
                   "cross_ids.pi-base list (it then counts as imported, and the grid compares it with the row). "
                   f"Otherwise it is a new member: uv run tools/new_space.py <id> --family {fid} --hypothesis … "
                   "--witness ….")
    return out


def report_text(c: Content, idx: SourceIndex, rep: Report, verbose: bool = True) -> str:
    t = rep.target
    lines = [f"# {t.name or t.sid} [{t.label}] ({t.where})"]
    src = []
    if t.pibase:
        src.append("π-Base " + ", ".join(t.pibase))
    if t.book:
        src.append("book example " + ", ".join(f"#{n}" for n in t.book))
    lines.append("sources: " + ("; ".join(src) or "none"))
    sp = c.spaces.get(t.sid)
    if sp is not None and sp.family is not None:
        lines.append(f"a member of the family {sp.family}: its row holds for every parameter such that "
                     + _hypothesis_text(c, t.sid)
                     + " (values marked 'family value' are inherited; a value file of its own is for the witness only)")
    lines += family_instance_lines(c, t)
    if t.assumed:
        lines.append("assumed: " + ", ".join(_lit(p, v) for p, v in t.assumed.items()))
    if rep.conditions:
        lines.append("side conditions " + ("assumed" if t.where == "new" else "established") + ": "
                     + ", ".join(rep.conditions))
    lines.append(f"settled: {rep.settled} of {len(rep.main)} main properties"
                 + (f"; open, asked by a recorded problem: {', '.join(x.property for x in rep.explained_open)}"
                    if rep.explained_open else ""))
    lines.append("")
    w = max([len(_name(c, idx, p)) + (0 if x.main else 12) for p, x in rep.cells.items()] + [8])
    lines.append(f"{'property':<{w}}  {'ours':<12} {'prediction':<10} sources")
    for p, x in rep.cells.items():
        if not verbose and x.settled and x.note is None:
            continue
        ours = x.ours if x.ours == "unknown" else f"{x.ours} [{x.status}]"
        pred = _tf(x.prediction) if x.prediction is not None else "-"
        parts = []
        if x.pibase is None:
            parts.append("no π-Base property")
        else:
            parts += [_pb_brief(c, idx, y) for y in x.pibase] or ["(no π-Base space)"]
        if x.book is None:
            parts.append("no book column")
        else:
            parts += [f"book #{y['number']}: {y['value']}" for y in x.book]
        flag = f"  <- {x.note}" if x.note else ""
        sec = "" if x.main else " (secondary)"
        how = f" via {x.how}" if x.how and x.ours != "unknown" else ""
        lines.append(f"{_name(c, idx, p) + sec:<{w}}  {ours + how:<12} {pred:<10} " + "; ".join(parts) + flag)
    lines.append("")
    if rep.construction:
        gives = [_lit(p, v) for p, v in rep.construction_gives.items() if c.properties[p].main]
        lines.append(f"construction {rep.construction} gives {len(gives)} main values: " + (", ".join(gives) or "none"))
    if rep.contradictions:
        lines.append("PREDICTIONS OUR THEOREMS REFUTE (check the source, or our theorem):")
        lines += [f"  {', '.join(x['values'])}: violates {x['theorem']}" for x in rep.contradictions]
    if rep.disagreements:
        lines.append("sources disagree with our values on: " + ", ".join(rep.disagreements))
    todo = rep.to_settle
    if not todo:
        lines.append("every main property is settled")
        return "\n".join(lines)
    lines.append(f"to settle: {len(todo)} main properties"
                 + (f"; no prediction for {len(rep.unpredicted)}: {', '.join(rep.unpredicted)}" if rep.unpredicted else ""))
    sug = ", ".join(_lit(p, v) + ("" if p not in c.properties or c.properties[p].main else " (secondary)")
                    for p, v in rep.suggestion)
    lines.append(f"suggested values to assert (greedy, {len(rep.suggestion)}): {sug or 'none'}")
    lines.append("  from these our theorems derive every other predicted value")
    if rep.necessary:
        lines.append(f"necessarily direct ({len(rep.necessary)}: no other predicted value gives them under our theorems):")
        for n in rep.necessary:
            if n.gap and not n.outside:
                lines.append(f"  {_lit(n.property, n.value)}: THEORY GAP: π-Base derives it from properties we have"
                             + (f"; theorems none of ours cites: {' '.join(n.missing)}" if n.missing else ""))
            elif n.gap:
                lines.append(f"  {_lit(n.property, n.value)}: π-Base deduces it through properties we do not have "
                             f"({', '.join(n.outside)}): a theory gap, or a fact to prove directly"
                             + (f"; theorems none of ours cites: {' '.join(n.missing)}" if n.missing else ""))
            else:
                lines.append(f"  {_lit(n.property, n.value)}: asserted in π-Base or given by the book only")
    return "\n".join(lines)


# ---------------------------------------------------------------------------
# Every space: the progress report


def all_targets(c: Content, sources: Sources, staged: Sequence[str] = ()) -> list[Target]:
    """Every space of the content, every staged one, then every source space not yet ours: each
    π-Base space (with the book examples mapped to it alone) and each book example with no
    comparable π-Base counterpart."""
    by_pb, by_book = ours_by_source(c, sources)
    out = [content_target(c, sid, "staged" if sid in staged else "content", sources) for sid in c.spaces]
    pb = sources.pibase
    seen_books: set[int] = set(by_book)
    if pb is not None:
        for s in sorted(pb.spaces):
            if s in by_pb:
                continue
            t = new_target(sources, s, None, c=c)
            seen_books |= set(t.book)
            out.append(t)
    for n in sorted(sources.book_names):
        if n in seen_books or n in by_book:
            continue
        mapped = tuple(sources.book_to_pibase.get(n, ()))
        if mapped:
            continue  # a family: its π-Base instances are listed
        out.append(Target(f"new-book-{n}", sources.book_names[n], "new", (), (n,)))
    return out


def progress(c: Content, idx: SourceIndex, reports: Sequence[Report]) -> dict:
    tot = Counter()
    for r in reports:
        k = r.target.where
        tot[f"{k}_spaces"] += 1
        tot[f"{k}_cells"] += len(r.main)
        tot[f"{k}_settled"] += r.settled
        if r.target.where != "new":
            continue
        tot["new_predicted"] += sum(1 for x in r.main if x.prediction is not None)
        tot["new_suggested"] += len(r.suggestion)
        tot["new_necessary"] += len(r.necessary)
        tot["new_gaps"] += len(r.gaps)
        tot["new_family_instances"] += bool(r.target.family_instance)
    return dict(tot)


def progress_text(c: Content, idx: SourceIndex, reports: Sequence[Report]) -> str:
    tot = progress(c, idx, reports)
    n = len(c.main_properties)
    lines = [f"Progress over {n} main properties (the suggested assertions are greedy; source values are "
             "predictions to verify)", ""]
    for where in ("content", "staged"):
        rs = [r for r in reports if r.target.where == where]
        if not rs:
            continue
        done = [r for r in rs if not r.to_settle]
        n_open = sum(len(r.explained_open) for r in rs)
        lines.append(f"{where}: {len(rs)} spaces, {tot[f'{where}_settled']} of {tot[f'{where}_cells']} cells settled"
                     + (f" and {n_open} open (asked by a recorded problem)" if n_open else "")
                     + f"; {len(done)} complete")
        for r in rs:
            if r.to_settle:
                lines.append(f"  {r.target.sid:<45} {len(r.to_settle):>3} to settle, suggested {len(r.suggestion):>2}, "
                             f"necessary {len(r.necessary):>2} (gaps {len(r.gaps)})"
                             + (f", {len(r.contradictions)} refuted prediction(s)" if r.contradictions else "")
                             + (f", {len(r.disagreements)} disagreement(s)" if r.disagreements else ""))
        lines.append("")
    rs = [r for r in reports if r.target.where == "new"]
    lines.append(f"not yet imported: {len(rs)} source spaces, {tot.get('new_predicted', 0)} of {tot.get('new_cells', 0)} "
                 f"cells predicted; suggested assertions {tot.get('new_suggested', 0)}, necessarily direct "
                 f"{tot.get('new_necessary', 0)}, of them theory gaps {tot.get('new_gaps', 0)}"
                 + (f"; {tot['new_family_instances']} are instances of our families (marked F: covered by a member's "
                    "row if they satisfy its hypothesis; see their reports)" if tot.get("new_family_instances") else ""))
    lines.append(f"  {'source':<22} {'book':<10} {'pred':>4} {'sugg':>4} {'nec':>4} {'gap':>4} {'ref':>4}  name")
    for r in rs:
        t = r.target
        fam = ("  [F: " + ", ".join(sorted({f for _, f, _ in t.family_instance})) + "]") if t.family_instance else ""
        lines.append(f"  {(' '.join(t.pibase) or '-'):<22} {(' '.join(map(str, t.book)) or '-'):<10} "
                     f"{sum(1 for x in r.main if x.prediction is not None):>4} {len(r.suggestion):>4} "
                     f"{len(r.necessary):>4} {len(r.gaps):>4} {len(r.contradictions):>4}  {t.name}{fam}")
    return "\n".join(lines)


# ---------------------------------------------------------------------------
# Theory gaps


def _cnf(f: Any) -> list[list[tuple[str, bool]]]:
    from .pibase import And, Atom

    if isinstance(f, Atom):
        return [[(f.property, f.value)]]
    if isinstance(f, And):
        return [cl for s in f.subs for cl in _cnf(s)]
    out: list[list[tuple[str, bool]]] = [[]]
    for s in f.subs:
        out = [a + b for a in out for b in _cnf(s)]
    return out


def translate(pt: Any, to_ours: Mapping[str, str]) -> list[tuple[str, list[Literal]]] | None:
    """A π-Base theorem as clauses over our properties (``to_ours``: π-Base id -> our id), or None
    if it mentions a property we do not have."""
    from .pibase import Or, formula_properties, negate

    props = formula_properties(pt.when) + formula_properties(pt.then)
    if any(q not in to_ours for q in props):
        return None
    return [(pt.uid, [(to_ours[q], v) for q, v in cl]) for cl in _cnf(Or((negate(pt.when), pt.then)))]


def gap_report(c: Content, idx: SourceIndex, reports: Sequence[Report], properties: Sequence[str] = (),
               extra_pibase: Sequence[str] = ()) -> dict:
    """Over the reports (every source space), the π-Base theorems inside our vocabulary (our
    properties' π-Base ids, plus ``extra_pibase``) that would make necessarily direct cells
    derivable, ranked by how many each settles alone; the π-Base theorems outside it that π-Base's
    deductions of those cells use; and the implications between single main properties (or the
    ``extra_pibase`` ones) that π-Base proves and our theorems do not give."""
    pb = idx.sources.pibase
    to_ours = _positive_pibase(c)
    to_ours.update({q: q for q in extra_pibase})
    focus = set(properties) if properties else None

    def in_focus(p: str) -> bool:
        return focus is None or p in focus

    translated = {}
    for t in pb.theorem_list():
        tr = translate(t, to_ours)
        if tr is not None:
            translated[t.uid] = tr
    settles: Counter = Counter()
    spaces_of: dict[str, set[str]] = defaultdict(set)
    used: Counter = Counter()
    outside: Counter = Counter()
    cells = 0
    for r in reports:
        if r._theory is None:
            continue
        for n in r.necessary:
            if not in_focus(n.property):
                continue
            cells += 1
            for t in n.missing:
                if t in translated:
                    used[t] += 1
                else:
                    outside[t] += 1
            others = {q: w for q, w in r._candidates.items() if q != n.property}
            for tid, cls in translated.items():
                if not any((n.property, n.value) in cl for _, cl in cls):
                    continue
                vs, _ = r._theory.closure({**r._given, **others}, cls)
                if vs.get(n.property) == n.value:
                    settles[tid] += 1
                    spaces_of[tid].add(r.target.sid)
    ranked = []
    for tid in set(settles) | set(used):
        if tid in idx.imported and not settles[tid]:
            continue
        th = pb.theorems[tid]
        ranked.append({"theorem": tid, "statement": _statement(pb, th, to_ours), "settles": settles[tid],
                       "spaces": len(spaces_of[tid]), "in_pibase_proofs": used[tid],
                       "cited_by_us": tid in idx.imported})
    ranked.sort(key=lambda x: (-x["settles"], -x["in_pibase_proofs"], x["theorem"]))
    from .pibase import formula_properties

    out_ranked = []
    for tid, k in outside.most_common():
        th = pb.theorems[tid]
        props = dict.fromkeys(formula_properties(th.when) + formula_properties(th.then))
        out_ranked.append({"theorem": tid, "statement": _statement(pb, th, to_ours), "in_pibase_proofs": k,
                           "needs": [f"{q} ({pb.properties[q].name})" for q in props if q not in to_ours
                                     and q in pb.properties]})
    return {"necessary_cells": cells, "theorems": ranked, "outside_vocabulary": out_ranked,
            "missing_implications": missing_implications(c, idx, extra_pibase, focus)}


def _statement(pb: Any, th: Any, to_ours: Mapping[str, str]) -> str:
    from .pibase import And, Atom

    def f(x: Any) -> str:
        if isinstance(x, Atom):
            if x.property in to_ours:
                name = to_ours[x.property]
            elif x.property in pb.properties:
                name = pb.properties[x.property].name
            else:
                name = x.property
            return name if x.value else f"~{name}"
        sep = " & " if isinstance(x, And) else " | "
        return "(" + sep.join(f(s) for s in x.subs) + ")"

    return f"{f(th.when)} => {f(th.then)}"


def missing_implications(c: Content, idx: SourceIndex, extra_pibase: Sequence[str] = (),
                         focus: set[str] | None = None) -> list[dict]:
    """Implications "l => m" between single literals of main properties (and ``extra_pibase``) that
    π-Base's theorems give by propagation from l and ours (unconditional, any status) do not refute
    "l and not m" by propagation; each listed
    once (an implication and its contrapositive are one), leaving out those that follow from two
    others in the list."""
    from .pibase import deduce

    pb = idx.sources.pibase
    ours_pb = {p: q for q, p in _positive_pibase(c).items()}
    props = [p for p in c.main_properties if p in ours_pb] + list(extra_pibase)
    q_of = {p: (ours_pb[p] if p in c.properties else p) for p in props}
    p_of = {q: p for p, q in q_of.items()}
    ours = SpaceTheory([(t.id, t.implication_clause()) for t in c.implications() if t.unconditional])
    theorems = pb.theorem_list()
    pi: dict[Literal, set[Literal]] = {}
    for p in props:
        for v in (True, False):
            d = deduce(theorems, {q_of[p]: v})
            if d.ok:
                pi[(p, v)] = {(p_of[q], w) for q, w in d.values.items() if q in p_of and p_of[q] != p}

    def we_have(l: Literal, m: Literal) -> bool:
        """Do our theorems refute "l and not m" by propagation?"""
        if l[0] == m[0]:
            return l[1] == m[1]
        return ours.closure({l[0]: l[1], m[0]: not m[1]})[1] is not None

    def nicer(x: tuple[Literal, Literal]) -> tuple:
        return (not x[0][1], not x[1][1], x[0][0], x[1][0])

    missing: dict[frozenset, tuple[Literal, Literal]] = {}
    for l, ms in pi.items():
        for m in ms:
            key = frozenset({l, (m[0], not m[1])})
            if key in missing:
                missing[key] = min(missing[key], (l, m), key=nicer)  # the contrapositive, if it reads better
            elif not we_have(l, m):
                missing[key] = (l, m)
    out = []
    for key, (l, m) in sorted(missing.items(), key=lambda kv: (kv[1][0][0], not kv[1][0][1], kv[1][1])):
        if focus is not None and l[0] not in focus and m[0] not in focus:
            continue
        via = [k for k in pi.get(l, set()) if k != m and m in pi.get(k, set())
               and (frozenset({l, (k[0], not k[1])}) in missing or frozenset({k, (m[0], not m[1])}) in missing)]
        if via:
            continue
        out.append({"implication": f"{_lit(*l)} => {_lit(*m)}"})
    return out


GAPS_CAUTION = ("Caution: π-Base's definitions may bundle separation axioms differently from ours (and the "
                "crosswalk maps by concept, not by definition), so an implication π-Base proves may be false "
                "for our unbundled property; check each against our definitions before stating it.")


def gaps_text(g: dict, top: int = 40) -> str:
    lines = [f"Theory gaps over {g['necessary_cells']} necessarily direct cells of the source spaces", "",
             "π-Base theorems inside our vocabulary, by how many of those cells each alone would make derivable:"]
    for x in g["theorems"][:top]:
        lines.append(f"  {x['theorem']}  settles {x['settles']:>4} on {x['spaces']:>3} spaces; in {x['in_pibase_proofs']:>4} "
                     f"π-Base proofs{'; we cite it' if x['cited_by_us'] else ''}:  {x['statement']}")
    if len(g["theorems"]) > top:
        lines.append(f"  ... {len(g['theorems']) - top} more")
    lines += ["", "π-Base theorems those deductions use that mention properties we do not have:"]
    for x in g["outside_vocabulary"][:top]:
        lines.append(f"  {x['theorem']}  in {x['in_pibase_proofs']:>4} π-Base proofs; needs {', '.join(x['needs'])}")
    if len(g["outside_vocabulary"]) > top:
        lines.append(f"  ... {len(g['outside_vocabulary']) - top} more")
    lines += ["", f"Implications between single properties that π-Base proves and our theorems do not give "
              f"({len(g['missing_implications'])}):"]
    lines += [f"  {x['implication']}" for x in g["missing_implications"]]
    lines += ["", GAPS_CAUTION]
    return "\n".join(lines)


# ---------------------------------------------------------------------------
# CLI


def build_reports(c: Content, idx: SourceIndex, targets: Sequence[Target], min_status: str,
                  conditions: Sequence[str], extra_pibase: Sequence[str] = ()) -> list[Report]:
    aug = augment(c, targets, conditions)
    return [analyse(aug, idx, t, min_status, extra_pibase) for t in targets]


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(prog="python -m topology_by_example.remaining", description=__doc__.splitlines()[0])
    ap.add_argument("space", nargs="?", help="a space id (in content/ or staged under staging/spaces/)")
    ap.add_argument("--pibase", help="a π-Base space id (S000063) for a space not in content/")
    ap.add_argument("--book", type=int, help="a book example number for a space not in content/")
    ap.add_argument("--construction", help="for a new space: how it is built from ours, e.g. 'product(a, b)'")
    ap.add_argument("--assume", help="comma-separated values to assume, e.g. compact,~t2")
    ap.add_argument("--conditions", default=",".join(DEFAULT_CONDITIONS),
                    help="side conditions assumed for a new space (default %(default)s; '' for none)")
    ap.add_argument("--all", action="store_true", help="every space: the progress report")
    ap.add_argument("--gaps", action="store_true", help="the theory-gap report over every source space")
    ap.add_argument("--properties", help="for --gaps: our property ids and/or π-Base ids (P000022) to report on")
    ap.add_argument("--status", choices=STATUSES, default="lean", help="weakest theorem status used (default lean)")
    ap.add_argument("--format", choices=("text", "json"), default="text")
    ap.add_argument("--brief", action="store_true", help="for one space: only the unsettled properties")
    ap.add_argument("--top", type=int, default=40, help="for --gaps: entries per ranked list")
    ap.add_argument("--content", type=Path, default=CONTENT_DIR, help=argparse.SUPPRESS)
    ap.add_argument("--staging", type=Path, default=STAGING_DIR, help=argparse.SUPPRESS)
    args = ap.parse_args(argv)
    with tempfile.TemporaryDirectory() as tmp:
        c = _load_with_staged_theory(args.content, args.staging, Path(tmp))
        return _main(ap, args, c)


def _overlay_content(src: Path, dst: Path, written_rels: set[Path], copy_conditions: bool) -> None:
    """Build a symlink overlay of ``src`` at ``dst``, materialising only directories touched by
    staged records (and copying ``conditions.yaml`` when staged conditions append to it)."""
    dst.mkdir(parents=True, exist_ok=True)
    # Relative directory prefixes that will receive new staged files.
    materialised_dirs: set[Path] = set()
    for rel in written_rels:
        parent = rel.parent
        while parent != Path("."):
            materialised_dirs.add(parent)
            parent = parent.parent

    def populate(src_dir: Path, dst_dir: Path, rel_dir: Path) -> None:
        for entry in src_dir.iterdir():
            rel = entry.name if rel_dir == Path(".") else rel_dir / entry.name
            rel_p = Path(rel)
            target = dst_dir / entry.name
            if rel_p == Path("conditions.yaml") and copy_conditions and entry.is_file():
                shutil.copyfile(entry, target)
            elif entry.is_dir() and rel_p in materialised_dirs:
                target.mkdir(parents=True, exist_ok=True)
                populate(entry, target, rel_p)
            else:
                target.symlink_to(entry.resolve())

    populate(src, dst, Path("."))


def _load_with_staged_theory(content: Path, staging: Path, tmp: Path, *, base: Content | None = None) -> Content:
    """The content with the staged general theory (``staging/theory/*/``) added, as the staging check
    sees it: a symlink overlay in ``tmp`` when there is any, else the content itself.

    When ``base`` is provided (an already-loaded ``Content`` for ``content``), only the staged
    theory files are loaded and merged onto a fresh copy of ``base`` in memory."""
    from .staging import add_staged_theory, staged_theory

    theory = staged_theory(staging, content)
    if not (theory.records or theory.conditions):
        return base.scratch_copy() if base is not None else load_content(content)
    if base is not None:
        staged_dir = tmp / "staged_only"
        staged_dir.mkdir(parents=True, exist_ok=True)
        cond_src = content / "conditions.yaml"
        if theory.conditions and cond_src.is_file():
            shutil.copyfile(cond_src, staged_dir / "conditions.yaml")
        add_staged_theory(staged_dir, theory)
        print(f"note: staged theory from staging/theory/ ({', '.join(theory.parcels)}) loaded on top of the content",
              file=sys.stderr)
        delta = load_content(staged_dir, study_manifests=False)
        out = base.scratch_copy()
        out.properties = dict(sorted({**out.properties, **delta.properties}.items()))
        out.operators = dict(sorted({**out.operators, **delta.operators}.items()))
        out.theorems = dict(sorted({**out.theorems, **delta.theorems}.items()))
        if theory.conditions:
            out.conditions = dict(delta.conditions)
        return out
    root = tmp / "content"
    _overlay_content(content, root, {Path(rel) for rel in theory.records}, bool(theory.conditions))
    add_staged_theory(root, theory)
    print(f"note: staged theory from staging/theory/ ({', '.join(theory.parcels)}) loaded on top of the content",
          file=sys.stderr)
    return load_content(root)


def _main(ap: argparse.ArgumentParser, args: argparse.Namespace, c: Content) -> int:
    staged = load_staged_spaces(c, staging=args.staging)
    sources = load_sources()
    idx = SourceIndex.build(c, sources)
    conditions = [x for x in args.conditions.split(",") if x]
    assumed = parse_literals(args.assume)
    bad = [p for p in assumed if p not in c.properties]
    if bad:
        ap.error(f"unknown properties in --assume: {', '.join(bad)}")
    named = [x.strip() for x in (args.properties or "").split(",") if x.strip()]
    extra = [x for x in named if x not in c.properties]
    if any(sources.pibase is None or x not in sources.pibase.properties for x in extra):
        ap.error(f"--properties: not our property ids or π-Base property ids: {', '.join(extra)}")
    ours_named = [x for x in named if x in c.properties]
    if args.all or args.gaps:
        targets = all_targets(c, sources, staged)
        reports = build_reports(c, idx, targets, args.status, conditions, extra)
        out: Any
        if args.gaps:
            g = gap_report(c, idx, reports, ours_named + extra, extra)
            out = g if args.format == "json" else gaps_text(g, args.top)
        else:
            out = ({"totals": progress(c, idx, reports), "spaces": [report_json(c, r) for r in reports]}
                   if args.format == "json" else progress_text(c, idx, reports))
    else:
        if args.space:
            if args.space not in c.spaces:
                ap.error(f"{args.space} is neither a space of content/ nor staged")
            target = content_target(c, args.space, "staged" if args.space in staged else "content", sources, assumed)
        elif args.pibase or args.book is not None or args.construction:
            by_pb, by_book = ours_by_source(c, sources)
            mine = by_pb.get(args.pibase) if args.pibase else by_book.get(args.book)
            if mine is not None:
                print(f"note: that source space is ours already: {mine}", file=sys.stderr)
                target = content_target(c, mine, "staged" if mine in staged else "content", sources, assumed)
            else:
                target = new_target(sources, args.pibase, args.book, args.construction, assumed, c=c)
        else:
            ap.error("give a space id, --pibase/--book/--construction, --all or --gaps")
        try:
            (rep,) = build_reports(c, idx, [target], args.status, conditions)
        except ValueError as exc:
            ap.error(str(exc))
        out = report_json(c, rep) if args.format == "json" else report_text(c, idx, rep, verbose=not args.brief)
    if isinstance(out, str):
        print(out)
    else:
        print(json.dumps(out, indent=2, ensure_ascii=False, default=str))
    return 0


if __name__ == "__main__":
    sys.exit(main())

"""Slices of the canonical layer: the decision algorithm, its check, and the status roll-up.

A slice (``content/slices/<id>.md``) is an ordered list of properties plus a library of base
spaces. A *row* is a true/false assignment to the slice's properties, written as a string with
one character per property in slice order (``1`` true, ``0`` false), e.g. ``101101``.

:func:`decide` is the algorithm whose correctness is eventually to be proved in Lean:

1. if the row violates a ZFC implication among the slice's properties, return ``refuted`` with
   the smallest such implication (fewest literals, then id);
2. otherwise, if the row is all true, return the designated top space;
3. otherwise return the disjoint ``sum`` of the (ZFC) base spaces, other than the top space,
   whose rows lie above the given row, when their AND is exactly the row (the canonical form);
4. otherwise, if an implication needing extra axioms refutes the row and base spaces needing
   axioms witness it, return the ``independent`` pair (schema only: no S1 row needs it);
5. otherwise the row is ``unresolved`` (the slice check fails).

:func:`check_slice` mirrors the eventual correctness theorem: every row gets a result; a
refutation really violates the cited theorem; a witness expression evaluates, through the
recorded transfer theorems and base rows, to exactly the row; and the base rows are exactly the
meet-irreducible consistent rows plus the top row. It also guards the slice's theory
(:func:`theory_projection_problems`): all the content's implications, including those through
secondary properties, projected onto the slice's properties, must entail nothing that the
slice's own implications do not. :func:`pibase_crosscheck` compares the slice
with pi-Base (the theory projected by :mod:`topology_by_example.enumerate`, and the spaces' rows).

CLI (``python -m topology_by_example.content``)::

    check [--no-sources]                     validate content/, check every slice, cross-check
    decide --slice ID --row 101101           (or --row first-countable,~second-countable,...)
    table --slice ID [--format text|json]    every row with its result
    status --slice ID                        the status roll-up (JSON)
    grid [--format text|json]                every space x property cell with sources and flags
    space ID                                 a space's derived row with derivations
"""

from __future__ import annotations

import argparse
import json
import sys
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Iterable, Sequence

import yaml

from . import REPO_ROOT
from .content import (
    CONTENT_DIR,
    STATUSES,
    Content,
    Expr,
    References,
    Slice,
    Theorem,
    book_claims,
    cell_json,
    consistency_covered,
    evaluate,
    expr_json,
    expr_spaces,
    expr_str,
    facts,
    grid,
    grid_problems,
    grid_totals,
    literal_str,
    load_content,
    load_references,
    space_row,
    validate_content,
)

DIFFERENCES_FILE = REPO_ROOT / "data" / "crosswalks" / "content--sources" / "differences.yaml"


# ---------------------------------------------------------------------------
# Rows


def row_str(row: int, n: int) -> str:
    return "".join("1" if row >> i & 1 else "0" for i in range(n))


def parse_row(s: Slice, text: str) -> int:
    """``101101`` or a comma-separated list of literals covering every slice property once."""
    n = len(s.properties)
    text = text.strip()
    if text and set(text) <= {"0", "1"}:
        if len(text) != n:
            raise ValueError(f"row {text!r} has {len(text)} digits; slice {s.id} has {n} properties")
        return sum(1 << i for i, ch in enumerate(text) if ch == "1")
    seen: dict[str, bool] = {}
    for tok in (t.strip() for t in text.split(",") if t.strip()):
        neg = tok.startswith("~")
        pid = tok[1:] if neg else tok
        if pid not in s.properties:
            raise ValueError(f"{pid!r} is not a property of slice {s.id}")
        if pid in seen:
            raise ValueError(f"{pid!r} given twice")
        seen[pid] = not neg
    missing = [p for p in s.properties if p not in seen]
    if missing:
        raise ValueError("missing literals for: " + ", ".join(missing))
    return sum(1 << i for i, p in enumerate(s.properties) if seen[p])


def slice_theorems(c: Content, s: Slice, zfc: bool = True) -> list[Theorem]:
    """Unconditional implications all of whose properties are in the slice (ZFC ones, or the
    others). Theorems with side conditions are not clauses about every space, so they are never
    part of a slice's basis."""
    props = set(s.properties)
    return [t for t in c.theorems.values()
            if t.kind == "implication" and t.unconditional and t.properties() <= props and t.zfc == zfc]


def violates(t: Theorem, s: Slice, row: int) -> bool:
    idx = {p: i for i, p in enumerate(s.properties)}
    return all(bool(row >> idx[p] & 1) == v for p, v in t.forbidden())


def base_rows(c: Content, s: Slice) -> dict[str, int | None]:
    """Each base space's row over the slice (None if some value is not determined)."""
    out = {}
    for b in s.base_spaces:
        r = space_row(c, b)
        vals = [r.get(p) for p in s.properties]
        out[b] = None if any(v is None for v in vals) else sum(1 << i for i, v in enumerate(vals) if v)
    return out


# ---------------------------------------------------------------------------
# The algorithm


@dataclass(frozen=True)
class Refuted:
    theorem: str
    axioms: tuple[str, ...] = ()
    kind: str = "refuted"


@dataclass(frozen=True)
class Witness:
    expression: Expr
    requires: tuple[str, ...] = ()
    kind: str = "witness"


@dataclass(frozen=True)
class Independent:
    """Realisable under one extension of ZFC, refutable under another (consistency is cited)."""

    witness: Witness
    refutation: Refuted
    kind: str = "independent"


@dataclass(frozen=True)
class Unresolved:
    reason: str
    kind: str = "unresolved"


Result = Refuted | Witness | Independent | Unresolved


def _minimal(ts: Iterable[Theorem]) -> Theorem | None:
    return min(ts, key=lambda t: (len(t.forbidden()), t.id), default=None)


def sum_of(spaces: Sequence[str]) -> Expr:
    e: Expr = spaces[0]
    for b in spaces[1:]:
        e = ("sum", (e, b))
    return e


def decide(c: Content, s: Slice, row: int) -> Result:
    n = len(s.properties)
    top = (1 << n) - 1
    t = _minimal(x for x in slice_theorems(c, s) if violates(x, s, row))
    if t is not None:
        return Refuted(t.id)
    if row == top:
        return Witness(s.top_space, tuple(c.spaces[s.top_space].requires))
    rows = base_rows(c, s)

    def witness(spaces: Iterable[str]) -> Witness | None:
        above = [b for b in spaces if b != s.top_space and rows[b] is not None and rows[b] & row == row]
        meet = top
        for b in above:
            meet &= rows[b]
        if not above or meet != row:
            return None
        req = tuple(sorted({a for b in above for a in c.spaces[b].requires}))
        return Witness(sum_of(above), req)

    w = witness(b for b in s.base_spaces if not c.spaces[b].requires)
    if w is not None:
        return w
    cond_t = _minimal(x for x in slice_theorems(c, s, zfc=False) if violates(x, s, row))
    cond_w = witness(s.base_spaces)
    if cond_t is not None and cond_w is not None:
        return Independent(cond_w, Refuted(cond_t.id, cond_t.axioms))
    return Unresolved("no implication refutes the row and no sum of base spaces realises it")


# ---------------------------------------------------------------------------
# Computed views for presenting a slice (additive helpers; decide above is unchanged)


@dataclass(frozen=True)
class ImpossibleCombination:
    """A minimal impossible combination: a partial assignment ``literals`` ((property, value) in
    slice order) that no space has, with the theorems that rule it out, in the order a reader
    follows them. Today each is one implication of the slice's basis (``theorems`` of length one);
    a combination may later be justified by a short chain of theorems through properties outside
    the slice (e.g. first countable => Fréchet-Urysohn => sequential, then sequential and
    countably compact => sequentially compact). ``axioms``: beyond ZFC (empty for the basis)."""

    literals: tuple[tuple[str, bool], ...]
    theorems: tuple[str, ...]
    axioms: tuple[str, ...] = ()

    @property
    def key(self) -> str:
        """A stable identifier (for anchors): the theorem ids joined by ``--``."""
        return "--".join(self.theorems)

    def violated_by(self, s: Slice, row: int) -> bool:
        idx = {p: i for i, p in enumerate(s.properties)}
        return all(bool(row >> idx[p] & 1) == v for p, v in self.literals)


def impossible_combinations(c: Content, s: Slice, zfc: bool = True) -> list[ImpossibleCombination]:
    """The minimal impossible combinations that together rule out every impossible row: one per
    implication of the slice's basis (ZFC ones, or with ``zfc=False`` those needing axioms), as the
    partial assignment it forbids, in :func:`decide`'s priority order (fewest literals, then theorem
    id), so that the first one a row violates is the theorem :func:`decide` cites."""
    idx = {p: i for i, p in enumerate(s.properties)}
    ts = sorted(slice_theorems(c, s, zfc), key=lambda t: (len(t.forbidden()), t.id))
    return [ImpossibleCombination(tuple(sorted(t.forbidden(), key=lambda lit: idx[lit[0]])), (t.id,), tuple(t.axioms))
            for t in ts]


def sum_witness(c: Content, s: Slice, row: int, spaces: Iterable[str]) -> Witness | None:
    """:func:`decide`'s step 3 over the given base spaces: the sum of those (other than the top
    space) whose rows lie above ``row``, when their AND is exactly ``row``; else None."""
    n = len(s.properties)
    top = (1 << n) - 1
    rows = base_rows(c, s)
    above = [b for b in spaces if b != s.top_space and rows[b] is not None and rows[b] & row == row]
    meet = top
    for b in above:
        meet &= rows[b]
    if not above or meet != row:
        return None
    return Witness(sum_of(above), tuple(sorted({a for b in above for a in c.spaces[b].requires})))


def conditional_results(c: Content, s: Slice, row: int) -> tuple[Witness | None, Refuted | None]:
    """What is known about a row beyond ZFC: a witness from all base spaces, including those
    needing axioms (only if it needs some), and the first implication needing axioms that the row
    violates. For an unresolved row at most one of them exists (both would make it independent)."""
    w = sum_witness(c, s, row, s.base_spaces)
    if w is not None and not w.requires:
        w = None
    t = _minimal(x for x in slice_theorems(c, s, zfc=False) if violates(x, s, row))
    return w, (None if t is None else Refuted(t.id, t.axioms))


def pretty(e: Expr) -> str:
    """A sum of spaces as ``a + b + c``; anything else as :func:`expr_str`."""
    if isinstance(e, tuple) and e[0] == "sum" and all(isinstance(a, str) or a[0] == "sum" for a in e[1]):
        return " + ".join(pretty(a) for a in e[1])
    return expr_str(e)


def result_json(r: Result) -> dict:
    if isinstance(r, Refuted):
        return {"kind": r.kind, "theorem": r.theorem, "axioms": list(r.axioms)}
    if isinstance(r, Witness):
        return {"kind": r.kind, "expression": expr_json(r.expression), "text": pretty(r.expression),
                "requires": list(r.requires)}
    if isinstance(r, Independent):
        return {"kind": r.kind, "witness": result_json(r.witness), "refutation": result_json(r.refutation)}
    return {"kind": r.kind, "reason": r.reason}


def result_text(c: Content, r: Result) -> str:
    if isinstance(r, Refuted):
        t = c.theorems[r.theorem]
        return f"refuted by {t.id} ({t.name})"
    if isinstance(r, Witness):
        return "witness " + pretty(r.expression) + (f" [requires {', '.join(r.requires)}]" if r.requires else "")
    if isinstance(r, Independent):
        return f"independent: {result_text(c, r.witness)}; {result_text(c, r.refutation)} under {', '.join(r.refutation.axioms)}"
    return f"UNRESOLVED: {r.reason}"


# ---------------------------------------------------------------------------
# The slice check


def consistent_rows(c: Content, s: Slice) -> list[int]:
    ts = slice_theorems(c, s)
    return [r for r in range(1 << len(s.properties)) if not any(violates(t, s, r) for t in ts)]


def meet_irreducibles(rows: Sequence[int], n: int) -> list[int]:
    top = (1 << n) - 1
    present = set(rows)
    out = []
    for r in rows:
        if r == top:
            continue
        meet = top
        for q in present:
            if q != r and q & r == r:
                meet &= q
        if meet != r:
            out.append(r)
    return out


@dataclass
class SliceReport:
    slice: str
    results: dict[int, Result]
    problems: list[str] = field(default_factory=list)
    notes: list[str] = field(default_factory=list)

    @property
    def ok(self) -> bool:
        return not self.problems


def check_slice(c: Content, s: Slice) -> SliceReport:
    n = len(s.properties)
    top = (1 << n) - 1
    rep = SliceReport(s.id, {})
    rows = base_rows(c, s)
    for b, r in rows.items():
        if r is None:
            missing = [p for p in s.properties if space_row(c, b).get(p) is None]
            rep.problems.append(f"base space {b}: undetermined on {', '.join(missing)}")
    if rows.get(s.top_space) != top:
        rep.problems.append(f"top space {s.top_space} does not have the all-true row")
    for r in range(1 << n):
        res = decide(c, s, r)
        rep.results[r] = res
        rs = row_str(r, n)
        if isinstance(res, Unresolved):
            rep.problems.append(f"{rs}: {res.reason}")
        elif isinstance(res, Refuted):
            if not violates(c.theorems[res.theorem], s, r):
                rep.problems.append(f"{rs}: {res.theorem} does not refute it")
        elif isinstance(res, Witness):
            _check_witness(c, s, r, res, rep)
            if not consistency_covered(c, res.requires):
                rep.problems.append(f"{rs}: the witness's axioms {', '.join(res.requires)} are not known to be "
                                    "jointly consistent")
        else:
            _check_witness(c, s, r, res.witness, rep)
            for side, lits in (("witness", res.witness.requires), ("refutation", res.refutation.axioms)):
                if not consistency_covered(c, lits):
                    rep.problems.append(f"{rs}: the axioms of the {side}, {', '.join(lits)}, are not known to be "
                                        "jointly consistent")
            if not violates(c.theorems[res.refutation.theorem], s, r):
                rep.problems.append(f"{rs}: {res.refutation.theorem} does not refute it")
    cons = consistent_rows(c, s)
    expected = set(meet_irreducibles(cons, n)) | {top}
    have: dict[int, list[str]] = {}
    for b, r in rows.items():
        if r is not None and not c.spaces[b].requires:
            have.setdefault(r, []).append(b)
    rep.problems += theory_projection_problems(c, s)
    for r, bs in sorted(have.items()):
        if len(bs) > 1:
            rep.problems.append(f"redundant base spaces with the same row {row_str(r, n)}: {', '.join(bs)}")
        if r not in expected:
            rep.problems.append(f"redundant base space(s) {', '.join(bs)}: row {row_str(r, n)} is not meet-irreducible")
    for r in sorted(expected - set(have)):
        rep.problems.append(f"no base space for the meet-irreducible row {row_str(r, n)}")
    # redundant implications (implied by the others over the slice)
    ts = slice_theorems(c, s)
    for t in ts:
        others = [u for u in ts if u is not t]
        if all(any(violates(u, s, r) for u in others) for r in range(1 << n) if violates(t, s, r)):
            rep.notes.append(f"implication {t.id} is implied by the others over the slice")
    return rep


def theory_projection_problems(c: Content, s: Slice) -> list[str]:
    """The slice's implication basis must be the whole theory of the content over the slice's
    properties. Every ZFC implication of the content (also those mentioning properties outside the
    slice, e.g. secondary properties) is projected onto the slice's properties with a SAT solver
    (:func:`topology_by_example.enumerate.project`); a row consistent with the slice's implications
    but not with the projection means that the other theorems together imply a constraint among
    the slice's properties that the basis lacks (an error, or a missing basis theorem). One
    problem per such constraint, naming the rows it rules out and the theorems that give it."""
    from .enumerate import project
    from .pibase import And, Atom, Or, PiTheorem

    n = len(s.properties)
    # Theorems with side conditions are left out: they constrain only the spaces satisfying the
    # conditions, which are not properties, so they add no constraint among properties alone.
    implications = [t for t in c.theorems.values() if t.kind == "implication" and t.zfc and t.unconditional]
    if all(t.properties() <= set(s.properties) for t in implications):
        return []

    def atom(lit: tuple[str, bool]) -> Atom:
        return Atom(lit[0], lit[1])

    theory = [PiTheorem(t.id, atom(t.hypotheses[0]) if len(t.hypotheses) == 1 else And(tuple(map(atom, t.hypotheses))),
                        Or(()) if t.conclusion is None else atom(t.conclusion), (), "")
              for t in implications]
    proj = project(theory, [Atom(p, True) for p in s.properties])
    extra = sorted(set(consistent_rows(c, s)) - set(proj.consistent))
    out = []
    for cl in proj.clauses:
        rows = [r for r in extra if cl.violated_by(r)]
        if rows:
            forbids = ", ".join(literal_str((s.properties[i], v)) for i, v in cl.literals)
            out.append(f"the content's theorems forbid {forbids} (by {', '.join(cl.theorems)}), which the slice's "
                       f"implications allow; affected rows: {', '.join(row_str(r, n) for r in rows)}")
    if extra and not out:  # not expected: the irredundant clauses cut out exactly the projection
        out.append("the content's theorems rule out rows the slice's implications allow: "
                   + ", ".join(row_str(r, n) for r in extra))
    return out


def _check_witness(c: Content, s: Slice, r: int, w: Witness, rep: SliceReport) -> None:
    n = len(s.properties)
    rs = row_str(r, n)
    for b in expr_spaces(w.expression):
        if b not in s.base_spaces:
            rep.problems.append(f"{rs}: witness uses {b}, not a base space")
    ev = evaluate(c, w.expression)
    for msg in ev.contradictions:
        rep.problems.append(f"{rs}: evaluating {expr_str(w.expression)}: {msg}")
    for i, p in enumerate(s.properties):
        v = ev.get(p)
        want = bool(r >> i & 1)
        if v is None:
            rep.problems.append(f"{rs}: {expr_str(w.expression)} leaves {p} undetermined")
        elif v != want:
            rep.problems.append(f"{rs}: {expr_str(w.expression)} has {literal_str((p, v))}")


# ---------------------------------------------------------------------------
# Cross-check against pi-Base and the books


def violates_clause(literals: Iterable[tuple[int, bool]], row: int) -> bool:
    """The row has every literal of the (forbidden) assignment: it violates the clause."""
    return all(bool(row >> i & 1) == v for i, v in literals)


def unentailed_clauses(ours: Sequence[frozenset], our_consistent: Iterable[int], theirs: Sequence[frozenset],
                       their_consistent: Iterable[int]) -> tuple[list[frozenset], list[frozenset]]:
    """Compare two clause sets over a slice's properties by **logical equivalence**, not syntax.

    A clause (the assignment it forbids, as ``(index, value)`` literals) is entailed by a theory iff
    no model of the theory violates it. Returns (our clauses not entailed by their theory, their
    clauses not entailed by ours); both are empty iff the theories have the same models. Two
    different but equivalent bases (e.g. one with "metrizable and Lindelöf => separable", the other
    with "... => second countable") therefore give no differences."""
    ours_m, theirs_m = list(our_consistent), list(their_consistent)
    not_ours = [k for k in sorted(set(ours), key=sorted) if any(violates_clause(k, r) for r in theirs_m)]
    not_theirs = [k for k in sorted(set(theirs), key=sorted) if any(violates_clause(k, r) for r in ours_m)]
    return not_ours, not_theirs


def pibase_crosscheck(c: Content, s: Slice, refs: References) -> list[dict]:
    """Differences between the slice and pi-Base's theory projected onto the slice's properties
    (consistent rows; clauses of either side not entailed by the other's theory, which compares
    the two clause sets by logical equivalence, not syntax) and the implications' pi-Base
    citations (which must refute the assignment the implication forbids). Each a dict {slice, source, kind, subject, ours, theirs}.
    Space rows are compared cell by cell in the grid (:func:`source_differences`)."""
    from .enumerate import project
    from .pibase import Atom, refute

    pb = refs.pibase
    n = len(s.properties)
    out: list[dict] = []

    def diff(kind: str, subject: str, ours: Any, theirs: Any) -> None:
        out.append({"slice": s.id, "source": "pi-base", "kind": kind, "subject": subject, "ours": ours, "theirs": theirs})

    pids = [c.properties[p].cross_ids.get("pi-base") for p in s.properties]
    if any(q is None for q in pids):
        diff("columns", s.id, "all properties", "some property has no pi-base cross-id")
        return out
    proj = project(pb.theorem_list(), [Atom(q, True) for q in pids])
    ours = consistent_rows(c, s)
    if sorted(proj.consistent) != ours:
        only_ours = sorted(set(ours) - set(proj.consistent))
        only_theirs = sorted(set(proj.consistent) - set(ours))
        diff("consistent-rows", s.id, [row_str(r, n) for r in only_ours], [row_str(r, n) for r in only_theirs])
    idx = {p: i for i, p in enumerate(s.properties)}
    our_clauses = {frozenset((idx[p], v) for p, v in t.forbidden()): t.id for t in slice_theorems(c, s)}
    their_clauses = {frozenset(cl.literals): cl.theorems for cl in proj.clauses}
    fmt = lambda k: ", ".join(literal_str((s.properties[i], v)) for i, v in sorted(k))  # noqa: E731
    not_ours, not_theirs = unentailed_clauses(list(our_clauses), ours, list(their_clauses), proj.consistent)
    for k in not_ours:
        diff("clause", our_clauses[k], f"forbids {fmt(k)}", None)
    for k in not_theirs:
        diff("clause", fmt(k), None, f"forbids {fmt(k)} by {', '.join(their_clauses[k])}")
    for t in slice_theorems(c, s):
        cites = t.cross_ids.get("pi-base") or []
        lits = {c.properties[p].cross_ids["pi-base"]: v for p, v in t.forbidden()}
        if not cites or refute([pb.theorems[i] for i in cites if i in pb.theorems], lits) is None:
            diff("citation", t.id, cites, "the cited theorems do not refute the forbidden assignment")
    return out


def source_differences(c: Content, cells: Iterable) -> list[dict]:
    """One entry per flagged grid cell."""
    return [{"slice": None, "source": "grid", "kind": "cell", "subject": f"{cell.space}/{cell.property}",
             "ours": cell.value, "theirs": "; ".join(cell.flags)} for cell in cells if cell.flags]


def load_pinned(path: Path = DIFFERENCES_FILE) -> list[dict]:
    if not path.is_file():
        return []
    return yaml.safe_load(path.read_text(encoding="utf-8")) or []


def _key(d: dict) -> tuple:
    return (d.get("slice"), d.get("source"), d["kind"], d["subject"], json.dumps(d.get("ours")),
            json.dumps(d.get("theirs")))


def compare_pinned(computed: list[dict], pinned: list[dict]) -> list[str]:
    a, b = {_key(d) for d in computed}, {_key(d) for d in pinned}
    out = [f"unpinned difference: {k}" for k in sorted(a - b, key=str)]
    out += [f"pinned difference no longer occurs: {k}" for k in sorted(b - a, key=str)]
    return out


# ---------------------------------------------------------------------------
# Status roll-up


def _slice_spaces(c: Content, s: Slice) -> list[str]:
    out: list[str] = []

    def add(sid: str) -> None:
        if sid in out or sid not in c.spaces:
            return
        for a in c.spaces[sid].args:
            add(a)
        out.append(sid)

    for b in s.base_spaces:
        add(b)
    return out


def status_rollup(c: Content, s: Slice, report: SliceReport | None = None, cells: Sequence | None = None) -> dict:
    report = report or check_slice(c, s)
    props = set(s.properties)
    ops = {c.spaces[x].operator for x in _slice_spaces(c, s) if c.spaces[x].operator} | {"sum"}
    theorems = [t for t in slice_theorems(c, s)] + [
        t for t in c.theorems.values() if t.kind == "transfer" and t.operator in ops and t.properties() <= props
    ]
    values = [v for x in _slice_spaces(c, s) for p, v in c.spaces[x].values.items() if p in props]
    # Theorems and facts through secondary properties that the slice's spaces depend on.
    used = _supporting(c, s)
    supporting = [c.theorems[t] for t in sorted(used["theorems"])]
    fact_values = [c.spaces[x].values[p] for x, p in sorted(used["facts"])]

    def by_status(items) -> dict:
        return {st: sum(1 for i in items if i.status == st) for st in STATUSES}

    kinds = {}
    for k in ("refuted", "witness", "independent", "unresolved"):
        kinds[k] = sum(1 for r in report.results.values() if r.kind == k)
    out = {
        "slice": s.id,
        "name": s.name,
        "in_progress": s.in_progress,
        "properties": list(s.properties),
        "base_spaces": list(s.base_spaces),
        "spaces": _slice_spaces(c, s),
        "rows": {"total": len(report.results), **kinds},
        "check": {"ok": report.ok, "problems": report.problems, "notes": report.notes},
        "theorems": {
            "total": len(theorems),
            "implication": by_status([t for t in theorems if t.kind == "implication"]),
            "transfer": by_status([t for t in theorems if t.kind == "transfer"]),
            "by_status": by_status(theorems),
        },
        "asserted_values": {"total": len(values), "by_status": by_status(values)},
        "supporting_theorems": {"total": len(supporting), "by_status": by_status(supporting)},
        "facts": {"total": len(fact_values), "by_status": by_status(fact_values)},
        "remaining_for_lean": {
            "theorems": sorted(t.id for t in theorems + supporting if t.status != "lean"),
            "values": sorted(f"{v.space}/{v.property}" for v in values + fact_values if v.status != "lean"),
            "algorithm_correctness": "not formalised" if s.lean is None else "formalised",
        },
        "algorithm": {
            "status": "not formalised" if s.lean is None else "lean",
            "module": None if s.lean is None else s.lean["module"],
            "correctness": None if s.lean is None else s.lean["correctness"],
            "completeness": None if s.lean is None else s.lean["completeness"],
        },
    }
    if cells is not None:
        sl_cells = [x for x in cells if x.property in props and x.space in set(out["spaces"])]
        out["grid"] = grid_totals(sl_cells)
        out["grid_all"] = grid_totals(cells)
    return out


def _supporting(c: Content, s: Slice) -> dict[str, set]:
    """The theorems outside the slice's own (implications not over the slice's properties, transfer
    theorems about other properties) and the directly proved facts (values of properties outside
    the slice) that the slice's spaces' rows over the slice's properties depend on."""
    props = set(s.properties)
    own = {t.id for t in slice_theorems(c, s)} | {
        t.id for t in c.theorems.values() if t.kind == "transfer" and t.properties() <= props}
    theorems: set[str] = set()
    fact_ids: set[tuple[str, str]] = set()
    seen: set[tuple[str, str]] = set()

    def visit(sid: str, pid: str) -> None:
        if (sid, pid) in seen:
            return
        seen.add((sid, pid))
        d = space_row(c, sid).derivations.get(pid)
        if d is None:
            return
        if d.asserted:
            if pid not in props:
                fact_ids.add((sid, pid))
            return
        if d.theorem not in own:
            theorems.add(d.theorem)
        for subj, q, _ in d.premises:
            if subj in c.spaces:
                visit(subj, q)

    for x in _slice_spaces(c, s):
        for p in s.properties:
            visit(x, p)
    return {"theorems": theorems, "facts": fact_ids}


# ---------------------------------------------------------------------------
# CLI


def _grid_text(cells: Sequence) -> str:
    lines = []
    for cell in cells:
        d = cell.derivation
        how = "" if d is None else (" asserted" if d.asserted else f" by {d.theorem}")
        src = "; ".join(f"{k}={v['value']}" for k, v in cell.sources.items())
        flag = f"  !! {'; '.join(cell.flags)}" if cell.flags else ""
        lines.append(f"{cell.space:22} {cell.property:18} {cell.value:11} {cell.status or '-':8}{how}"
                     + (f"  [{src}]" if src else "") + flag)
    return "\n".join(lines) + "\n"


def run_check(c: Content, refs: References | None, with_sources: bool = True) -> tuple[list[str], list[str]]:
    """(problems, info lines) of the full check."""
    from .content_lint import lint_content

    problems = validate_content(c, refs) + lint_content(c)
    info = [f"content: {len(c.main_properties)} main and {len(c.secondary_properties)} secondary properties, "
            f"{len(c.spaces)} spaces, {len(c.operators)} operators, "
            f"{len(c.theorems)} theorems, {len(c.axioms)} axioms, {len(c.slices)} slices"]
    if problems:
        return problems, info
    books = book_claims() if with_sources else None
    cells = grid(c, refs if with_sources else None, books)
    problems += grid_problems(cells)
    totals = grid_totals(cells)
    info.append(f"grid: {totals['cells']} cells; values {totals['by_value']}; statuses {totals['by_status']}; "
                f"{totals['flagged']} flagged")
    computed = []
    for s in c.slices.values():
        rep = check_slice(c, s)
        kinds = {k: sum(1 for r in rep.results.values() if r.kind == k) for k in ("refuted", "witness", "independent")}
        info.append(f"slice {s.id}: {len(rep.results)} rows, {kinds}; check {'passed' if rep.ok else 'FAILED'}")
        info += [f"  note: {x}" for x in rep.notes]
        problems += [f"slice {s.id}: {x}" for x in rep.problems]
        if with_sources and refs is not None and refs.pibase is not None:
            computed += pibase_crosscheck(c, s, refs)
    if with_sources:
        computed += source_differences(c, cells)
        diffs = compare_pinned(computed, load_pinned())
        problems += diffs
        info.append(f"source differences: {len(computed)} (pinned in {DIFFERENCES_FILE.relative_to(REPO_ROOT)})")
    return problems, info


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(prog="python -m topology_by_example.content", description=__doc__.splitlines()[0])
    ap.add_argument("--content", type=Path, default=CONTENT_DIR)
    sub = ap.add_subparsers(dest="cmd", required=True)
    p = sub.add_parser("check", help="validate content/, check every slice, cross-check with the sources")
    p.add_argument("--no-sources", action="store_true", help="skip the source layers and crosswalks")
    p = sub.add_parser("decide", help="run the algorithm on one row")
    p.add_argument("--slice", required=True)
    p.add_argument("--row", required=True, help="e.g. 101101, or first-countable,~second-countable,...")
    p.add_argument("--format", choices=["text", "json"], default="text")
    p = sub.add_parser("table", help="every row of a slice with its result")
    p.add_argument("--slice", required=True)
    p.add_argument("--format", choices=["text", "json"], default="text")
    p = sub.add_parser("status", help="status roll-up of a slice (JSON)")
    p.add_argument("--slice", required=True)
    p = sub.add_parser("grid", help="every space x property cell")
    p.add_argument("--format", choices=["text", "json"], default="text")
    p = sub.add_parser("space", help="a space's derived row with derivations")
    p.add_argument("id")
    args = ap.parse_args(argv)

    c = load_content(args.content)
    if args.cmd == "check":
        refs = None if args.no_sources else load_references()
        problems, info = run_check(c, refs, not args.no_sources)
        print("\n".join(info))
        for x in problems:
            print("PROBLEM:", x)
        print(f"{len(problems)} problem(s)" if problems else "content check passed")
        return 1 if problems else 0
    problems = validate_content(c)
    if problems:
        print("\n".join(problems))
        print(f"{len(problems)} problem(s); run `check`")
        return 1
    if args.cmd == "grid":
        cells = grid(c, load_references(), book_claims())
        if args.format == "json":
            sys.stdout.write(json.dumps({"totals": grid_totals(cells), "cells": [cell_json(x) for x in cells]},
                                        indent=2, ensure_ascii=False) + "\n")
        else:
            sys.stdout.write(_grid_text(cells))
            print(json.dumps(grid_totals(cells)))
        return 0
    if args.cmd == "space":
        if args.id not in c.spaces:
            ap.error(f"unknown space {args.id!r}")
        row = space_row(c, args.id)

        def show(pid: str) -> None:
            d = row.derivations.get(pid)
            if d is None:
                print(f"  {pid:28} unknown")
            elif d.asserted:
                print(f"  {pid:28} {str(d.value).lower():6} {d.status:8} asserted")
            else:
                prem = ", ".join(f"{s}:{literal_str((q, v))}" for s, q, v in d.premises)
                print(f"  {pid:28} {str(d.value).lower():6} {d.status:8} by {d.theorem} from {prem}")

        print("row (main properties):")
        for pid in c.main_properties:
            show(pid)
        print("facts (secondary properties):")
        for cell in facts(c, args.id):
            show(cell.property)
        return 0
    if args.slice not in c.slices:
        ap.error(f"unknown slice {args.slice!r}; known: {', '.join(c.slices)}")
    s = c.slices[args.slice]
    n = len(s.properties)
    if args.cmd == "decide":
        try:
            row = parse_row(s, args.row)
        except ValueError as exc:
            ap.error(str(exc))
        res = decide(c, s, row)
        if args.format == "json":
            print(json.dumps({"row": row_str(row, n), **result_json(res)}, ensure_ascii=False))
        else:
            print(f"{row_str(row, n)}: {result_text(c, res)}")
        return 0
    if args.cmd == "table":
        rep = check_slice(c, s)
        if args.format == "json":
            print(json.dumps({"slice": s.id, "properties": list(s.properties),
                              "rows": [{"row": row_str(r, n), **result_json(x)} for r, x in rep.results.items()]},
                             indent=2, ensure_ascii=False))
        else:
            print("  ".join(f"{chr(97 + i)}={p}" for i, p in enumerate(s.properties)))
            for r, x in rep.results.items():
                print(f"{row_str(r, n)}  {result_text(c, x)}")
            print(f"slice check: {'passed' if rep.ok else 'FAILED'}")
            for x in rep.problems:
                print("PROBLEM:", x)
        return 0 if rep.ok else 1
    if args.cmd == "status":
        cells = grid(c, load_references(), book_claims())
        print(json.dumps(status_rollup(c, s, cells=cells), indent=2, ensure_ascii=False))
        return 0
    return 2

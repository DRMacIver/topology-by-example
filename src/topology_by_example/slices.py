"""Slices of the canonical layer: the decision algorithm, its check, and the status roll-up.

A slice (``content/slices/<id>.md``) is an ordered list of properties plus a library of base
spaces. A *row* is a true/false assignment to the slice's properties, written as a string with
one character per property in slice order (``1`` true, ``0`` false), e.g. ``101101``.

:func:`decide` is the algorithm whose correctness is eventually to be proved in Lean:

1. if the row violates a ZFC clause of the slice (:func:`study_clauses`: an implication among the
   slice's properties, or a chain of implications through other properties listed in the
   slice's ``chains``), return ``refuted`` with the smallest such clause (fewest literals, then
   key: the theorem id, or the chain's ids joined by ``--``);
2. otherwise, if the row is all true, return the designated top space;
3. otherwise return the disjoint ``sum`` of the (ZFC) base spaces, other than the top space,
   whose rows lie above the given row, when their AND is exactly the row (the canonical form); a
   study with ``combine: product`` returns their ``product`` instead (its properties hold of a
   product of nonempty spaces exactly when they hold of both factors, so the row algebra is the
   same, and every base space must be nonempty);
4. otherwise, if a clause needing extra axioms refutes the row and base spaces needing
   axioms witness it, return the ``independent`` pair (schema only: no S1 row needs it);
5. otherwise, if an open problem (``content/problems/``, status ``open``) that lists the slice
   among its ``studies`` asks about a combination over the slice's properties that the row
   contains, the row is ``open`` (set aside: neither claimed nor refuted);
6. otherwise the row is ``unresolved`` (the slice check fails).

:func:`check_slice` mirrors the eventual correctness theorem: every row gets a result; a
refutation really violates the cited clause; a witness expression evaluates, through the
recorded transfer theorems and base rows, to exactly the row; the consistent rows other than the
open ones are closed under AND, and the base rows are exactly their meet-irreducibles plus the
top row; and no space of the content realises an open row in ZFC. For a product study every base
space must be established as nonempty (a product of nonempty spaces is then nonempty, which the
derivation of side conditions knows), and open rows are not supported. Each conditional result
must be backed: under its axioms the base and conditional spaces realise every open row except
exactly those its ``except`` combinations leave out. It also guards the slice's theory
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

from . import REPO_ROOT
from .content import space_requirements
from .content import (
    CONTENT_DIR,
    NONEMPTY,
    STATUSES,
    ConditionalResult,
    Content,
    Expr,
    References,
    Slice,
    Theorem,
    axiom_closure,
    axiom_consequences,
    book_claims,
    cell_json,
    chain_resolvent,
    consistency_covered,
    established_conditions,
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
    no_collection,
    space_row,
    validate_content,
    weakest,
)
from .yaml_load import safe_load_yaml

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


def _implications_on(c: Content, props: set[str], zfc: bool) -> list[Theorem]:
    cache = c.__dict__.get("_uncond_imp_cache")
    n_thm = len(c.theorems)
    if cache is None or cache[0] != n_thm:
        zfc_imps: list[tuple[Theorem, frozenset[str]]] = []
        non_zfc_imps: list[tuple[Theorem, frozenset[str]]] = []
        for t in c.theorems.values():
            if t.kind != "implication" or t.conditions:
                continue
            ps = [p for p, _ in t.hypotheses]
            if t.conclusion is not None:
                ps.append(t.conclusion[0])
            entry = (t, frozenset(ps))
            if not t.axioms:
                zfc_imps.append(entry)
            else:
                non_zfc_imps.append(entry)
        cache = (n_thm, zfc_imps, non_zfc_imps)
        c.__dict__["_uncond_imp_cache"] = cache
    pool = cache[1] if zfc else cache[2]
    return [t for t, ps in pool if ps <= props]


def slice_theorems(c: Content, s: Slice, zfc: bool = True) -> list[Theorem]:
    """Unconditional implications all of whose properties are in the slice (ZFC ones, or the
    others). Theorems with side conditions are not clauses about every space, so they are never
    part of a slice's basis."""
    return _implications_on(c, set(s.properties), zfc)


_VIOLATES_MASKS: dict[tuple[int, tuple[str, ...]], tuple[Any, int, int]] = {}


def violates(t: Theorem | StudyClause, s: Slice, row: int) -> bool:
    props = s.properties
    if type(props) is not tuple:
        props = tuple(props)
    key = (id(t), props)
    hit = _VIOLATES_MASKS.get(key)
    if hit is None or hit[0] is not t:
        idx = {p: i for i, p in enumerate(props)}
        mask = 0
        want = 0
        for p, v in t.forbidden():
            bit = 1 << idx[p]
            mask |= bit
            if v:
                want |= bit
        if len(_VIOLATES_MASKS) >= 16384:
            _VIOLATES_MASKS.clear()
        _VIOLATES_MASKS[key] = (t, mask, want)
        return (row & mask) == want
    return (row & hit[1]) == hit[2]


@dataclass(frozen=True)
class StudyClause:
    """A clause of a slice's basis: a single implication among the slice's properties, or a chain
    of implications (the slice's ``chains``) whose resolvent is over the slice's properties.
    ``literals`` is the assignment it rules out; ``status`` the weakest status of its theorems;
    ``axioms`` and ``pibase`` (π-Base citations) the unions over its theorems. ``order`` lists the
    clause's properties in reading order: for one implication, its hypotheses in content order and
    then its conclusion; for a chain, the order of first appearance along the chain (each theorem's
    hypotheses in content order, then its conclusion), keeping only the resolvent's properties.
    The Lean slice data lists a clause's hypotheses in this order."""

    theorems: tuple[str, ...]
    literals: frozenset[tuple[str, bool]]
    axioms: tuple[str, ...] = ()
    status: str = "lean"
    pibase: tuple[str, ...] = ()
    order: tuple[str, ...] = ()

    @property
    def id(self) -> str:
        """The key: the theorem id, or the chain's theorem ids joined by ``--``."""
        return "--".join(self.theorems)

    key = id

    @property
    def chain(self) -> bool:
        return len(self.theorems) > 1

    @property
    def zfc(self) -> bool:
        return not self.axioms

    def forbidden(self) -> frozenset[tuple[str, bool]]:
        return self.literals

    def properties(self) -> set[str]:
        return {p for p, _ in self.literals}


def _clause_of(c: Content, ids: Sequence[str], literals: frozenset) -> StudyClause:
    ts = [c.theorems[i] for i in ids]
    axioms = tuple(ts[0].axioms) if len(ts) == 1 else tuple(sorted({a for t in ts for a in t.axioms}))
    props = {p for p, _ in literals}
    seen = [p for t in ts for p in [q for q, _ in t.hypotheses] + ([t.conclusion[0]] if t.conclusion else [])]
    order = tuple(dict.fromkeys(p for p in seen if p in props))
    return StudyClause(tuple(ids), literals, axioms,
                       weakest(t.status for t in ts),
                       tuple(dict.fromkeys(x for t in ts for x in (t.cross_ids.get("pi-base") or []))),
                       order)


def slice_chains(c: Content, s: Slice) -> list[StudyClause]:
    """The slice's valid chains as clauses (an invalid chain is reported by the validator and left
    out here)."""
    props = set(s.properties)
    out = []
    for ch in s.chains:
        try:
            lits = chain_resolvent(c, ch)
        except ValueError:
            continue
        if {p for p, _ in lits} <= props:
            out.append(_clause_of(c, ch, lits))
    return out


def study_clauses(c: Content, s: Slice, zfc: bool = True) -> list[StudyClause]:
    """The slice's basis, in :func:`decide`'s priority order (fewest literals, then key): its
    single implications (:func:`slice_theorems`) and its chains, ZFC ones or (``zfc=False``) those
    needing axioms. Sparse studies also specialise conditional implications to
    their ambient hypotheses. The ZFC projection already includes those hypotheses."""
    ambient = set(s.ambient) if s.sparse is not None and not zfc else set()
    out = []
    for t in _implications_on(c, set(s.properties) | ambient, zfc):
        literals = t.forbidden()
        if ambient:
            # All ambient properties hold. A forbidden assignment requiring
            # one of them to fail can never occur in this study.
            if any(p in ambient and not v for p, v in literals):
                continue
            literals = frozenset((p, v) for p, v in literals if p not in ambient)
        out.append(_clause_of(c, (t.id,), literals))
    out += [x for x in slice_chains(c, s) if x.zfc == zfc]
    return sorted(out, key=lambda x: (len(x.literals), x.id))


def study_clause(c: Content, s: Slice, key: str) -> StudyClause | None:
    """The clause of the slice's basis (ZFC or not) with this key."""
    return next((x for zfc in (True, False) for x in study_clauses(c, s, zfc) if x.id == key), None)


def clause_theorems(c: Content, s: Slice) -> list[Theorem]:
    """Every theorem of the slice's basis: its implications and the steps of its chains."""
    ids = dict.fromkeys(t for zfc in (True, False) for x in study_clauses(c, s, zfc) for t in x.theorems)
    return [c.theorems[t] for t in ids]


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
    """``theorem`` is the key of the clause: a theorem id, or a chain's ids joined by ``--``."""

    theorem: str
    axioms: tuple[str, ...] = ()
    kind: str = "refuted"
    #: A sparse coverage theorem, rather than a content implication/chain.
    certificate: str | None = None

    @property
    def theorems(self) -> tuple[str, ...]:
        """The theorems of the clause, in order (one, or the steps of a chain)."""
        return () if self.certificate is not None else tuple(self.theorem.split("--"))


@dataclass(frozen=True)
class SolutionExpression:
    """A space obtained existentially, without choosing a canonical carrier."""
    study: str
    recipe: str

    @property
    def problem_id(self):
        from .catalogue_recipes import solution_id
        return solution_id(self.recipe)


@dataclass(frozen=True)
class Witness:
    expression: Expr | SolutionExpression
    requires: tuple[str, ...] = ()
    kind: str = "witness"


@dataclass(frozen=True)
class Independent:
    """Realisable under one extension of ZFC, refutable under another (consistency is cited)."""

    witness: Witness
    refutation: Refuted
    kind: str = "independent"


@dataclass(frozen=True)
class Open:
    """Set aside: no clause refutes the row and no sum of base spaces realises it, and a recorded
    open problem (``problem``) asks about a combination the row contains. No claim either way."""

    problem: str
    kind: str = "open"


@dataclass(frozen=True)
class Unresolved:
    reason: str
    kind: str = "unresolved"


Result = Refuted | Witness | Independent | Open | Unresolved


def _minimal(ts: Iterable[Theorem]) -> Theorem | None:
    return min(ts, key=lambda t: (len(t.forbidden()), t.id), default=None)


def combination_of(spaces: Sequence[str], operator: str = "sum") -> Expr:
    """The spaces combined from the left by a binary operator: ``op(op(a, b), c)``."""
    e: Expr = spaces[0]
    for b in spaces[1:]:
        e = (operator, (e, b))
    return e


def sum_of(spaces: Sequence[str]) -> Expr:
    return combination_of(spaces, "sum")


def witness_of(s: Slice, spaces: Sequence[str]) -> Expr:
    """The witness built from the spaces as the slice combines them (its ``combine``: the disjoint
    sum, or for a product study the product)."""
    return combination_of(spaces, s.combine)


def _decide_with_context(
    c: Content,
    s: Slice,
    row: int,
    *,
    zfc_clauses: Sequence[StudyClause],
    cond_clauses: Sequence[StudyClause],
    rows: dict[str, int | None],
    reqs: dict[str, tuple[str, ...]],
    problems: Sequence[tuple[str, tuple[tuple[str, bool], ...]]],
    prop_idx: dict[str, int],
) -> Result:
    n = len(s.properties)
    top = (1 << n) - 1
    t = _minimal(x for x in zfc_clauses if violates(x, s, row))
    if t is not None:
        return Refuted(t.id)
    if row == top:
        return Witness(s.top_space, reqs[s.top_space])

    def witness(spaces: Iterable[str]) -> Witness | None:
        above = [b for b in spaces if b != s.top_space and rows[b] is not None and rows[b] & row == row]
        meet = top
        for b in above:
            meet &= rows[b]
        if not above or meet != row:
            return None
        req = tuple(sorted({a for b in above for a in reqs[b]}))
        return Witness(witness_of(s, above), req)

    w = witness(b for b in s.base_spaces if not reqs[b])
    if w is not None:
        return w
    cond_t = _minimal(x for x in cond_clauses if violates(x, s, row))
    cond_w = witness(s.base_spaces)
    if cond_t is not None and cond_w is not None:
        return Independent(cond_w, Refuted(cond_t.id, cond_t.axioms))
    probs = [
        (pid, cl)
        for pid, cl in problems
        if all(bool((row >> prop_idx[p]) & 1) == v for p, v in cl)
    ]
    if probs:
        return Open(probs[0][0])
    return Unresolved("no implication refutes the row and no sum of base spaces realises it")


def decide_all(c: Content, s: Slice) -> list[Result]:
    """Decide every row of a dense slice, precomputing clauses, base rows, requirements and open problems once."""
    n = len(s.properties)
    zfc_clauses = study_clauses(c, s, zfc=True)
    cond_clauses = study_clauses(c, s, zfc=False)
    rows = base_rows(c, s)
    reqs = {b: tuple(space_requirements(c, b)) for b in (*s.base_spaces, s.top_space)}
    problems = slice_problems(c, s)
    prop_idx = {p: i for i, p in enumerate(s.properties)}
    return [
        _decide_with_context(
            c, s, r,
            zfc_clauses=zfc_clauses,
            cond_clauses=cond_clauses,
            rows=rows,
            reqs=reqs,
            problems=problems,
            prop_idx=prop_idx,
        )
        for r in range(1 << n)
    ]


def decide(c: Content, s: Slice, row: int) -> Result:
    if s.sparse is not None:
        from .sparse_studies import decide_sparse
        return decide_sparse(c, s, row)
    n = len(s.properties)
    top = (1 << n) - 1
    t = _minimal(x for x in study_clauses(c, s) if violates(x, s, row))
    if t is not None:
        return Refuted(t.id)
    if row == top:
        return Witness(s.top_space, tuple(space_requirements(c, s.top_space)))
    rows = base_rows(c, s)

    def witness(spaces: Iterable[str]) -> Witness | None:
        above = [b for b in spaces if b != s.top_space and rows[b] is not None and rows[b] & row == row]
        meet = top
        for b in above:
            meet &= rows[b]
        if not above or meet != row:
            return None
        req = tuple(sorted({a for b in above for a in space_requirements(c, b)}))
        return Witness(witness_of(s, above), req)

    w = witness(b for b in s.base_spaces if not space_requirements(c, b))
    if w is not None:
        return w
    cond_t = _minimal(x for x in study_clauses(c, s, zfc=False) if violates(x, s, row))
    cond_w = witness(s.base_spaces)
    if cond_t is not None and cond_w is not None:
        return Independent(cond_w, Refuted(cond_t.id, cond_t.axioms))
    probs = row_problems(c, s, row)
    if probs:
        return Open(probs[0][0])
    return Unresolved("no implication refutes the row and no sum of base spaces realises it")


def slice_problems(c: Content, s: Slice) -> list[tuple[str, tuple[tuple[str, bool], ...]]]:
    """The combinations that open problems ask about for this slice, as (problem id, literals in
    slice order): every combination over the slice's properties of each problem with status
    ``open`` that lists the slice among its ``studies``, by problem id."""
    idx = {p: i for i, p in enumerate(s.properties)}
    out = []
    for pid in sorted(c.open_problems):
        pr = c.open_problems[pid]
        if pr.status != "open" or s.id not in pr.studies:
            continue
        for cl in pr.combinations:
            if all(p in idx for p, _ in cl):
                out.append((pid, tuple(sorted(cl, key=lambda lit: idx[lit[0]]))))
    return out


def row_problems(c: Content, s: Slice, row: int) -> list[tuple[str, tuple[tuple[str, bool], ...]]]:
    """The entries of :func:`slice_problems` whose combination the row contains."""
    idx = {p: i for i, p in enumerate(s.properties)}
    return [(pid, cl) for pid, cl in slice_problems(c, s) if all(bool(row >> idx[p] & 1) == v for p, v in cl)]


# ---------------------------------------------------------------------------
# Computed views for presenting a slice (additive helpers; decide above is unchanged)


@dataclass(frozen=True)
class ImpossibleCombination:
    """A minimal impossible combination: a partial assignment ``literals`` ((property, value) in
    slice order) that no space has, with the theorems that rule it out, in the order a reader
    follows them: one implication of the slice's basis, or a chain of theorems through properties
    outside the slice (e.g. first countable => Fréchet-Urysohn => sequential, then sequential and
    countably compact => sequentially compact; the slice's ``chains``). ``axioms``: beyond ZFC
    (empty for the ZFC basis)."""

    literals: tuple[tuple[str, bool], ...]
    theorems: tuple[str, ...]
    axioms: tuple[str, ...] = ()

    @property
    def key(self) -> str:
        """A stable identifier (for anchors): the theorem ids joined by ``--``."""
        return "--".join(self.theorems)

    def violated_by(self, s: Slice, row: int) -> bool:
        # (asked of every row of a study for every combination: the literals are kept as the bits
        # of the row they fix, for the tuple of properties they were last asked over)
        properties = s.properties
        over = self.__dict__.get("_over")
        if over is not None and over[0] is properties:
            return row & over[1] == over[2]
        idx = {p: i for i, p in enumerate(properties)}
        if type(properties) is tuple and all(p in idx and type(v) is bool for p, v in self.literals):
            mask = want = 0
            for p, v in self.literals:
                bit = 1 << idx[p]
                if mask & bit and bool(want & bit) != v:
                    mask, want = 0, -1  # a property both ways: no row has it
                    break
                mask |= bit
                if v:
                    want |= bit
            self.__dict__["_over"] = (properties, mask, want)
            return row & mask == want
        return all(bool(row >> idx[p] & 1) == v for p, v in self.literals)


def impossible_combinations(c: Content, s: Slice, zfc: bool = True) -> list[ImpossibleCombination]:
    """The minimal impossible combinations that together rule out every impossible row: one per
    clause of the slice's basis (:func:`study_clauses`: single implications, and chains with their
    theorems in order; ZFC ones, or with ``zfc=False`` those needing axioms), as the partial
    assignment it forbids, in :func:`decide`'s priority order (fewest literals, then key), so that
    the first one a row violates is the clause :func:`decide` cites."""
    idx = {p: i for i, p in enumerate(s.properties)}
    return [ImpossibleCombination(tuple(sorted(x.literals, key=lambda lit: idx[lit[0]])), x.theorems, x.axioms)
            for x in study_clauses(c, s, zfc)]


def _rows_over(c: Content, s: Slice, spaces: Iterable[str], axioms: Iterable[str] = ()) -> dict[str, int | None]:
    """Each space's row over the slice under the given axiom literals (None if not determined)."""
    spaces = list(spaces)
    if not axioms and len(spaces) >= 16:
        from .content import prefetch_space_rows
        prefetch_space_rows(c, spaces)
    ambient = s.ambient
    props = s.properties
    all_props = (*ambient, *props)
    n_amb = len(ambient)
    out: dict[str, int | None] = {}
    if len(props) <= 64 and len(spaces) >= 16:
        try:
            from . import _query as _q
            row_bits_batch = getattr(_q, "row_bits_batch", None)
        except Exception:
            row_bits_batch = None
        if row_bits_batch is not None:
            native_spaces: list[str] = []
            native_results: list[Any] = []
            prop_index_id: int | None = None
            prop_idxs: list[int | None] | None = None
            amb_idxs: list[int | None] | None = None
            fallback: list[tuple[str, Any]] = []
            for b in spaces:
                r = space_row(c, b, axioms)
                state = r.__dict__
                if "derivations" not in state and "_native" in state:
                    _, result, pidx, _ = state["_native"]
                    pid_id = id(pidx)
                    if prop_index_id is None:
                        p_is = [pidx.get(p) for p in props]
                        a_is = [pidx.get(p) for p in ambient]
                        if all(x is not None for x in p_is) and all(x is not None for x in a_is):
                            prop_index_id = pid_id
                            prop_idxs = p_is
                            amb_idxs = a_is
                            native_spaces.append(b)
                            native_results.append(result)
                            continue
                    elif pid_id == prop_index_id:
                        native_spaces.append(b)
                        native_results.append(result)
                        continue
                fallback.append((b, r))
            if native_results and prop_idxs is not None and amb_idxs is not None:
                bits_list = row_bits_batch(native_results, prop_idxs, amb_idxs)
                for b, val in zip(native_spaces, bits_list):
                    out[b] = val
                for b, r in fallback:
                    known = r.known_each(all_props)
                    if n_amb and any(k is None or k[0] is not True for k in known[:n_amb]):
                        out[b] = None
                        continue
                    pknown = known[n_amb:]
                    if any(k is None for k in pknown):
                        out[b] = None
                    else:
                        out[b] = sum(1 << i for i, k in enumerate(pknown) if k[0])
                return out
    for b in spaces:
        r = space_row(c, b, axioms)
        known = r.known_each(all_props)
        # Ambient properties are outside the bit string. A matching string
        # alone cannot witness a question about spaces in the ambient class.
        if n_amb and any(k is None or k[0] is not True for k in known[:n_amb]):
            out[b] = None
            continue
        pknown = known[n_amb:]
        if any(k is None for k in pknown):
            out[b] = None
        else:
            out[b] = sum(1 << i for i, k in enumerate(pknown) if k[0])
    return out


def sum_witness(c: Content, s: Slice, row: int, spaces: Iterable[str], axioms: Iterable[str] | None = None) -> Witness | None:
    """:func:`decide`'s step 3 over the given spaces: the sum of those (other than the top space)
    whose rows lie above ``row``, when their AND is exactly ``row``; else None. With ``axioms``
    (axiom literals), the rows are derived under them and only spaces whose ``requires`` they
    include are used; the witness then requires ``axioms`` (else: the base rows in ZFC, and the
    union of the spaces' ``requires``)."""
    n = len(s.properties)
    top = (1 << n) - 1
    spaces = list(spaces)
    if axioms is None:
        rows = base_rows(c, s)
        rows.update(_rows_over(c, s, [b for b in spaces if b not in rows]))
    else:
        allowed = set(axioms)
        spaces = [b for b in spaces if set(space_requirements(c, b)) <= allowed]
        rows = _rows_over(c, s, spaces, sorted(allowed))
    above = [b for b in spaces if b != s.top_space and rows[b] is not None and rows[b] & row == row]
    meet = top
    for b in above:
        meet &= rows[b]
    if not above or meet != row:
        return None
    if axioms is None:
        return Witness(witness_of(s, above), tuple(sorted({a for b in above for a in space_requirements(c, b)})))
    return Witness(witness_of(s, above), tuple(axioms))


def conditional_results(c: Content, s: Slice, row: int) -> tuple[Witness | None, Refuted | None]:
    """What is known about a row beyond ZFC: a witness needing axioms, and the first clause needing
    axioms that the row violates. For an unresolved or open row at most one of them exists (both
    would make it independent).

    The witness is, first, a sum of base spaces including those needing axioms (only if it needs
    some). Failing that, for a row an open problem asks about (:func:`row_problems`): a sum of base
    and ``conditional_spaces`` whose rows are derived under one axiom literal of the problem's
    ``axioms`` together with what Lean-verified axiom implications derive from it
    (:func:`~topology_by_example.content.axiom_consequences`): a single one of those spaces whose
    row is exactly the row if there is one (conditional spaces first), else the canonical sum. Its
    ``requires`` is that literal.
    Of several such literals the weakest is preferred (one that no other found literal implies),
    then the problem's order."""
    if s.sparse is not None:
        from .sparse_studies import conditional_witnesses
        witnesses = conditional_witnesses(c, s).get(row, [])
        t = _minimal(x for x in study_clauses(c, s, zfc=False) if x.status == "lean" and violates(x, s, row))
        return (witnesses[0] if witnesses else None), (Refuted(t.id, t.axioms) if t is not None else None)
    w = sum_witness(c, s, row, s.base_spaces)
    if w is not None and not w.requires:
        w = None
    if w is None:
        w = _problem_witness(c, s, row)
    t = _minimal(x for x in study_clauses(c, s, zfc=False) if violates(x, s, row))
    return w, (None if t is None else Refuted(t.id, t.axioms))


def _problem_witness(c: Content, s: Slice, row: int) -> Witness | None:
    found: dict[str, tuple[Witness, set[str]]] = {}
    for pid, _ in row_problems(c, s, row):
        for lit in c.open_problems[pid].axioms:
            if lit in found:
                continue
            ctx = axiom_consequences(c, lit)
            # a single space with exactly the row reads best; otherwise the canonical sum
            w = next((x for b in list(s.conditional_spaces) + list(s.base_spaces)
                      if (x := sum_witness(c, s, row, [b], sorted(ctx))) is not None), None)
            if w is None:
                w = sum_witness(c, s, row, list(s.base_spaces) + list(s.conditional_spaces), sorted(ctx))
            if w is not None:
                found[lit] = (Witness(w.expression, (lit,)), ctx)
    for lit, (w, ctx) in found.items():
        if not any(other != lit and other in ctx for other in found):
            return w
    return next((w for w, _ in found.values()), None)


#: How :func:`pretty` writes a witness combining spaces by each operator (associative ones).
PRETTY_INFIX = {"sum": " + ", "product": " × "}


def pretty(e: Expr | SolutionExpression) -> str:
    """A sum of spaces as ``a + b + c``, a product as ``a × b × c``; anything else as
    :func:`expr_str`."""
    if isinstance(e, SolutionExpression):
        return f"the witness for {e.problem_id}" if e.problem_id else e.recipe
    if isinstance(e, tuple) and e[0] in PRETTY_INFIX and all(isinstance(a, str) or a[0] == e[0] for a in e[1]):
        return PRETTY_INFIX[e[0]].join(pretty(a) for a in e[1])
    return expr_str(e)


def result_json(r: Result) -> dict:
    if isinstance(r, Refuted):
        out = {"kind": r.kind, "theorem": r.theorem, "axioms": list(r.axioms)}
        if r.certificate is not None:
            out["certificate"] = r.certificate
        if len(r.theorems) > 1:
            out["theorems"] = list(r.theorems)
        return out
    if isinstance(r, Witness):
        if isinstance(r.expression, SolutionExpression):
            expression = ({"solution": r.expression.problem_id} if r.expression.problem_id
                          else {"recipe": r.expression.recipe})
        else:
            expression = expr_json(r.expression)
        return {"kind": r.kind, "expression": expression, "text": pretty(r.expression),
                "requires": list(r.requires)}
    if isinstance(r, Independent):
        return {"kind": r.kind, "witness": result_json(r.witness), "refutation": result_json(r.refutation)}
    if isinstance(r, Open):
        return {"kind": r.kind, "problem": r.problem}
    return {"kind": r.kind, "reason": r.reason}


def result_text(c: Content, r: Result) -> str:
    if isinstance(r, Refuted):
        if r.certificate is not None:
            if r.theorem == "SAT":
                return f"excluded by the SAT projection for {r.certificate}"
            return f"refuted by the candidate coverage theorem of {r.certificate} ({r.theorem})"
        if len(r.theorems) > 1:
            return "refuted by the chain " + " -> ".join(f"{t} ({c.theorems[t].name})" for t in r.theorems)
        t = c.theorems[r.theorem]
        return f"refuted by {t.id} ({t.name})"
    if isinstance(r, Witness):
        return "witness " + pretty(r.expression) + (f" [requires {', '.join(r.requires)}]" if r.requires else "")
    if isinstance(r, Independent):
        return f"independent: {result_text(c, r.witness)}; {result_text(c, r.refutation)} under {', '.join(r.refutation.axioms)}"
    if isinstance(r, Open):
        return f"open: asked by the problem {r.problem}"
    return f"UNRESOLVED: {r.reason}"


# ---------------------------------------------------------------------------
# The slice check


def consistent_rows(c: Content, s: Slice) -> list[int]:
    """The rows that no ZFC clause of the slice (implication or chain) rules out."""
    if s.sparse is not None:
        return sorted(s.sparse.candidates)
    ts = study_clauses(c, s)
    return [r for r in range(1 << len(s.properties)) if not any(violates(t, s, r) for t in ts)]


def open_rows(report: SliceReport) -> list[int]:
    """The rows a slice check found open (set aside because of a recorded open problem)."""
    return [r for r, x in report.results.items() if isinstance(x, Open)]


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


def check_slice(
    c: Content,
    s: Slice,
    *,
    digest: str | None = None,
    prefetched: dict | None = None,
    catalogue=None,
    prechecked_problems: list[str] | None = None,
) -> SliceReport:
    """Check a study. ``digest``, for a sparse study: ``sparse_studies.input_digest`` of ``c``,
    when the caller has it (checking several studies of a content it does not change meanwhile);
    hashing the content is otherwise most of the check of a small study."""
    with no_collection():  # (the rows of the examples are made and kept: see its docstring)
        return _check_slice(c, s, digest, prefetched=prefetched, catalogue=catalogue,
                            prechecked_problems=prechecked_problems)


def _check_slice(
    c: Content,
    s: Slice,
    digest: str | None,
    *,
    prefetched: dict | None = None,
    catalogue=None,
    prechecked_problems: list[str] | None = None,
) -> SliceReport:
    if s.sparse is not None:
        from .sparse_studies import check_sparse
        return check_sparse(
            c,
            s,
            digest=digest,
            catalogue=catalogue,
            prefetched=prefetched,
            prechecked_problems=prechecked_problems,
        )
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
    rep.problems += _combine_problems(c, s)
    clauses ={x.id: x for zfc in (True, False) for x in study_clauses(c, s, zfc)}
    for r, res in enumerate(decide_all(c, s)):
        rep.results[r] = res
        rs = row_str(r, n)
        if isinstance(res, Unresolved):
            rep.problems.append(f"{rs}: {res.reason}")
        elif isinstance(res, Open):
            pass  # set aside; see the checks on open rows below
        elif isinstance(res, Refuted):
            if not violates(clauses[res.theorem], s, r):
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
            if not violates(clauses[res.refutation.theorem], s, r):
                rep.problems.append(f"{rs}: {res.refutation.theorem} does not refute it")
    cons = consistent_rows(c, s)
    opened = set(open_rows(rep))
    rest = [r for r in cons if r not in opened]
    if opened and s.combine != "sum":
        rep.problems.append(f"a study combining its witnesses by {s.combine!r} with open combinations is not supported "
                            f"(open: {', '.join(row_str(r, n) for r in sorted(opened))})")
    rep.problems += _open_problems(c, s, rep, opened)
    rep.problems += _conditional_problems(c, s, sorted(opened))
    pair = _and_failure(rest)
    if pair is not None:
        a, b = pair
        rep.problems.append(f"the consistent rows other than the open ones are not closed under AND: "
                            f"{row_str(a, n)} and {row_str(b, n)} meet in {row_str(a & b, n)}")
    expected = set(meet_irreducibles(rest, n)) | {top}
    have: dict[int, list[str]] = {}
    for b, r in rows.items():
        if r is not None and not space_requirements(c, b):
            have.setdefault(r, []).append(b)
    rep.problems += theory_projection_problems(c, s)
    for r, bs in sorted(have.items()):
        if len(bs) > 1:
            rep.problems.append(f"redundant base spaces with the same row {row_str(r, n)}: {', '.join(bs)}")
        if r not in expected:
            rep.problems.append(f"redundant base space(s) {', '.join(bs)}: row {row_str(r, n)} is not meet-irreducible")
    for r in sorted(expected - set(have)):
        rep.problems.append(f"no base space for the meet-irreducible row {row_str(r, n)}")
    # redundant clauses (implied by the others over the slice)
    ts = study_clauses(c, s)
    if ts:
        pidx = {p: i for i, p in enumerate(s.properties)}
        n_rows = 1 << n
        # Track, per row r in 0..n_rows-1, how many clauses violate r:
        # 0 = none, >=1 = index+1 of the unique violator, -1 = >=2 violators.
        # A clause i is redundant iff no row has owner[r] == i + 1.
        owner = bytearray(n_rows) if len(ts) < 254 else [0] * n_rows
        multi = 255 if len(ts) < 254 else -1
        for i, t in enumerate(ts):
            mask = 0
            want = 0
            for p, v in t.forbidden():
                bit = 1 << pidx[p]
                mask |= bit
                if v:
                    want |= bit
            tag = i + 1
            # Iterate only over rows matching (r & mask) == want by enumerating submasks of free bits
            free = ((n_rows - 1) ^ mask)
            sub = free
            while True:
                r = want | sub
                cur = owner[r]
                if cur == 0:
                    owner[r] = tag
                elif cur != tag:
                    owner[r] = multi
                if sub == 0:
                    break
                sub = (sub - 1) & free
        unique_owners = set(owner)
        for i, t in enumerate(ts):
            if (i + 1) not in unique_owners:
                what = "chain" if t.chain else "implication"
                rep.notes.append(f"{what} {t.id} is implied by the others over the slice")
    return rep


def _combine_problems(c: Content, s: Slice) -> list[str]:
    """A product study's witnesses are products of its basic examples, and the product transfer
    theorems give the properties of a product only for nonempty factors: every base space (the top
    space included) must be established as nonempty, recorded on the space or derived from its
    construction (:func:`~topology_by_example.content.established_conditions`). Nested products are
    then nonempty too, by the same derivation."""
    if s.combine != "product":
        return []
    return [f"base space {b}: the witnesses of a product study are products of its basic examples, whose properties "
            f"the product theorems give only for nonempty factors; record that {b} is nonempty (conditions: "
            f"[{{condition: {NONEMPTY}, status: ...}}] on the space)"
            for b in s.base_spaces if b in c.spaces and NONEMPTY not in established_conditions(c, b)]


def _and_failure(rows: Sequence[int]) -> tuple[int, int] | None:
    """Two of the rows whose AND is not among them, or None if the rows are closed under AND."""
    present = set(rows)
    for a in rows:
        for b in rows:
            if a < b and a & b not in present:
                return a, b
    return None


def _open_problems(c: Content, s: Slice, rep: SliceReport, opened: set[int]) -> list[str]:
    """Checks on the combinations open problems ask about for the slice: each must still be open
    here (some row containing it is open and none is realised: otherwise the problem is settled and
    its record must be updated; an independent row settles only that row, since a space with the
    combination may still have another of its rows), and no space of the content, nor a sum of
    the base and conditional spaces, realises an open row in ZFC."""
    n = len(s.properties)
    idx = {p: i for i, p in enumerate(s.properties)}
    out = []
    for pid, cl in slice_problems(c, s):
        lits = ", ".join(literal_str(x) for x in cl)
        mask = sum(1 << idx[p] for p, _ in cl)
        want = sum(1 << idx[p] for p, v in cl if v)
        rows = [r for r in (rep.results if s.sparse is not None else range(1 << n))
                if (r & mask) == want]
        settled = [r for r in rows if isinstance(rep.results[r], Witness)]
        for r in settled:
            out.append(f"{row_str(r, n)}: {rep.results[r].kind}, but it has the combination {lits} that the open "
                       f"problem {pid} asks about: the problem is settled for this slice; update its record")
        if not settled and not any(r in opened for r in rows):
            out.append(f"the open problem {pid} asks about {lits}, which the slice's clauses rule out: the problem "
                       "is settled for this slice; update its record")
    if not opened:
        return out
    zfc_rows = _rows_over(c, s, [x for x in c.spaces if not space_requirements(c, x)])
    for x, r in zfc_rows.items():
        if r in opened:
            out.append(f"{row_str(r, n)}: open, but the space {x} has it: the problem is settled; update its record")
    if s.sparse is not None:
        return out
    spaces = [b for b in list(s.base_spaces) + list(s.conditional_spaces) if not space_requirements(c, b)]
    for r in sorted(opened):
        w = sum_witness(c, s, r, spaces)
        if w is not None and expr_str(w.expression) not in zfc_rows:
            out.append(f"{row_str(r, n)}: open, but {pretty(w.expression)} has it: the problem is settled; update "
                       "its record")
    return out


def conditional_witness(c: Content, s: Slice, row: int, axioms: Iterable[str]) -> Witness | None:
    """A witness for ``row`` under the axiom literals (and what Lean-verified axiom implications
    derive from them), from the base and conditional spaces: a single space with exactly the row if
    there is one (conditional spaces first), else the canonical sum."""
    ctx = sorted(axiom_closure(c, axioms))
    spaces = list(s.conditional_spaces) + list(s.base_spaces)
    w = next((x for b in spaces if (x := sum_witness(c, s, row, [b], ctx)) is not None), None)
    if w is None:
        w = sum_witness(c, s, row, list(s.base_spaces) + list(s.conditional_spaces), ctx)
    return None if w is None else Witness(w.expression, tuple(axioms))


def except_rows(s: Slice, cr: ConditionalResult, rows: Iterable[int]) -> list[int]:
    """The rows (of those given: the slice's open rows) that a conditional result leaves out: those
    containing one of its ``except`` combinations."""
    idx = {p: i for i, p in enumerate(s.properties)}
    return [r for r in rows
            if any(all(bool(r >> idx[p] & 1) == v for p, v in cl) for cl in cr.except_combinations)]


def conditional_unsettled(c: Content, s: Slice, cr: ConditionalResult, opened: Iterable[int]) -> list[int]:
    """The open rows that no base or conditional space (nor a sum of them) realises under the
    conditional result's axioms (:func:`conditional_witness`): what its ``except`` must leave out."""
    return [r for r in opened if conditional_witness(c, s, r, cr.axioms) is None]


def _conditional_problems(c: Content, s: Slice, opened: Sequence[int]) -> list[str]:
    """Each conditional result of the slice (completeness under axioms) must be backed by the
    content: the slice has open rows (otherwise completeness holds outright), and each open row is
    realised, under those axioms, by the base and conditional spaces, except exactly the open rows
    its ``except`` combinations leave out (each of which must contain some open row, and which must
    not be all of them)."""
    n = len(s.properties)
    out = []
    for cr in s.conditional:
        what = f"conditional result under {', '.join(cr.axioms)}"
        if not opened:
            out.append(f"{what}: the slice has no open rows, so its completeness needs no axioms")
            continue
        missing = conditional_unsettled(c, s, cr, opened)
        stated = except_rows(s, cr, opened)
        for cl in cr.except_combinations:
            if not except_rows(s, ConditionalResult(cr.axioms, cr.completeness, None, (cl,)), opened):
                out.append(f"{what}: the 'except' combination {', '.join(literal_str(x) for x in cl)} is contained "
                           "in none of the open rows")
        if cr.except_combinations and set(stated) == set(opened):
            out.append(f"{what}: 'except' leaves out every open row, so the result says nothing beyond ZFC")
        for r in missing:
            if r not in stated:
                out.append(f"{what}: no base or conditional space shows that the open row {row_str(r, n)} occurs "
                           "under these axioms" + (", and 'except' does not leave it out" if cr.except_combinations
                                                   else ""))
        for r in stated:
            if r not in missing:
                w = conditional_witness(c, s, r, cr.axioms)
                out.append(f"{what}: 'except' leaves out the open row {row_str(r, n)}, but {pretty(w.expression)} has "
                           "it under these axioms: the exception is exactly the open rows not shown to occur")
    return out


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
    # conditions, which are not properties, so they add no constraint among properties alone. The
    # clauses characterisations induce are theorems about every space and are included.
    from .content import induced_implications

    implications = [t for t in c.theorems.values() if t.kind == "implication" and t.zfc and t.unconditional]
    implications += [t for t in induced_implications(c) if t.zfc and t.unconditional]
    if all(t.properties() <= set(s.properties) for t in implications):
        return []

    # Fast exact check via Rust Projector: when every row allowed by the slice's implications is
    # also in the full theory's projection (the passing case), no prime-implicant clause synthesis
    # is needed. On any discrepancy, fall through to ``enumerate.project`` to report the exact
    # minimal forbidding clauses and theorem ids.
    from .sparse_studies import _NATIVE_PROJECTOR, _PROJECTION_BUDGET, word as _sparse_word
    if _NATIVE_PROJECTOR is not None:
        cache = c.__dict__.get("_theory_proj_cache")
        key = (len(implications), len(c.properties))
        if cache is None or cache[0] != key:
            pvar = {p: i for i, p in enumerate(c.properties, 1)}
            clauses = []
            for t in implications:
                cl = [-(pvar.setdefault(p, len(pvar) + 1)) if v else pvar.setdefault(p, len(pvar) + 1)
                      for p, v in t.hypotheses]
                if t.conclusion is not None:
                    p, v = t.conclusion
                    cl.append(pvar.setdefault(p, len(pvar) + 1) if v else -(pvar.setdefault(p, len(pvar) + 1)))
                clauses.append(cl)
            try:
                proj_native = _NATIVE_PROJECTOR(len(pvar), clauses)
            except (TypeError, ValueError, OverflowError):
                proj_native = None
            cache = c.__dict__["_theory_proj_cache"] = (key, pvar, proj_native)
        _, pvar, proj_native = cache
        if proj_native is not None:
            coords = [pvar[p] for p in s.properties if p in pvar]
            if len(coords) == n:
                slice_rows = set(consistent_rows(c, s))
                try:
                    found = proj_native.project(coords, [], len(slice_rows) + 1, _PROJECTION_BUDGET)
                except (TypeError, ValueError, OverflowError):
                    found = None
                if isinstance(found, list):
                    projected = {_sparse_word(pat) for pat in found}
                    if not (slice_rows - projected):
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
    citations (which must refute the assignment the implication forbids; for a chain, the union of
    its theorems' citations must refute the assignment the chain forbids). Each a dict {slice,
    source, kind, subject, ours, theirs}.
    Space rows are compared cell by cell in the grid (:func:`source_differences`)."""
    if s.sparse is not None:
        from .sparse_studies import source_crosscheck
        return source_crosscheck(c, s, refs)
    from .enumerate import project
    from .pibase import Atom, refute

    pb = refs.pibase
    n = len(s.properties)
    out: list[dict] = []

    def diff(kind: str, subject: str, ours: Any, theirs: Any) -> None:
        out.append({"slice": s.id, "source": "pi-base", "kind": kind, "subject": subject, "ours": ours, "theirs": theirs})

    lits = [c.properties[p].pibase_literal for p in s.properties]
    if any(x is None for x in lits):
        diff("columns", s.id, "all properties", "some property has no pi-base cross-id")
        return out
    proj = project(pb.theorem_list(), [Atom(q, v) for q, v in lits])
    ours = consistent_rows(c, s)
    if sorted(proj.consistent) != ours:
        only_ours = sorted(set(ours) - set(proj.consistent))
        only_theirs = sorted(set(proj.consistent) - set(ours))
        diff("consistent-rows", s.id, [row_str(r, n) for r in only_ours], [row_str(r, n) for r in only_theirs])
    idx = {p: i for i, p in enumerate(s.properties)}
    our_clauses = {frozenset((idx[p], v) for p, v in t.forbidden()): t.id for t in study_clauses(c, s)}
    their_clauses = {frozenset(cl.literals): cl.theorems for cl in proj.clauses}
    fmt = lambda k: ", ".join(literal_str((s.properties[i], v)) for i, v in sorted(k))  # noqa: E731
    not_ours, not_theirs = unentailed_clauses(list(our_clauses), ours, list(their_clauses), proj.consistent)
    for k in not_ours:
        diff("clause", our_clauses[k], f"forbids {fmt(k)}", None)
    for k in not_theirs:
        diff("clause", fmt(k), None, f"forbids {fmt(k)} by {', '.join(their_clauses[k])}")
    for t in study_clauses(c, s):
        cites = list(t.pibase)
        lits = {c.properties[p].pibase_literal[0]: v == c.properties[p].pibase_literal[1] for p, v in t.forbidden()}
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
    return safe_load_yaml(path.read_text(encoding="utf-8")) or []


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

    from .sparse_studies import sparse_spaces
    for b in (sparse_spaces(c, s) if s.sparse is not None else list(s.base_spaces) + list(s.conditional_spaces)):
        add(b)
    return out


def status_rollup(c: Content, s: Slice, report: SliceReport | None = None, cells: Sequence | None = None) -> dict:
    report = report or check_slice(c, s)
    if s.sparse is not None:
        from .sparse_studies import sparse_status
        return sparse_status(c, s, report)
    props = set(s.properties)
    ops = {c.spaces[x].operator for x in _slice_spaces(c, s) if c.spaces[x].operator} | {s.combine}
    theorems = [t for t in slice_theorems(c, s)] + [
        t for t in clause_theorems(c, s) if t.zfc and not t.properties() <= props] + [
        t for t in c.theorems.values() if t.kind == "transfer" and t.operator in ops and t.properties() <= props
    ]
    from .content import inherited_values

    def asserted(x: str) -> dict:
        """A space's asserted values: its value files, and for a member those it takes from its family."""
        return {**inherited_values(c, x), **c.spaces[x].values}

    def label(x: str, p: str) -> str:
        return f"{x}/{p}"

    values = [(label(x, p), v) for x in _slice_spaces(c, s) for p, v in asserted(x).items() if p in props]
    # Theorems and facts through secondary properties that the slice's spaces depend on.
    used = _supporting(c, s)
    supporting = [c.theorems[t] for t in sorted(used["theorems"])]
    fact_values = [(label(x, p), asserted(x)[p]) for x, p in sorted(used["facts"])]

    def by_status(items) -> dict:
        return {st: sum(1 for i in items if i.status == st) for st in STATUSES}

    kinds = {}
    for k in ("refuted", "witness", "independent", "open", "unresolved"):
        kinds[k] = sum(1 for r in report.results.values() if r.kind == k)
    n = len(s.properties)
    opened = sorted(open_rows(report))
    consistent = sum(1 for x in report.results.values() if not isinstance(x, Refuted))
    conditional = []
    for cr in s.conditional:
        excepted = except_rows(s, cr, opened)
        conditional.append({
            "axioms": list(cr.axioms), "completeness": cr.completeness, "count": cr.count,
            "except_rows": [row_str(r, n) for r in excepted], "except_lean": cr.except_lean,
            # the number of realised rows under the axioms: exactly, or bounds when rows are excepted
            "realised": {"min": consistent - len(excepted), "max": consistent},
        })
    out = {
        "slice": s.id,
        "name": s.name,
        "in_progress": s.in_progress,
        "combine": s.combine,
        "properties": list(s.properties),
        "base_spaces": list(s.base_spaces),
        "spaces": _slice_spaces(c, s),
        "rows": {"total": len(report.results), **kinds},
        "check": {"ok": report.ok, "problems": report.problems, "notes": report.notes},
        "open_problems": sorted({r.problem for r in report.results.values() if isinstance(r, Open)}),
        "theorems": {
            "total": len(theorems),
            "implication": by_status([t for t in theorems if t.kind == "implication"]),
            "transfer": by_status([t for t in theorems if t.kind == "transfer"]),
            "by_status": by_status(theorems),
        },
        "asserted_values": {"total": len(values), "by_status": by_status([v for _, v in values])},
        "supporting_theorems": {"total": len(supporting), "by_status": by_status(supporting)},
        "facts": {"total": len(fact_values), "by_status": by_status([v for _, v in fact_values])},
        "remaining_for_lean": {
            "theorems": sorted(t.id for t in theorems + supporting if t.status != "lean"),
            "values": sorted(k for k, v in values + fact_values if v.status != "lean"),
            "algorithm_correctness": "not formalised" if s.lean is None else "formalised",
        },
        "algorithm": {
            "status": "not formalised" if s.lean is None else "lean",
            "module": None if s.lean is None else s.lean["module"],
            "correctness": None if s.lean is None else s.lean["correctness"],
            "completeness": None if s.lean is None else s.lean["completeness"],
        },
        "conditional": conditional,
    }
    if cells is not None:
        sl_cells = [x for x in cells if x.property in props and x.space in set(out["spaces"])]
        # Keep the established API key for unknown study cells. A problem ID denotes
        # a researched question; None is simply an incomplete profile.
        out["open_cells"] = [{"space": x.space, "property": x.property, "problem": x.problem}
                             for x in sl_cells if x.value == "unknown"]
        out["grid"] = grid_totals(sl_cells)
        out["grid_all"] = grid_totals(cells)
    return out


def _supporting(c: Content, s: Slice) -> dict[str, set]:
    """The theorems outside the slice's own (implications not over the slice's properties, transfer
    theorems about other properties) and the directly proved facts (values of properties outside
    the slice) that the slice's spaces' rows over the slice's properties depend on."""
    props = set(s.properties)
    own = {t.id for t in slice_theorems(c, s)} | {t.id for t in clause_theorems(c, s) if t.zfc} | {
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
    problems = validate_content(c, refs)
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
                f"{totals['flagged']} flagged; unknown cells: {totals['open_explained']} researched open questions, "
                f"{totals['open_unexplained']} currently unknown")
    computed = []
    digest = None  # input_digest(c), for every sparse study
    for s in c.slices.values():
        if s.sparse is not None and digest is None:
            from .sparse_studies import input_digest
            digest = input_digest(c)
        rep = check_slice(c, s, digest=digest)
        kinds = {k: sum(1 for r in rep.results.values() if r.kind == k) for k in ("refuted", "witness", "independent")}
        if any(r.kind == "open" for r in rep.results.values()):
            kinds["open"] = sum(1 for r in rep.results.values() if r.kind == "open")
        count = (f"{len(rep.results)} candidates of {1 << len(s.properties)} assignments" if s.sparse is not None
                 else f"{len(rep.results)} rows")
        info.append(f"slice {s.id}: {count}, {kinds}; check {'passed' if rep.ok else 'FAILED'}")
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
        recorded = c.spaces[args.id].values

        def show(pid: str) -> None:
            d = row.derivations.get(pid)
            v = recorded.get(pid)
            if v is not None and v.value == "independent":
                # as in ``grid``: a value independent of ZFC is recorded, never derived
                print(f"  {pid:28} {'independent':6} {v.status:8} asserted")
            elif d is None:
                problem = f" (problem {v.problem})" if v is not None and v.problem else ""
                print(f"  {pid:28} unknown{problem}")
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
            output = {"slice": s.id, "properties": list(s.properties), "combine": s.combine,
                      "rows": [{"row": row_str(r, n), **result_json(x)} for r, x in rep.results.items()]}
            if s.sparse is not None:
                output.pop("combine")
                output.update(mode="sparse", total_assignments=1 << n,
                              outside_cover=(1 << n) - len(s.sparse.candidates),
                              coverage="SAT" if s.sparse.manifest.get("external_sat") else s.lean and s.lean["coverage"])
            print(json.dumps(output,
                             indent=2, ensure_ascii=False))
        else:
            print("  ".join(f"{chr(97 + i)}={p}" for i, p in enumerate(s.properties)))
            if s.sparse is not None:
                print(f"Sparse candidate table; {(1 << n) - len(s.sparse.candidates)} assignments lie outside the cover.")
            elif s.combine != "sum":
                print(f"witnesses combine the basic examples by {s.combine}")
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

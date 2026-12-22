"""The frontier of the content: every minimal unresolved combination of property values.

A **combination** is a set of literals over the analysed properties (a property or its negation,
each property at most once), e.g. *Lindelöf, metrizable, not separable*. Read as a **clause** it
is the disjunction of the negated literals, ``¬Lindelöf ∨ ¬metrizable ∨ separable``: the
statement that no space has the combination. A combination is

* **impossible** if the recorded theorems refute it (the clause is a theorem): it is inconsistent
  with the theory (below);
* **witnessed** if a *known space* has every one of its literals as a definite value;
* **unresolved** otherwise, and **minimal** if every proper sub-combination is witnessed (a
  sub-combination cannot be impossible, or the combination would be).

Equivalently, a minimal unresolved combination is a smallest combination of property values that
is consistent with everything recorded but has no example: each one is a missing theorem or a
missing example. This module enumerates them all, up to a size bound, and annotates each with what
the open problems, π-Base and the book say about it, to help choose what to import or prove next.

**The theory.** The clauses of the recorded implication theorems (``kind: implication``) over all
properties, main and secondary, with status at least ``--status`` (default ``lean``) and whose
axioms are among the assumed axiom literals (``--assume``, closed under the Lean-verified axiom
implications; none by default, so ZFC). A theorem with side conditions (``nonempty``) becomes the
clause with the negated condition added, the condition being a variable of its own; the
condition's ``implied_by`` literals (each Lean-verified to imply it) are clauses too. Consistency
of a combination over the analysed properties is satisfiability together with these clauses, the
other properties and the conditions free: a SAT problem (the theory is not Horn in general), solved
incrementally with assumptions (``python-sat``). Transfer and general theorems are not part of the
theory: transfer theorems speak about constructions and are used for the witnesses.

**The witnesses.** Every space of the content whose ``requires`` are assumed, with its row as
:func:`topology_by_example.content.space_row` derives it, then the **closure under the recorded
operators** (sums, products, countable powers, closed extensions, one-point compactifications, or
whatever ``content/operators/`` holds): each constructed space is an expression whose row is
exactly what :func:`topology_by_example.content.evaluate` gives (the same grounding of transfer
theorems and implications and the same propagation, ``content._combine``, applied to the cached
rows of the arguments), side conditions included (``nonempty`` passes through products and sums
as :func:`content.established_conditions` says). The search runs level by level (level 0: the
content's spaces; level d: an operator applied to known spaces, at least one of level d-1), up to
``--max-depth`` levels or until a level adds nothing (a fixpoint); the report says which. It keeps
only **undominated** spaces: a space is identified by its information state (the definite values,
status at least ``--status``, of every property, main and secondary, and its established side
conditions), and one whose state is contained in another's is dropped, which loses nothing because
the derivation is unit propagation and so monotone (whatever a construction from the dropped space
witnesses, the same construction from the other witnesses too). Candidates are tried cheapest first,
so each state keeps a smallest expression, used for display. A binary operator whose transfer
theorems are symmetric in its two arguments is applied to unordered pairs. With ``--jobs N`` large
levels are evaluated by N worker processes (each with a copy of the loaded content). Candidate
states are computed by compiled unit propagation before full derivations are built; mixed-status
inputs and contradictory candidates use the ordinary evaluator. Every space kept is evaluated
with full derivations and checked against its candidate state, so the result is
the same as with one job. A row with a contradiction is reported and not used. A value is
**definite** when it is derived with status at least ``--status``; ``unknown`` cells, and
``independent`` ones (which contribute nothing in ZFC), are not: a witness of a combination must
have a definite value for every literal, and a constructed row is three-valued where no transfer
theorem speaks. Combinations that would be witnessed under one more axiom literal, through an
independent value (each literal the cases of independent values use, unless it or its negation is
assumed), are recorded for the report, from a closure under that literal of depth
``--axiom-depth`` (default 2).

**The enumeration** is level-wise and exact for the sizes covered: a depth-first search over
combinations in a canonical literal order that extends only witnessed combinations (bitsets over
the distinct witness rows), so a candidate of size k has a witnessed prefix; a candidate is kept
when it is unwitnessed, every (k-1)-sub-combination is witnessed, and it is consistent (one SAT
call). Results are sorted by size and then by the canonical order (the analysed properties in the
order of ``content/property-order.yaml``, then content order; a property before its negation), so
the output is deterministic.

**Annotations** (each says what a source *claims*; sources are claims, not facts):

* recorded problems: an open problem (``content/problems/``) one of whose combinations is
  contained in the combination or contains it, or an open cell (``value: unknown``) whose space
  has every other literal of the combination, so that settling the cell one way would witness it;
* π-Base (through the properties' ``pi-base`` cross-ids; a property without one makes the
  combination *not comparable*, and the report lists which): whether π-Base's theorems refute
  it (:func:`topology_by_example.pibase.refute`, propagation as upstream; failing that, a complete
  SAT check, whose minimal theorem set is reported), and which π-Base spaces have it (asserted or
  deduced traits), each marked as already one of ours (by cross-id: a difference worth reporting)
  or not yet imported;
* the book: which examples of *Counterexamples in Topology* (second edition, the merged chart
  view) have it, through the properties' ``steen-seebach`` cross-ids, likewise marked.

**Prioritisation.** The spaces not yet imported (π-Base spaces, merged with the book examples the
book--π-Base crosswalk maps to them, and book examples with no such counterpart) ranked by how
many minimal unresolved combinations each witnesses, with a greedy cover of every
source-witnessed combination; a space is flagged *basic* when it is among the book's first forty
examples (by its own number, π-Base's ``counterexamples_id`` or the crosswalk). Then the π-Base
theorems not yet imported (no content theorem cites them in its ``pi-base`` cross-ids) ranked by
the number of combinations they would settle alone and the number whose refutation uses them.
Last, the **residue**: combinations that neither source settles and no recorded problem asks,
the candidates for new open problems, smallest first.

CLI::

    uv run python -m topology_by_example.frontier [--max-size K] [--max-depth D]
        [--study ID | --properties p,q,...] [--also p,q,...] [--status lean|proved|claimed]
        [--assume lit,...] [--no-sources] [--no-axiom-witnesses] [--axiom-depth D] [--jobs N]
        [--top N] [--format text|json|csv] [-o FILE]

Defaults: ``--max-size 5``, ``--max-depth 20`` (in practice: to the fixpoint), ``--status lean``,
ZFC, ``--jobs`` the number of CPUs (at most 16). ``--max-depth 2`` or ``3`` gives a quick, partial
run (combinations of four or more literals then include some that deeper constructions witness). The text
report gives the summary counts first, then the trivial end (sizes 1 and 2), the combinations a
source says one of our own spaces has, the spaces and π-Base theorems to import, the greedy cover,
the residue, and every combination with its annotations; ``--format json`` and ``csv`` give the
full lists.

This file was written by Claude (Anthropic's AI model), with candidate-evaluation optimisations
by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it
and is responsible for it.
"""

from __future__ import annotations

import argparse
import csv
import io
import heapq
from itertools import compress, islice
import json
import operator
import sys
import time
from collections import Counter, defaultdict
from dataclasses import dataclass, field
from pathlib import Path
from collections.abc import Iterable, Mapping, Sequence
from typing import Any

from pysat.solvers import Solver

from .content import (
    CONTENT_DIR,
    CONDITION_TRANSFERS,
    STATUS_RANK,
    STATUSES,
    Content,
    Expr,
    Row,
    _combine,
    axiom_closure,
    established_conditions,
    induced_implications,
    expr_str,
    load_content,
    space_row,
)

Literal = tuple[str, bool]

DEFAULT_MAX_SIZE = 5
#: In practice "until the fixpoint": each level is tried only while the previous one added a space.
DEFAULT_MAX_DEPTH = 20
#: Book examples up to this number count as basic (the book's first forty examples are the
#: elementary finite, discrete, indiscrete, particular-point and cofinite topologies and the like).
BASIC_BOOK_LIMIT = 40
#: π-Base spaces whose existence needs CH (``enumerate.DEFAULT_EXCLUDED_SPACES``): flagged.
PIBASE_CH_SPACES = frozenset({"S000147", "S000148"})


# ---------------------------------------------------------------------------
# Options


@dataclass(frozen=True)
class Options:
    #: the analysed properties, in order (None: the main properties, then ``also``)
    properties: tuple[str, ...] | None = None
    #: secondary properties to analyse as if they were main
    also: tuple[str, ...] = ()
    #: the weakest status a theorem or value may have to count
    min_status: str = "lean"
    #: axiom literals assumed (theorems needing them apply; values under them count)
    assume: tuple[str, ...] = ()
    max_size: int = DEFAULT_MAX_SIZE
    max_depth: int = DEFAULT_MAX_DEPTH
    #: stop the closure after this many distinct constructed keys (a safety cap)
    max_nodes: int = 20000
    #: also compute witnesses under the axiom literals of independent values
    axiom_witnesses: bool = True
    #: closure depth for those witnesses (at most ``max_depth``)
    axiom_depth: int = 2
    #: worker processes for the closure (1: none); see :func:`closure`
    jobs: int = 1


def analysed_properties(c: Content, opts: Options) -> list[str]:
    """The analysed properties: the given list, or the main properties in content order (then the
    ``also`` ones); unknown ids raise ValueError."""
    if opts.properties is not None:
        props = list(opts.properties)
    else:
        props = list(c.main_properties)
    for p in opts.also:
        if p not in props:
            props.append(p)
    bad = [p for p in props if p not in c.properties]
    if bad:
        raise ValueError(f"unknown properties: {', '.join(bad)}")
    if len(set(props)) != len(props):
        raise ValueError("a property is listed twice")
    return props


def _good(status: str | None, min_status: str) -> bool:
    return status in STATUS_RANK and STATUS_RANK[status] >= STATUS_RANK[min_status]


# ---------------------------------------------------------------------------
# The theory (SAT)


class Theory:
    """The content's implication theorems as clauses over every property and side condition, in an
    incremental SAT solver. :meth:`consistent` tests a combination under assumptions."""

    def __init__(self, c: Content, min_status: str = "lean", assume: Iterable[str] = ()):
        axioms = axiom_closure(c, assume)
        var: dict[str, int] = {p: i + 1 for i, p in enumerate(c.properties)}
        self.var = var
        self.theorems: list[str] = []
        clauses: list[list[int]] = []
        from .content import induced_implications

        def get_v(name: str) -> int:
            x = var.get(name)
            if x is None:
                x = var[name] = len(var) + 1
            return x

        min_rank = STATUS_RANK[min_status]
        rank_get = STATUS_RANK.get
        theorems_append = self.theorems.append
        clauses_append = clauses.append
        # the content's implications, and the clauses its characterisations induce
        for t in (*c.theorems.values(), *induced_implications(c, axioms)):
            if t.kind != "implication":
                continue
            r = rank_get(t.status)
            if r is None or r < min_rank:
                continue
            t_ax = t.axioms
            if t_ax and not all(a in axioms for a in t_ax):
                continue
            lits = [-(var[p] if p in var else get_v(p)) if v else (var[p] if p in var else get_v(p)) for p, v in t.hypotheses]
            if t.conclusion is not None:
                cp, cv = t.conclusion
                cx = var[cp] if cp in var else get_v(cp)
                lits.append(cx if cv else -cx)
            if t.conditions:
                for _role, cid in t.conditions:
                    lits.append(-get_v("?" + cid))
            clauses_append(lits)
            theorems_append(t.id)
        # A condition's implied_by literals each imply it (Lean-verified by the generated check).
        props = c.properties
        for cond in c.conditions.values():
            cid_v = None
            for p, v in cond.implied_by:
                if p in props:
                    if cid_v is None:
                        cid_v = get_v("?" + cond.id)
                    px = var[p]
                    clauses_append([-px if v else px, cid_v])
        try:
            from ._query import SatSolver as _NativeSat
        except ImportError:
            _NativeSat = None
        if _NativeSat is not None:
            self.solver = _NativeSat(clauses)
        else:
            self.solver = Solver(name="g4", bootstrap_with=clauses)
        self.calls = 0

    def _v(self, name: str) -> int:
        if name not in self.var:
            self.var[name] = len(self.var) + 1
        return self.var[name]

    def _lit(self, p: str, v: bool) -> int:
        x = self._v(p)
        return x if v else -x

    def consistent(self, literals: Iterable[Literal]) -> bool:
        self.calls += 1
        return bool(self.solver.solve(assumptions=[self._lit(p, v) for p, v in literals]))

    def entails(self, premises: Iterable[Literal], literals: Iterable[Literal]) -> bool:
        """Every space with ``premises`` has every one of ``literals``."""
        premises = list(premises)
        return all(not self.consistent(premises + [(p, not v)]) for p, v in literals)

    def entails_some(self, premises: Iterable[Literal], combinations: Sequence[Sequence[Literal]]) -> bool:
        """Every space with ``premises`` has one of ``combinations`` (each a conjunction)."""
        act = self._v(f"?act{len(self.var)}")
        for comb in combinations:
            self.solver.add_clause([-act] + [-self._lit(p, v) for p, v in comb])
        self.calls += 1
        ok = self.solver.solve(assumptions=[self._lit(p, v) for p, v in premises] + [act])
        self.solver.add_clause([-act])  # retire the activation variable
        return not ok

    def close(self) -> None:
        self.solver.delete()


# ---------------------------------------------------------------------------
# Witnesses: the content's spaces closed under the operators




class Node:
    """A known space: a content space or an expression built from them by the operators."""

    __slots__ = ("expr", "_row", "depth", "size", "bits", "_text", "_row_loader", "_bits_prop")

    def __init__(self, expr: Expr, row: Row | None, depth: int, size: int, bits: int, *,
                 _row_loader=None, _bits_prop: dict[str, int] | None = None):
        self.expr = expr
        self._row = row
        self.depth = depth
        self.size = size
        self.bits = bits
        self._text: str | None = None
        self._row_loader = _row_loader
        self._bits_prop = _bits_prop

    @property
    def row(self) -> Row | None:
        if self._row is None and self._row_loader is not None:
            self._row = self._row_loader()
            self._row_loader = None
        return self._row

    @property
    def text(self) -> str:
        if self._text is None:
            self._text = expr_str(self.expr)
        return self._text


def _expr_size(e: Expr) -> int:
    return 1 if isinstance(e, str) else 1 + sum(_expr_size(a) for a in e[1])


class _Bits:
    """Bit positions: for property i, 2i (true) and 2i+1 (false); then one per side condition."""

    def __init__(self, c: Content):
        self.prop_names = tuple(c.properties)
        self.prop = {p: i for i, p in enumerate(self.prop_names)}
        n = len(self.prop)
        self.cond = {cid: 2 * n + i for i, cid in enumerate(sorted(c.conditions))}

    def of(self, c: Content, subject: str, row: Row, min_status: str) -> int:
        min_rank = STATUS_RANK[min_status]
        out = row.frontier_mask(self.prop_names, self.prop, min_rank, False)
        assert out is not None
        for cid, st in established_conditions(c, subject).items():
            if cid in self.cond and _good(st, min_status):
                out |= 1 << self.cond[cid]
        return out


def _apply(c: Content, op: str, args: Sequence[Node], axioms: tuple[str, ...]) -> Row:
    """The row of ``op(args)``, exactly as :func:`content.evaluate` computes it, from the arguments'
    cached rows (each argument occurrence gets its own subject, so ``sum(x, x)`` has two)."""
    e = (op, tuple(a.expr for a in args))
    renamed = []
    for i, a in enumerate(args, start=1):
        subj = a.row.subject
        rr = Row(f"{subj}#{i}" if any(subj == o.row.subject for o in args[: i - 1]) else subj)
        rr.derivations = dict(a.row.derivations)
        renamed.append(rr)
    return _combine(expr_str(e), {}, renamed, op, c, axioms)


_MISSING = object()
_EMPTY_FS: frozenset[str] = frozenset()


class _CandidateEvaluator:
    """Cheap exact candidate states before building their display derivations.

    Most candidates are dominated, so their preferred proof trees are never used. Compile
    the same implication and transfer clauses into bitsets once per operator/condition
    pattern, and run unit propagation on those. Mixed verification statuses and conflicts
    use the ordinary evaluator; retained candidates are always evaluated normally too.
    """

    def __init__(self, c: Content, axioms: tuple[str, ...], min_status: str, bits: _Bits):
        self.c, self.axioms, self.min_status, self.bits = c, axioms, min_status, bits
        self.width = 2 * len(bits.prop)
        self.mask = (1 << self.width) - 1
        self.implications = c.implications(axioms) + induced_implications(c, axioms)
        self.inputs: dict[Expr, tuple[int, frozenset[str]] | None] = {}
        self.programs: dict[tuple, tuple | None] = {}
        self.program_raws: dict[tuple, tuple | None] = {}
        self._implication_bits: dict[Any, list[int] | None] = {}
        self._implication_prefixes: dict[Any, tuple | None] = {}
        self._implications_own = all(role in (None, "result") for t in self.implications
                                     for role, _ in t.conditions)
        self._implication_conds = frozenset(cid for t in self.implications for _, cid in t.conditions)
        self._uncond_implications = [t for t in self.implications if not t.conditions]
        self._cond_implications = [t for t in self.implications if t.conditions]
        self._uncond_imp_bits: Any = _MISSING
        self._uncond_imp_prefix: Any = _MISSING
        self._transfers_cache: dict[str, tuple[Theorem, ...]] = {}
        self._op_needed_conds: dict[str, frozenset[str]] = {}
        self._compiled_core: dict[tuple, tuple | None] = {}
        self._cond_snap: dict | None = None
        self._op_conds: dict[str, tuple[tuple[str, str], ...] | None] = {}
        self._cond_memo: dict = {}

    def _transfers(self, op: str) -> tuple[Theorem, ...]:
        hit = self._transfers_cache.get(op)
        if hit is None:
            hit = self._transfers_cache[op] = tuple(self.c.transfers(op, self.axioms))
        return hit

    def _op_needed(self, op: str) -> frozenset[str]:
        hit = self._op_needed_conds.get(op)
        if hit is None:
            hit = self._op_needed_conds[op] = frozenset(
                cid for t in self._transfers(op) for _, cid in t.conditions
            )
        return hit

    def _active_transfer_mask(self, op: str, conditions: tuple[frozenset[str], ...]) -> int:
        """Bitmask of conditional transfer theorems of ``op`` whose side conditions hold under ``conditions``."""
        cache = self.__dict__.setdefault("_op_cond_specs", {})
        specs = cache.get(op)
        if specs is None:
            role_map = {None: 0, "result": 0, "arg1": 1, "arg2": 2}
            specs = []
            for i, t in enumerate(self._transfers(op)):
                if t.conditions:
                    specs.append((1 << i, tuple((role_map.get(r, -1), cid) for r, cid in t.conditions)))
            specs = tuple(specs)
            cache[op] = specs
        n_conds = len(conditions)
        mask = 0
        for bit, cond_pairs in specs:
            for r_idx, cid in cond_pairs:
                if r_idx < 0 or r_idx >= n_conds or cid not in conditions[r_idx]:
                    break
            else:
                mask |= bit
        return mask

    def _cond_rules(self, op: str) -> tuple[tuple[str, str], ...] | None:
        if self._cond_snap != CONDITION_TRANSFERS:
            self._cond_snap = dict(CONDITION_TRANSFERS)
            self._op_conds.clear()
        if op not in self._op_conds:
            rules = []
            for (cid, operator), rule in CONDITION_TRANSFERS.items():
                if operator != op:
                    continue
                if rule not in {"all", "any", "always"}:
                    self._op_conds[op] = None
                    return None
                rules.append((cid, rule))
            self._op_conds[op] = tuple(rules)
        return self._op_conds[op]

    def _input(self, node: Node) -> tuple[int, frozenset[str]] | None:
        hit = self.inputs.get(node.expr, _MISSING)
        if hit is not _MISSING:
            return hit
        if node._row is None and node._bits_prop is self.bits.prop:
            state = node.bits & self.mask
            conds = frozenset(cid for cid, pos in self.bits.cond.items() if node.bits >> pos & 1)
            res: tuple[int, frozenset[str]] | None = (state, conds)
        else:
            row = node.row
            conditions = established_conditions(self.c, row.subject, _memo=self._cond_memo)
            min_rank = STATUS_RANK[self.min_status]
            supported = all(_good(st, self.min_status) for st in conditions.values())
            if supported:
                state_opt = row.frontier_mask(self.bits.prop_names, self.bits.prop, min_rank, True)
                res = (state_opt, frozenset(conditions)) if state_opt is not None else None
            else:
                res = None
        self.inputs[node.expr] = res
        return res

    def _program(self, op: str, conditions: tuple[frozenset[str], ...]) -> tuple | None:
        """The clauses (bitsets), the clauses each literal occurs in, and the clauses that can act
        before the constructed space has any value: those about an argument, and unit clauses.
        (A clause only about the constructed space with two literals or more acts only after one
        of them is falsified, and is then woken by it; unit propagation reaches the same fixpoint,
        or a contradiction, in any order.)"""
        key = (op, conditions)
        if key in self.programs:
            return self.programs[key]
        own = (conditions[0] & self._implication_conds) if self._implications_own else conditions
        core_key = (op, own, self._active_transfer_mask(op, conditions))
        core = self._compiled_core.get(core_key, _MISSING)
        if core is not _MISSING:
            if core is None:
                self.programs[key] = None
                return None
            cond_mask = sum(1 << self.bits.cond[cid] for cid in conditions[0] if cid in self.bits.cond)
            if core[0] == "native":
                prog = ("native", core[1], cond_mask, core[3], core[4])
            else:
                prog = (*core[:9], cond_mask, {})
            self.programs[key] = prog
            return prog
        delta_cache = self.__dict__.get("_compiled_compact_delta")
        if delta_cache is not None and core_key in delta_cache:
            delta = delta_cache[core_key]
            if delta is None:
                self.programs[key] = None
                self._compiled_core[core_key] = None
                return None
            n_lits, prefix, extra_units, extra_bin_edges, extra_long_starts, extra_long_lits = delta
            native_pref = self._native_prefix(prefix)
            if native_pref is not None:
                native = native_pref.compile(
                    n_lits, extra_units, extra_bin_edges, extra_long_starts, extra_long_lits
                )
                cond_mask = sum(1 << self.bits.cond[cid] for cid in conditions[0] if cid in self.bits.cond)
                prog = ("native", native, cond_mask, None, n_lits)
                self.programs[key] = prog
                self._compiled_core[core_key] = prog
                return prog
        compact_cache = self.__dict__.get("_compiled_compact")
        if compact_cache is not None and core_key in compact_cache:
            compact = compact_cache[core_key]
            if compact is None:
                self.programs[key] = None
                self._compiled_core[core_key] = None
                return None
            try:
                from . import _query as _q
                _native_prog = getattr(_q, "FrontierProgram", None)
            except Exception:
                _native_prog = None
            if _native_prog is not None:
                n_lits, unit_lits, bin_edges, long_starts, long_lits = compact
                native = _native_prog(n_lits, unit_lits, bin_edges, long_starts, long_lits)
                cond_mask = sum(1 << self.bits.cond[cid] for cid in conditions[0] if cid in self.bits.cond)
                prog = ("native", native, cond_mask, None, n_lits)
                self.programs[key] = prog
                self._compiled_core[core_key] = prog
                return prog
        roles = {None: 0, "result": 0, **{f"arg{i}": i for i in range(1, len(conditions))}}
        # The implications' clauses are about the constructed space alone, so (where their
        # conditions are too) they are the same for every operator and arguments' conditions.
        clauses = self._implication_bits.get(own, _MISSING)
        if clauses is _MISSING:
            clauses = self._implication_bits[own] = self._imp_clause_bits(conditions, roles)
        more = None if clauses is None else self._transfer_clause_bits(op, conditions, roles, core_key[2])
        if more is None:
            self.programs[key] = None
            self._compiled_core[core_key] = None
            return None
        prog = self._compile(key, conditions, clauses, more, own)
        self._compiled_core[core_key] = prog
        return prog

    def _encoded_transfers(self, op: str, n_conds: int, roles):
        """Pre-encode each transfer theorem of ``op`` once for ``n_conds`` roles."""
        ecache = self.__dict__.setdefault("_encoded_transfers_cache", {})
        ekey = (op, n_conds)
        hit = ecache.get(ekey)
        if hit is not None:
            return hit
        prop_get = self.bits.prop.get
        roles_get = roles.get
        width = self.width
        min_rank = STATUS_RANK[self.min_status]
        rank_get = STATUS_RANK.get
        encoded = []
        for i, t in enumerate(self._transfers(op)):
            bit = (1 << i) if t.conditions else 0
            t_ok = rank_get(t.status, -1) >= min_rank
            uncond_lits: list[tuple[int, ...]] | None = []
            cond_lits: list[tuple[int, ...]] | None = []
            for clause in t.clauses:
                is_c = bool(t.clause_conditions(clause))
                if not t_ok:
                    if is_c:
                        cond_lits = None
                    else:
                        uncond_lits = None
                    continue
                target = cond_lits if is_c else uncond_lits
                if target is None:
                    continue
                n_cl = len(clause)
                if n_cl == 2:
                    r0, p0, v0 = clause[0]
                    r1, p1, v1 = clause[1]
                    ri0 = roles_get(r0)
                    pi0 = prop_get(p0)
                    ri1 = roles_get(r1)
                    pi1 = prop_get(p1)
                    if ri0 is None or pi0 is None or ri1 is None or pi1 is None:
                        if is_c:
                            cond_lits = None
                        else:
                            uncond_lits = None
                        continue
                    l0 = ri0 * width + 2 * pi0 + (not v0)
                    l1 = ri1 * width + 2 * pi1 + (not v1)
                    if l0 == l1:
                        if is_c:
                            cond_lits = None
                        else:
                            uncond_lits = None
                        continue
                    target.append((l0, l1) if l0 < l1 else (l1, l0))
                elif n_cl == 1:
                    r0, p0, v0 = clause[0]
                    ri0 = roles_get(r0)
                    pi0 = prop_get(p0)
                    if ri0 is None or pi0 is None:
                        if is_c:
                            cond_lits = None
                        else:
                            uncond_lits = None
                        continue
                    target.append((ri0 * width + 2 * pi0 + (not v0),))
                else:
                    lits: list[int] = []
                    bad = False
                    for role, p, v in clause:
                        r_idx = roles_get(role)
                        p_idx = prop_get(p)
                        if r_idx is None or p_idx is None:
                            bad = True
                            break
                        lit = r_idx * width + 2 * p_idx + (not v)
                        if lit in lits:
                            bad = True
                            break
                        lits.append(lit)
                    if bad:
                        if is_c:
                            cond_lits = None
                        else:
                            uncond_lits = None
                        continue
                    lits.sort()
                    target.append(tuple(lits))
            encoded.append((bit, uncond_lits, cond_lits))
        # Pre-flatten all unconditional clauses once.
        base_clauses: list[tuple[int, ...]] | None = []
        cond_entries: list[tuple[int, list[tuple[int, ...]] | None]] = []
        for bit, ul, cl in encoded:
            if ul is None:
                base_clauses = None
                break
            if ul:
                base_clauses.extend(ul)
            if cl is None or cl:
                cond_entries.append((bit, cl))
        res = (base_clauses, cond_entries)
        ecache[ekey] = res
        return res

    def _transfer_clause_bits(self, op: str, conditions: tuple[frozenset[str], ...], roles, act_mask: int):
        cache = self.__dict__.setdefault("_transfer_bits_cache", {})
        tkey = (op, act_mask)
        hit = cache.get(tkey, _MISSING)
        if hit is not _MISSING:
            return hit
        base_clauses, cond_entries = self._encoded_transfers(op, len(conditions), roles)
        if base_clauses is None:
            cache[tkey] = None
            return None
        if not cond_entries:
            cache[tkey] = base_clauses
            return base_clauses
        res = list(base_clauses)
        for bit, cl in cond_entries:
            if bit == 0 or (act_mask & bit):
                if cl is None:
                    cache[tkey] = None
                    return None
                res.extend(cl)
        cache[tkey] = res
        return res

    def _native_prefix(self, prefix: tuple):
        """Return a cached native ``_query.FrontierPrefix`` for ``prefix``, or None if unavailable."""
        cache = self.__dict__.setdefault("_native_prefix_cache", {})
        pid = id(prefix)
        hit = cache.get(pid, _MISSING)
        if hit is not _MISSING:
            return hit
        try:
            from . import _query as _q
            cls = getattr(_q, "FrontierPrefix", None)
        except Exception:
            cls = None
        if cls is None:
            cache[pid] = None
            return None
        _, _, _, p_unit_lits, p_bin_edges, p_long_starts, p_long_lits = prefix
        res = cls(p_unit_lits, p_bin_edges, p_long_starts, p_long_lits)
        cache[pid] = res
        return res

    def _program_compact_delta(self, op: str, conditions: tuple[frozenset[str], ...]) -> tuple | None:
        """Return ``(n_lits, prefix, extra_units, extra_bin_edges, extra_long_starts, extra_long_lits)``
        keeping the shared implication ``prefix`` uncopied across operators."""
        own = (conditions[0] & self._implication_conds) if self._implications_own else conditions
        core_key = (op, own, self._active_transfer_mask(op, conditions))
        delta_cache = self.__dict__.setdefault("_compiled_compact_delta", {})
        hit = delta_cache.get(core_key, _MISSING)
        if hit is not _MISSING:
            return hit
        roles = {None: 0, "result": 0, **{f"arg{i}": i for i in range(1, len(conditions))}}
        clauses = self._implication_bits.get(own, _MISSING)
        if clauses is _MISSING:
            clauses = self._implication_bits[own] = self._imp_clause_bits(conditions, roles)
        more = None if clauses is None else self._transfer_clause_bits(op, conditions, roles, core_key[2])
        if more is None:
            delta_cache[core_key] = None
            return None
        prefix = self._implication_prefix(own, clauses)
        if prefix is None:
            delta_cache[core_key] = None
            return None
        prefix_long = prefix[2]
        n_lits = len(conditions) * self.width
        extra_units: list[int] = []
        extra_bin_edges: list[tuple[int, int]] = []
        extra_long_starts: list[int] = [0]
        extra_long_lits: list[int] = []
        seen_long: set[tuple[int, ...]] = set()
        for clause in more:
            n_cl = len(clause)
            if n_cl == 0:
                delta_cache[core_key] = None
                return None
            if n_cl == 1:
                extra_units.append(clause[0])
            elif n_cl == 2:
                a, b = clause
                extra_bin_edges.append((a ^ 1, b))
                extra_bin_edges.append((b ^ 1, a))
            elif clause not in prefix_long and clause not in seen_long:
                seen_long.add(clause)
                extra_long_lits.extend(clause)
                extra_long_starts.append(len(extra_long_lits))
        res = (n_lits, prefix, extra_units, extra_bin_edges, extra_long_starts, extra_long_lits)
        delta_cache[core_key] = res
        return res

    def _program_compact(self, op: str, conditions: tuple[frozenset[str], ...]) -> tuple | None:
        """Return compact clause arrays ``(n_lits, unit_lits, bin_edges, long_starts, long_lits)``
        for ``(op, conditions)`` without materializing dense bitset closure tables."""
        own = (conditions[0] & self._implication_conds) if self._implications_own else conditions
        core_key = (op, own, self._active_transfer_mask(op, conditions))
        compact_cache = self.__dict__.setdefault("_compiled_compact", {})
        hit = compact_cache.get(core_key, _MISSING)
        if hit is not _MISSING:
            return hit
        roles = {None: 0, "result": 0, **{f"arg{i}": i for i in range(1, len(conditions))}}
        clauses = self._implication_bits.get(own, _MISSING)
        if clauses is _MISSING:
            clauses = self._implication_bits[own] = self._imp_clause_bits(conditions, roles)
        more = None if clauses is None else self._transfer_clause_bits(op, conditions, roles, core_key[2])
        if more is None:
            compact_cache[core_key] = None
            return None
        prefix = self._implication_prefix(own, clauses)
        if prefix is None:
            compact_cache[core_key] = None
            return None
        _, _, prefix_long, p_unit_lits, p_bin_edges, p_long_starts, p_long_lits = prefix
        n_lits = len(conditions) * self.width
        unit_lits = list(p_unit_lits)
        bin_edges = list(p_bin_edges)
        long_starts = list(p_long_starts)
        long_lits = list(p_long_lits)
        seen_long: set[tuple[int, ...]] = set()
        for clause in more:
            n_cl = len(clause)
            if n_cl == 0:
                compact_cache[core_key] = None
                return None
            if n_cl == 1:
                unit_lits.append(clause[0])
            elif n_cl == 2:
                a, b = clause
                bin_edges.append((a ^ 1, b))
                bin_edges.append((b ^ 1, a))
            elif clause not in prefix_long and clause not in seen_long:
                seen_long.add(clause)
                long_lits.extend(clause)
                long_starts.append(len(long_lits))
        res = (n_lits, unit_lits, bin_edges, long_starts, long_lits)
        compact_cache[core_key] = res
        return res

    def _imp_clause_bits(self, conditions: tuple[frozenset[str], ...], roles) -> list[int] | None:
        """Bitsets for ``self.implications``, computing unconditional implications once."""
        if self._uncond_imp_bits is _MISSING:
            self._uncond_imp_bits = self._clause_bits(self._uncond_implications, conditions, roles)
        base = self._uncond_imp_bits
        if base is None:
            return None
        if not self._cond_implications:
            return base
        extra = self._clause_bits(self._cond_implications, conditions, roles)
        if extra is None:
            return None
        return base + extra if extra else base

    def _clause_lits(self, theorems, conditions: tuple[frozenset[str], ...], roles) -> list[tuple[int, ...]] | None:
        """The clauses of ``theorems`` that apply under ``conditions``, as tuples of distinct literal
        indices; None where the ordinary evaluator is needed."""
        clauses: list[tuple[int, ...]] = []
        prop_idx = self.bits.prop
        prop_get = prop_idx.get
        roles_get = roles.get
        width = self.width
        min_rank = STATUS_RANK[self.min_status]
        rank_get = STATUS_RANK.get
        for t in theorems:
            t_conds = t.conditions
            if t_conds:
                applicable = True
                for role, cid in t_conds:
                    r_idx = roles_get(role)
                    if r_idx is None or cid not in conditions[r_idx]:
                        applicable = False
                        break
            else:
                applicable = True
            if t.kind == "implication":
                if not applicable:
                    continue
                if rank_get(t.status, -1) < min_rank:
                    return None
                raw = t.implication_clause()
                n_raw = len(raw)
                if n_raw == 2:
                    p0, v0 = raw[0]
                    p1, v1 = raw[1]
                    i0 = prop_get(p0)
                    i1 = prop_get(p1)
                    if i0 is None or i1 is None:
                        return None
                    l0 = 2 * i0 + (not v0)
                    l1 = 2 * i1 + (not v1)
                    if l0 == l1:
                        return None
                    clauses.append((l0, l1) if l0 < l1 else (l1, l0))
                elif n_raw == 1:
                    p0, v0 = raw[0]
                    i0 = prop_get(p0)
                    if i0 is None:
                        return None
                    clauses.append((2 * i0 + (not v0),))
                else:
                    lits: list[int] = []
                    for p, v in raw:
                        idx = prop_get(p)
                        if idx is None:
                            return None
                        lit = 2 * idx + (not v)
                        if lit in lits:
                            return None
                        lits.append(lit)
                    lits.sort()
                    clauses.append(tuple(lits))
                continue
            t_ok = rank_get(t.status, -1) >= min_rank
            for clause in t.clauses:
                if t.clause_conditions(clause) and not applicable:
                    continue
                if not t_ok:
                    return None
                n_cl = len(clause)
                if n_cl == 2:
                    r0, p0, v0 = clause[0]
                    r1, p1, v1 = clause[1]
                    ri0 = roles_get(r0)
                    pi0 = prop_get(p0)
                    ri1 = roles_get(r1)
                    pi1 = prop_get(p1)
                    if ri0 is None or pi0 is None or ri1 is None or pi1 is None:
                        return None
                    l0 = ri0 * width + 2 * pi0 + (not v0)
                    l1 = ri1 * width + 2 * pi1 + (not v1)
                    if l0 == l1:
                        return None
                    clauses.append((l0, l1) if l0 < l1 else (l1, l0))
                elif n_cl == 1:
                    r0, p0, v0 = clause[0]
                    ri0 = roles_get(r0)
                    pi0 = prop_get(p0)
                    if ri0 is None or pi0 is None:
                        return None
                    clauses.append((ri0 * width + 2 * pi0 + (not v0),))
                else:
                    lits = []
                    for role, p, v in clause:
                        r_idx = roles_get(role)
                        p_idx = prop_get(p)
                        if r_idx is None or p_idx is None:
                            return None
                        lit = r_idx * width + 2 * p_idx + (not v)
                        if lit in lits:
                            return None
                        lits.append(lit)
                    lits.sort()
                    clauses.append(tuple(lits))
        return clauses

    def _clause_bits(self, theorems, conditions: tuple[frozenset[str], ...], roles) -> list[tuple[int, ...]] | None:
        return self._clause_lits(theorems, conditions, roles)

    @staticmethod
    def _lits_to_bits(lits: tuple[int, ...]) -> int:
        bits = 0
        for lit in lits:
            bits |= 1 << lit
        return bits

    @staticmethod
    def _extend_prefix(
        clauses: list[tuple[int, ...]],
        unit_known: int,
        bin_adj: dict[int, int],
        long_clauses: dict[tuple[int, ...], int],
        unit_lits: list[int],
        bin_edges: list[tuple[int, int]],
        long_starts: list[int],
        long_lits: list[int],
    ) -> tuple | None:
        for clause in clauses:
            n_cl = len(clause)
            if n_cl == 0:
                return None
            if n_cl == 1:
                a = clause[0]
                unit_known |= 1 << a
                unit_lits.append(a)
            elif n_cl == 2:
                a, b = clause
                bin_adj[a ^ 1] = bin_adj.get(a ^ 1, 0) | (1 << b)
                bin_adj[b ^ 1] = bin_adj.get(b ^ 1, 0) | (1 << a)
                bin_edges.append((a ^ 1, b))
                bin_edges.append((b ^ 1, a))
            elif clause not in long_clauses:
                long_clauses[clause] = len(long_clauses)
                long_lits.extend(clause)
                long_starts.append(len(long_lits))
        return (unit_known, bin_adj, long_clauses, unit_lits, bin_edges, long_starts, long_lits)

    def _implication_prefix(self, own: Any, clauses: list[int]) -> tuple | None:
        """The part of a program that comes from the implications' clauses alone, which every
        program with the same ``own`` conditions shares: the unit literals, the binary clauses'
        adjacency, the distinct long clauses in order, and the long clauses each literal occurs in
        (the last three sparse, by literal). None where a clause is empty."""
        hit = self._implication_prefixes.get(own, _MISSING)
        if hit is not _MISSING:
            return hit
        base_bits = self._uncond_imp_bits
        if base_bits is not _MISSING and base_bits is not None and clauses is base_bits:
            if self._uncond_imp_prefix is _MISSING:
                self._uncond_imp_prefix = self._extend_prefix(
                    base_bits, 0, {}, {}, [], [], [0], []
                )
            self._implication_prefixes[own] = self._uncond_imp_prefix
            return self._uncond_imp_prefix
        if base_bits is not _MISSING and base_bits is not None and len(clauses) >= len(base_bits):
            if self._uncond_imp_prefix is _MISSING:
                self._uncond_imp_prefix = self._extend_prefix(
                    base_bits, 0, {}, {}, [], [], [0], []
                )
            bp = self._uncond_imp_prefix
            if bp is None:
                self._implication_prefixes[own] = None
                return None
            extra = clauses[len(base_bits):]
            if not extra:
                self._implication_prefixes[own] = bp
                return bp
            prefix = self._extend_prefix(
                extra, bp[0], dict(bp[1]), dict(bp[2]),
                list(bp[3]), list(bp[4]), list(bp[5]), list(bp[6]),
            )
            self._implication_prefixes[own] = prefix
            return prefix
        prefix = self._extend_prefix(clauses, 0, {}, {}, [], [], [0], [])
        self._implication_prefixes[own] = prefix
        return prefix

    def _program_raw(self, op: str, conditions: tuple[frozenset[str], ...]) -> tuple | None:
        """Compile only the raw little-endian closure byte buffers (no Python int unpacking)
        when the Rust kernel is available; returns ``None`` if unavailable or inconsistent."""
        key = (op, conditions)
        if key in self.program_raws:
            return self.program_raws[key]
        try:
            from . import _query as _q
            _native_fc = getattr(_q, "compile_frontier_closure", None)
        except Exception:
            _native_fc = None
        if _native_fc is None:
            return None
        roles = {None: 0, "result": 0, **{f"arg{i}": i for i in range(1, len(conditions))}}
        own = (conditions[0] & self._implication_conds) if self._implications_own else conditions
        clauses = self._implication_bits.get(own, _MISSING)
        if clauses is _MISSING:
            clauses = self._implication_bits[own] = self._imp_clause_bits(conditions, roles)
        more = None if clauses is None else self._clause_bits(self._transfers(op), conditions, roles)
        if more is None:
            self.program_raws[key] = None
            return None
        prefix = self._implication_prefix(own, clauses)
        if prefix is None:
            self.program_raws[key] = None
            return None
        _unit_known, _prefix_adj, prefix_long, p_unit_lits, p_bin_edges, p_long_starts, p_long_lits = prefix
        n_lits = len(conditions) * self.width
        unit_lits = list(p_unit_lits)
        bin_edges = list(p_bin_edges)
        long_clauses_tuples: list[tuple[int, ...]] = list(prefix_long)
        long_starts = list(p_long_starts)
        long_lits = list(p_long_lits)
        seen_long: set[tuple[int, ...]] = set()
        for clause in more:
            n_cl = len(clause)
            if n_cl == 0:
                self.program_raws[key] = None
                return None
            if n_cl == 1:
                unit_lits.append(clause[0])
            elif n_cl == 2:
                a, b = clause
                bin_edges.append((a ^ 1, b))
                bin_edges.append((b ^ 1, a))
            elif clause not in prefix_long and clause not in seen_long:
                seen_long.add(clause)
                long_clauses_tuples.append(clause)
                long_lits.extend(clause)
                long_starts.append(len(long_lits))
        raw = _native_fc(n_lits, unit_lits, bin_edges, long_starts, long_lits)
        to_bits = self._lits_to_bits
        res = (n_lits, tuple(to_bits(c) for c in long_clauses_tuples), raw)
        self.program_raws[key] = res
        return res

    def _compile(self, key: tuple, conditions: tuple[frozenset[str], ...], clauses: list[tuple[int, ...]],
                 more: list[tuple[int, ...]], own: Any) -> tuple | None:
        """Compile the implications' ``clauses`` (shared by every program with the same ``own``
        conditions, and compiled once for them) followed by the operator's own clauses ``more``."""
        prefix = self._implication_prefix(own, clauses)
        if prefix is None:
            self.programs[key] = None
            return None
        unit_known, prefix_adj, prefix_long, p_unit_lits, p_bin_edges, p_long_starts, p_long_lits = prefix
        n_lits = len(conditions) * self.width
        unit_lits = list(p_unit_lits)
        bin_edges = list(p_bin_edges)
        long_clauses_tuples: list[tuple[int, ...]] = list(prefix_long)
        long_starts = list(p_long_starts)
        long_lits = list(p_long_lits)
        seen_long: set[tuple[int, ...]] = set()
        try:
            from . import _query as _q
            _native_prog = getattr(_q, "FrontierProgram", None)
            _native_fc = getattr(_q, "compile_frontier_closure", None)
        except Exception:
            _native_prog = None
            _native_fc = None
        if _native_prog is not None:
            native_pref = self._native_prefix(prefix)
            if native_pref is not None:
                extra_units: list[int] = []
                extra_bin_edges: list[tuple[int, int]] = []
                extra_long_starts: list[int] = [0]
                extra_long_lits: list[int] = []
                for clause in more:
                    n_cl = len(clause)
                    if n_cl == 0:
                        self.programs[key] = None
                        return None
                    if n_cl == 1:
                        extra_units.append(clause[0])
                    elif n_cl == 2:
                        a, b = clause
                        extra_bin_edges.append((a ^ 1, b))
                        extra_bin_edges.append((b ^ 1, a))
                    elif clause not in prefix_long and clause not in seen_long:
                        seen_long.add(clause)
                        extra_long_lits.extend(clause)
                        extra_long_starts.append(len(extra_long_lits))
                native = native_pref.compile(
                    n_lits, extra_units, extra_bin_edges, extra_long_starts, extra_long_lits
                )
            else:
                for clause in more:
                    n_cl = len(clause)
                    if n_cl == 0:
                        self.programs[key] = None
                        return None
                    if n_cl == 1:
                        unit_lits.append(clause[0])
                    elif n_cl == 2:
                        a, b = clause
                        bin_edges.append((a ^ 1, b))
                        bin_edges.append((b ^ 1, a))
                    elif clause not in prefix_long and clause not in seen_long:
                        seen_long.add(clause)
                        long_lits.extend(clause)
                        long_starts.append(len(long_lits))
                native = _native_prog(n_lits, unit_lits, bin_edges, long_starts, long_lits)
            cond_mask = sum(1 << self.bits.cond[cid] for cid in conditions[0] if cid in self.bits.cond)
            prog = ("native", native, cond_mask, None, n_lits)
            self.programs[key] = prog
            return prog
        for clause in more:
            n_cl = len(clause)
            if n_cl == 0:
                self.programs[key] = None
                return None
            if n_cl == 1:
                a = clause[0]
                unit_known |= 1 << a
                unit_lits.append(a)
            elif n_cl == 2:
                a, b = clause
                bin_edges.append((a ^ 1, b))
                bin_edges.append((b ^ 1, a))
            elif clause not in prefix_long and clause not in seen_long:
                seen_long.add(clause)
                long_clauses_tuples.append(clause)
                long_lits.extend(clause)
                long_starts.append(len(long_lits))
        to_bits = self._lits_to_bits
        long_clauses = tuple(to_bits(c) for c in long_clauses_tuples)
        if _native_fc is not None:
            lit_b, cl_b, uc_b, us_b, uw_b, bc_b, sc_b, wc_b = _native_fc(
                n_lits, unit_lits, bin_edges, long_starts, long_lits
            )
            from_bytes = int.from_bytes
            unit_closed = from_bytes(uc_b, "little")
            unit_sat = from_bytes(us_b, "little")
            unit_wake = from_bytes(uw_b, "little")
            bin_closure = tuple(from_bytes(bc_b[i * lit_b : (i + 1) * lit_b], "little") for i in range(n_lits))
            if cl_b:
                sat_closure = tuple(from_bytes(sc_b[i * cl_b : (i + 1) * cl_b], "little") for i in range(n_lits))
                wake_closure = tuple(from_bytes(wc_b[i * cl_b : (i + 1) * cl_b], "little") for i in range(n_lits))
            else:
                sat_closure = (0,) * n_lits
                wake_closure = (0,) * n_lits
        else:
            bin_adj: list[int] = [0] * n_lits
            for u, v in bin_edges:
                bin_adj[u] |= 1 << v
            lit_clauses = [0] * n_lits
            for j in range(len(long_clauses)):
                cbit = 1 << j
                for idx in range(long_starts[j], long_starts[j + 1]):
                    lit_clauses[long_lits[idx]] |= cbit
            bin_closure_l = [1 << lit for lit in range(n_lits)]
            sat_closure_l = [0] * n_lits
            wake_closure_l = [0] * n_lits
            for lit in range(n_lits):
                s_mask = lit_clauses[lit]
                w_mask = lit_clauses[lit ^ 1]
                adj = bin_adj[lit]
                if adj:
                    closed = (1 << lit) | adj
                    todo = adj
                    while todo:
                        low = todo & -todo
                        idx = low.bit_length() - 1
                        if idx < lit:
                            done = bin_closure_l[idx]
                            closed |= done
                            todo &= ~done
                            s_mask |= sat_closure_l[idx]
                            w_mask |= wake_closure_l[idx]
                            continue
                        todo ^= low
                        s_mask |= lit_clauses[idx]
                        w_mask |= lit_clauses[idx ^ 1]
                        nxt = bin_adj[idx] & ~closed
                        if nxt:
                            closed |= nxt
                            todo |= nxt
                    bin_closure_l[lit] = closed
                sat_closure_l[lit] = s_mask
                wake_closure_l[lit] = w_mask
            unit_closed = unit_known
            unit_sat = 0
            unit_wake = 0
            todo = unit_known
            while todo:
                low = todo & -todo
                idx = low.bit_length() - 1
                unit_closed |= bin_closure_l[idx]
                unit_sat |= sat_closure_l[idx]
                unit_wake |= wake_closure_l[idx]
                todo ^= low
            bin_closure = tuple(bin_closure_l)
            sat_closure = tuple(sat_closure_l)
            wake_closure = tuple(wake_closure_l)
        positives = ((1 << n_lits) - 1) // 3
        pos_shifted = positives << 1
        cond_mask = sum(1 << self.bits.cond[cid] for cid in conditions[0] if cid in self.bits.cond)
        prog = (
            unit_closed, unit_sat, unit_wake,
            bin_closure, sat_closure, wake_closure,
            long_clauses, positives, pos_shifted, cond_mask,
            {},  # (role_idx, arg_bits) -> (closed_known, sat_mask, wake_mask)
        )
        self.programs[key] = prog
        return prog

    def apply_batch(self, tasks: Sequence[tuple[str, Sequence[Node]]]) -> list[int | None]:
        """Evaluate many ``(op, args)`` pairs, compiling and running native programs in parallel."""
        if not tasks:
            return []
        try:
            from . import _query as _q
            eval_fn = getattr(_q, "eval_frontier_samples", None)
        except Exception:
            eval_fn = None
        if eval_fn is None:
            return [self.apply(op, args) for op, args in tasks]

        # 1. Resolve inputs, condition tuples, and core keys for all tasks.
        n = len(tasks)
        results: list[int | None] = [None] * n
        pending_deltas: dict[int, tuple[Any, list[tuple[tuple, Any]]]] = {}
        task_info: list[tuple[int, str, tuple[frozenset[str], ...], tuple, list[int]] | None] = [None] * n
        arg_bytes: list[bytes] = []
        arg_idx_by_state: dict[int, int] = {}
        w = self.width
        wb = (w + 7) // 8 or 1
        delta_cache = self.__dict__.get("_compiled_compact_delta")

        for idx, (op, args) in enumerate(tasks):
            ins = [self._input(a) for a in args]
            if any(x is None for x in ins):
                continue
            rules = self._cond_rules(op)
            if rules is None:
                continue
            arg_conds = tuple(x[1] for x in ins)  # type: ignore[index]
            if not rules:
                conditions: frozenset[str] = _EMPTY_FS
            else:
                conditions = frozenset(
                    cid for cid, rule in rules
                    if rule == "always" or (
                        all(cid in cs for cs in arg_conds) if rule == "all"
                        else any(cid in cs for cs in arg_conds)
                    )
                )
            cond_tuple = (conditions,) + arg_conds
            own = (conditions & self._implication_conds) if self._implications_own else cond_tuple
            core_key = (op, own, self._active_transfer_mask(op, cond_tuple))
            if core_key not in self._compiled_core:
                delta = delta_cache.get(core_key, _MISSING) if delta_cache is not None else _MISSING
                if delta is _MISSING:
                    delta = self._program_compact_delta(op, cond_tuple)
                if delta is not None:
                    native_pref = self._native_prefix(delta[1])
                    if native_pref is not None and hasattr(native_pref, "compile_batch"):
                        pid = id(delta[1])
                        bucket = pending_deltas.get(pid)
                        if bucket is None:
                            bucket = pending_deltas[pid] = (native_pref, [])
                        # Deduplicate core_key within bucket via _compiled_core sentinel
                        self._compiled_core[core_key] = None  # placeholder overwritten below
                        bucket[1].append((core_key, delta))
            aidxs: list[int] = []
            for x in ins:
                st = x[0]  # type: ignore[index]
                ai = arg_idx_by_state.get(st)
                if ai is None:
                    ai = len(arg_bytes)
                    arg_idx_by_state[st] = ai
                    arg_bytes.append(st.to_bytes(wb, "little"))
                aidxs.append(ai)
            task_info[idx] = (idx, op, cond_tuple, core_key, aidxs)

        # 2. Batch-compile all newly needed native programs per shared prefix in parallel.
        for native_pref, entries in pending_deltas.values():
            batch_args = [(d[0], d[2], d[3], d[4], d[5]) for _, d in entries]
            compiled = native_pref.compile_batch(batch_args)
            for (core_key, delta), nat in zip(entries, compiled, strict=True):
                self._compiled_core[core_key] = ("native", nat, 0, None, delta[0])

        # 3. Collect native evaluation samples (falling back to self.apply for any non-native).
        progs: list[Any] = []
        prog_idx_by_id: dict[int, int] = {}
        batch_samples: list[tuple[int, list[int]]] = []
        batch_meta: list[tuple[int, int]] = []  # (task_idx, cond_mask)
        for info in task_info:
            if info is None:
                continue
            idx, op, cond_tuple, _core_key, aidxs = info
            program = self._program(op, cond_tuple)
            if program is None:
                continue
            if program[0] == "native":
                _, nat, cond_mask, _, _ = program
                pid = id(nat)
                pi = prog_idx_by_id.get(pid)
                if pi is None:
                    pi = len(progs)
                    prog_idx_by_id[pid] = pi
                    progs.append(nat)
                batch_samples.append((pi, aidxs))
                batch_meta.append((idx, cond_mask))
            else:
                results[idx] = self.apply(op, tasks[idx][1])

        if batch_samples:
            outs = eval_fn(progs, arg_bytes, w, batch_samples)
            mask = self.mask
            from_bytes = int.from_bytes
            for (idx, cond_mask), out_bytes in zip(batch_meta, outs, strict=True):
                if out_bytes is not None:
                    results[idx] = (from_bytes(out_bytes, "little") & mask) | cond_mask
        return results

    def apply(self, op: str, args: Sequence[Node]) -> int | None:
        if len(args) == 2:
            in0 = self._input(args[0])
            if in0 is None:
                return None
            in1 = self._input(args[1])
            if in1 is None:
                return None
            arg_conditions = (in0[1], in1[1])
        elif len(args) == 1:
            in0 = self._input(args[0])
            if in0 is None:
                return None
            in1 = None
            arg_conditions = (in0[1],)
        else:
            inputs = [self._input(a) for a in args]
            if any(x is None for x in inputs):
                return None
            arg_conditions = tuple(x[1] for x in inputs)
        rules = self._cond_rules(op)
        if rules is None:
            return None
        if not rules:
            conditions: frozenset[str] = _EMPTY_FS
        else:
            conditions = frozenset(
                cid for cid, rule in rules
                if rule == "always" or (
                    all(cid in cs for cs in arg_conditions) if rule == "all"
                    else any(cid in cs for cs in arg_conditions)
                )
            )
        program = self._program(op, (conditions,) + arg_conditions)
        if program is None:
            return None
        if program[0] == "native":
            _, native, cond_mask, _, _ = program
            w = self.width
            wb = (w + 7) // 8 or 1
            if len(args) == 2:
                arg_bytes = [in0[0].to_bytes(wb, "little"), in1[0].to_bytes(wb, "little")]
            elif len(args) == 1:
                arg_bytes = [in0[0].to_bytes(wb, "little")]
            else:
                arg_bytes = [x[0].to_bytes(wb, "little") for x in inputs]
            out_bytes = native.apply(w, arg_bytes)
            if out_bytes is None:
                return None
            return (int.from_bytes(out_bytes, "little") & self.mask) | cond_mask
        (
            unit_closed, unit_sat, unit_wake,
            bin_closure, sat_closure, wake_closure,
            long_clauses, positives, pos_shifted, cond_mask,
            arg_cache,
        ) = program
        w = self.width
        known = unit_closed
        satisfied = unit_sat
        pending = unit_wake
        if len(args) == 2:
            k0 = (1, in0[0])
            c0 = arg_cache.get(k0)
            if c0 is None:
                ck = 0
                cs = 0
                cw = 0
                todo = in0[0] << w
                while todo:
                    low = todo & -todo
                    idx = low.bit_length() - 1
                    ck |= bin_closure[idx]
                    cs |= sat_closure[idx]
                    cw |= wake_closure[idx]
                    todo ^= low
                c0 = (ck, cs, cw)
                arg_cache[k0] = c0
            k1 = (2, in1[0])
            c1 = arg_cache.get(k1)
            if c1 is None:
                ck = 0
                cs = 0
                cw = 0
                todo = in1[0] << (w + w)
                while todo:
                    low = todo & -todo
                    idx = low.bit_length() - 1
                    ck |= bin_closure[idx]
                    cs |= sat_closure[idx]
                    cw |= wake_closure[idx]
                    todo ^= low
                c1 = (ck, cs, cw)
                arg_cache[k1] = c1
            known |= c0[0] | c1[0]
            satisfied |= c0[1] | c1[1]
            pending |= c0[2] | c1[2]
        elif len(args) == 1:
            k0 = (1, in0[0])
            c0 = arg_cache.get(k0)
            if c0 is None:
                ck = 0
                cs = 0
                cw = 0
                todo = in0[0] << w
                while todo:
                    low = todo & -todo
                    idx = low.bit_length() - 1
                    ck |= bin_closure[idx]
                    cs |= sat_closure[idx]
                    cw |= wake_closure[idx]
                    todo ^= low
                c0 = (ck, cs, cw)
                arg_cache[k0] = c0
            known |= c0[0]
            satisfied |= c0[1]
            pending |= c0[2]
        else:
            for i, x in enumerate(inputs, start=1):
                todo = x[0] << (i * w)
                while todo:
                    low = todo & -todo
                    idx = low.bit_length() - 1
                    known |= bin_closure[idx]
                    satisfied |= sat_closure[idx]
                    pending |= wake_closure[idx]
                    todo ^= low
        # Each even bit is a positive literal, and the adjacent odd bit its negation.
        falsified = ((known & positives) << 1) | ((known & pos_shifted) >> 1)
        if known & falsified:
            return None  # preserve the reference evaluator's contradiction diagnostics
        pending &= ~satisfied
        while pending:
            low = pending & -pending
            pending ^= low
            clause = long_clauses[low.bit_length() - 1]
            missing = clause & ~falsified
            if not missing:
                return None
            if missing & (missing - 1):
                continue
            idx = missing.bit_length() - 1
            added = bin_closure[idx]
            new_bits = added & ~known
            if not new_bits:
                continue
            known |= new_bits
            falsified |= ((new_bits & positives) << 1) | ((new_bits & pos_shifted) >> 1)
            if known & falsified:
                return None
            satisfied |= sat_closure[idx]
            pending = (pending | wake_closure[idx]) & ~satisfied
        return (known & self.mask) | cond_mask


def symmetric_operator(c: Content, op: str, axioms: Iterable[str] = ()) -> bool:
    """Whether the binary operator's transfer theorems are invariant under swapping its two
    arguments (clauses and side conditions together), so that ``op(a, b)`` and ``op(b, a)`` get the
    same row."""
    swap = {"arg1": "arg2", "arg2": "arg1"}

    def norm(t, sw: bool):
        r = (lambda role: swap.get(role, role)) if sw else (lambda role: role)
        return (frozenset(frozenset((r(role), p, v) for role, p, v in cl) for cl in t.clauses),
                frozenset((r(role), cid) for role, cid in t.conditions), t.status)

    ts = c.transfers(op, axioms)
    return Counter(norm(t, False) for t in ts) == Counter(norm(t, True) for t in ts)


@dataclass
class Closure:
    #: the undominated known spaces, in order of discovery (level, then size, then text)
    nodes: list[Node]
    levels: int  # levels computed beyond the content's spaces
    fixpoint: bool  # True if the last level computed added nothing new
    capped: bool  # True if max_nodes stopped it
    evaluations: int
    #: constructed spaces found and dropped because another known space refines them
    dominated: int = 0
    contradictions: list[str] = field(default_factory=list)
    seconds: float = 0.0
    #: undominated nodes per level
    by_level: dict[int, int] = field(default_factory=dict)
    #: spaces kept for a while and later dominated by a larger construction: no use for building,
    #: but they may be smaller witnesses to show
    retired: list[Node] = field(default_factory=list)
    #: per level computed: (constructions evaluated, spaces added, seconds)
    level_stats: list[tuple[int, int, float]] = field(default_factory=list)

    @property
    def witnesses(self) -> list[Node]:
        return self.nodes + self.retired


#: Worker state of a parallel closure (one process each): the content, the axioms, the status
#: and a cache of rows by expression.
_WORKER: dict[str, Any] = {}


def _worker_init(c: Content, axioms: tuple[str, ...], min_status: str) -> None:
    bits = _Bits(c)
    _WORKER.update(c=c, axioms=axioms, min_status=min_status, bits=bits, rows={},
                   candidates=_CandidateEvaluator(c, axioms, min_status, bits))


def _worker_row(e: Expr) -> Row:
    cache = _WORKER["rows"]
    if e not in cache:
        c, axioms = _WORKER["c"], _WORKER["axioms"]
        if isinstance(e, str):
            cache[e] = space_row(c, e, axioms)
        else:
            args = [Node(a, _worker_row(a), 0, 0, 0) for a in e[1]]
            cache[e] = _apply(c, e[0], args, axioms)
    return cache[e]


def _worker_bits(e: Expr) -> int | None:
    """The key bits of an expression's row (None if the row is contradictory)."""
    if isinstance(e, str):
        row = _worker_row(e)
    else:  # arguments are cached, candidates are not (most are discarded)
        args = [Node(a, _worker_row(a), 0, 0, 0) for a in e[1]]
        candidate_bits = _WORKER["candidates"].apply(e[0], args)
        if candidate_bits is not None:
            return candidate_bits
        row = _apply(_WORKER["c"], e[0], args, _WORKER["axioms"])
    if row.contradictions:
        return None
    return _WORKER["bits"].of(_WORKER["c"], row.subject, row, _WORKER["min_status"])


#: Levels with fewer candidate constructions than this are evaluated in the main process.
PARALLEL_THRESHOLD = 3000


def default_jobs() -> int:
    import os

    return max(1, min(16, (os.cpu_count() or 1)))


def _ordered_candidates(ops, sym, frontier: Sequence[Node], older: Sequence[Node]):
    """Merge sorted candidate streams without materialising the quadratic pair list.

    Preserve the original orientation of symmetric pairs and the exact ordering
    by expression size then rendered text. Each binary stream fixes one argument;
    its other argument is sorted with the delimiter that follows it in the text.
    """
    # Fast exact path for uniform size-1 frontiers whose identifiers contain no delimiter
    # characters (e.g. canonical space ids at depth 1): every unary expression has size 2 and
    # every binary expression has size 3, and ASCII '(' < ')' < ',' < '-' < '0' < 'a', so nested
    # loops over pre-sorted operators and operands yield the exact order without heapq.merge.
    if (not older and frontier
            and all(n.size == 1 and all(ch > "," for ch in n.text) for n in frontier)
            and all(all(ch > "," for ch in o.id) for o in ops)):
        unary_ops = sorted((o for o in ops if o.arity == 1), key=lambda o: o.id + "(")
        binary_ops = sorted((o for o in ops if o.arity == 2), key=lambda o: o.id + "(")
        right_order = sorted(enumerate(frontier), key=lambda x: x[1].text + ")")
        left_order = sorted(enumerate(frontier), key=lambda x: x[1].text + ", ")
        n_f = len(frontier)
        count = (
            len(unary_ops) * n_f
            + sum(n_f * (n_f + 1) // 2 if sym[o.id] else n_f * n_f for o in binary_ops)
        )

        def fast_stream():
            for o in unary_ops:
                oid = o.id
                for _, a in right_order:
                    yield oid, (a,)
            for o in binary_ops:
                oid = o.id
                if sym[oid]:
                    for i, a in left_order:
                        for j, b in right_order:
                            if j >= i:
                                yield oid, (a, b)
                else:
                    for _, a in left_order:
                        for _, b in right_order:
                            yield oid, (a, b)

        return fast_stream(), count

    def key(candidate):
        op, args = candidate
        return (1 + sum(a.size for a in args), expr_str((op, tuple(a.expr for a in args))))

    right = sorted([(n, -1) for n in older] + list(zip(frontier, range(len(frontier)))),
                   key=lambda x: (x[0].size, x[0].text + ")"))
    left = sorted(older, key=lambda n: (n.size, n.text + ", "))

    def forward(op, a, minimum):
        for b, index in right:
            if index == -1 or index >= minimum:
                yield op, (a, b)

    def backward(op, a):
        for b in left:
            yield op, (b, a)

    streams = []
    count = 0
    for o in ops:
        if o.arity == 1:
            streams.append(iter(sorted(((o.id, (a,)) for a in frontier), key=key)))
            count += len(frontier)
        elif sym[o.id]:
            streams.extend(forward(o.id, a, i) for i, a in enumerate(frontier))
            count += len(frontier) * len(older) + len(frontier) * (len(frontier) + 1) // 2
        else:
            streams.extend(forward(o.id, a, 0) for a in frontier)
            streams.extend(backward(o.id, a) for a in frontier)
            count += len(frontier) * (len(frontier) + 2 * len(older))
    return heapq.merge(*streams, key=key), count


def closure(c: Content, min_status: str = "lean", assume: Iterable[str] = (), max_depth: int = DEFAULT_MAX_DEPTH,
            max_nodes: int = 20000, jobs: int = 1) -> Closure:
    """The content's spaces (those whose ``requires`` are assumed) and what the operators build from
    them, up to ``max_depth`` levels.

    Only **undominated** spaces are kept: a space whose definite values and established conditions
    are all among another known space's is dropped. This loses nothing: the derivation is unit
    propagation, which is monotone, so every construction from the dropped space has a row refined
    by the same construction from the other one, and every combination the dropped space (or a
    construction from it) witnesses, the other (or its construction) witnesses too. Candidates are
    tried cheapest first, so the expression kept for an information state is a smallest one found.

    With ``jobs > 1`` a large level is evaluated by worker processes (each gets a copy of ``c``); the
    main process re-evaluates every space it keeps and checks that it agrees, so the result is the
    same as with one job."""
    from .recipe_validation import ConditionalRecipe, validate_recipe

    t0 = time.perf_counter()
    axioms = tuple(sorted(axiom_closure(c, assume)))
    bits = _Bits(c)
    candidates = _CandidateEvaluator(c, axioms, min_status, bits)
    kept: dict[int, Node] = {}  # bits -> node (undominated)
    #: Transposed bitmask index over kept nodes: slot `i` has bit `1 << i` in `alive` and in
    #: `has_bit[j]` for every bit `j` present in `kept_bits_by_slot[i]`. Both refinement checks
    #: (`admissible`) and subsumption scans (`add`) reduce to C-speed bitwise ops on Python ints.
    total_bits = 2 * len(bits.prop) + len(bits.cond)
    nbytes = max(1, (total_bits + 7) // 8)
    try:
        from . import _query as _q
        _native_cls = getattr(_q, "BitsetFrontier", None)
    except ImportError:
        _native_cls = None
    native_frontier = _native_cls(total_bits) if _native_cls is not None else None
    kept_bits_by_slot: list[int] = []
    has_bit: list[int] = [] if native_frontier is not None else [0] * total_bits
    alive = 0
    all_seen_bits = 0
    retired: list[Node] = []  # kept for a while, then dominated by a later (larger) construction
    contradictions: list[str] = []
    dominated = 0

    def admissible(b: int) -> bool:
        nonlocal dominated
        if b in kept:
            return False
        if native_frontier is not None:
            if not native_frontier.admissible(b.to_bytes(nbytes, "little")):
                dominated += 1
                return False
            return True
        # b & ~k == 0 for some known k: refined by a known space
        if b:
            if b & ~all_seen_bits:
                return True
            cand = alive
            rem = b
            while rem and cand:
                low = rem & -rem
                cand &= has_bit[low.bit_length() - 1]
                rem ^= low
            refined = bool(cand)
        else:
            refined = bool(alive)
        if refined:
            dominated += 1
            return False
        return True

    def add(n: Node) -> None:
        nonlocal dominated, all_seen_bits, alive
        nb = n.bits
        if native_frontier is not None:
            _, retired_slots = native_frontier.add(nb.to_bytes(nbytes, "little"))
            for slot in retired_slots:
                retired.append(kept.pop(kept_bits_by_slot[slot]))
                dominated += 1
            kept_bits_by_slot.append(nb)
            kept[nb] = n
            return
        sub = alive
        rem = all_seen_bits & ~nb
        while rem and sub:
            low = rem & -rem
            sub -= sub & has_bit[low.bit_length() - 1]
            rem ^= low
        if sub:
            alive ^= sub
            while sub:
                sbit = sub & -sub
                k = kept_bits_by_slot[sbit.bit_length() - 1]
                retired.append(kept.pop(k))
                rem = k
                while rem:
                    low = rem & -rem
                    has_bit[low.bit_length() - 1] ^= sbit
                    rem ^= low
                dominated += 1
                sub ^= sbit
        slot = len(kept_bits_by_slot)
        kept_bits_by_slot.append(nb)
        sbit = 1 << slot
        kept[nb] = n
        alive |= sbit
        all_seen_bits |= nb
        rem = nb
        while rem:
            low = rem & -rem
            has_bit[low.bit_length() - 1] |= sbit
            rem ^= low

    from .content import prefetch_space_rows

    valid_sids = []
    for sid in c.spaces:
        try:
            validate_recipe(c, sid, axioms)
        except ConditionalRecipe:
            continue
        valid_sids.append(sid)
    if not axioms:
        prefetch_space_rows(c, valid_sids)
    level0 = []
    for sid in valid_sids:
        row = space_row(c, sid, axioms)
        if row.contradictions:
            contradictions += [f"{sid}: {m}" for m in row.contradictions]
            continue
        level0.append(Node(sid, row, 0, 1, bits.of(c, sid, row, min_status)))
    for n in sorted(level0, key=lambda n: n.text):
        if admissible(n.bits):
            add(n)
    ops = sorted((o for o in c.operators.values() if not o.stub and o.arity in (1, 2)), key=lambda o: o.id) if max_depth > 0 else []
    sym = {o.id: o.arity == 2 and symmetric_operator(c, o.id, axioms) for o in ops}
    evaluations = 0
    levels = 0
    fixpoint = False
    capped = False
    pool = None
    level_stats: list[tuple[int, int, float]] = []
    try:
        for depth in range(1, max_depth + 1):
            t_level, e_level = time.perf_counter(), evaluations
            frontier = [n for n in kept.values() if n.depth == depth - 1]
            if not frontier:
                fixpoint = True
                break
            older = [n for n in kept.values() if n.depth < depth - 1]
            cands, candidate_count = _ordered_candidates(ops, sym, frontier, older)
            parallel = jobs > 1 and candidate_count >= PARALLEL_THRESHOLD
            if parallel and pool is None:
                import multiprocessing

                pool = multiprocessing.get_context("spawn").Pool(
                    jobs, initializer=_worker_init, initargs=(c, axioms, min_status))
            batch = max(2000, 400 * jobs) if parallel else 2000
            added = 0

            def live(args: Sequence[Node]) -> bool:
                return all(a.bits in kept and kept[a.bits] is a for a in args)

            for start in range(0, candidate_count, batch):
                # drop candidates an argument of which has since been dominated: the refinement's
                # construction covers them
                todo = [x for x in islice(cands, batch) if live(x[1])]
                pre: list[int | None] | None = None
                if parallel:
                    exprs = [(op, tuple(a.expr for a in args)) for op, args in todo]
                    pre = pool.map(_worker_bits, exprs, chunksize=max(1, len(exprs) // (jobs * 4)))
                for i, (op, args) in enumerate(todo):
                    if not live(args):
                        continue
                    e = (op, tuple(a.expr for a in args))
                    evaluations += 1
                    candidate_bits = pre[i] if pre is not None else candidates.apply(op, args)
                    if candidate_bits is not None and not admissible(candidate_bits):
                        continue
                    if pre is None and candidate_bits is not None:
                        # Exact bitset evaluation succeeded without fallback: defer full derivation
                        # construction until `.row` is actually requested.
                        n = Node(
                            e, None, depth, 1 + sum(a.size for a in args), candidate_bits,
                            _row_loader=lambda _op=op, _args=args: _apply(c, _op, _args, axioms),
                            _bits_prop=bits.prop,
                        )
                    else:
                        row = _apply(c, op, args, axioms)
                        if row.contradictions:
                            contradictions += [f"{row.subject}: {m}" for m in row.contradictions]
                            continue
                        n = Node(e, row, depth, 1 + sum(a.size for a in args),
                                 bits.of(c, row.subject, row, min_status), _bits_prop=bits.prop)
                        if pre is not None:
                            if n.bits != pre[i]:
                                raise RuntimeError(f"worker and main process disagree on {row.subject}")
                        elif not admissible(n.bits):
                            continue
                    add(n)
                    added += 1
                    if len(kept) >= max_nodes:
                        capped = True
                        break
                if capped:
                    break
            levels = depth
            level_stats.append((evaluations - e_level, added, round(time.perf_counter() - t_level, 2)))
            if capped:
                break
            if not added:
                fixpoint = True
                break
    finally:
        if pool is not None:
            pool.terminate()
    nodes = sorted(kept.values(), key=lambda n: (n.depth, n.size, n.text))
    by_level = dict(sorted(Counter(n.depth for n in nodes).items()))
    return Closure(nodes, levels, fixpoint, capped, evaluations, dominated, contradictions,
                   time.perf_counter() - t0, by_level, sorted(retired, key=lambda n: (n.depth, n.size, n.text)),
                   level_stats)


# ---------------------------------------------------------------------------
# Witness rows over the analysed properties


@dataclass
class WitnessRow:
    """A distinct row over the analysed properties (definite values only), with the smallest
    known space that has it."""

    pos: int  # bit i: property i is true
    neg: int  # bit i: property i is false
    node: Node

    def literals(self, props: Sequence[str]) -> list[Literal]:
        return [(p, True) for i, p in enumerate(props) if self.pos >> i & 1] + \
               [(p, False) for i, p in enumerate(props) if self.neg >> i & 1]


def witness_rows(nodes: Iterable[Node], props: Sequence[str], min_status: str) -> list[WitnessRow]:
    """The distinct rows of the nodes over ``props``, each with a smallest node having it, smallest
    first (so that the first row witnessing a combination has a smallest known expression)."""
    best: dict[tuple[int, int], Node] = {}
    prop_shifts: list[tuple[int, int, int]] | None = None
    cached_map: dict[str, int] | None = None
    pmap_cache: tuple[dict[str, int], list[int | None], dict[str, int]] | None = None
    p_to_out = {p: i for i, p in enumerate(props)}
    n_props = len(props)
    min_rank = STATUS_RANK.get(min_status)
    for n in nodes:
        if n._row is None and n._bits_prop is not None:
            if n._bits_prop is not cached_map:
                cached_map = n._bits_prop
                prop_shifts = [(i, 2 * cached_map[p], 1 << i) for i, p in enumerate(props) if p in cached_map]
            b = n.bits
            pos = neg = 0
            for _, bit_i, out_bit in prop_shifts:
                v = (b >> bit_i) & 3
                if v == 1:
                    pos |= out_bit
                elif v == 2:
                    neg |= out_bit
                elif v == 3:
                    pos |= out_bit
                    neg |= out_bit
        else:
            row = n.row
            state = row.__dict__
            if "derivations" not in state and "_native" in state and min_rank is not None:
                given, result, prop_index, _ = state["_native"]
                if not hasattr(result, "frontier_pos_neg"):
                    pos = neg = 0
                    for i, p in enumerate(props):
                        d = row.derivations.get(p)
                        if d is not None and _good(d.status, min_status):
                            if d.value:
                                pos |= 1 << i
                            else:
                                neg |= 1 << i
                else:
                    if pmap_cache is None or pmap_cache[0] is not prop_index:
                        inv = [None] * len(prop_index)
                        for p, ti in prop_index.items():
                            oi = p_to_out.get(p)
                            if oi is not None:
                                inv[ti] = oi
                        pmap_cache = (prop_index, inv, p_to_out)
                    _, inv, _ = pmap_cache
                    pb, nb = result.frontier_pos_neg(inv, n_props, min_rank)
                    pos = int.from_bytes(pb, "little")
                    neg = int.from_bytes(nb, "little")
                    if given:
                        for p, d in given.items():
                            if p not in prop_index and (oi := p_to_out.get(p)) is not None and _good(d.status, min_status):
                                if d.value:
                                    pos |= 1 << oi
                                else:
                                    neg |= 1 << oi
            else:
                pos = neg = 0
                for i, p in enumerate(props):
                    d = row.derivations.get(p)
                    if d is not None and _good(d.status, min_status):
                        if d.value:
                            pos |= 1 << i
                        else:
                            neg |= 1 << i
        k = (pos, neg)
        if k not in best or (n.size, n.text) < (best[k].size, best[k].text):
            best[k] = n
    out = [WitnessRow(pos, neg, n) for (pos, neg), n in best.items()]
    out.sort(key=lambda w: (w.node.size, w.node.text))
    return out


# ---------------------------------------------------------------------------
# Enumeration


def _lit_index(i: int, v: bool) -> int:
    return 2 * i + (0 if v else 1)


@dataclass
class Search:
    """The witnessed-combination structure: for each literal index (2i: property i true, 2i+1:
    property i false), the bitset of witness rows having it."""

    props: list[str]
    rows: list[WitnessRow]
    with_lit: list[int]

    @classmethod
    def build(cls, props: Sequence[str], rows: Sequence[WitnessRow]) -> Search:
        with_lit = [0] * (2 * len(props))
        for j, w in enumerate(rows):
            for i in range(len(props)):
                if w.pos >> i & 1:
                    with_lit[2 * i] |= 1 << j
                if w.neg >> i & 1:
                    with_lit[2 * i + 1] |= 1 << j
        return cls(list(props), list(rows), with_lit)

    @property
    def all_rows(self) -> int:
        return (1 << len(self.rows)) - 1

    def witnesses(self, lits: Iterable[int]) -> int:
        """The bitset of rows having every literal (by index)."""
        out = self.all_rows
        for l in lits:
            out &= self.with_lit[l]
        return out

    def first_witness(self, lits: Iterable[int]) -> WitnessRow | None:
        b = self.witnesses(lits)
        return self.rows[(b & -b).bit_length() - 1] if b else None

    def minimal_unwitnessed(self, max_size: int) -> tuple[list[tuple[int, ...]], int]:
        """Every unwitnessed combination of at most ``max_size`` literals all of whose proper
        sub-combinations are witnessed (the minimal non-faces), as sorted literal-index tuples; and
        the number of witnessed combinations visited."""
        out: list[tuple[int, ...]] = []
        n2 = 2 * len(self.props)
        visited = 0

        def dfs(start: int, chosen: list[int], used: int, rows: int) -> None:
            nonlocal visited
            for l in range(start, n2):
                p = l >> 1
                if used >> p & 1:
                    continue
                rs = rows & self.with_lit[l]
                if rs:
                    visited += 1
                    if len(chosen) + 1 < max_size:
                        chosen.append(l)
                        dfs(l + 1 if l & 1 else l + 2, chosen, used | 1 << p, rs)
                        chosen.pop()
                    continue
                cand = chosen + [l]
                if all(self.witnesses(x for x in cand if x != drop) for drop in chosen):
                    out.append(tuple(cand))

        if max_size >= 1:
            dfs(0, [], 0, self.all_rows)
        out.sort(key=lambda t: (len(t), t))
        return out, visited


# ---------------------------------------------------------------------------
# Wording


def _plain(text: str) -> str:
    return text.replace("$", "")


def mention(c: Content, p: str) -> str:
    """The property's adjective (or noun), as a plain-text mention."""
    pr = c.properties[p]
    return _plain(pr.forms.mention) if pr.forms is not None and pr.forms.mention else pr.name


def display_order(literals: Iterable[Literal], props: Sequence[str]) -> list[Literal]:
    """Positive literals first, then negative ones, each in the analysed order."""
    idx = {p: i for i, p in enumerate(props)}
    return sorted(literals, key=lambda x: (not x[1], idx.get(x[0], len(idx)), x[0]))


def clause_text(c: Content, literals: Sequence[Literal]) -> str:
    """The clause the combination denies: ``¬Lindelöf ∨ ¬metrizable ∨ separable``."""
    return " ∨ ".join(("¬" if v else "") + mention(c, p) for p, v in literals)


def _and_list(items: Sequence[str], conj: str = "and") -> str:
    if len(items) <= 1:
        return "".join(items)
    return ", ".join(items[:-1]) + f" {conj} " + items[-1]


def reading(c: Content, literals: Sequence[Literal]) -> str:
    """The clause in words, from the recorded grammatical forms: "no space is Lindelöf and metrizable
    but not separable?", "every space is compact or Hausdorff?"."""
    forms = {p: c.properties[p].forms for p, _ in literals}
    pos = [p for p, v in literals if v]
    neg = [p for p, v in literals if not v]
    copular = all(f is not None and f.copular for f in forms.values())
    if not pos:  # the clause is a disjunction of positive literals
        if copular:
            return f"every space is {_and_list([mention(c, p) for p in neg], 'or')}?"
        return "every space " + _and_list([_plain(forms[p].predicate) if forms[p] else f"is {mention(c, p)}"
                                           for p in neg], "or") + "?"
    if copular:
        names = [mention(c, p) for p in neg]
        neg_text = ("" if not names else f"not {names[0]}" if len(names) == 1
                    else f"neither {names[0]} nor {names[1]}" if len(names) == 2
                    else f"none of {_and_list(names)}")
        body = _and_list([mention(c, p) for p in pos]) + (f" but {neg_text}" if neg_text else "")
        return f"no space is {body}?"

    def pred(p: str, v: bool) -> str:
        f = forms[p]
        return _plain(f.verb(v)) if f is not None else (f"is {mention(c, p)}" if v else f"is not {mention(c, p)}")

    body = _and_list([pred(p, True) for p in pos])
    if neg:
        body += " but " + _and_list([pred(p, False) for p in neg])
    return f"no space {body}?"


def combination_text(c: Content, literals: Sequence[Literal]) -> str:
    """The combination itself: ``Lindelöf, metrizable, ¬separable``."""
    return ", ".join(("" if v else "¬") + mention(c, p) for p, v in literals)


# ---------------------------------------------------------------------------
# Sources


@dataclass
class Sources:
    """What the annotations read: the π-Base layer, the book's merged chart view (example number,
    book property id) -> claim, the book's example names, and the book--π-Base space crosswalk
    (example number -> the π-Base spaces of a comparable correspondence). Each part is optional."""

    pibase: Any = None
    book: Mapping[tuple[int, str], Any] | None = None
    book_names: Mapping[int, str] = field(default_factory=dict)
    book_to_pibase: Mapping[int, tuple[str, ...]] = field(default_factory=dict)
    #: excluded from π-Base witnesses (their existence needs CH)
    pibase_ch_spaces: frozenset[str] = PIBASE_CH_SPACES


def load_sources() -> Sources:
    """The real π-Base snapshot, the second edition's chart layer and the book--π-Base crosswalk."""
    from . import SOURCES_DIR
    from .crosswalk import load_crosswalk
    from .merged import merged_view
    from .pibase import load_pibase
    from .sources import load_source

    book = load_source(SOURCES_DIR / "steen-seebach-2e")
    cw = load_crosswalk()
    return Sources(
        pibase=load_pibase(SOURCES_DIR / "pi-base"),
        book={(m.space, m.property): m for m in merged_view(book)},
        book_names={s.number: s.name for s in book.spaces},
        book_to_pibase={n: m.pibase for n, m in cw.spaces.items() if m.comparable},
    )


class _PiBaseIndex:
    """π-Base, prepared for many combinations: each space's deduced traits, and the theory in an
    incremental SAT solver (for refutations that need case analysis)."""

    def __init__(self, pb: Any):
        from .enumerate import Theory as PiTheory

        self.pb = pb
        self.values = {s: dict(pb.deduce(s).values) for s in sorted(pb.spaces)}
        self.contradictory = {s for s in pb.spaces if not pb.deduce(s).ok}
        self.asserted_count = Counter(s for s, _ in pb.traits)
        self.theory = PiTheory(pb.theorem_list())

    def refutation(self, lits: Mapping[str, bool]) -> dict | None:
        proof = self.pb.refute(lits)
        if proof is not None:
            return {"method": "propagation", "theorems": list(proof.theorems)}
        cl = [self.theory.lit(_atom(p, v)) for p, v in lits.items()]
        ok, core = self.theory.solve(cl)
        if ok:
            return None
        return {"method": "case analysis", "theorems": self.theory.minimal_theorems(cl, core)}

    def spaces_with(self, lits: Mapping[str, bool]) -> list[str]:
        return [s for s, vals in self.values.items() if all(vals.get(p) == v for p, v in lits.items())]


def _atom(p: str, v: bool):
    from .pibase import Atom

    return Atom(p, v)


# ---------------------------------------------------------------------------
# The analysis


@dataclass
class Combination:
    """A minimal unresolved combination with its annotations."""

    literals: tuple[Literal, ...]  # in display order
    #: for each literal, a smallest known space having all the other literals
    near: list[tuple[Literal, str]] = field(default_factory=list)
    #: (axiom literal, expression) where one more axiom literal gives a witness
    axiom_witnesses: list[tuple[str, str]] = field(default_factory=list)
    #: recorded open problems: {"problem", "relation": contains|contained-in|equals} or
    #: {"cell": "space/property", "problem": id | None}
    problems: list[dict] = field(default_factory=list)
    pibase: dict | None = None
    book: dict | None = None
    category: str = "residue"

    @property
    def size(self) -> int:
        return len(self.literals)


#: Primary categories, in priority order (a combination gets the first that applies).
CATEGORIES = (
    ("problem", "asked by a recorded open problem"),
    ("ours-in-source", "a source says one of our own spaces has it (our row lacks the value)"),
    ("pibase-theorem", "π-Base's theorems refute it (a theorem to import or prove)"),
    ("source-space", "a source has a space with it, not yet imported (an example to import)"),
    ("under-axiom", "witnessed only under an extra axiom, through an independent value"),
    ("residue", "neither source settles it and no recorded problem asks it"),
)


@dataclass
class Analysis:
    options: Options
    properties: list[str]
    theory_theorems: int
    closure: Closure
    rows: list[WitnessRow]
    visited: int
    candidates: int  # minimal unwitnessed combinations (consistent or not)
    combinations: list[Combination]
    axiom_closures: dict[str, Closure] = field(default_factory=dict)
    timings: dict[str, float] = field(default_factory=dict)
    sources_loaded: bool = False
    not_comparable_pibase: list[str] = field(default_factory=list)  # analysed properties with no π-Base id
    not_comparable_book: list[str] = field(default_factory=list)  # analysed properties with no book id
    candidates_ranked: list[dict] = field(default_factory=list)
    cover: list[dict] = field(default_factory=list)
    uncovered: int = 0
    theorems_ranked: list[dict] = field(default_factory=list)
    #: the sets of not-yet-imported π-Base theorems that refutations need, with how many
    #: combinations each set settles (importing the whole set settles them)
    theorem_sets_ranked: list[dict] = field(default_factory=list)
    imported_pibase_theorems: list[str] = field(default_factory=list)


def _independent_axiom_literals(c: Content) -> list[str]:
    out = {a for sp in c.spaces.values() for v in sp.values.values() if v.value == "independent"
           for cs in v.cases for a in cs.axioms}
    return sorted(out)


def _sort_props(c: Content, props: Sequence[str]) -> list[str]:
    order = {p: i for i, p in enumerate(c.property_order)}
    content_order = {p: i for i, p in enumerate(c.properties)}
    return sorted(props, key=lambda p: (order.get(p, len(order)), content_order[p]))


def analyse(c: Content, opts: Options = Options(), sources: Sources | None = None) -> Analysis:
    """The minimal unresolved combinations over the analysed properties, annotated (when
    ``sources`` is given) and prioritised."""
    timings: dict[str, float] = {}
    t = time.perf_counter()
    props = _sort_props(c, analysed_properties(c, opts))
    theory = Theory(c, opts.min_status, opts.assume)
    cl = closure(c, opts.min_status, opts.assume, opts.max_depth, opts.max_nodes, opts.jobs)
    timings["closure"] = cl.seconds
    rows = witness_rows(cl.witnesses, props, opts.min_status)
    search = Search.build(props, rows)
    t1 = time.perf_counter()
    cands, visited = search.minimal_unwitnessed(opts.max_size)

    def lits_of(idx: Iterable[int]) -> list[Literal]:
        return [(props[l >> 1], not l & 1) for l in idx]

    found = [x for x in cands if theory.consistent(lits_of(x))]
    timings["enumeration"] = time.perf_counter() - t1
    theory_size = len(theory.theorems)
    combos = []
    for x in found:
        lits = display_order(lits_of(x), props)
        cmb = Combination(tuple(lits))
        for drop in x:
            w = search.first_witness(y for y in x if y != drop)
            cmb.near.append((lits_of([drop])[0], w.node.text if w else "?"))
        combos.append(cmb)
    # witnesses under one more axiom literal, through independent values
    axiom_closures: dict[str, Closure] = {}
    if opts.axiom_witnesses and combos:
        assumed = axiom_closure(c, opts.assume)
        for lit in _independent_axiom_literals(c):
            neg = lit[1:] if lit.startswith("~") else "~" + lit
            if lit in assumed or neg in assumed:
                continue
            acl = closure(c, opts.min_status, tuple(opts.assume) + (lit,), min(opts.max_depth, opts.axiom_depth),
                          opts.max_nodes, opts.jobs)
            axiom_closures[lit] = acl
            asearch = Search.build(props, witness_rows(acl.witnesses, props, opts.min_status))
            for cmb in combos:
                idx = [_lit_index(props.index(p), v) for p, v in cmb.literals]
                w = asearch.first_witness(idx)
                if w is not None:
                    cmb.axiom_witnesses.append((lit, w.node.text))
        timings["axiom witnesses"] = sum(a.seconds for a in axiom_closures.values())
    an = Analysis(opts, props, theory_size, cl, rows, visited, len(cands), combos, axiom_closures, timings)
    _annotate_problems(c, an, theory)
    theory.close()
    if sources is not None:
        t2 = time.perf_counter()
        _annotate_sources(c, an, sources)
        timings["annotation"] = time.perf_counter() - t2
    for cmb in combos:
        cmb.category = _category(cmb)
    timings["total"] = time.perf_counter() - t
    return an


#: How a combination relates to an open problem's combinations (through the theory).
PROBLEM_RELATIONS = {
    "equivalent": "is equivalent to a combination asked by",
    "witness-answers": "would, if witnessed, answer",
    "answer-witnesses": "would be witnessed by a positive answer to",
}


def _annotate_problems(c: Content, an: Analysis, theory: Theory) -> None:
    """Recorded open problems: a problem relates to a combination C when, through the theory, every
    space with C has one of the problem's combinations (a witness of C answers the problem), or every
    space with one of them has C (a positive answer witnesses C), or both; plain containment is the
    special case. And an open cell relates to C when its space has every other literal of C."""
    rows = {}
    for cmb in an.combinations:
        lits = list(cmb.literals)
        for pr in c.open_problems.values():
            if pr.status != "open" or not pr.combinations:
                continue
            fwd = theory.entails_some(lits, pr.combinations)
            back = [comb for comb in pr.combinations if theory.entails(comb, lits)]
            if fwd or back:
                rel = "equivalent" if fwd and back else "witness-answers" if fwd else "answer-witnesses"
                cmb.problems.append({"problem": pr.id, "relation": rel,
                                     "combinations": [_lits_json(comb) for comb in (back or pr.combinations)]})
        for sid, sp in c.spaces.items():
            for q, v in sp.values.items():
                if v.value != "unknown" or q not in dict(cmb.literals):
                    continue
                if sid not in rows:
                    rows[sid] = space_row(c, sid, an.options.assume)
                r = rows[sid]
                others = [(p, b) for p, b in cmb.literals if p != q]
                ms = an.options.min_status
                if all((k := r.known(p)) is not None and k[0] == b and _good(k[1], ms)
                       for p, b in others):
                    cmb.problems.append({"cell": f"{sid}/{q}", "problem": v.problem})


def _annotate_sources(c: Content, an: Analysis, src: Sources) -> None:
    an.sources_loaded = True
    an.not_comparable_pibase = [p for p in an.properties if not c.properties[p].cross_ids.get("pi-base")]
    an.not_comparable_book = [p for p in an.properties if not c.properties[p].cross_ids.get("steen-seebach")]
    ours_pibase = {s: sid for sid, sp in c.spaces.items() for s in sp.pibase_ids}
    ours_book: dict[int, str] = {}
    for sid, sp in c.spaces.items():
        for n in sp.book_numbers:
            ours_book.setdefault(n, sid)
    for n, sid in ours_book.items():
        mapped = src.book_to_pibase.get(n, ())
        if len(mapped) == 1:
            ours_pibase.setdefault(mapped[0], sid)
    pbi = _PiBaseIndex(src.pibase) if src.pibase is not None else None
    book_numbers = sorted({n for n, _ in src.book}) if src.book is not None else []
    space_rows: dict[str, Row] = {}

    def our_row(sid: str) -> Row:
        if sid not in space_rows:
            space_rows[sid] = space_row(c, sid, an.options.assume)
        return space_rows[sid]

    def gaps(sid: str, lits: Sequence[Literal]) -> list[str]:
        r = our_row(sid)
        out = []
        for p, v in lits:
            k = r.known(p)
            if k is None or not _good(k[1], an.options.min_status):
                out.append(f"{p}: unknown here")
            elif k[0] != v:
                out.append(f"{p}: we say {'true' if k[0] else 'false'}")
        return out

    for cmb in an.combinations:
        lits = cmb.literals
        if pbi is not None:
            missing = [p for p, _ in lits if not c.properties[p].cross_ids.get("pi-base")]
            if missing:
                cmb.pibase = {"comparable": False, "missing": missing}
            else:
                mapped: dict[str, bool] = {}
                clash = False
                for p, v in lits:
                    q, positive = c.properties[p].pibase_literal  # a negated cross-id flips the value
                    v = v == positive
                    clash |= mapped.get(q, v) != v
                    mapped[q] = v
                if clash:
                    cmb.pibase = {"comparable": False, "missing": [],
                                  "note": "two properties map to one π-Base property"}
                else:
                    ws = []
                    for s in pbi.spaces_with(mapped):
                        w = {"space": s, "name": src.pibase.spaces[s].name, "ours": ours_pibase.get(s)}
                        if s in src.pibase_ch_spaces:
                            w["needs_ch"] = True
                        if s in pbi.contradictory:
                            w["contradictory"] = True
                        if w["ours"]:
                            w["gaps"] = gaps(w["ours"], lits)
                        ws.append(w)
                    cmb.pibase = {"comparable": True, "refuted": pbi.refutation(mapped), "witnesses": ws}
        if src.book is not None:
            missing = [p for p, _ in lits if not c.properties[p].cross_ids.get("steen-seebach")]
            if missing:
                cmb.book = {"comparable": False, "missing": missing}
            else:
                ws = []
                for n in book_numbers:
                    ok = True
                    for p, v in lits:
                        m = src.book.get((n, c.properties[p].cross_ids["steen-seebach"]))
                        if m is None or str(m.status) != ("has" if v else "lacks"):
                            ok = False
                            break
                    if ok:
                        w = {"number": n, "name": src.book_names.get(n, ""), "ours": ours_book.get(n),
                             "pibase": list(src.book_to_pibase.get(n, ()))}
                        if w["ours"]:
                            w["gaps"] = gaps(w["ours"], lits)
                        ws.append(w)
                cmb.book = {"comparable": True, "witnesses": ws}
    _prioritise(c, an, src, pbi, ours_pibase, ours_book)


def _category(cmb: Combination) -> str:
    pb, bk = cmb.pibase or {}, cmb.book or {}
    pw = pb.get("witnesses") or []
    bw = bk.get("witnesses") or []
    if any("relation" in x or x.get("problem") for x in cmb.problems):
        return "problem"
    if any(w.get("ours") for w in pw + bw):
        return "ours-in-source"
    if pb.get("refuted"):
        return "pibase-theorem"
    if any(not w.get("ours") and not w.get("needs_ch") for w in pw) or any(not w.get("ours") for w in bw):
        return "source-space"
    if cmb.axiom_witnesses:
        return "under-axiom"
    return "residue"


def _prioritise(c: Content, an: Analysis, src: Sources, pbi: _PiBaseIndex | None,
                ours_pibase: Mapping[str, str], ours_book: Mapping[int, str]) -> None:
    """Rank the spaces not yet imported and the π-Base theorems not yet imported."""
    # Units: a π-Base space not ours (with the book examples the crosswalk maps to it alone), or a
    # book example not ours with no single π-Base counterpart.
    unit_of_book: dict[int, str] = {}
    for n, mapped in src.book_to_pibase.items():
        if n not in ours_book and len(mapped) == 1 and mapped[0] not in ours_pibase:
            unit_of_book[n] = f"pi-base:{mapped[0]}"
    resolves: dict[str, set[int]] = defaultdict(set)
    for i, cmb in enumerate(an.combinations):
        for w in (cmb.pibase or {}).get("witnesses") or []:
            if not w.get("ours") and not w.get("needs_ch"):
                resolves[f"pi-base:{w['space']}"].add(i)
        for w in (cmb.book or {}).get("witnesses") or []:
            if not w.get("ours"):
                resolves[unit_of_book.get(w["number"], f"book:{w['number']}")].add(i)
    units = []
    for key, idx in resolves.items():
        kind, ident = key.split(":", 1)
        books: list[int] = []
        info: dict[str, Any] = {"unit": key}
        if kind == "pi-base":
            sp = src.pibase.spaces[ident]
            books = sorted({n for n, u in unit_of_book.items() if u == key}
                           | ({sp.counterexamples_id} if sp.counterexamples_id else set()))
            info.update(pibase=ident, name=sp.name, asserted_traits=pbi.asserted_count.get(ident, 0) if pbi else 0)
        else:
            books = [int(ident)]
            info.update(pibase=None, name=src.book_names.get(int(ident), ""), asserted_traits=None)
        info["book"] = books
        info["basic"] = any(n <= BASIC_BOOK_LIMIT for n in books)
        info["resolves"] = len(idx)
        info["combinations"] = sorted(idx)
        units.append(info)
    units.sort(key=lambda u: (-u["resolves"], not u["basic"], u["unit"]))
    an.candidates_ranked = units
    # greedy cover of every source-witnessed combination (ties: basic first, then id)
    todo = set().union(*(set(u["combinations"]) for u in units)) if units else set()
    cover = []
    while todo:
        best = min(units, key=lambda u: (-len(todo & set(u["combinations"])), not u["basic"], u["unit"]))
        gain = todo & set(best["combinations"])
        if not gain:
            break
        cover.append({**{k: v for k, v in best.items() if k != "combinations"}, "new": len(gain)})
        todo -= gain
    an.cover = cover
    an.uncovered = len(todo)
    # π-Base theorems not yet imported
    imported = sorted({x for t in c.theorems.values() for x in (t.cross_ids.get("pi-base") or [])})
    an.imported_pibase_theorems = imported
    if pbi is None:
        return
    mapped_props = {pr.pibase_literal[0] for pr in c.properties.values() if pr.pibase_literal is not None}
    alone: Counter = Counter()
    used: Counter = Counter()
    sets: Counter = Counter()
    for cmb in an.combinations:
        ref = (cmb.pibase or {}).get("refuted")
        if not ref:
            continue
        missing = [t for t in ref["theorems"] if t not in imported]
        ref["not_imported"] = missing
        for t in missing:
            used[t] += 1
        if len(missing) == 1:
            alone[missing[0]] += 1
        if missing:
            sets[tuple(sorted(missing))] += 1
    from .pibase import formula_properties

    ranked = []
    for t in used:
        th = src.pibase.theorems[t]
        props = list(dict.fromkeys(formula_properties(th.when) + formula_properties(th.then)))
        statement = _pi_formula(src.pibase, th.when) + " ⇒ " + _pi_formula(src.pibase, th.then)
        ranked.append({"theorem": t, "statement": statement,
                       "settles_alone": alone[t], "used_by": used[t],
                       "new_properties": [f"{p} ({src.pibase.properties[p].name})" for p in props
                                          if p not in mapped_props and p in src.pibase.properties]})
    ranked.sort(key=lambda r: (-r["settles_alone"], -r["used_by"], r["theorem"]))
    an.theorems_ranked = ranked
    an.theorem_sets_ranked = [{"theorems": list(k), "settles": n}
                              for k, n in sorted(sets.items(), key=lambda x: (-x[1], len(x[0]), x[0]))]


def _pi_formula(pb: Any, f: Any) -> str:
    from .pibase import And, Atom

    if isinstance(f, Atom):
        name = pb.properties[f.property].name if f.property in pb.properties else f.property
        return ("" if f.value else "¬") + _plain(name)
    joiner = " ∧ " if isinstance(f, And) else " ∨ "
    return "(" + joiner.join(_pi_formula(pb, s) for s in f.subs) + ")"


# ---------------------------------------------------------------------------
# Output


def _lits_json(lits: Iterable[Literal]) -> list[str]:
    return [("" if v else "~") + p for p, v in lits]


def combination_json(c: Content, cmb: Combination) -> dict:
    return {
        "size": cmb.size,
        "combination": _lits_json(cmb.literals),
        "clause": clause_text(c, cmb.literals),
        "reading": reading(c, cmb.literals),
        "category": cmb.category,
        "near_witnesses": [{"without": _lits_json([l])[0], "witness": e} for l, e in cmb.near],
        "axiom_witnesses": [{"axiom": a, "witness": e} for a, e in cmb.axiom_witnesses],
        "problems": cmb.problems,
        "pibase": cmb.pibase,
        "book": cmb.book,
    }


def summary(an: Analysis) -> dict:
    by_size = Counter(x.size for x in an.combinations)
    by_cat = Counter(x.category for x in an.combinations)
    out = {
        "properties": an.properties,
        "options": {"max_size": an.options.max_size, "max_depth": an.options.max_depth,
                    "min_status": an.options.min_status, "assume": list(an.options.assume)},
        "theory_theorems": an.theory_theorems,
        "closure": {"known_spaces": len(an.closure.nodes), "levels": an.closure.levels,
                    "fixpoint": an.closure.fixpoint, "depth_cap_hit": not an.closure.fixpoint and not an.closure.capped,
                    "node_cap_hit": an.closure.capped, "evaluations": an.closure.evaluations,
                    "dominated": an.closure.dominated, "by_level": an.closure.by_level,
                    "levels_evaluated_added_seconds": an.closure.level_stats,
                    "contradictions": an.closure.contradictions},
        "witness_rows": len(an.rows),
        "witnessed_combinations_visited": an.visited,
        "minimal_unwitnessed": an.candidates,
        "minimal_unresolved": len(an.combinations),
        "by_size": {str(k): by_size[k] for k in sorted(by_size)},
        "by_category": {k: by_cat.get(k, 0) for k, _ in CATEGORIES},
        "timings": {k: round(v, 2) for k, v in an.timings.items()},
    }
    if an.sources_loaded:
        pb = [x.pibase or {} for x in an.combinations]
        bk = [x.book or {} for x in an.combinations]
        out["annotations"] = {
            "pibase_not_comparable": sum(1 for x in pb if not x.get("comparable", True)),
            "pibase_refutes": sum(1 for x in pb if x.get("refuted")),
            "pibase_refutes_by_case_analysis_only": sum(1 for x in pb
                                                        if (x.get("refuted") or {}).get("method") == "case analysis"),
            "pibase_witness_not_ours": sum(1 for x in pb if any(not w.get("ours") for w in x.get("witnesses") or [])),
            "pibase_witness_ours": sum(1 for x in pb if any(w.get("ours") for w in x.get("witnesses") or [])),
            "pibase_refutes_and_has_witness": sum(1 for x in pb if x.get("refuted") and x.get("witnesses")),
            "book_not_comparable": sum(1 for x in bk if not x.get("comparable", True)),
            "book_witness_not_ours": sum(1 for x in bk if any(not w.get("ours") for w in x.get("witnesses") or [])),
            "book_witness_ours": sum(1 for x in bk if any(w.get("ours") for w in x.get("witnesses") or [])),
            "asked_by_problem": sum(1 for x in an.combinations if x.problems),
            "witnessed_under_axiom": sum(1 for x in an.combinations if x.axiom_witnesses),
            "properties_without_pibase_id": an.not_comparable_pibase,
            "properties_without_book_id": an.not_comparable_book,
        }
    return out


def to_json_obj(c: Content, an: Analysis) -> dict:
    return {
        "summary": summary(an),
        "combinations": [combination_json(c, x) for x in an.combinations],
        "spaces_to_import": [{k: v for k, v in u.items()} for u in an.candidates_ranked],
        "greedy_cover": an.cover,
        "pibase_theorems_to_import": an.theorems_ranked,
        "pibase_theorem_sets": an.theorem_sets_ranked,
        "residue": [combination_json(c, x) for x in an.combinations if x.category == "residue"],
        "witness_rows": [{"witness": w.node.text,
                          "row": _lits_json(display_order(w.literals(an.properties), an.properties))}
                         for w in an.rows],
    }


CSV_FIELDS = ("size", "combination", "clause", "reading", "category", "problems", "pibase_refuted_by",
              "pibase_witnesses", "book_witnesses", "axiom_witnesses", "near_witnesses")


def to_csv(c: Content, an: Analysis) -> str:
    buf = io.StringIO()
    w = csv.writer(buf, lineterminator="\n")
    w.writerow(CSV_FIELDS)
    for x in an.combinations:
        pb, bk = x.pibase or {}, x.book or {}
        ref = pb.get("refuted")
        w.writerow([
            x.size, " ".join(_lits_json(x.literals)), clause_text(c, x.literals), reading(c, x.literals), x.category,
            "; ".join(f"{p['problem']} ({p['relation']})" if "relation" in p else f"cell {p['cell']}"
                      for p in x.problems),
            "" if not pb.get("comparable", True) else (" ".join(ref["theorems"]) if ref else ""),
            "not comparable" if not pb.get("comparable", True) else
            " ".join(ww["space"] + (f"(ours:{ww['ours']})" if ww.get("ours") else "")
                     for ww in pb.get("witnesses") or []),
            "not comparable" if not bk.get("comparable", True) else
            " ".join(f"#{ww['number']}" + (f"(ours:{ww['ours']})" if ww.get("ours") else "")
                     for ww in bk.get("witnesses") or []),
            "; ".join(f"{a}: {e}" for a, e in x.axiom_witnesses),
            "; ".join(f"without {_lits_json([l])[0]}: {e}" for l, e in x.near),
        ])
    return buf.getvalue()


def _short_list(items: Sequence[str], limit: int = 4) -> str:
    items = list(items)
    if len(items) <= limit:
        return ", ".join(items)
    return ", ".join(items[:limit]) + f", ... ({len(items)} in all)"


def _combo_lines(c: Content, x: Combination, detail: bool = True) -> list[str]:
    lines = [f"  {clause_text(c, x.literals)}    ({reading(c, x.literals)})"]
    if not detail:
        return lines
    for p in x.problems:
        if "relation" in p:
            lines.append(f"      it {PROBLEM_RELATIONS[p['relation']]} problem {p['problem']}")
        else:
            asked = f" (problem {p['problem']})" if p["problem"] else " (no problem recorded)"
            lines.append(f"      open cell {p['cell']}{asked}: settling it could witness this")
    pb = x.pibase
    if pb is not None:
        if not pb.get("comparable", True):
            lines.append(f"      π-Base: not comparable (no π-Base id for {', '.join(pb['missing']) or '?'})")
        else:
            ref = pb.get("refuted")
            if ref:
                ni = ref.get("not_imported", ref["theorems"])
                lines.append(f"      π-Base refutes it ({ref['method']}): {' '.join(ref['theorems'])}"
                             + (f"; not yet imported: {' '.join(ni)}" if ni else "; all already cited by our theorems"))
            ws = pb.get("witnesses") or []
            ours = [w for w in ws if w.get("ours")]
            new = [w for w in ws if not w.get("ours")]
            if ours:
                lines.append("      π-Base says our space has it: " + "; ".join(
                    f"{w['space']} = {w['ours']} ({', '.join(w['gaps'])})" for w in ours))
            if new:
                lines.append("      π-Base spaces with it: " + _short_list(
                    [f"{w['space']} {w['name']}" + (" [needs CH]" if w.get("needs_ch") else "") for w in new]))
    bk = x.book
    if bk is not None:
        if not bk.get("comparable", True):
            lines.append(f"      book: not comparable (no book property for {', '.join(bk['missing'])})")
        else:
            ws = bk.get("witnesses") or []
            ours = [w for w in ws if w.get("ours")]
            new = [w for w in ws if not w.get("ours")]
            if ours:
                lines.append("      the book says our space has it: " + "; ".join(
                    f"#{w['number']} = {w['ours']} ({', '.join(w['gaps'])})" for w in ours))
            if new:
                lines.append("      book examples with it: "
                             + _short_list([f"#{w['number']} {w['name']}" for w in new]))
    for a, e in x.axiom_witnesses:
        lines.append(f"      witnessed under {a}: {e}")
    return lines


def to_text(c: Content, an: Analysis, top: int = 10) -> str:
    s = summary(an)
    cl = s["closure"]
    out = ["Minimal unresolved combinations", "=" * 31, ""]
    out.append(f"Properties ({len(an.properties)}): {', '.join(an.properties)}")
    out.append(f"Theory: {an.theory_theorems} implication theorems (status >= {an.options.min_status}"
               + (f", assuming {', '.join(an.options.assume)}" if an.options.assume else ", ZFC") + ")")
    cap = ("a fixpoint" if cl["fixpoint"] else "the node cap was hit" if cl["node_cap_hit"]
           else f"the depth cap ({an.options.max_depth}) was hit, not a fixpoint")
    out.append(f"Known spaces: {cl['known_spaces']} undominated, by level {cl['by_level']} "
               f"({cl['evaluations']} constructions evaluated, {cl['dominated']} dominated; {cap})")
    out.append("Levels (constructions evaluated, spaces added, seconds): "
               + ", ".join(f"{i}: {e}/{n}/{t}" for i, (e, n, t) in enumerate(an.closure.level_stats, start=1)))
    out.append(f"Distinct witness rows over the properties: {s['witness_rows']}")
    out.append(f"Size bound: {an.options.max_size} (exact up to it); minimal unwitnessed combinations "
               f"{s['minimal_unwitnessed']}, of which consistent (minimal unresolved) {s['minimal_unresolved']}")
    out.append("By size: " + (", ".join(f"{k}: {v}" for k, v in s["by_size"].items()) or "none"))
    out.append("By category:")
    for k, label in CATEGORIES:
        out.append(f"  {s['by_category'][k]:5d}  {k}: {label}")
    if "annotations" in s:
        a = s["annotations"]
        out.append("Annotations (overlapping):")
        for k, v in a.items():
            if isinstance(v, list):
                out.append(f"  {k}: {', '.join(v) or 'none'}")
            else:
                out.append(f"  {v:5d}  {k}")
    out.append("Timings (s): " + ", ".join(f"{k} {v}" for k, v in s["timings"].items()))
    if cl["contradictions"]:
        out += ["", "CONTRADICTIONS in the known spaces:"] + [f"  {m}" for m in cl["contradictions"]]

    small = [x for x in an.combinations if x.size <= 2]
    out += ["", "The trivial end (size 1 and 2)", "-" * 30]
    out += [ln for x in small for ln in _combo_lines(c, x)] or ["  none"]

    ours = [x for x in an.combinations if x.category == "ours-in-source"]
    if an.sources_loaded:
        out += ["", "A source says one of our own spaces has it", "-" * 42]
        out += [ln for x in ours for ln in _combo_lines(c, x)] or ["  none"]

        out += ["", f"Spaces to import, by the number of combinations they would witness (top {top})", "-" * 40]
        out.append("  (basic: among the book's first forty examples, by its own number, π-Base's counterexamples_id "
                   "or the crosswalk)")
        for u in an.candidates_ranked[:top]:
            book = f"  book #{', #'.join(map(str, u['book']))}" if u["book"] else ""
            out.append(f"  {u['resolves']:4d}  {u['unit']:<16} {u['name']}" + book
                       + ("  [basic]" if u["basic"] else "")
                       + (f"  ({u['asserted_traits']} asserted traits)" if u["asserted_traits"] is not None else ""))
        out += ["", "Greedy cover of every source-witnessed combination", "-" * 50]
        for u in an.cover:
            out.append(f"  +{u['new']:<4d} {u['unit']:<16} {u['name']}" + ("  [basic]" if u["basic"] else ""))
        if an.uncovered:
            out.append(f"  ({an.uncovered} combinations not covered)")

        out += ["", f"π-Base theorems to import (top {top}): combinations settled alone / refutations using it",
                "-" * 40]
        for r in an.theorems_ranked[:top]:
            out.append(f"  {r['settles_alone']:4d} / {r['used_by']:<4d} {r['theorem']}: {r['statement']}"
                       + (f"  [new properties: {', '.join(r['new_properties'])}]" if r["new_properties"] else ""))
        if not an.theorems_ranked:
            out.append("  none")
        else:
            out += ["", f"  the sets of them that refutations need (top {top}): combinations settled / set"]
            for r in an.theorem_sets_ranked[:top]:
                out.append(f"  {r['settles']:4d}  {' '.join(r['theorems'])}")

    residue = [x for x in an.combinations if x.category == "residue"]
    out += ["", "Residue: neither source settles it and no recorded problem asks it (smallest first)", "-" * 40]
    out += [ln for x in residue for ln in _combo_lines(c, x, detail=False)] or ["  none"]

    out += ["", "All minimal unresolved combinations", "-" * 35]
    for k, label in CATEGORIES:
        group = [x for x in an.combinations if x.category == k]
        if not group:
            continue
        out += ["", f"[{k}] {label}: {len(group)}"]
        for x in group:
            out += _combo_lines(c, x)
            out.append("      each smaller combination is witnessed: " + "; ".join(
                f"without {combination_text(c, [l])}: {e}" for l, e in x.near))
    return "\n".join(out) + "\n"


# ---------------------------------------------------------------------------
# CLI


def _csv_arg(text: str | None) -> tuple[str, ...]:
    return tuple(x.strip() for x in (text or "").split(",") if x.strip())


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(prog="python -m topology_by_example.frontier",
                                 description="Enumerate the minimal unresolved combinations of property values.")
    ap.add_argument("--max-size", type=int, default=DEFAULT_MAX_SIZE,
                    help="largest combination size (default %(default)s)")
    ap.add_argument("--max-depth", type=int, default=DEFAULT_MAX_DEPTH,
                    help="levels of constructions from the content's spaces (default %(default)s: to the fixpoint)")
    ap.add_argument("--max-nodes", type=int, default=20000, help="cap on the known spaces kept (default %(default)s)")
    g = ap.add_mutually_exclusive_group()
    g.add_argument("--study", help="analyse a study's (slice's) properties")
    g.add_argument("--properties", help="comma-separated property ids to analyse (default: the main properties)")
    ap.add_argument("--also", help="comma-separated secondary properties to analyse as main")
    ap.add_argument("--status", choices=STATUSES, default="lean", help="weakest status that counts (default lean)")
    ap.add_argument("--assume", help="comma-separated axiom literals to assume (e.g. ch,~tower-number-aleph-one)")
    ap.add_argument("--no-axiom-witnesses", action="store_true", help="skip witnesses under independent values' axioms")
    ap.add_argument("--axiom-depth", type=int, default=2,
                    help="closure depth for the witnesses under those axioms (default %(default)s)")
    ap.add_argument("--jobs", type=int, default=default_jobs(),
                    help="worker processes for the closure (default %(default)s; 1 for none)")
    ap.add_argument("--no-sources", action="store_true", help="skip the π-Base and book annotations")
    ap.add_argument("--top", type=int, default=10, help="entries in the ranked lists of the text report")
    ap.add_argument("--format", choices=("text", "json", "csv"), default="text")
    ap.add_argument("-o", "--output", help="write here instead of stdout")
    ap.add_argument("--content", default=str(CONTENT_DIR), help=argparse.SUPPRESS)
    args = ap.parse_args(argv)
    c = load_content(Path(args.content))
    props: tuple[str, ...] | None = None
    if args.study:
        if args.study not in c.slices:
            ap.error(f"unknown study {args.study!r}")
        props = c.slices[args.study].properties
    elif args.properties:
        props = _csv_arg(args.properties)
    opts = Options(properties=props, also=_csv_arg(args.also), min_status=args.status, assume=_csv_arg(args.assume),
                   max_size=args.max_size, max_depth=args.max_depth, max_nodes=args.max_nodes,
                   axiom_witnesses=not args.no_axiom_witnesses, axiom_depth=args.axiom_depth, jobs=args.jobs)
    try:
        an = analyse(c, opts, None if args.no_sources else load_sources())
    except ValueError as exc:
        ap.error(str(exc))
    if args.format == "json":
        text = json.dumps(to_json_obj(c, an), indent=2, ensure_ascii=False) + "\n"
    elif args.format == "csv":
        text = to_csv(c, an)
    else:
        text = to_text(c, an, args.top)
    if args.output:
        Path(args.output).parent.mkdir(parents=True, exist_ok=True)
        Path(args.output).write_text(text, encoding="utf-8")
        s = summary(an)
        print(f"{s['minimal_unresolved']} minimal unresolved combinations ({s['by_size']}) written to {args.output}",
              file=sys.stderr)
    else:
        sys.stdout.write(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())

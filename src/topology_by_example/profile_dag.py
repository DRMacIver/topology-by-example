"""Profile reachability DAG, SCC condensation, and #SAT bounds analysis.

Given a set of target topological properties ``S`` (with optional ambient
properties held true), this module computes:

1. **Theory CNF & exact #SAT upper bounds** (:class:`TheoryCNF`):
   - ``U_zfc``: assignments to ``S`` consistent with all Lean-verified ZFC
     implications and characterisation-induced clauses.
   - ``U_cons``: assignments not ruled out by any certified consistent axiom
     context (checked per axiom context so incompatible axioms never combine
     falsely across auxiliary properties).
   - Optional ``U_scc`` / ``U_half`` upper bounds incorporating oriented
     canonical-representative equivalence and one-way injective schemas.

2. **Verified operator transfer engine** (:class:`OperatorEngine`):
   - Compiles all Lean-verified ``transfer`` theorems (``iff-all``,
     ``all-implies``, and general ``clauses`` with side conditions) for unary
     and binary operators.
   - Computes multi-operator witness closures for lower bounds ``L_zfc`` and
     ``L_cons``.
   - Evaluates exact forced images ``r -> r'`` for hypothetical unresolved
     profiles ``r`` (universally sound over all auxiliary properties outside
     ``S``).

3. **Explicit Profile DAG, Tarjan SCC condensation, and meta-#SAT**
   (:class:`ProfileDAG`, :func:`build_profile_dag`):
   - Over the unresolved profiles ``R = U \\ W``, constructs directed
     existence-implication edges ``A -> B`` from unary operators and binary
     operator sections ``G(-, S)`` with verified ZFC witnesses ``S``.
   - Condenses strongly connected components (mutually equivalent rows),
     ranks minimal sources (generators) and maximal sinks (obstructions) by
     cone size, and computes the exact meta-#SAT world count (consistent
     assignments to the existence propositions ``E_q`` on the condensed DAG).

Uses ``pyganak`` when installed (fast exact projected #SAT at all-305 scale)
and falls back to :mod:`topology_by_example.modelcount` for smaller instances
so unit tests run cleanly without optional native packages.
"""
from __future__ import annotations

import math
import time
from collections import Counter, defaultdict
from dataclasses import dataclass, field
from typing import Any, Iterable, Mapping, Sequence

from itertools import combinations
from pysat.solvers import Solver

from .content import (
    Content,
    ProfileFamily,
    Theorem,
    consistency_covered,
    induced_clauses,
    space_requirements,
    space_row,
)
from .modelcount import count_models as _fallback_count_models

try:  # the Rust unit propagation of ``OperatorEngine.evaluate_edge_literals``
    from ._query import UnitPropagator as _NATIVE_UNIT
except ImportError:  # no extension, or one built before the kernel
    _NATIVE_UNIT = None

try:
    import pyganak as _pyganak
except ImportError:  # pragma: no cover - optional fast #SAT backend
    _pyganak = None


Clause = tuple[int, ...]
ProfileBits = int  # bitmask over target property list

#: Mapping from theorem side conditions to canonical property literals.
SIDE_CONDITION_LITERAL: dict[str, tuple[str, bool]] = {
    "nonempty": ("empty-space-property", False),
    "nontrivial": ("subsingleton", False),
}


def has_pyganak() -> bool:
    """Return True if the fast ``pyganak`` exact #SAT backend is importable."""
    return _pyganak is not None


def exact_model_count(
    nvars: int,
    clauses: Sequence[Clause],
    sampling_set: Sequence[int] | None = None,
    *,
    prefer_pyganak: bool = True,
) -> tuple[int, str]:
    """Count exact models (or projected models) of a CNF.

    Returns ``(count, backend_name)`` where ``backend_name`` is ``'pyganak'``
    or ``'modelcount'``.
    """
    if prefer_pyganak and _pyganak is not None:
        cnt = _pyganak.Counter(verbose=0)
        cnt.new_vars(nvars)
        cnt.add_clauses(clauses)
        if sampling_set is not None:
            cnt.set_sampling_set(list(sampling_set))
        return int(cnt.count()), "pyganak"
    n, _stats = _fallback_count_models(clauses, nvars, sampling_set)
    return int(n), "modelcount"


def count_profile_family(family: ProfileFamily, target_props: Iterable[str],
                         assume: str | None = None) -> int:
    """Count distinct unions projected to the requested coordinates, including the empty union.

    The auxiliary bit for a generator says that *all* its projected changes
    are present. It is determined by the output. Requiring every changed
    bit to be covered counts outputs once even with redundant generators.
    Properties outside the family need no values for this lower bound.
    """
    requested = set(target_props)
    labels = {i for i, (p, _) in enumerate(family.initial, 1) if p in requested}
    terms = {tuple(sorted(labels.intersection(g.changes))) for g in family.active(assume)}
    terms.discard(())
    active = sorted({i for term in terms for i in term})
    if not active:
        return 1
    var = {label: i for i, label in enumerate(active, 1)}
    covers = {i: [] for i in active}
    clauses: list[Clause] = []
    for bit, term in enumerate(sorted(terms), len(var) + 1):
        for i in term:
            covers[i].append(bit)
            clauses.append((-bit, var[i]))
        clauses.append((bit, *(-var[i] for i in term)))
    clauses.extend((-var[i], *covers[i]) for i in active)
    return exact_model_count(len(var) + len(terms), clauses)[0]


def _family_guards(c: Content, family: ProfileFamily) -> list[str]:
    guards = sorted({g.axiom for g in family.generators if g.axiom})
    return [guard for guard in guards if consistency_covered(c, [guard])]


def profile_family_counts(c: Content, target_props: Sequence[str]) -> dict[str, dict[str, int]]:
    """Each conditional count uses one consistent hypothesis throughout."""
    results = {}
    for fid, family in c.profile_families.items():
        counts = {"zfc": count_profile_family(family, target_props)}
        for guard in _family_guards(c, family):
            counts[guard] = count_profile_family(family, target_props, guard)
        results[fid] = counts
    return results


def family_witness(family: ProfileFamily, requested: Mapping[str, bool],
                   assume: str | None = None) -> tuple[str, ...] | None:
    """Return the proved inputs for an exact or partial request, or None if unavailable."""
    if not requested.keys() <= dict(family.initial).keys():
        return None
    keep, change = set(), set()
    for i, (pid, initial) in enumerate(family.initial, 1):
        if pid in requested:
            (keep if requested[pid] == initial else change).add(i)
    # The largest permitted union covers the request iff any union does.
    selected = []
    for g in family.active(assume):
        if keep.isdisjoint(g.changes) and not change.isdisjoint(g.changes):
            selected.append(g.lean)
            change.difference_update(g.changes)
    return None if change else tuple(selected)


# ---------------------------------------------------------------------------
# 1. Theory CNF & Upper Bounds
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class TheoryCNF:
    """Propositional CNF extracted from Lean-verified implications in Content."""

    all_props: tuple[str, ...]
    var: Mapping[str, int]
    zfc_clauses: tuple[Clause, ...]
    #: Mapping from each conditional axiom tuple (e.g. ``('ch',)``) to its extra clauses.
    conditional_clauses: Mapping[tuple[str, ...], tuple[Clause, ...]]

    @property
    def nvars(self) -> int:
        return len(self.all_props)

    def lit(self, prop: str, value: bool) -> int:
        v = self.var[prop]
        return v if value else -v

    def ambient_units(self, ambient: Iterable[str]) -> list[Clause]:
        out: list[Clause] = []
        for a in ambient:
            if a.startswith("~"):
                out.append((-self.var[a[1:]],))
            else:
                out.append((self.var[a],))
        return out

    def count_zfc(
        self,
        target_props: Sequence[str] | None = None,
        ambient: Iterable[str] = (),
        extra_clauses: Sequence[Clause] = (),
    ) -> tuple[int, str]:
        clauses = list(self.zfc_clauses) + self.ambient_units(ambient) + list(extra_clauses)
        proj = None if target_props is None else [self.var[p] for p in target_props]
        return exact_model_count(self.nvars, clauses, proj)

    def count_all_conditional_union(
        self,
        target_props: Sequence[str] | None = None,
        ambient: Iterable[str] = (),
        *,
        allowed_contexts: Iterable[tuple[str, ...]] | None = None,
        extra_clauses: Sequence[Clause] = (),
    ) -> tuple[int, str]:
        """Count assignments surviving ZFC in every allowed conditional axiom context.

        When ``target_props is None``, there are no auxiliary variables outside
        the counted coordinates, so surviving every context is identical to
        satisfying the conjunction of all allowed conditional clauses.

        When ``target_props`` is a projected subset, each conditional context
        that references auxiliary variables outside ``target_props`` receives
        its own disjoint copy of the auxiliary variables while sharing the
        projected ``target_props`` variables. This computes the exact projected
        intersection ``∩_c {x : ∃y (ZFC ∧ amb ∧ extra ∧ C_c)(x, y)}`` without
        spurious cross-context contradictions (e.g. ``CH`` vs ``~CH``) on
        unprojected auxiliary properties.
        """
        base_clauses = list(self.zfc_clauses) + self.ambient_units(ambient) + list(extra_clauses)
        allowed = None if allowed_contexts is None else set(allowed_contexts)
        active_ctxs = [
            c_list
            for ctx, c_list in self.conditional_clauses.items()
            if (allowed is None or ctx in allowed) and c_list
        ]
        if target_props is None:
            clauses = list(base_clauses)
            for c_list in active_ctxs:
                clauses.extend(c_list)
            return exact_model_count(self.nvars, clauses, None)

        proj = [self.var[p] for p in target_props]
        proj_set = set(proj)
        if not active_ctxs:
            return exact_model_count(self.nvars, base_clauses, proj)

        # Fast exact path for enumerable slices (all studies <= 6000 rows): enumerate
        # ZFC models and check each conditional context separately in Glucose4.
        if len(proj) <= 35:
            rows, truncated = self.enumerate_models(
                target_props, ambient, limit=6000, extra_clauses=extra_clauses
            )
            if not truncated:
                allowed_map = {
                    ctx: cls
                    for ctx, cls in self.conditional_clauses.items()
                    if (allowed is None or ctx in allowed) and cls
                }
                excluded: set[ProfileBits] = set()
                if rows and allowed_map:
                    amb_units = self.ambient_units(ambient)
                    base_with_extra = list(self.zfc_clauses) + amb_units + list(extra_clauses)
                    for extra_cls in allowed_map.values():
                        with Solver(
                            name="g4",
                            bootstrap_with=[list(cl) for cl in (*base_with_extra, *extra_cls)],
                        ) as solver:
                            for bits in rows:
                                if bits in excluded:
                                    continue
                                assumps = [
                                    proj[i] if ((bits >> i) & 1) else -proj[i]
                                    for i in range(len(proj))
                                ]
                                if not solver.solve(assumptions=assumps):
                                    excluded.add(bits)
                return len(rows) - len(excluded), "exact-enum"

        # Compute pure-polarity auxiliary literals in base_clauses: if an auxiliary
        # variable v not in proj_set never appears as +v (resp. -v) in remaining
        # base_clauses, setting v=False (resp. v=True) satisfies every clause
        # containing -v (resp. +v) without ever falsifying base_clauses.
        rem_base = list(base_clauses)
        pure_sat_lits: set[int] = set()
        while True:
            pos_seen: set[int] = set()
            neg_seen: set[int] = set()
            for cl in rem_base:
                for l in cl:
                    av = abs(l)
                    if av not in proj_set:
                        if l > 0:
                            pos_seen.add(av)
                        else:
                            neg_seen.add(av)
            new_sat: set[int] = set()
            for v in range(1, self.nvars + 1):
                if v in proj_set or v in pure_sat_lits or -v in pure_sat_lits:
                    continue
                if v not in pos_seen:
                    new_sat.add(-v)
                elif v not in neg_seen:
                    new_sat.add(v)
            if not new_sat:
                break
            pure_sat_lits |= new_sat
            rem_base = [cl for cl in rem_base if not any(l in pure_sat_lits for l in cl)]

        # Clause-level split: clauses fully inside proj_set need no auxiliary copy;
        # clauses satisfied by a pure auxiliary literal whose negation does not
        # appear in the same context are always satisfiable and can be dropped.
        shared_cond: list[Clause] = []
        aux_ctxs: list[list[Clause]] = []
        for c_list in active_ctxs:
            ctx_lits = {lit for cl in c_list for lit in cl}
            ctx_safe_pure = {lit for lit in pure_sat_lits if -lit not in ctx_lits}
            cur_aux: list[Clause] = []
            for cl in c_list:
                if all(abs(lit) in proj_set for lit in cl):
                    shared_cond.append(cl)
                elif any(lit in ctx_safe_pure for lit in cl):
                    continue
                else:
                    cur_aux.append(cl)
            if cur_aux:
                aux_ctxs.append(cur_aux)

        if not aux_ctxs:
            return exact_model_count(self.nvars, base_clauses + shared_cond, proj)

        # Copy 0 reuses original variable ids 1..self.nvars; copies 1..k-1 allocate
        # fresh ids ONLY for auxiliary variables not in proj_set (duplicating only
        # clauses that actually touch auxiliary variables).
        aux_base_clauses = [cl for cl in base_clauses if any(abs(l) not in proj_set for l in cl)]
        all_clauses: list[Clause] = list(base_clauses) + shared_cond + list(aux_ctxs[0])
        next_var = self.nvars + 1
        for c_list in aux_ctxs[1:]:
            remap: dict[int, int] = {}
            for v in range(1, self.nvars + 1):
                if v in proj_set:
                    remap[v] = v
                else:
                    remap[v] = next_var
                    next_var += 1

            def _map_cl(cl: Clause, _rm: Mapping[int, int] = remap) -> Clause:
                return tuple(_rm[l] if l > 0 else -_rm[-l] for l in cl)

            for cl in aux_base_clauses:
                all_clauses.append(_map_cl(cl))
            for cl in c_list:
                all_clauses.append(_map_cl(cl))

        return exact_model_count(next_var - 1, all_clauses, proj)

    def enumerate_models(
        self,
        target_props: Sequence[str],
        ambient: Iterable[str] = (),
        *,
        limit: int | None = None,
        extra_clauses: Sequence[Clause] = (),
    ) -> tuple[list[ProfileBits], bool]:
        """Enumerate all ZFC-consistent bitmasks over ``target_props``.

        Returns ``(profiles, truncated)``. Bit ``i`` corresponds to
        ``target_props[i]``.
        """
        t_vars = [self.var[p] for p in target_props]
        clauses = list(self.zfc_clauses) + self.ambient_units(ambient) + list(extra_clauses)
        profiles: list[ProfileBits] = []
        truncated = False
        with Solver(name="g4", bootstrap_with=[list(c) for c in clauses]) as solver:
            while solver.solve():
                model = solver.get_model()
                assert model is not None
                bits = 0
                block: list[int] = []
                for i, v in enumerate(t_vars):
                    if v - 1 < len(model) and model[v - 1] > 0:
                        bits |= 1 << i
                        block.append(-v)
                    else:
                        block.append(v)
                profiles.append(bits)
                if limit is not None and len(profiles) >= limit:
                    solver.add_clause(block)
                    if solver.solve():
                        truncated = True
                    break
                solver.add_clause(block)
        return profiles, truncated


def extract_theory_cnf(c: Content, *, include_induced: bool = True) -> TheoryCNF:
    """Build :class:`TheoryCNF` from all Lean-verified implications in ``c``."""
    all_props = tuple(sorted(c.properties.keys()))
    var = {p: i + 1 for i, p in enumerate(all_props)}

    def lit(p: str, val: bool) -> int:
        return var[p] if val else -var[p]

    zfc_set: set[Clause] = set()
    cond_sets: dict[tuple[str, ...], set[Clause]] = defaultdict(set)

    theorems: list[Theorem] = list(c.theorems.values())
    if include_induced:
        theorems.extend(ic.theorem for ic in induced_clauses(c))

    for t in theorems:
        if t.kind != "implication" or t.status != "lean":
            continue
        lits: list[int] = []
        ok = True
        for p, val in t.hypotheses:
            if p not in var:
                ok = False
                break
            lits.append(lit(p, not val))
        for _target, cond_name in (t.conditions or ()):
            if cond_name in SIDE_CONDITION_LITERAL:
                cp, cval = SIDE_CONDITION_LITERAL[cond_name]
                if cp not in var:
                    ok = False
                    break
                lits.append(lit(cp, not cval))
            elif cond_name in var:
                lits.append(lit(cond_name, False))
            else:
                ok = False
                break
        if not ok:
            continue
        if t.conclusion is not None:
            cp, cval = t.conclusion
            if cp not in var:
                continue
            lits.append(lit(cp, cval))
        s = set(lits)
        if not s or any(-x in s for x in s):
            continue
        cl = tuple(sorted(s, key=abs))
        if t.axioms:
            ctx = tuple(sorted(t.axioms))
            cond_sets[ctx].add(cl)
        else:
            zfc_set.add(cl)

    return TheoryCNF(
        all_props=all_props,
        var=var,
        zfc_clauses=tuple(sorted(zfc_set)),
        conditional_clauses={ctx: tuple(sorted(cls)) for ctx, cls in sorted(cond_sets.items())},
    )


def decode_profile(bits: ProfileBits, props: Sequence[str]) -> dict[str, bool]:
    """Convert an integer bitmask over ``props`` to ``{prop: bool}``."""
    return {p: bool((bits >> i) & 1) for i, p in enumerate(props)}


def encode_profile(values: Mapping[str, bool], props: Sequence[str]) -> ProfileBits:
    """Convert a complete mapping over ``props`` to an integer bitmask."""
    bits = 0
    for i, p in enumerate(props):
        if values[p]:
            bits |= 1 << i
    return bits


# ---------------------------------------------------------------------------
# 2. Operator Transfer Engine (Unary & Binary Sections)
# ---------------------------------------------------------------------------


@dataclass
class CompiledOperator:
    """Compiled SAT relation for a single Lean-verified operator."""

    operator_id: str
    arity: int
    n_props: int
    #: Base CNF combining ZFC theory on arg(s) and result plus all ZFC transfer clauses.
    clauses: tuple[Clause, ...]
    arg1_offset: int = 0
    arg2_offset: int | None = None
    result_offset: int = 0
    theorem_count: int = 0
    #: the clauses among them that the theory about the arguments and the result does not hold
    #: (the transfer clauses), in order
    own_clauses: tuple[Clause, ...] = ()

    def var_for(self, target: str, prop_var: int) -> int:
        if target == "arg1":
            return self.arg1_offset + prop_var
        if target == "arg2":
            assert self.arg2_offset is not None
            return self.arg2_offset + prop_var
        if target == "result":
            return self.result_offset + prop_var
        raise ValueError(f"Unknown transfer target: {target!r}")

    def lit_for(self, target: str, prop_var: int, value: bool) -> int:
        v = self.var_for(target, prop_var)
        return v if value else -v


class OperatorEngine:
    """Evaluates Lean-verified unary operators and binary sections via SAT propagation."""

    def __init__(self, content: Content, theory: TheoryCNF):
        self.content = content
        self.theory = theory
        self.operators: dict[str, CompiledOperator] = {}
        self._solvers: dict[str, Solver] = {}
        #: the unit propagator of :meth:`evaluate_edge_literals` for the operators of an arity,
        #: with the variable that selects each operator's clauses (:meth:`_propagator`)
        self._propagators: dict[int, tuple[Any, dict[str, int]]] = {}
        #: the theory about the arguments and the result, in order, by arity
        self._theory_copies: dict[int, list[Clause]] = {}
        #: the solvers of :func:`verify_symbolic_reduction` and their clauses, by its canonical
        #: operator, ambient and properties (the solvers themselves under ``"solvers"``)
        self._reduction_solvers: dict[tuple, dict[str, Any]] = {}
        self._compile_all()

    def close(self) -> None:
        for s in self._solvers.values():
            s.delete()
        self._solvers.clear()
        self._propagators.clear()
        for held in self._reduction_solvers.values():
            for s in held["solvers"].values():
                s.delete()
        self._reduction_solvers.clear()

    def __enter__(self) -> OperatorEngine:
        return self

    def __exit__(self, *_exc) -> None:
        self.close()

    def _compile_all(self) -> None:
        by_op: dict[str, list[Theorem]] = defaultdict(list)
        for t in self.content.theorems.values():
            if t.kind == "transfer" and t.status == "lean" and not t.axioms and t.operator:
                by_op[t.operator].append(t)

        n = self.theory.nvars
        # the theory about each argument and the result, shared by the operators of an arity:
        # arity -> (its clauses, the same in order)
        theory_copies: dict[int, tuple[frozenset[Clause], list[Clause]]] = {}

        def theory_at(arity: int) -> tuple[frozenset[Clause], list[Clause]]:
            held = theory_copies.get(arity)
            if held is None:
                copies = {
                    tuple((l + offset if l > 0 else l - offset) for l in cl)
                    for offset in ((0, n, 2 * n) if arity == 2 else (0, n))
                    for cl in self.theory.zfc_clauses
                }
                held = theory_copies[arity] = (frozenset(copies), sorted(copies))
            return held

        for op_id, op in sorted(self.content.operators.items()):
            theorems = by_op.get(op_id, [])
            if not theorems:
                continue
            arity = op.arity
            if arity not in (1, 2):
                continue
            arg1_off = 0
            arg2_off = n if arity == 2 else None
            res_off = 2 * n if arity == 2 else n

            def lit(target: str, prop: str, val: bool) -> int:
                pv = self.theory.var[prop]
                off = arg1_off if target == "arg1" else (arg2_off if target == "arg2" else res_off)
                assert off is not None
                v = off + pv
                return v if val else -v

            # Theory on arg1, arg2 (if binary), and result
            theory_set, theory_sorted = theory_at(arity)
            self._theory_copies[arity] = theory_sorted
            clauses: set[Clause] = set()  # the transfer clauses that the theory does not hold

            used = 0
            for t in theorems:
                cond_lits: list[int] = []
                ok = True
                for targ, cond_name in (t.conditions or ()):
                    tgt = targ or "arg1"
                    if tgt == "arg2" and arity != 2:
                        ok = False
                        break
                    if cond_name in SIDE_CONDITION_LITERAL:
                        cp, cval = SIDE_CONDITION_LITERAL[cond_name]
                        if cp not in self.theory.var:
                            ok = False
                            break
                        cond_lits.append(lit(tgt, cp, not cval))
                    elif cond_name in self.theory.var:
                        cond_lits.append(lit(tgt, cond_name, False))
                    else:
                        ok = False
                        break
                if not ok:
                    continue

                raw_clauses: list[list[int]] = []
                if t.rule == "iff-all" and t.rule_property in self.theory.var:
                    p = t.rule_property
                    if arity == 1:
                        raw_clauses.append(cond_lits + [lit("arg1", p, False), lit("result", p, True)])
                        raw_clauses.append(cond_lits + [lit("arg1", p, True), lit("result", p, False)])
                    else:
                        raw_clauses.append(
                            cond_lits + [lit("arg1", p, False), lit("arg2", p, False), lit("result", p, True)]
                        )
                        raw_clauses.append(cond_lits + [lit("result", p, False), lit("arg1", p, True)])
                        raw_clauses.append(cond_lits + [lit("result", p, False), lit("arg2", p, True)])
                elif t.rule == "all-implies" and t.rule_property in self.theory.var:
                    p = t.rule_property
                    if arity == 1:
                        raw_clauses.append(cond_lits + [lit("arg1", p, False), lit("result", p, True)])
                    else:
                        raw_clauses.append(
                            cond_lits + [lit("arg1", p, False), lit("arg2", p, False), lit("result", p, True)]
                        )
                elif t.rule is None and t.clauses:
                    for cl in t.clauses:
                        cur = list(cond_lits)
                        cl_ok = True
                        for targ, p, val in cl:
                            if p not in self.theory.var or (targ == "arg2" and arity != 2):
                                cl_ok = False
                                break
                            cur.append(lit(targ, p, val))
                        if cl_ok:
                            raw_clauses.append(cur)
                else:
                    continue

                if raw_clauses:
                    used += 1
                    for rc in raw_clauses:
                        s = set(rc)
                        if s and not any(-x in s for x in s):
                            cl = tuple(sorted(s, key=abs))
                            if cl not in theory_set:
                                clauses.add(cl)

            if used:
                self.operators[op_id] = CompiledOperator(
                    operator_id=op_id,
                    arity=arity,
                    n_props=n,
                    # (two sorted runs: the sort merges them)
                    clauses=tuple(sorted(theory_sorted + sorted(clauses))),
                    own_clauses=tuple(sorted(clauses)),
                    arg1_offset=arg1_off,
                    arg2_offset=arg2_off,
                    result_offset=res_off,
                    theorem_count=used,
                )

    def _solver(self, op_id: str) -> Solver:
        s = self._solvers.get(op_id)
        if s is None:
            op = self.operators[op_id]
            s = Solver(name="g4", bootstrap_with=op.clauses)
            self._solvers[op_id] = s
        return s

    def arg_literals(self, vals: Mapping[str, bool], offset: int = 0) -> list[int]:
        """The assumption literals stating ``vals`` of the argument whose variables start after
        ``offset`` (0 for the first argument, ``theory.nvars`` for the second of a binary
        operator). They depend on the offset only, not on the operator, so a caller applying
        many operators to one row makes them once (:meth:`evaluate_edge_literals`)."""
        var = self.theory.var
        return [
            (offset + var[p]) if v else -(offset + var[p]) for p, v in vals.items() if p in var
        ]

    def slice_plan(
        self, target_props: Sequence[str], ambient: Sequence[str] = ()
    ) -> tuple[tuple[int, ...], tuple[int, ...]] | None:
        """What :meth:`evaluate_edge_literals` reads off a propagation for a slice: the signed
        theory literals the ambient hypotheses require of the result, and the theory variables
        of ``target_props`` in order. ``None`` if one of them is not a property of the theory
        (then no result is ever forced on the whole slice)."""
        var = self.theory.var
        amb: list[int] = []
        for a in ambient:
            name = a[1:] if a.startswith("~") else a
            if name not in var:
                return None
            amb.append(-var[name] if a.startswith("~") else var[name])
        if any(p not in var for p in target_props):
            return None
        return tuple(amb), tuple(var[p] for p in target_props)

    def evaluate_edge_literals(
        self,
        op_id: str,
        assumps: list[int],
        plan: tuple[tuple[int, ...], tuple[int, ...]] | None,
    ) -> ProfileBits | None:
        """:meth:`evaluate_edge_on_slice` by unit propagation, for arguments given as
        :meth:`arg_literals` and a slice given as its :meth:`slice_plan`."""
        if plan is None:
            return None
        if _NATIVE_UNIT is not None and op_id not in self._solvers:
            op = self.operators[op_id]
            propagator, selector = self._propagator(op.arity)
            return propagator.edge_bits((selector[op_id],), assumps, op.result_offset, *plan)
        return self._edge_literals_reference(op_id, assumps, plan)

    def evaluate_edge_literals_each(
        self,
        op_id: str,
        shared: list[int],
        each: Sequence[list[int]],
        plan: tuple[tuple[int, ...], tuple[int, ...]] | None,
    ) -> list[ProfileBits | None]:
        """``[evaluate_edge_literals(op_id, shared + lits, plan) for lits in each]``. (Unit
        propagation does not depend on the order of the assumptions, so the kernel propagates
        ``shared`` once and each of the others on top of it.)"""
        if plan is None:
            return [None] * len(each)
        if _NATIVE_UNIT is not None and op_id not in self._solvers:
            op = self.operators[op_id]
            propagator, selector = self._propagator(op.arity)
            return propagator.edge_bits_each(
                (selector[op_id],), shared, each, op.result_offset, *plan
            )
        return [self._edge_literals_reference(op_id, shared + lits, plan) for lits in each]

    def _propagator(self, arity: int) -> tuple[Any, dict[str, int]]:
        """The Rust unit propagator (``_query.UnitPropagator``) for the operators of ``arity``,
        and the variable selecting each of them.

        The clauses of an operator are the theory about its arguments and its result, the same
        forty thousand or so for every operator of an arity, and a few hundred transfer clauses
        of its own. One clause set holds the theory once and every operator's own clauses, each
        with one more literal: the negation of a variable of its operator, beyond the variables
        of the properties. With that variable *given*, the propagation is that of the operator's
        clauses alone (the other operators' own clauses can only set their variables false), and
        the propagator leaves out what it gives, as a solver leaves out what its clauses give on
        their own. So the memory read is the same from one operator to the next, where a solver
        for each made every propagation start cold."""
        held = self._propagators.get(arity)
        if held is None:
            top = (3 if arity == 2 else 2) * self.theory.nvars
            selector: dict[str, int] = {}
            clauses: list[Clause] = list(self._theory_copies[arity])
            for op_id, op in self.operators.items():
                if op.arity == arity:
                    top += 1
                    selector[op_id] = top
                    clauses.extend((*cl, -top) for cl in op.own_clauses)
            held = self._propagators[arity] = (_NATIVE_UNIT(clauses), selector)
        return held

    def _edge_literals_reference(
        self,
        op_id: str,
        assumps: list[int],
        plan: tuple[tuple[int, ...], tuple[int, ...]],
    ) -> ProfileBits | None:
        """The reference implementation of :meth:`evaluate_edge_literals`, with the SAT solver's
        propagation. The Rust kernel (``_query.UnitPropagator``) propagates the operator's
        clauses alone, as a solver does that has not yet been asked to solve anything. A solver
        that has (``compile_bitwise_sum`` and the exact backbone use the same one) also
        propagates what it learnt, so once an operator has a solver it is asked, as before the
        kernel: the answers stay those of the solver in every order of use."""
        ok, prop_lits = self._solver(op_id).propagate(assumptions=assumps)
        if not ok:
            return None
        res_off = self.operators[op_id].result_offset
        forced = set(prop_lits)
        amb, targets = plan
        for l in amb:
            if (l + res_off if l > 0 else l - res_off) not in forced:
                return None
        bits = 0
        for i, v in enumerate(targets):
            v += res_off
            if v in forced:
                bits |= 1 << i
            elif -v not in forced:
                return None
        return bits

    def forced_result_literals(
        self,
        op_id: str,
        arg1_vals: Mapping[str, bool],
        arg2_vals: Mapping[str, bool] | None = None,
        *,
        check_props: Sequence[str] | None = None,
        full_sat_backbone: bool = False,
    ) -> dict[str, bool] | None:
        """Compute forced truth values on ``result`` for an operator application.

        Returns ``None`` if the input assumptions are inconsistent with the
        operator's theory; otherwise returns ``{prop: bool}`` for every
        property in ``check_props`` (or all properties) forced by unit
        propagation (and optionally exact SAT backbone checks).
        """
        op = self.operators[op_id]
        solver = self._solver(op_id)
        assumps = self.arg_literals(arg1_vals, op.arg1_offset)
        if arg2_vals is not None:
            assert op.arg2_offset is not None
            assumps += self.arg_literals(arg2_vals, op.arg2_offset)

        ok, prop_lits = solver.propagate(assumptions=assumps)
        if not ok:
            return None

        res_off = op.result_offset
        n = op.n_props
        forced: dict[str, bool] = {}
        all_props = self.theory.all_props
        top = res_off + n
        for l in prop_lits:
            if l > res_off:
                if l <= top:
                    forced[all_props[l - res_off - 1]] = True
            elif l < -res_off and l >= -top:
                forced[all_props[-l - res_off - 1]] = False

        targets = self.theory.all_props if check_props is None else check_props
        if full_sat_backbone:
            # First ensure satisfiability under assumptions
            if not solver.solve(assumptions=assumps):
                return None
            for p in targets:
                if p in forced:
                    continue
                rv = op.var_for("result", self.theory.var[p])
                can_true = solver.solve(assumptions=assumps + [rv])
                can_false = solver.solve(assumptions=assumps + [-rv])
                if not can_true and not can_false:
                    return None
                if can_true and not can_false:
                    forced[p] = True
                elif can_false and not can_true:
                    forced[p] = False

        if check_props is not None:
            return {p: forced[p] for p in check_props if p in forced}
        return forced

    def evaluate_edge_on_slice(
        self,
        op_id: str,
        arg1_vals: Mapping[str, bool],
        target_props: Sequence[str],
        ambient: Sequence[str] = (),
        arg2_vals: Mapping[str, bool] | None = None,
        *,
        full_sat_backbone: bool = False,
    ) -> ProfileBits | None:
        """Return target bitmask ``r'`` if ``op(arg1[, arg2])`` forces all of ``target_props`` + ``ambient``."""
        if not full_sat_backbone:
            op = self.operators[op_id]
            assumps = self.arg_literals(arg1_vals, op.arg1_offset)
            if arg2_vals is not None:
                assert op.arg2_offset is not None
                assumps += self.arg_literals(arg2_vals, op.arg2_offset)
            return self.evaluate_edge_literals(op_id, assumps, self.slice_plan(target_props, ambient))
        amb_req: list[tuple[str, bool]] = []
        for a in ambient:
            if a.startswith("~"):
                amb_req.append((a[1:], False))
            else:
                amb_req.append((a, True))
        check = list(dict.fromkeys([*target_props, *(p for p, _ in amb_req)]))
        forced = self.forced_result_literals(
            op_id,
            arg1_vals,
            arg2_vals,
            check_props=check,
            full_sat_backbone=full_sat_backbone,
        )
        if forced is None:
            return None
        for ap, aval in amb_req:
            if forced.get(ap) is not aval:
                return None
        if not all(p in forced for p in target_props):
            return None
        return encode_profile(forced, target_props)


# ---------------------------------------------------------------------------
# 3. Tarjan SCC, Reachability Cones, and Meta-#SAT
# ---------------------------------------------------------------------------


def tarjan_scc(nodes: Sequence[int], adj: Mapping[int, Iterable[int]]) -> list[list[int]]:
    """Deterministic Tarjan strongly connected components algorithm.

    Returns SCCs as sorted lists of node IDs, ordered deterministically.
    """
    index_counter = 0
    indices: dict[int, int] = {}
    lowlink: dict[int, int] = {}
    stack: list[int] = []
    on_stack: set[int] = set()
    sccs: list[list[int]] = []

    # Iterative Tarjan to avoid Python recursion limits on large graphs
    for start in nodes:
        if start in indices:
            continue
        call_stack: list[tuple[int, list[int], int]] = []
        indices[start] = lowlink[start] = index_counter
        index_counter += 1
        stack.append(start)
        on_stack.add(start)
        call_stack.append((start, sorted(adj.get(start, ())), 0))

        while call_stack:
            v, nbrs, pos = call_stack[-1]
            if pos < len(nbrs):
                w = nbrs[pos]
                call_stack[-1] = (v, nbrs, pos + 1)
                if w not in indices:
                    indices[w] = lowlink[w] = index_counter
                    index_counter += 1
                    stack.append(w)
                    on_stack.add(w)
                    call_stack.append((w, sorted(adj.get(w, ())), 0))
                elif w in on_stack:
                    if indices[w] < lowlink[v]:
                        lowlink[v] = indices[w]
            else:
                call_stack.pop()
                if call_stack:
                    parent = call_stack[-1][0]
                    if lowlink[v] < lowlink[parent]:
                        lowlink[parent] = lowlink[v]
                if lowlink[v] == indices[v]:
                    comp: list[int] = []
                    while True:
                        w = stack.pop()
                        on_stack.remove(w)
                        comp.append(w)
                        if w == v:
                            break
                    comp.sort()
                    sccs.append(comp)

    sccs.sort(key=lambda c: (-len(c), c[0]))
    return sccs


def condense_dag(
    nodes: Sequence[int],
    adj: Mapping[int, Iterable[int]],
) -> tuple[list[list[int]], dict[int, int], dict[int, set[int]], dict[int, set[int]]]:
    """Condense a directed graph into its SCC DAG.

    Returns ``(sccs, node_to_scc, dag_out, dag_in)``.
    """
    sccs = tarjan_scc(nodes, adj)
    node_to_scc: dict[int, int] = {}
    for cid, comp in enumerate(sccs):
        for u in comp:
            node_to_scc[u] = cid
    dag_out: dict[int, set[int]] = {cid: set() for cid in range(len(sccs))}
    dag_in: dict[int, set[int]] = {cid: set() for cid in range(len(sccs))}
    for u in nodes:
        cu = node_to_scc[u]
        for v in adj.get(u, ()):
            if v not in node_to_scc:
                continue
            cv = node_to_scc[v]
            if cu != cv:
                dag_out[cu].add(cv)
                dag_in[cv].add(cu)
    return sccs, node_to_scc, dag_out, dag_in


def compute_cones(
    num_sccs: int,
    dag_out: Mapping[int, Iterable[int]],
    dag_in: Mapping[int, Iterable[int]],
) -> tuple[list[set[int]], list[set[int]]]:
    """Compute transitive upward (reachable from q) and downward (reaching q) SCC cones."""
    # Topological order via Kahn's algorithm
    indeg = {q: len(set(dag_in.get(q, ()))) for q in range(num_sccs)}
    order: list[int] = []
    ready = [q for q in range(num_sccs) if indeg[q] == 0]
    while ready:
        u = ready.pop()
        order.append(u)
        for v in dag_out.get(u, ()):
            indeg[v] -= 1
            if indeg[v] == 0:
                ready.append(v)

    down: list[set[int]] = [{q} for q in range(num_sccs)]
    for u in order:
        for v in dag_out.get(u, ()):
            down[v] |= down[u]

    up: list[set[int]] = [{q} for q in range(num_sccs)]
    for u in reversed(order):
        for v in dag_out.get(u, ()):
            up[u] |= up[v]

    return up, down


def _weakly_connected_components(
    num_nodes: int,
    dag_out: Mapping[int, Iterable[int]],
    hyperedges: Sequence[tuple[int, int, int]] = (),
) -> list[list[int]]:
    """Decompose a directed graph (+ optional binary hyperedges) into weakly connected components."""
    undir: list[set[int]] = [set() for _ in range(num_nodes)]
    for u in range(num_nodes):
        for v in dag_out.get(u, ()):
            if u != v and 0 <= v < num_nodes:
                undir[u].add(v)
                undir[v].add(u)
    for u, v, w in hyperedges:
        if 0 <= u < num_nodes and 0 <= v < num_nodes and 0 <= w < num_nodes:
            for a, b in ((u, v), (u, w), (v, w)):
                if a != b:
                    undir[a].add(b)
                    undir[b].add(a)

    visited = [False] * num_nodes
    comps: list[list[int]] = []
    for start in range(num_nodes):
        if visited[start]:
            continue
        comp: list[int] = []
        stack = [start]
        visited[start] = True
        while stack:
            cur = stack.pop()
            comp.append(cur)
            for nb in undir[cur]:
                if not visited[nb]:
                    visited[nb] = True
                    stack.append(nb)
        comp.sort()
        comps.append(comp)
    comps.sort(key=lambda c: (-len(c), c[0]))
    return comps


def count_dag_worlds(
    num_sccs: int,
    dag_out: Mapping[int, Iterable[int]],
    *,
    hyperedges: Sequence[tuple[int, int, int]] = (),
    prefer_pyganak: bool = True,
    max_component_size: int | None = None,
) -> tuple[int | None, float | None, str]:
    """Count consistent existence truth assignments (upper sets) on the condensed DAG.

    Factors automatically across weakly connected components:
    ``W(G) = prod_C W(C)``, ``log2 W(G) = sum_C log2 W(C)``.

    Each SCC ``q`` has a Boolean existence variable ``E_q``.
    Each directed edge ``u -> v`` adds the 2-clause ``(-E_u, E_v)``.
    Each optional binary hyperedge ``(u, v, w)`` ("if u and v exist, then w exists")
    adds the 3-clause ``(-E_u, -E_v, E_w)``.

    Returns ``(worlds, log2_worlds, backend)``. When ``log2_worlds > 4096``,
    ``worlds`` is returned as ``None`` to avoid gigantic integer materialisation
    while ``log2_worlds`` remains exact. If any component exceeds
    ``max_component_size``, returns ``(None, None, 'skipped')``.
    """
    if num_sccs == 0:
        return 1, 0.0, "trivial"

    use_ganak = prefer_pyganak and _pyganak is not None
    cap = max_component_size
    if cap is None:
        cap = 5000 if use_ganak else 45

    comps = _weakly_connected_components(num_sccs, dag_out, hyperedges)

    # Index hyperedges by component representative
    node_to_comp: dict[int, int] = {}
    for cid, comp in enumerate(comps):
        for u in comp:
            node_to_comp[u] = cid
    comp_hyper: dict[int, list[tuple[int, int, int]]] = defaultdict(list)
    for u, v, w in hyperedges:
        if u != w and v != w and u in node_to_comp:
            comp_hyper[node_to_comp[u]].append((u, v, w))

    total_bits = 0.0
    total_worlds: int | None = 1
    backends_used: set[str] = set()

    for cid, comp in enumerate(comps):
        k = len(comp)
        if k == 1:
            total_bits += 1.0
            if total_worlds is not None:
                if total_bits <= 4096:
                    total_worlds *= 2
                else:
                    total_worlds = None
            continue
        local_hyp = comp_hyper.get(cid, ())
        if k == 2 and not local_hyp:
            # Connected 2-node DAG has exactly one directed edge u -> v -> 3 upper sets
            total_bits += math.log2(3)
            if total_worlds is not None:
                if total_bits <= 4096:
                    total_worlds *= 3
                else:
                    total_worlds = None
            continue
        if k > cap:
            return None, None, "skipped"

        local_idx = {u: i + 1 for i, u in enumerate(comp)}
        local_clauses: list[Clause] = []
        for u in comp:
            lu = local_idx[u]
            for v in sorted(dag_out.get(u, ())):
                if v != u and v in local_idx:
                    local_clauses.append((-lu, local_idx[v]))
        for u, v, w in local_hyp:
            lu, lv, lw = local_idx[u], local_idx[v], local_idx[w]
            local_clauses.append(tuple(sorted({-lu, -lv, lw}, key=abs)))

        w_comp, bname = exact_model_count(k, local_clauses, None, prefer_pyganak=prefer_pyganak)
        backends_used.add(bname)
        if w_comp <= 0:
            return 0, 0.0, bname
        total_bits += math.log2(w_comp)
        if total_worlds is not None:
            if total_bits <= 4096:
                total_worlds *= w_comp
            else:
                total_worlds = None

    backend = "+".join(sorted(backends_used)) if backends_used else "analytic"
    return total_worlds, total_bits, backend


# ---------------------------------------------------------------------------
# 3b. SAT-Verified Symbolic RowReduction & SCC-Collapsed #SAT Upper Bounds
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class SymbolicReduction:
    """A SAT-verified symbolic row reduction ``X -> canonical_op(X) -> inverse_op(canonical_op(X))``.

    Over every profile satisfying ``guard``, ``canonical_op(X)`` is guaranteed to
    satisfy ``canonical_lit`` (which is disjoint from ``guard``), and
    ``inverse_op(canonical_op(X))`` is guaranteed to reproduce the exact same
    ``target_props`` profile as ``X`` deterministically from the ``target_props``
    profile of ``canonical_op(X)``.

    Therefore every row in ``guard`` has its existence completely determined by
    rows satisfying ``canonical_lit`` (and when ``profile_deterministic_forward``
    holds, forms an explicit 1-to-1 2-cycle SCC with its canonical image).
    Blocking ``guard`` with ``blocking_clause`` yields a sound upper bound on
    independent / SCC-condensed rows at arbitrary scale (including all-305).
    """

    canonical_op: str
    inverse_op: str
    guard: tuple[tuple[str, bool], ...]
    canonical_lit: tuple[str, bool]
    verified: bool
    profile_deterministic_forward: bool
    blocking_clause: Clause
    collapsed_rows_zfc: int | None = None

    def to_dict(self) -> dict:
        return {
            "canonical_op": self.canonical_op,
            "inverse_op": self.inverse_op,
            "guard": [p if v else f"~{p}" for p, v in self.guard],
            "canonical_lit": self.canonical_lit[0] if self.canonical_lit[1] else f"~{self.canonical_lit[0]}",
            "verified": self.verified,
            "profile_deterministic_forward": self.profile_deterministic_forward,
            "collapsed_rows_zfc": self.collapsed_rows_zfc,
        }


def _shift_clauses(clauses: Sequence[Clause], offset: int) -> list[Clause]:
    return [tuple((l + offset if l > 0 else l - offset) for l in cl) for cl in clauses]


def _unary_transfer_clauses(
    engine: OperatorEngine,
    op_id: str,
    arg_offset: int,
    res_offset: int,
) -> list[Clause]:
    """Extract only the transfer clauses of unary ``op_id`` mapped to ``(arg_offset, res_offset)``."""
    op = engine.operators[op_id]
    if op.arity != 1:
        raise ValueError(f"Expected unary operator, got {op_id} (arity={op.arity})")
    n = op.n_props
    if res_offset - arg_offset == n:  # the same shift of the argument and of the result
        return list(op.clauses) if arg_offset == 0 else _shift_clauses(op.clauses, arg_offset)
    out: list[Clause] = []
    for cl in op.clauses:
        mapped: list[int] = []
        for l in cl:
            av = abs(l)
            sgn = 1 if l > 0 else -1
            if av <= n:
                mapped.append(sgn * (arg_offset + av))
            else:
                mapped.append(sgn * (res_offset + (av - n)))
        out.append(tuple(mapped))
    return out


def verify_symbolic_reduction(
    engine: OperatorEngine,
    target_props: Sequence[str],
    canonical_op: str,
    inverse_op: str,
    guard: Sequence[tuple[str, bool]],
    canonical_lit: tuple[str, bool],
    ambient: Sequence[str] = (),
) -> tuple[bool, list[str], bool]:
    """Verify a candidate symbolic reduction by exact SAT over full TheoryCNF + OperatorEngine.

    Returns ``(ok, mismatch_props, profile_deterministic_forward)``.
    ``mismatch_props`` lists any target properties that can still differ between
    ``X`` and ``inverse_op(canonical_op(X))`` (or ``['<canonical_sep>']`` /
    ``['<inv_nondet:' + p + '>']`` if separation or inverse-determinism fails).
    """
    th = engine.theory
    if canonical_op not in engine.operators or inverse_op not in engine.operators:
        return False, ["<missing_operator>"], False
    n = th.nvars
    amb_units = th.ambient_units(ambient)
    canon_l = th.lit(canonical_lit[0], canonical_lit[1])
    # The guard is assumed in every call instead of being added as unit clauses, so the solvers
    # (which hold several copies of the whole theory) serve every guard tried for these operators.
    guard_3 = [th.lit(p, v) for p, v in guard]
    guard_6 = guard_3 + [l + 3 * n if l > 0 else l - 3 * n for l in guard_3]
    # One 3-copy and one 6-copy solver serve every inverse operator tried with this canonical
    # operator on this slice: the theory, the ambient hypotheses and the canonical operator's
    # clauses are held once, the clauses peculiar to an inverse operator carry the negation of
    # a selector variable of that operator, and each call assumes its own operator's selector
    # (and the negations of the others, so that their clauses are satisfied at once).
    key = (canonical_op, tuple(ambient), tuple(target_props))
    state = engine._reduction_solvers.get(key)
    if state is None:
        # 3-copy CNF: copy 0 = X (0), copy 1 = Q = F(X) (n), copy 2 = Y = G(Q) (2n)
        # (each operator's clauses hold the theory of its argument and of its result, so the
        # copies of the theory about X and about Q come more than once: kept once)
        common = list(dict.fromkeys([
            *th.zfc_clauses, *amb_units,
            *_unary_transfer_clauses(engine, canonical_op, 0, n),
            *_shift_clauses(th.zfc_clauses, 2 * n),
        ]))
        state = engine._reduction_solvers[key] = {
            "common": common, "common_set": frozenset(common), "selectors": {}, "extra": {}, "solvers": {},
        }
    solvers: dict[str, Solver] = state["solvers"]
    selectors: dict[str, int] = state["selectors"]
    # the selector variables of the two ways of tying the copies of a 6-copy solver together
    tie_q, tie_f = 6 * n + 1, 6 * n + 2

    def guarded(op: str, doubled: bool) -> list[Clause]:
        """The clauses of the inverse operator ``op`` that the common part does not hold,
        guarded by its selector, for the 3-copy solver or (``doubled``) the 6-copy one."""
        extra = state["extra"][op]
        guard_lit = -selectors[op]
        out = [(*cl, guard_lit) for cl in extra]
        if doubled:
            out.extend((*cl, guard_lit) for cl in _shift_clauses(extra, 3 * n))
        return out

    if inverse_op not in selectors:
        common_set = state["common_set"]
        state["extra"][inverse_op] = [
            cl for cl in dict.fromkeys(_unary_transfer_clauses(engine, inverse_op, n, 2 * n))
            if cl not in common_set
        ]
        selectors[inverse_op] = 6 * n + 3 + len(selectors)
        for name, held in solvers.items():
            held.append_formula(guarded(inverse_op, name == "s6"))
    select = [selectors[inverse_op], *(-v for op, v in selectors.items() if op != inverse_op)]

    def solver(name: str) -> Solver:
        """The solver ``name``: ``s3`` holds one copy of the base; ``s6`` holds two, with the
        target properties of the copies at offset ``n`` (and ``4n``) forced to agree under the
        selector ``tie_q``, and those at offset 0 (and ``3n``) under ``tie_f``."""
        s = solvers.get(name)
        if s is None:
            clauses: list[Clause] = list(state["common"])
            if name == "s6":
                clauses.extend(_shift_clauses(state["common"], 3 * n))
                for tie, tied in ((tie_q, n), (tie_f, 0)):
                    for p in target_props:
                        a, b = th.var[p] + tied, th.var[p] + tied + 3 * n
                        clauses.append((-a, b, -tie))
                        clauses.append((-b, a, -tie))
            for op in selectors:
                clauses.extend(guarded(op, name == "s6"))
            s = solvers[name] = Solver(name="g4", bootstrap_with=clauses)
        return s

    guard_3 = [*select, *guard_3]
    guard_6q = [*select, tie_q, -tie_f, *guard_6]
    guard_6f = [*select, -tie_q, tie_f, *guard_6]
    s3 = solver("s3")
    # Must be non-vacuously satisfiable (otherwise guard is empty, still trivially sound but useless)
    # Check 1a: guard(X) implies ¬canonical_lit(X)
    if s3.solve(assumptions=[*guard_3, canon_l]):
        return False, ["<guard_overlaps_canonical>"], False
    # Check 1b: guard(X) implies canonical_lit(Q)
    q_canon_l = (abs(canon_l) + n) * (1 if canon_l > 0 else -1)
    if s3.solve(assumptions=[*guard_3, -q_canon_l]):
        return False, ["<canonical_op_misses_canonical_lit>"], False
    # Check 1c: ambient(Y) must also hold on Y = G(Q)
    for (al,) in amb_units:
        y_al = (abs(al) + 2 * n) * (1 if al > 0 else -1)
        if s3.solve(assumptions=[*guard_3, -y_al]):
            return False, ["<ambient_not_preserved>"], False

    # Check 2: exact round-trip identity on ALL target_props
    mismatches: list[str] = []
    for p in target_props:
        vx = th.var[p]
        vy = vx + 2 * n
        if s3.solve(assumptions=[*guard_3, vx, -vy]) or s3.solve(assumptions=[*guard_3, -vx, vy]):
            mismatches.append(p)
    if mismatches:
        return False, mismatches, False

    # Check 3: inverse-determinism on target_props over Q = F(X)
    # Two copies (X1, Q1, Y1) at offsets (0, n, 2n) and (X2, Q2, Y2) at offsets (3n, 4n, 5n)
    # constrained so Q1 and Q2 agree on all target_props -> Y1 and Y2 must agree on all target_props!
    s6 = solver("s6")
    for p in target_props:
        y1 = th.var[p] + 2 * n
        y2 = th.var[p] + 5 * n
        if s6.solve(assumptions=[*guard_6q, y1, -y2]) or s6.solve(assumptions=[*guard_6q, -y1, y2]):
            return False, [f"<inv_nondet:{p}>"], False

    # Optional bonus check: is forward map F also deterministic on target_props (literal 1-to-1 SCC)?
    det_fwd = True
    for p in target_props:
        q1 = th.var[p] + n
        q2 = th.var[p] + 4 * n
        if s6.solve(assumptions=[*guard_6f, q1, -q2]) or s6.solve(assumptions=[*guard_6f, -q1, q2]):
            det_fwd = False
            break

    return True, [], det_fwd


def _guard_to_blocking_clause(theory: TheoryCNF, guard: Sequence[tuple[str, bool]]) -> Clause:
    """CNF clause ¬(⋀ (p=v)) = ⋁ (p≠v)."""
    return tuple(-theory.lit(p, v) for p, v in guard)


def discover_symbolic_reductions(
    engine: OperatorEngine,
    target_props: Sequence[str],
    ambient: Sequence[str] = (),
    *,
    count_collapsed: bool = True,
) -> list[SymbolicReduction]:
    """Automatically discover and SAT-verify Kolmogorov symbolic row reductions on ``target_props``.

    Uses Lean-verified ``kolmogorov-quotient`` paired with the 10 Kolmogorov inverse
    operators (``single-point-blowup``, ``indiscrete-double``,
    ``indiscrete-{countable,continuum,power,super}-prod``, and
    ``single-point-{countable,continuum,power,super}-blowup``). Refines each guard
    cube automatically from SAT mismatch diagnostics and prunes subsumed guards.
    """
    th = engine.theory
    if "kolmogorov-quotient" not in engine.operators or "t0" not in th.var:
        return []
    # If ambient already forces t0=True, there is no ~t0 stratum to reduce
    amb_set = set(ambient)
    if "t0" in amb_set:
        return []

    t_set = set(target_props)
    canon_lit = ("t0", True)
    results: list[SymbolicReduction] = []

    prod_ops = {
        "indiscrete-double",
        "indiscrete-countable-prod",
        "indiscrete-continuum-prod",
        "indiscrete-power-prod",
        "indiscrete-super-prod",
    }
    inf_ops = {
        "indiscrete-countable-prod",
        "indiscrete-continuum-prod",
        "indiscrete-power-prod",
        "indiscrete-super-prod",
        "single-point-countable-blowup",
        "single-point-continuum-blowup",
        "single-point-power-blowup",
        "single-point-super-blowup",
    }
    blowup_ops = {
        "single-point-blowup",
        "single-point-countable-blowup",
        "single-point-continuum-blowup",
        "single-point-power-blowup",
        "single-point-super-blowup",
    }

    # Maps mismatching property -> list of guard literal(s) to try adding to resolve it
    refinements: dict[str, list[tuple[tuple[str, bool], ...]]] = {
        "anticompact": [(("anticompact", True),), (("anticompact", False),)],
        "limit-point-compact": [(("limit-point-compact", True),), (("limit-point-compact", False),)],
        "biconnected": [(("biconnected", False),)],
        "has-dispersion-point": [(("has-dispersion-point", False),)],
        "has-countable-dispersion-set": [
            (("countable", True),),
            (("countable", False), ("has-countable-dispersion-set", False)),
        ],
        "injectively-path-connected": [
            (("path-connected", False),),
            (("injectively-path-connected", True),),
            (("injectively-path-connected", False),),
        ],
        "locally-injectively-path-connected": [
            (("locally-path-connected", False),),
            (("locally-injectively-path-connected", True),),
            (("locally-injectively-path-connected", False),),
        ],
        "countable": [(("countable", True),)],
        "cardinality-less-than-c": [(("countable", True),)],
        "cardinality-c": [(("countable", True),)],
        "cardinality-at-most-2-to-c": [(("countable", True),)],
    }

    proj = None if len(target_props) == th.nvars else target_props
    # Avoid slow per-guard modelcount calls on large projections when pyganak is unavailable
    do_per_guard_count = count_collapsed and (_pyganak is not None or len(target_props) <= 28)
    u_base_cache: list[int | None] = [None]
    verified_guard_sets: list[frozenset[tuple[str, bool]]] = []

    def is_subsumed(guard_lits: Sequence[tuple[str, bool]]) -> bool:
        gs = frozenset(guard_lits)
        return any(prev.issubset(gs) for prev in verified_guard_sets)

    def try_refine(inv_op: str, start_guard: list[tuple[str, bool]]) -> SymbolicReduction | None:
        if any(p not in th.var for p, _ in start_guard):
            return None
        if is_subsumed(start_guard):
            return None
        guard = list(start_guard)
        seen_props = {p for p, _ in guard}
        for _step in range(14):
            ok, mismatches, det_fwd = verify_symbolic_reduction(
                engine, target_props, "kolmogorov-quotient", inv_op, guard, canon_lit, ambient
            )
            if ok:
                g_tuple = tuple(dict.fromkeys(guard))
                if is_subsumed(g_tuple):
                    return None
                b_clause = _guard_to_blocking_clause(th, g_tuple)
                collapsed: int | None = None
                if do_per_guard_count:
                    if u_base_cache[0] is None:
                        u_base_cache[0], _ = th.count_zfc(proj, ambient=ambient)
                    u_after, _ = th.count_zfc(proj, ambient=ambient, extra_clauses=[b_clause])
                    collapsed = u_base_cache[0] - u_after
                    if collapsed <= 0:
                        return None
                else:
                    # Quick SAT check that guard is actually satisfiable under ambient
                    # (one solver of the theory and the ambient hypotheses, kept on the engine,
                    # with the guard assumed instead of added as unit clauses)
                    held = engine._reduction_solvers.setdefault(("<guard>", tuple(ambient)), {"solvers": {}})
                    sg = held["solvers"].get("sg")
                    if sg is None:
                        sg = held["solvers"]["sg"] = Solver(
                            name="g4",
                            bootstrap_with=[*th.zfc_clauses, *th.ambient_units(ambient)],
                        )
                    if not sg.solve(assumptions=[th.lit(p, v) for p, v in g_tuple]):
                        return None
                return SymbolicReduction(
                    canonical_op="kolmogorov-quotient",
                    inverse_op=inv_op,
                    guard=g_tuple,
                    canonical_lit=canon_lit,
                    verified=True,
                    profile_deterministic_forward=det_fwd,
                    blocking_clause=b_clause,
                    collapsed_rows_zfc=collapsed,
                )
            # Fail fast if ANY mismatching property has no known refinement rule
            if any(
                (not m.startswith("<")) and (m not in refinements)
                for m in mismatches
            ):
                return None
            progressed = False
            for m in mismatches:
                if m.startswith("<inv_nondet:"):
                    m_prop = m[len("<inv_nondet:") : -1]
                elif m.startswith("<"):
                    return None
                else:
                    m_prop = m
                cands = refinements.get(m_prop, [])
                if m_prop == "anticompact":
                    cands = (
                        [(("anticompact", False),)]
                        if inv_op in inf_ops
                        else [(("anticompact", True),)]
                    )
                elif m_prop == "limit-point-compact":
                    cands = (
                        [(("limit-point-compact", False),)]
                        if inv_op in blowup_ops
                        else [(("limit-point-compact", True),)]
                    )
                elif m_prop == "has-countable-dispersion-set":
                    if inv_op in ("indiscrete-double", "indiscrete-countable-prod"):
                        cands = [
                            (("countable", False), ("has-countable-dispersion-set", False)),
                            (("countable", True),),
                        ]
                    elif inv_op in (
                        "indiscrete-continuum-prod",
                        "indiscrete-power-prod",
                        "indiscrete-super-prod",
                        "single-point-continuum-blowup",
                        "single-point-power-blowup",
                        "single-point-super-blowup",
                    ):
                        cands = [(("has-countable-dispersion-set", False),)]
                for add_lits in cands:
                    if any(p not in th.var for p, _ in add_lits):
                        continue
                    conflict = False
                    for p, v in add_lits:
                        if any(gp == p and gv != v for gp, gv in guard):
                            conflict = True
                            break
                    if conflict:
                        continue
                    added_any = False
                    for p, v in add_lits:
                        if p not in seen_props:
                            guard.append((p, v))
                            seen_props.add(p)
                            added_any = True
                    if added_any:
                        progressed = True
                        break
                if progressed:
                    break
            if not progressed:
                return None
        return None

    # Build candidate starts in order from broadest to most specific
    candidates: list[tuple[str, list[tuple[str, bool]]]] = []

    # 1. Broad single-point-blowup & indiscrete-double (immediately wins entire ~t0 on smaller slices!)
    if "single-point-blowup" in engine.operators:
        candidates.append(("single-point-blowup", [("t0", False)]))
    if "indiscrete-double" in engine.operators:
        if "limit-point-compact" in th.var:
            candidates.append(("indiscrete-double", [("t0", False), ("limit-point-compact", True)]))
            if "countable" in t_set and "has-countable-dispersion-set" in t_set:
                candidates.append(
                    (
                        "indiscrete-double",
                        [("t0", False), ("limit-point-compact", True), ("countable", True)],
                    )
                )
        else:
            candidates.append(("indiscrete-double", [("t0", False)]))

    # 2. Countable-dispersion-set branch on uncountable spaces (via KQ cardinality preservation!)
    if "has-countable-dispersion-set" in t_set and "countable" in t_set:
        if "single-point-countable-blowup" in engine.operators:
            candidates.append(
                (
                    "single-point-countable-blowup",
                    [
                        ("t0", False),
                        ("countable", False),
                        ("has-countable-dispersion-set", True),
                        ("anticompact", False),
                        ("limit-point-compact", False),
                    ],
                )
            )
            candidates.append(
                (
                    "single-point-countable-blowup",
                    [("t0", False), ("countable", True), ("anticompact", False), ("limit-point-compact", False)],
                )
            )
        if "single-point-blowup" in engine.operators:
            candidates.append(
                (
                    "single-point-blowup",
                    [
                        ("t0", False),
                        ("countable", False),
                        ("has-countable-dispersion-set", True),
                        ("anticompact", True),
                        ("limit-point-compact", False),
                    ],
                )
            )
        if "indiscrete-countable-prod" in engine.operators:
            candidates.append(
                (
                    "indiscrete-countable-prod",
                    [("t0", False), ("countable", True), ("anticompact", False), ("limit-point-compact", True)],
                )
            )

    # 3. Uncountable cardinal bands (~has-countable-dispersion-set, ~anticompact)
    card_bands: list[tuple[str, str, list[tuple[str, bool]]]] = [
        ("indiscrete-continuum-prod", "single-point-continuum-blowup", [("cardinality-c", True)]),
        (
            "indiscrete-power-prod",
            "single-point-power-blowup",
            [("cardinality-less-than-c", False), ("cardinality-c", False), ("cardinality-at-most-2-to-c", True)],
        ),
        ("indiscrete-super-prod", "single-point-super-blowup", [("cardinality-at-most-2-to-c", False)]),
    ]
    arc_branches: list[list[tuple[str, bool]]] = [[]]
    if "injectively-path-connected" in t_set or "locally-injectively-path-connected" in t_set:
        arc_opts = (
            [[("injectively-path-connected", True)], [("path-connected", False)]]
            if "injectively-path-connected" in t_set
            else [[]]
        )
        larc_opts = (
            [[("locally-injectively-path-connected", True)], [("locally-path-connected", False)]]
            if "locally-injectively-path-connected" in t_set
            else [[]]
        )
        arc_branches = [a + b for a in arc_opts for b in larc_opts]

    has_card = any(
        p in t_set for p in ("countable", "cardinality-less-than-c", "cardinality-c", "cardinality-at-most-2-to-c")
    )
    if has_card:
        for p_op, b_op, card_g in card_bands:
            base_common = [("t0", False), ("anticompact", False), ("has-countable-dispersion-set", False)] + card_g
            if p_op in engine.operators:
                for ab in arc_branches:
                    candidates.append((p_op, base_common + [("limit-point-compact", True)] + ab))
            if b_op in engine.operators:
                candidates.append((b_op, base_common + [("limit-point-compact", False)]))

    for inv_op, start_g in candidates:
        red = try_refine(inv_op, start_g)
        if red is not None:
            g_key = frozenset(red.guard)
            if not any(prev.issubset(g_key) for prev in verified_guard_sets):
                verified_guard_sets.append(g_key)
                results.append(red)

    return results


# ---------------------------------------------------------------------------
# 3c. Fast SAT-Verified Bitwise Operator Compiler & Global Closure
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class CompiledBitwiseSum:
    """SAT-verified pure-bitwise evaluator for binary disjoint sum on ``target_props``.

    Every single bit rule is verified against the Lean ``OperatorEngine`` via SAT
    under the assumption that both arguments are nonempty (``~empty-space-property``).
    """

    target_props: tuple[str, ...]
    const_zero_mask: int
    const_one_mask: int
    and_mask: int
    or_mask: int
    #: Special bits: ``(bit_idx, dep_bit_indices, lookup_table[(a_sub, b_sub) -> 0|1])``
    table_rules: tuple[tuple[int, tuple[int, ...], dict[tuple[int, int], int]], ...]
    #: Indices of any bits that could not be compiled deterministically
    uncompiled_bits: tuple[int, ...]

    @property
    def is_complete(self) -> bool:
        return not self.uncompiled_bits

    def apply(self, a: ProfileBits, b: ProfileBits) -> ProfileBits:
        res = self.const_one_mask | (a & b & self.and_mask) | ((a | b) & self.or_mask)
        for bit_idx, deps, lut in self.table_rules:
            sa = 0
            sb = 0
            for k, d in enumerate(deps):
                if (a >> d) & 1:
                    sa |= 1 << k
                if (b >> d) & 1:
                    sb |= 1 << k
            if lut[(sa, sb)]:
                res |= 1 << bit_idx
        return res


def compile_bitwise_sum(
    engine: OperatorEngine,
    target_props: Sequence[str],
) -> CompiledBitwiseSum | None:
    """Compile a SAT-verified bitwise evaluator for ``sum`` on nonempty spaces."""
    if "sum" not in engine.operators or "empty-space-property" not in engine.theory.var:
        return None
    op = engine.operators["sum"]
    th = engine.theory
    t_props = tuple(target_props)
    idx_of = {p: i for i, p in enumerate(t_props)}
    solver = engine._solver("sum")

    emp_var = th.var["empty-space-property"]
    base_assumps = [
        op.lit_for("arg1", emp_var, False),
        op.lit_for("arg2", emp_var, False),
    ]

    const_zero_mask = 0
    const_one_mask = 0
    and_mask = 0
    or_mask = 0
    table_rules: list[tuple[int, tuple[int, ...], dict[tuple[int, int], int]]] = []
    uncompiled: list[int] = []

    # Known small dependency clusters for non-monotone rules (e.g. cardinality arithmetic)
    card_cluster = [
        idx_of[p]
        for p in ("countable", "cardinality-less-than-c", "cardinality-c", "cardinality-at-most-2-to-c")
        if p in idx_of
    ]

    for i, p in enumerate(t_props):
        v = th.var[p]
        a1 = op.var_for("arg1", v)
        a2 = op.var_for("arg2", v)
        r = op.var_for("result", v)

        # 1. Always False?
        if not solver.solve(assumptions=base_assumps + [r]):
            const_zero_mask |= 1 << i
            continue
        # 2. Always True?
        if not solver.solve(assumptions=base_assumps + [-r]):
            const_one_mask |= 1 << i
            continue
        # 3. r <-> (a1 & a2)?
        if (
            not solver.solve(assumptions=base_assumps + [a1, a2, -r])
            and not solver.solve(assumptions=base_assumps + [-a1, r])
            and not solver.solve(assumptions=base_assumps + [-a2, r])
        ):
            and_mask |= 1 << i
            continue
        # 4. r <-> (a1 | a2)?
        if (
            not solver.solve(assumptions=base_assumps + [-a1, -a2, r])
            and not solver.solve(assumptions=base_assumps + [a1, -r])
            and not solver.solve(assumptions=base_assumps + [a2, -r])
        ):
            or_mask |= 1 << i
            continue

        # 5. Small dependency table check (e.g. cardinality cluster or {i})
        dep_cands: list[tuple[int, ...]] = []
        if i in card_cluster and card_cluster:
            dep_cands.append(tuple(card_cluster))
        # Also try {i} + common structural props if present
        compiled_bit = False
        for deps in dep_cands:
            lut: dict[tuple[int, int], int] = {}
            ok_table = True
            dep_vars = [th.var[t_props[d]] for d in deps]
            for sa in range(1 << len(deps)):
                assump_a = [
                    op.lit_for("arg1", dep_vars[k], bool((sa >> k) & 1))
                    for k in range(len(deps))
                ]
                for sb in range(1 << len(deps)):
                    assump_b = [
                        op.lit_for("arg2", dep_vars[k], bool((sb >> k) & 1))
                        for k in range(len(deps))
                    ]
                    ass = base_assumps + assump_a + assump_b
                    can_t = solver.solve(assumptions=ass + [r])
                    can_f = solver.solve(assumptions=ass + [-r])
                    if can_t and can_f:
                        ok_table = False
                        break
                    lut[(sa, sb)] = 1 if can_t else 0
                if not ok_table:
                    break
            if ok_table:
                table_rules.append((i, deps, lut))
                compiled_bit = True
                break
        if not compiled_bit:
            uncompiled.append(i)

    return CompiledBitwiseSum(
        target_props=t_props,
        const_zero_mask=const_zero_mask,
        const_one_mask=const_one_mask,
        and_mask=and_mask,
        or_mask=or_mask,
        table_rules=tuple(table_rules),
        uncompiled_bits=tuple(uncompiled),
    )


def exact_sum_semilattice_count(
    engine: OperatorEngine,
    target_props: Sequence[str],
    space_rows: SpaceRowCache,
    *,
    zfc_only: bool = True,
    extra_keep_sets: Iterable[Iterable[str]] = (),
) -> tuple[int, dict[str, Any]]:
    """Count exact distinct rows generated by finite disjoint unions (``sum``) via projected ``#SAT``.

    For every property ``p`` in ``target_props`` that is SAT-verified from Lean
    ``sum`` transfer theorems to satisfy ``p(A ⊕ B) ↔ p(A) ∧ p(B)`` or
    ``p(A ⊕ B) ↔ p(A) ∨ p(B)`` on nonempty spaces (and verifying that ``sum``
    preserves nonemptiness), every nonempty subset ``I`` of complete nonempty
    seed spaces generates a valid Lean-verified finite disjoint union
    ``Z_I`` (taking ``X ⊕ X`` when ``|I| = 1``). Projected ``#SAT`` counts the
    exact number of distinct output profiles on those ``AND``/``OR`` properties
    with no enumeration cap.

    Which properties to keep (dropping the rest admits seeds with missing values)
    is chosen greedily, and a greedy choice can get worse as values or transfer
    theorems are added. Pass the ``best_keep`` of an earlier run as
    ``extra_keep_sets``: for a fixed set of columns the count only grows as values
    are recorded, so the result is then never below that earlier count on the
    same or more data, and a column that is new since that run starts dropped.
    """
    if "sum" not in engine.operators or "empty-space-property" not in engine.theory.var:
        return 0, {}
    op = engine.operators["sum"]
    th = engine.theory
    solver = engine._solver("sum")
    emp_var = th.var["empty-space-property"]
    base_assumps = [
        op.lit_for("arg1", emp_var, False),
        op.lit_for("arg2", emp_var, False),
    ]
    # Verify sum of nonempty spaces is always nonempty (required for induction on |I| >= 2)
    if solver.solve(assumptions=base_assumps + [op.var_for("result", emp_var)]):
        return 0, {}

    ao_props: list[str] = []
    ao_rules: list[str] = []
    for p in target_props:
        if p not in th.var:
            continue
        v = th.var[p]
        a1 = op.var_for("arg1", v)
        a2 = op.var_for("arg2", v)
        r = op.var_for("result", v)
        if (
            not solver.solve(assumptions=base_assumps + [r])
            or not solver.solve(assumptions=base_assumps + [-r])
        ):
            continue
        if (
            not solver.solve(assumptions=base_assumps + [a1, a2, -r])
            and not solver.solve(assumptions=base_assumps + [-a1, r])
            and not solver.solve(assumptions=base_assumps + [-a2, r])
        ):
            ao_props.append(p)
            ao_rules.append("AND")
        elif (
            not solver.solve(assumptions=base_assumps + [-a1, -a2, r])
            and not solver.solve(assumptions=base_assumps + [a1, -r])
            and not solver.solve(assumptions=base_assumps + [a2, -r])
        ):
            ao_props.append(p)
            ao_rules.append("OR")

    if not ao_props:
        return 0, {}

    zfc_nonempty = [
        vals
        for _sid, is_zfc, vals in space_rows
        if (not zfc_only or is_zfc) and vals.get("empty-space-property") is False
    ]
    if not zfc_nonempty:
        return 0, {"ao_props": len(ao_props), "uniq_seeds": 0}

    # Build candidate property subsets via greedy bottleneck-drop: starting from
    # all AND/OR sum-determined properties, iteratively drop the single property
    # that unlocks the most complete seed spaces, evaluating at checkpoints
    # (0, 1, 2, 4, 8, 12 drops). Taking the max across subsets is 100% sound
    # (distinct profiles on any subset S <= target_props extend to distinct
    # profiles on target_props) and prevents sparse new transfer theorems from
    # ever dipping the lower bound.
    rule_of = dict(zip(ao_props, ao_rules))
    n_ao = len(ao_props)
    miss_masks: list[int] = []
    for vals in zfc_nonempty:
        m_mask = 0
        for i, p in enumerate(ao_props):
            if p not in vals:
                m_mask |= 1 << i
        miss_masks.append(m_mask)

    cur_mask = (1 << n_ao) - 1
    cand_masks: list[int] = [cur_mask]
    for step in range(1, min(13, n_ao)):
        best_bit = -1
        best_ok = -1
        for i in range(n_ao):
            if not ((cur_mask >> i) & 1):
                continue
            nm = cur_mask & ~(1 << i)
            c_ok = sum(1 for mm in miss_masks if (mm & nm) == 0)
            if c_ok > best_ok:
                best_ok = c_ok
                best_bit = i
        if best_bit < 0:
            break
        cur_mask &= ~(1 << best_bit)
        if step in (1, 2, 4, 8, 12):
            cand_masks.append(cur_mask)
    idx_of_ao = {p: i for i, p in enumerate(ao_props)}
    for keep in extra_keep_sets:
        m = 0
        for p in keep:
            if p in idx_of_ao:
                m |= 1 << idx_of_ao[p]
        if m and m not in cand_masks:
            cand_masks.append(m)

    best_cnt = 0
    best_info: dict[str, Any] = {"ao_props": n_ao, "uniq_seeds": 0, "sum_semilattice": 0, "best_keep": []}
    seen_reduced_instances: set[tuple[int, tuple[int, ...]]] = set()
    for mask in cand_masks:
        sub = [ao_props[i] for i in range(n_ao) if (mask >> i) & 1]
        if not sub:
            continue
        is_or = [rule_of[p] == "OR" for p in sub]
        raw_masks: set[int] = set()
        for vals, mm in zip(zfc_nonempty, miss_masks):
            if (mm & mask) == 0:
                # Normalize every coordinate to AND by flipping OR coordinates.
                b = 0
                for j, p in enumerate(sub):
                    v = bool(vals[p])
                    if not is_or[j]:
                        if v:
                            b |= 1 << j
                    else:
                        if not v:
                            b |= 1 << j
                raw_masks.add(b)
        if not raw_masks:
            continue

        # 1. Exact column pruning: drop constant columns and duplicate columns
        #    (two coordinates with the exact same zero-set across all seeds
        #    are identically equal on every nonempty meet).
        seeds_sorted = sorted(raw_masks)
        m_raw = len(seeds_sorted)
        k_raw = len(sub)
        seen_zero_sigs: set[int] = set()
        kept_cols: list[int] = []
        full_seed_mask = (1 << m_raw) - 1
        for j in range(k_raw):
            z_sig = 0
            for idx, sm in enumerate(seeds_sorted):
                if not ((sm >> j) & 1):
                    z_sig |= 1 << idx
            if z_sig == 0 or z_sig == full_seed_mask:
                continue
            if z_sig not in seen_zero_sigs:
                seen_zero_sigs.add(z_sig)
                kept_cols.append(j)

        if not kept_cols:
            if best_cnt < 1:
                best_cnt = 1
                best_info = {"ao_props": k_raw, "uniq_seeds": m_raw, "sum_semilattice": 1,
                             "best_keep": [ao_props[i] for i in range(n_ao) if (mask >> i) & 1]}
            continue

        # Re-encode seeds onto kept_cols (unique bitmasks)
        k = len(kept_cols)
        proj_masks_set: set[int] = set()
        for sm in seeds_sorted:
            nb = 0
            for nj, oj in enumerate(kept_cols):
                if (sm >> oj) & 1:
                    nb |= 1 << nj
            proj_masks_set.add(nb)

        # 2. Exact meet-irreducible pruning: drop any seed x that equals the
        #    nonempty bitwise AND of strictly larger seeds {t in S : t > x}.
        #    By induction on decreasing popcount, the remaining meet-irreducible
        #    generators produce the exact same nonempty meet-semilattice.
        all_ones = (1 << k) - 1
        by_pop_desc = sorted(proj_masks_set, key=lambda x: (-x.bit_count(), x))
        irreducible: list[int] = []
        for x in by_pop_desc:
            acc = all_ones
            found_sup = False
            for t in irreducible:
                if (t & x) == x:
                    acc &= t
                    found_sup = True
                    if acc == x:
                        break
            if not (found_sup and acc == x):
                irreducible.append(x)

        irreducible.sort()
        m = len(irreducible)
        inst_key = (k, tuple(irreducible))
        if inst_key in seen_reduced_instances:
            continue
        seen_reduced_instances.add(inst_key)

        clauses: list[Clause] = [tuple(k + 1 + i for i in range(m))]
        for j in range(k):
            yv = j + 1
            zeros = [k + 1 + i for i in range(m) if not ((irreducible[i] >> j) & 1)]
            if not zeros:
                clauses.append((yv,))
            else:
                for sv in zeros:
                    clauses.append((-yv, -sv))
                clauses.append(tuple(zeros + [yv]))

        cnt, _backend = exact_model_count(
            k + m, clauses, sampling_set=list(range(1, k + 1))
        )
        if int(cnt) > best_cnt:
            best_cnt = int(cnt)
            best_info = {
                "ao_props": k_raw,
                "uniq_seeds": m_raw,
                "irreducible_seeds": m,
                "active_cols": k,
                "sum_semilattice": best_cnt,
                "best_keep": [ao_props[i] for i in range(n_ao) if (mask >> i) & 1],
            }

    return best_cnt, best_info


@dataclass(frozen=True)
class CompiledBitwiseUnary:
    """SAT-verified bitwise partial evaluator for a unary operator on nonempty inputs.

    Every rule is verified by exact SAT against the Lean-verified transfer clauses.
    If any bit falls on an undetermined LUT entry for a given input ``a``,
    ``apply(a)`` returns ``None`` (soundness guaranteed).
    """

    op_id: str
    target_props: tuple[str, ...]
    const_zero_mask: int
    const_one_mask: int
    copy_mask: int
    #: Pairs ``(target_bit, source_bit)`` where ``result[target_bit] <-> arg1[source_bit]``.
    copy_from: tuple[tuple[int, int], ...]
    #: Partial LUT rules ``(target_bit, dep_bits, lut)`` with values in ``{0, 1, -1}``.
    table_rules: tuple[tuple[int, tuple[int, ...], dict[int, int]], ...]
    #: Bits not compiled into a bitwise/partial-LUT rule (if non-empty, ``apply`` returns ``None``).
    uncompiled_bits: tuple[int, ...]

    @property
    def is_usable(self) -> bool:
        return len(self.uncompiled_bits) == 0

    def apply(self, a: ProfileBits) -> ProfileBits | None:
        if self.uncompiled_bits:
            return None
        res = self.const_one_mask | (a & self.copy_mask)
        for dst, src in self.copy_from:
            if (a >> src) & 1:
                res |= 1 << dst
        for bit_i, deps, lut in self.table_rules:
            sa = 0
            for k, d in enumerate(deps):
                if (a >> d) & 1:
                    sa |= 1 << k
            val = lut.get(sa, -1)
            if val < 0:
                return None
            if val:
                res |= 1 << bit_i
        return res


def compile_bitwise_unary(
    engine: OperatorEngine,
    op_id: str,
    target_props: Sequence[str],
) -> CompiledBitwiseUnary | None:
    """Compile a unary operator into a SAT-verified bitwise partial evaluator on nonempty inputs."""
    if op_id not in engine.operators:
        return None
    op = engine.operators[op_id]
    if op.arity != 1:
        return None
    th = engine.theory
    if "empty-space-property" not in th.var:
        return None
    t_props = tuple(target_props)
    idx_of = {p: i for i, p in enumerate(t_props)}
    solver = engine._solver(op_id)

    emp_var = th.var["empty-space-property"]
    base_assumps = [op.lit_for("arg1", emp_var, False)]

    const_zero_mask = 0
    const_one_mask = 0
    copy_mask = 0
    copy_from: list[tuple[int, int]] = []
    table_rules: list[tuple[int, tuple[int, ...], dict[int, int]]] = []
    uncompiled: list[int] = []

    card_cluster = tuple(
        idx_of[p]
        for p in ("countable", "cardinality-less-than-c", "cardinality-c", "cardinality-at-most-2-to-c")
        if p in idx_of
    )
    # Known cross-property correspondences to check before falling back to small LUTs
    cross_sources: dict[str, tuple[str, ...]] = {
        "injectively-path-connected": ("path-connected",),
        "locally-injectively-path-connected": ("locally-path-connected",),
        "has-countable-dispersion-set": ("countable",),
        "t1": ("r0",),
        "t2": ("r1",),
    }

    for i, p in enumerate(t_props):
        v = th.var[p]
        a1 = op.var_for("arg1", v)
        r = op.var_for("result", v)

        # 1. Always False?
        if not solver.solve(assumptions=base_assumps + [r]):
            const_zero_mask |= 1 << i
            continue
        # 2. Always True?
        if not solver.solve(assumptions=base_assumps + [-r]):
            const_one_mask |= 1 << i
            continue
        # 3. r <-> a1?
        if not solver.solve(assumptions=base_assumps + [a1, -r]) and not solver.solve(
            assumptions=base_assumps + [-a1, r]
        ):
            copy_mask |= 1 << i
            continue
        # 4. Cross-property exact copy?
        matched_cross = False
        for src_p in cross_sources.get(p, ()):
            if src_p in idx_of:
                j = idx_of[src_p]
                aj = op.var_for("arg1", th.var[src_p])
                if not solver.solve(assumptions=base_assumps + [aj, -r]) and not solver.solve(
                    assumptions=base_assumps + [-aj, r]
                ):
                    copy_from.append((i, j))
                    matched_cross = True
                    break
        if matched_cross:
            continue

        # 5. Small partial LUT (accepts partial determination: at least 1 determined entry!)
        dep_cands: list[tuple[int, ...]] = []
        if i in card_cluster and card_cluster:
            dep_cands.append(card_cluster)
            if "has-countable-dispersion-set" in idx_of and idx_of["has-countable-dispersion-set"] not in card_cluster:
                dep_cands.append(card_cluster + (idx_of["has-countable-dispersion-set"],))
        elif p == "injectively-path-connected" and "path-connected" in idx_of:
            dep_cands.append((i, idx_of["path-connected"]))
        elif p == "locally-injectively-path-connected" and "locally-path-connected" in idx_of:
            dep_cands.append((i, idx_of["locally-path-connected"]))
        elif p in ("limit-point-compact", "anticompact"):
            deps_l = [idx_of[q] for q in (p, "anticompact", "compact", "countable") if q in idx_of]
            if deps_l:
                dep_cands.append(tuple(dict.fromkeys(deps_l)))
        elif p == "biconnected" and "connected" in idx_of:
            dep_cands.append((i, idx_of["connected"]))
        elif p == "has-dispersion-point" and "biconnected" in idx_of:
            dep_cands.append((i, idx_of["biconnected"]))
        else:
            dep_cands.append((i,))

        compiled_bit = False
        best_lut: tuple[tuple[int, ...], dict[int, int], int] | None = None
        for deps in dep_cands:
            lut: dict[int, int] = {}
            det_count = 0
            dep_vars = [th.var[t_props[d]] for d in deps]
            for sa in range(1 << len(deps)):
                ass = base_assumps + [
                    op.lit_for("arg1", dep_vars[k], bool((sa >> k) & 1))
                    for k in range(len(deps))
                ]
                can_t = solver.solve(assumptions=ass + [r])
                can_f = solver.solve(assumptions=ass + [-r])
                if not can_t and not can_f:
                    lut[sa] = -1  # unsatisfiable input state
                elif can_t and not can_f:
                    lut[sa] = 1
                    det_count += 1
                elif can_f and not can_t:
                    lut[sa] = 0
                    det_count += 1
                else:
                    lut[sa] = -1
            if det_count > 0:
                if best_lut is None or det_count > best_lut[2]:
                    best_lut = (deps, lut, det_count)
                if det_count == (1 << len(deps)):
                    break
        if best_lut is not None:
            table_rules.append((i, best_lut[0], best_lut[1]))
            compiled_bit = True
        if not compiled_bit:
            uncompiled.append(i)

    return CompiledBitwiseUnary(
        op_id=op_id,
        target_props=t_props,
        const_zero_mask=const_zero_mask,
        const_one_mask=const_one_mask,
        copy_mask=copy_mask,
        copy_from=tuple(copy_from),
        table_rules=tuple(table_rules),
        uncompiled_bits=tuple(uncompiled),
    )


def fast_global_closure(
    c: Content,
    target_props: Sequence[str],
    *,
    theory: TheoryCNF | None = None,
    engine: OperatorEngine | None = None,
    space_rows: SpaceRowCache | None = None,
    closure_cap: int = 500_000,
    max_sum_rounds: int = 8,
    max_unary_eval: int = 300,
    max_product_seeds: int = 25,
) -> tuple[set[ProfileBits], dict[str, int]]:
    """Compute a fast, Lean-verified multi-operator ZFC witness closure on ``target_props``.

    Combines:
    1. All complete named ZFC spaces;
    2. All unary operators (including ``kolmogorov-quotient``, ``indiscrete-double``,
       ``single-point-blowup``, ``alexandroff-duplicate``, ``countable-power``,
       ``closed-extension``, ``open-extension``, ``one-point-compactification``, etc.)
       applied to full named ZFC rows;
    3. Verified ``product`` and ``wedge`` passes on diverse named ZFC seeds;
    4. Exact SAT-verified bitwise ``sum`` fixpoint closure (up to ``closure_cap``);
    5. Post-sum unary closure on newly generated rows (e.g. applying
       ``indiscrete-double`` / ``single-point-blowup`` / ``kolmogorov-quotient`` to
       sum-generated rows!) followed by a second bitwise ``sum`` pass.
    """
    t_props = tuple(target_props)
    th = theory if theory is not None else extract_theory_cnf(c)
    own_engine = engine is None
    eng = engine if engine is not None else OperatorEngine(c, th)
    rows_cache = space_rows if space_rows is not None else precompute_space_rows(c)
    details: dict[str, int] = {}

    try:
        realised: set[ProfileBits] = set()
        nonempty_realised: set[ProfileBits] = set()
        zfc_full_rows: list[tuple[str, dict[str, bool]]] = []

        emp_idx = t_props.index("empty-space-property") if "empty-space-property" in t_props else None

        for sid, is_zfc, vals in rows_cache:
            if not is_zfc:
                continue
            zfc_full_rows.append((sid, vals))
            if all(p in vals for p in t_props):
                bits = encode_profile(vals, t_props)
                realised.add(bits)
                if not vals.get("empty-space-property", False):
                    nonempty_realised.add(bits)
        details["named_complete_zfc"] = len(realised)

        # 1. Core (non-blowup) unary operators applied to full named ZFC rows first,
        #    so the bitwise sum fixpoint stays compact and fast; blow-up unary operators
        #    are applied in full after the sum fixpoint (and seeded on named spaces too).
        blowup_unary_set = {
            "indiscrete-double",
            "indiscrete-countable-prod",
            "indiscrete-continuum-prod",
            "indiscrete-power-prod",
            "indiscrete-super-prod",
            "single-point-blowup",
            "single-point-countable-blowup",
            "single-point-continuum-blowup",
            "single-point-power-blowup",
            "single-point-super-blowup",
        }
        core_unary_ops = sorted(
            oid for oid, op in eng.operators.items() if op.arity == 1 and oid not in blowup_unary_set
        )
        for _sid, vals in zfc_full_rows:
            is_emp = vals.get("empty-space-property", False)
            for op_id in core_unary_ops:
                img = eng.evaluate_edge_on_slice(op_id, vals, t_props)
                if img is not None:
                    realised.add(img)
                    if emp_idx is not None:
                        if not ((img >> emp_idx) & 1):
                            nonempty_realised.add(img)
                    elif not is_emp:
                        forced_emp = eng.forced_result_literals(
                            op_id, vals, check_props=("empty-space-property",)
                        )
                        if forced_emp is not None and forced_emp.get("empty-space-property") is False:
                            nonempty_realised.add(img)
        details["after_unary_named"] = len(realised)

        # 2. Binary product & wedge on diverse named ZFC seeds
        uniq_named_nonempty: list[dict[str, bool]] = []
        seen_seed_bits: set[ProfileBits] = set()
        for _sid, vals in zfc_full_rows:
            if vals.get("empty-space-property", False):
                continue
            if all(p in vals for p in t_props):
                b = encode_profile(vals, t_props)
                if b not in seen_seed_bits:
                    seen_seed_bits.add(b)
                    uniq_named_nonempty.append(vals)
                    if len(uniq_named_nonempty) >= max_product_seeds:
                        break
        for bin_op in ("product", "wedge"):
            if bin_op not in eng.operators:
                continue
            for i, ra in enumerate(uniq_named_nonempty):
                for rb in uniq_named_nonempty[i:]:
                    img = eng.evaluate_edge_on_slice(bin_op, ra, t_props, arg2_vals=rb)
                    if img is not None:
                        realised.add(img)
                        nonempty_realised.add(img)
        details["after_product_wedge_named"] = len(realised)

        # 3. Compile SAT-verified bitwise sum and run fixpoint!
        compiled_sum = compile_bitwise_sum(eng, t_props)
        if compiled_sum is not None and compiled_sum.is_complete:
            details["sum_compiled_bits"] = len(t_props)

            def _run_sum_fixpoint(
                pool: set[ProfileBits],
                generators: Sequence[ProfileBits],
                rounds: int,
            ) -> None:
                # Because disjoint sum is associative and commutative on profiles,
                # closing under x |-> sum(x, g) for g in generators reaches the
                # exact same full fixpoint in O(|pool| * |generators|) instead of O(|pool|^2).
                frontier = set(pool)
                gen_list = list(dict.fromkeys(generators))
                for _r in range(rounds):
                    if not frontier or len(pool) >= closure_cap:
                        break
                    new_found: set[ProfileBits] = set()
                    for a in frontier:
                        for b in gen_list:
                            c_bits = compiled_sum.apply(a, b)
                            if c_bits not in pool:
                                new_found.add(c_bits)
                        if len(pool) + len(new_found) >= closure_cap:
                            break
                    if not new_found:
                        break
                    if len(pool) + len(new_found) > closure_cap:
                        keep = closure_cap - len(pool)
                        new_found = set(sorted(new_found)[:keep])
                    pool |= new_found
                    frontier = new_found

            base_generators = sorted(nonempty_realised)
            _run_sum_fixpoint(nonempty_realised, base_generators, max_sum_rounds)
            realised |= nonempty_realised
            details["after_sum_fixpoint"] = len(realised)

            # 4. Post-sum unary pass (all Kolmogorov/blow-up operators + alexandroff-duplicate
            #    + countable-power) on sum-generated rows!
            high_yield_unary = [
                oid
                for oid in (
                    "kolmogorov-quotient",
                    "single-point-blowup",
                    "indiscrete-double",
                    "indiscrete-countable-prod",
                    "indiscrete-continuum-prod",
                    "indiscrete-power-prod",
                    "indiscrete-super-prod",
                    "single-point-countable-blowup",
                    "single-point-continuum-blowup",
                    "single-point-power-blowup",
                    "single-point-super-blowup",
                    "alexandroff-duplicate",
                    "countable-power",
                )
                if oid in eng.operators
            ]
            # 4. Fast SAT-verified bitwise unary pass across ALL realised rows!
            if high_yield_unary and len(realised) < closure_cap:
                post_unary_new: set[ProfileBits] = set()
                compiled_unaries = []
                fallback_unaries = []
                for op_id in high_yield_unary:
                    cu = compile_bitwise_unary(eng, op_id, t_props)
                    if cu is not None and cu.is_usable:
                        compiled_unaries.append(cu)
                    else:
                        fallback_unaries.append(op_id)
                details["compiled_unary_ops"] = len(compiled_unaries)

                # Apply bitwise-compiled unary operators across the ENTIRE pool (blazing fast!)
                for bits in sorted(nonempty_realised):
                    for cu in compiled_unaries:
                        img = cu.apply(bits)
                        if img is not None and img not in realised:
                            post_unary_new.add(img)
                    if len(realised) + len(post_unary_new) >= closure_cap:
                        break

                # Fallback SAT evaluation only on a small sample for any non-bitwise unary ops
                if fallback_unaries and len(realised) + len(post_unary_new) < closure_cap:
                    sample_pool = sorted(nonempty_realised)[: min(max_unary_eval, 1000)]
                    for bits in sample_pool:
                        row_vals = decode_profile(bits, t_props)
                        row_vals["empty-space-property"] = False
                        for op_id in fallback_unaries:
                            img = eng.evaluate_edge_on_slice(op_id, row_vals, t_props)
                            if img is not None and img not in realised:
                                post_unary_new.add(img)
                        if len(realised) + len(post_unary_new) >= closure_cap:
                            break

                nonempty_realised |= post_unary_new
                realised |= post_unary_new
                details["after_post_sum_unary"] = len(realised)

                if post_unary_new and len(nonempty_realised) < closure_cap:
                    # Only run 1 fast sum round from newly discovered unary rows against base generators
                    new_sum: set[ProfileBits] = set()
                    for a in post_unary_new:
                        for b in base_generators:
                            c_bits = compiled_sum.apply(a, b)
                            if c_bits not in nonempty_realised:
                                new_sum.add(c_bits)
                        if len(nonempty_realised) + len(new_sum) >= closure_cap:
                            break
                    if len(nonempty_realised) + len(new_sum) > closure_cap:
                        keep = closure_cap - len(nonempty_realised)
                        new_sum = set(sorted(new_sum)[:keep])
                    nonempty_realised |= new_sum
                    realised |= new_sum
                    details["after_second_sum_fixpoint"] = len(realised)
        else:
            details["sum_compiled_bits"] = (
                len(t_props) - len(compiled_sum.uncompiled_bits) if compiled_sum else 0
            )

        details["total_zfc_closure"] = len(realised)
        return realised, details
    finally:
        if own_engine:
            eng.close()


# ---------------------------------------------------------------------------
# 4. Witness Closure & Full Profile DAG Builder
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class EdgeProvenance:
    """How a directed edge A -> B between unresolved rows was established."""

    operator: str
    fixed_space: str | None = None  # for binary section G(-, fixed_space)


@dataclass
class ProfileDAGReport:
    """Complete combinatorial & DAG assessment for a target property slice."""

    label: str
    target_props: tuple[str, ...]
    ambient: tuple[str, ...]
    truncated: bool
    u_zfc: int
    u_cons: int
    witnessed_zfc_named: int
    witnessed_zfc_closure: int
    witnessed_cons_extra: int
    excluded_cons_only: int
    independent_two_sided: int
    unresolved_zfc_rows: tuple[ProfileBits, ...]
    # Edge & SCC stats on unresolved_zfc_rows
    edge_count: int
    edge_by_operator: dict[str, int]
    sccs: list[list[int]]  # indices into unresolved_zfc_rows
    dag_out: dict[int, set[int]]
    dag_in: dict[int, set[int]]
    up_cones: list[set[int]]
    down_cones: list[set[int]]
    # Meta-#SAT effective independent row count (log2 of consistent worlds)
    meta_worlds: int | None
    effective_independent_rows: float | None
    meta_backend: str | None
    # Sample provenance for inspection
    edges: dict[tuple[int, int], EdgeProvenance] = field(default_factory=dict)
    elapsed_seconds: float = 0.0

    @property
    def unresolved_count(self) -> int:
        return len(self.unresolved_zfc_rows)

    @property
    def scc_count(self) -> int:
        return len(self.sccs)

    @property
    def scc_collapsed_rows(self) -> int:
        return len(self.unresolved_zfc_rows) - len(self.sccs)

    @property
    def nontrivial_sccs(self) -> list[list[int]]:
        return [c for c in self.sccs if len(c) > 1]

    @property
    def sources(self) -> list[int]:
        return [q for q in range(len(self.sccs)) if not self.dag_in.get(q)]

    @property
    def sinks(self) -> list[int]:
        return [q for q in range(len(self.sccs)) if not self.dag_out.get(q)]

    def cone_row_count(self, scc_set: Iterable[int]) -> int:
        return sum(len(self.sccs[q]) for q in scc_set)

    def log2_u_zfc(self) -> float:
        return math.log2(self.u_zfc) if self.u_zfc > 0 else 0.0

    def log2_u_cons(self) -> float:
        return math.log2(self.u_cons) if self.u_cons > 0 else 0.0

    def log2_l_zfc(self) -> float:
        return math.log2(self.witnessed_zfc_closure) if self.witnessed_zfc_closure > 0 else 0.0

    def log2_u_scc(self) -> float:
        u_scc = self.witnessed_zfc_closure + self.scc_count
        return math.log2(u_scc) if u_scc > 0 else 0.0

    def to_summary_dict(self) -> dict:
        top_sources = sorted(
            self.sources,
            key=lambda q: (-self.cone_row_count(self.up_cones[q]), -len(self.sccs[q]), q),
        )[:10]
        top_sinks = sorted(
            self.sinks,
            key=lambda q: (-self.cone_row_count(self.down_cones[q]), -len(self.sccs[q]), q),
        )[:10]
        return {
            "label": self.label,
            "n_props": len(self.target_props),
            "ambient": list(self.ambient),
            "truncated": self.truncated,
            "u_zfc": self.u_zfc,
            "u_cons": self.u_cons,
            "l_zfc_named": self.witnessed_zfc_named,
            "l_zfc_closure": self.witnessed_zfc_closure,
            "l_cons_extra": self.witnessed_cons_extra,
            "excluded_cons_only": self.excluded_cons_only,
            "independent_two_sided": self.independent_two_sided,
            "unresolved_zfc": self.unresolved_count,
            "scc_count": self.scc_count,
            "scc_collapsed_rows": self.scc_collapsed_rows,
            "nontrivial_sccs": len(self.nontrivial_sccs),
            "max_scc_size": max((len(c) for c in self.sccs), default=0),
            "directed_edges": self.edge_count,
            "edges_by_operator": dict(self.edge_by_operator),
            "sources_count": len(self.sources),
            "sinks_count": len(self.sinks),
            "top_source_up_cones_rows": [self.cone_row_count(self.up_cones[q]) for q in top_sources],
            "top_sink_down_cones_rows": [self.cone_row_count(self.down_cones[q]) for q in top_sinks],
            "effective_independent_rows": self.effective_independent_rows,
            "meta_backend": self.meta_backend,
            "log2_u_zfc": round(self.log2_u_zfc(), 4),
            "log2_u_cons": round(self.log2_u_cons(), 4),
            "log2_u_scc": round(self.log2_u_scc(), 4),
            "log2_l_zfc": round(self.log2_l_zfc(), 4),
            "elapsed_seconds": round(self.elapsed_seconds, 3),
        }


SpaceRowCache = list[tuple[str, bool, dict[str, bool]]]


def precompute_space_rows(c: Content) -> SpaceRowCache:
    """Compute ``(space_id, is_zfc, values_dict)`` once for every space in ``c``."""
    out: SpaceRowCache = []
    for sid in sorted(c.spaces):
        is_zfc = not space_requirements(c, sid)
        row = space_row(c, sid)
        out.append((sid, is_zfc, dict(row.values)))
    return out


def _collect_named_space_rows(
    c: Content,
    target_props: Sequence[str],
    ambient: Sequence[str],
    *,
    space_rows: SpaceRowCache | None = None,
) -> tuple[dict[ProfileBits, str], dict[ProfileBits, str], list[tuple[str, dict[str, bool]]]]:
    """Extract named-space complete profiles matching ``ambient`` plus all ZFC space rows.

    Returns ``(zfc_complete, cond_complete, all_zfc_full_rows)``.
    """
    amb_req = [(a[1:], False) if a.startswith("~") else (a, True) for a in ambient]
    zfc_complete: dict[ProfileBits, str] = {}
    cond_complete: dict[ProfileBits, str] = {}
    all_zfc_full_rows: list[tuple[str, dict[str, bool]]] = []

    rows_iter = space_rows if space_rows is not None else precompute_space_rows(c)
    for sid, is_zfc, vals in rows_iter:
        if is_zfc:
            all_zfc_full_rows.append((sid, vals))
        if any(vals.get(ap) is not aval for ap, aval in amb_req):
            continue
        if all(p in vals for p in target_props):
            bits = encode_profile(vals, target_props)
            if is_zfc:
                zfc_complete.setdefault(bits, sid)
            else:
                cond_complete.setdefault(bits, sid)

    return zfc_complete, cond_complete, all_zfc_full_rows


def _close_witnesses_on_slice(
    engine: OperatorEngine,
    target_props: Sequence[str],
    ambient: Sequence[str],
    seed_bits: dict[ProfileBits, str],
    all_zfc_full_rows: Sequence[tuple[str, dict[str, bool]]],
    *,
    unary_ops: Sequence[str],
    binary_ops: Sequence[str],
    max_rounds: int = 3,
    max_binary_seeds: int = 45,
    max_frontier_per_round: int = 200,
) -> set[ProfileBits]:
    """Close verified witnesses on ``target_props`` under unary and binary operators."""
    witnessed: set[ProfileBits] = set(seed_bits.keys())
    amb_vals = {(a[1:] if a.startswith("~") else a): (not a.startswith("~")) for a in ambient}

    # Deduplicate full-row seeds for binary operators by their values on target_props + key structural props
    key_extra = [
        p for p in ("empty-space-property", "subsingleton", "connected", "has-closed-point", "t0", "t1", "t2", "compact")
        if p in engine.theory.var
    ]
    dedup_full: list[tuple[str, dict[str, bool]]] = []
    seen_sig: set[tuple[tuple[str, bool | None], ...]] = set()
    for sid, vals in all_zfc_full_rows:
        sig = tuple((p, vals.get(p)) for p in (*target_props, *key_extra))
        if sig not in seen_sig:
            seen_sig.add(sig)
            dedup_full.append((sid, vals))
            if len(dedup_full) >= max_binary_seeds:
                break

    # First apply unary ops from deduplicated named ZFC spaces (even ones outside ambient: e.g.,
    # one-point compactification turns a locally compact non-compact space into compact T2!)
    # (each row's assumption literals are made once and shared by every operator applied to it)
    plan = engine.slice_plan(target_props, ambient)
    n = engine.theory.nvars
    for _sid, vals in dedup_full:
        lits = engine.arg_literals(vals)
        for op_id in unary_ops:
            img = engine.evaluate_edge_literals(op_id, lits, plan)
            if img is not None:
                witnessed.add(img)

    # Now iteratively close within the ambient slice
    frontier = set(witnessed)
    for _round in range(max_rounds):
        new_found: set[ProfileBits] = set()
        frontier_list = sorted(frontier)[:max_frontier_per_round]
        # Unary operators on frontier rows
        frontier_lits = [
            engine.arg_literals({**amb_vals, **decode_profile(bits, target_props)})
            for bits in frontier_list
        ]
        for l1 in frontier_lits:
            for op_id in unary_ops:
                img = engine.evaluate_edge_literals(op_id, l1, plan)
                if img is not None and img not in witnessed:
                    new_found.add(img)
        # Binary operators: frontier x (capped witnessed pool merged with anchor seeds)
        bin_rows: list[dict[str, bool]] = [
            {**amb_vals, **decode_profile(b2, target_props)}
            for b2 in sorted(witnessed)[:max_binary_seeds]
        ]
        for _sid, r2 in dedup_full[: max(10, max_binary_seeds // 2)]:
            bin_rows.append(r2)
        bin_lits = [engine.arg_literals(r2, n) for r2 in bin_rows]
        # (each second argument with every frontier row: its propagation, often of a full
        # row, is then done once for them all)
        for op_id in binary_ops:
            for l2 in bin_lits:
                for img in engine.evaluate_edge_literals_each(op_id, l2, frontier_lits, plan):
                    if img is not None and img not in witnessed:
                        new_found.add(img)
        if not new_found:
            break
        witnessed |= new_found
        frontier = new_found

    return witnessed


def _check_conditional_exclusions(
    theory: TheoryCNF,
    target_props: Sequence[str],
    ambient: Sequence[str],
    rows: Sequence[ProfileBits],
) -> set[ProfileBits]:
    """Identify rows excluded in at least one conditional axiom context (checked per context)."""
    excluded: set[ProfileBits] = set()
    if not rows or not theory.conditional_clauses:
        return excluded
    t_vars = [theory.var[p] for p in target_props]
    amb_units = theory.ambient_units(ambient)

    for _ctx, extra_cls in theory.conditional_clauses.items():
        clauses = list(theory.zfc_clauses) + amb_units + list(extra_cls)
        with Solver(name="g4", bootstrap_with=[list(c) for c in clauses]) as solver:
            for bits in rows:
                if bits in excluded:
                    continue
                assumps = [t_vars[i] if ((bits >> i) & 1) else -t_vars[i] for i in range(len(t_vars))]
                if not solver.solve(assumptions=assumps):
                    excluded.add(bits)
    return excluded


def _collect_study_witness_bits(
    c: Content,
    target_props: Sequence[str],
    ambient: Sequence[str],
) -> set[ProfileBits]:
    """Pull verified ZFC witnesses from any matching sparse/dense study in ``c``."""
    t_tuple = tuple(target_props)
    amb_set = set(ambient)
    out: set[ProfileBits] = set()
    for sl in c.slices.values():
        if tuple(sl.properties) != t_tuple or set(sl.ambient) != amb_set:
            continue
        if sl.sparse and sl.sparse.manifest:
            for w in sl.sparse.manifest.get("witnesses", ()):
                pat = w.get("pattern")
                if pat and len(pat) == len(t_tuple):
                    bits = 0
                    for i, ch in enumerate(pat):
                        if ch == "1":
                            bits |= 1 << i
                    out.add(bits)
    return out


def build_profile_dag(
    c: Content,
    target_props: Sequence[str],
    ambient: Sequence[str] = (),
    *,
    label: str = "",
    theory: TheoryCNF | None = None,
    engine: OperatorEngine | None = None,
    space_rows: SpaceRowCache | None = None,
    max_rows: int = 10_000,
    binary_section_ops: Sequence[str] = ("sum", "product", "wedge"),
    max_section_spaces: int = 25,
    full_sat_backbone: bool = False,
    compute_meta_sat: bool = True,
    max_meta_component: int | None = None,
    include_study_witnesses: bool = True,
) -> ProfileDAGReport:
    """Build the full profile reachability DAG and SCC condensation for a property slice."""
    t0 = time.perf_counter()
    t_props = tuple(target_props)
    amb = tuple(ambient)
    th = theory if theory is not None else extract_theory_cnf(c)
    own_engine = engine is None
    eng = engine if engine is not None else OperatorEngine(c, th)

    try:
        all_rows, truncated = th.enumerate_models(t_props, amb, limit=max_rows)
        u_zfc = len(all_rows)
        if truncated:
            u_zfc, _ = th.count_zfc(t_props, amb)

        zfc_named, cond_named, all_zfc_full = _collect_named_space_rows(
            c, t_props, amb, space_rows=space_rows
        )
        unary_ops = sorted(oid for oid, op in eng.operators.items() if op.arity == 1)
        binary_ops = [oid for oid in binary_section_ops if oid in eng.operators and eng.operators[oid].arity == 2]

        seed_map = dict(zfc_named)
        conditional_rows = set(cond_named)
        # Only use complete evidence on the requested and ambient coordinates.
        # Test the enumerated candidates without expanding the whole family.
        required = {p.lstrip("~"): not p.startswith("~") for p in amb}
        for family in c.profile_families.values():
            if not (set(t_props) | required.keys()) <= dict(family.initial).keys():
                continue
            guards = _family_guards(c, family)
            for row in all_rows:
                if row in seed_map:
                    continue
                request = decode_profile(row, t_props) | required
                if family_witness(family, request) is not None:
                    seed_map[row] = family.id
                elif any(family_witness(family, request, g) is not None for g in guards):
                    conditional_rows.add(row)
        if include_study_witnesses:
            for sb in _collect_study_witness_bits(c, t_props, amb):
                seed_map.setdefault(sb, "<study-witness>")

        witnessed_zfc = _close_witnesses_on_slice(
            eng, t_props, amb, seed_map, all_zfc_full, unary_ops=unary_ops, binary_ops=binary_ops
        )
        # Keep only witnesses that actually belong to the enumerated model set (sanity)
        row_set = set(all_rows)
        witnessed_zfc_in_u = witnessed_zfc & row_set
        cond_only = (conditional_rows & row_set) - witnessed_zfc_in_u

        unresolved_rows = tuple(r for r in all_rows if r not in witnessed_zfc_in_u)
        excluded_cons = _check_conditional_exclusions(th, t_props, amb, unresolved_rows)
        two_sided = cond_only & excluded_cons
        excluded_cons_only = excluded_cons - two_sided
        u_cons = u_zfc - len(excluded_cons)

        # Build directed reachability graph on unresolved_rows (indices 0 .. len(unresolved_rows)-1)
        idx_of = {r: i for i, r in enumerate(unresolved_rows)}
        amb_vals = {(a[1:] if a.startswith("~") else a): (not a.startswith("~")) for a in amb}

        # Select diverse canonical ZFC anchor spaces for binary sections G(-, S)
        priority_anchors = [
            "one-point-space", "two-point-discrete", "two-point-indiscrete", "sierpinski-space",
            "countable-discrete", "real-line", "unit-interval", "cantor-space",
            "cofinite-topology-on-n", "sorgenfrey-line", "omega-one", "omega-one-plus-one",
            "double-arrow-space", "stone-cech-n", "hilbert-cube",
        ]
        by_sid = {sid: vals for sid, vals in all_zfc_full}
        section_spaces: list[tuple[str, dict[str, bool]]] = []
        seen_anchor_sigs: set[tuple] = set()
        anchor_order = [s for s in priority_anchors if s in by_sid] + [
            sid for sid, _ in all_zfc_full if sid not in priority_anchors
        ]
        for sid in anchor_order:
            vals = by_sid[sid]
            sig = tuple((p, vals.get(p)) for p in t_props)
            if sig not in seen_anchor_sigs:
                seen_anchor_sigs.add(sig)
                section_spaces.append((sid, vals))
                if len(section_spaces) >= max_section_spaces:
                    break

        adj: dict[int, set[int]] = defaultdict(set)
        edges: dict[tuple[int, int], EdgeProvenance] = {}
        edge_by_op: Counter[str] = Counter()

        for i, bits in enumerate(unresolved_rows):
            row_vals = {**amb_vals, **decode_profile(bits, t_props)}
            # 1. Unary operators
            for op_id in unary_ops:
                img = eng.evaluate_edge_on_slice(
                    op_id, row_vals, t_props, amb, full_sat_backbone=full_sat_backbone
                )
                if img is not None and img in idx_of:
                    j = idx_of[img]
                    if j != i and j not in adj[i]:
                        adj[i].add(j)
                        edges[(i, j)] = EdgeProvenance(operator=op_id)
                        edge_by_op[op_id] += 1
            # 2. Binary operator sections G(-, S)
            for op_id in binary_ops:
                for sid, svals in section_spaces:
                    img = eng.evaluate_edge_on_slice(
                        op_id, row_vals, t_props, amb, arg2_vals=svals, full_sat_backbone=full_sat_backbone
                    )
                    if img is not None and img in idx_of:
                        j = idx_of[img]
                        if j != i and j not in adj[i]:
                            adj[i].add(j)
                            edges[(i, j)] = EdgeProvenance(operator=op_id, fixed_space=sid)
                            edge_by_op[f"{op_id}(-, S)"] += 1

        nodes = list(range(len(unresolved_rows)))
        sccs, _node_to_scc, dag_out, dag_in = condense_dag(nodes, adj)
        up_cones, down_cones = compute_cones(len(sccs), dag_out, dag_in)

        meta_worlds: int | None = None
        eff_rows: float | None = None
        meta_backend: str | None = None
        if compute_meta_sat:
            meta_worlds, eff_rows, meta_backend = count_dag_worlds(
                len(sccs), dag_out, max_component_size=max_meta_component
            )

        return ProfileDAGReport(
            label=label or f"slice({len(t_props)} props)",
            target_props=t_props,
            ambient=amb,
            truncated=truncated,
            u_zfc=u_zfc,
            u_cons=u_cons,
            witnessed_zfc_named=len(set(zfc_named.keys()) & row_set),
            witnessed_zfc_closure=len(witnessed_zfc_in_u),
            witnessed_cons_extra=len(cond_only - two_sided),
            excluded_cons_only=len(excluded_cons_only),
            independent_two_sided=len(two_sided),
            unresolved_zfc_rows=unresolved_rows,
            edge_count=len(edges),
            edge_by_operator=dict(edge_by_op),
            sccs=sccs,
            dag_out=dag_out,
            dag_in=dag_in,
            up_cones=up_cones,
            down_cones=down_cones,
            meta_worlds=meta_worlds,
            effective_independent_rows=eff_rows,
            meta_backend=meta_backend,
            edges=edges,
            elapsed_seconds=time.perf_counter() - t0,
        )
    finally:
        if own_engine:
            eng.close()


# ---------------------------------------------------------------------------
# 4b. Obstruction / Sink Analyzer
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class ObstructionInfo:
    """Detailed analysis of a high-impact sink (obstruction) or source (generator) SCC."""

    kind: str  # "sink" or "source"
    rank: int
    scc_id: int
    scc_size: int
    cone_rows: int
    cone_sccs: int
    in_degree: int
    out_degree: int
    representative_true: tuple[str, ...]
    representative_false: tuple[str, ...]
    #: Literals ``(prop, val)`` that hold uniformly on EVERY row in the cone.
    cone_invariant_literals: tuple[tuple[str, bool], ...]
    #: Smallest tuples of literals of this row not realised by any known ZFC witness.
    minimal_excluding_tuples: tuple[tuple[tuple[str, bool], ...], ...]

    def to_dict(self) -> dict:
        def fmt(lits: Sequence[tuple[str, bool]]) -> list[str]:
            return [p if v else f"~{p}" for p, v in lits]

        return {
            "kind": self.kind,
            "rank": self.rank,
            "scc_id": self.scc_id,
            "scc_size": self.scc_size,
            "cone_rows": self.cone_rows,
            "cone_sccs": self.cone_sccs,
            "in_degree": self.in_degree,
            "out_degree": self.out_degree,
            "representative_true": list(self.representative_true),
            "representative_false": list(self.representative_false),
            "cone_invariant_literals": fmt(self.cone_invariant_literals),
            "minimal_excluding_tuples": [fmt(t) for t in self.minimal_excluding_tuples],
        }


def analyze_obstructions(
    report: ProfileDAGReport,
    *,
    witnessed_rows: Sequence[ProfileBits] | None = None,
    c: Content | None = None,
    top_k: int = 5,
    max_tuple_size: int = 3,
    max_tuples_per_sink: int = 5,
) -> tuple[list[ObstructionInfo], list[ObstructionInfo]]:
    """Inspect top sinks (obstructions) and top sources (generators) of a ``ProfileDAGReport``.

    For each sink, computes:
    - ``cone_invariant_literals``: properties holding uniformly across every row in
      its down-cone (so refuting the cone-invariant signature refutes the entire cone);
    - ``minimal_excluding_tuples``: smallest tuples (up to ``max_tuple_size``) of
      cone-invariant literals (or sink literals) not realised by any witnessed row.
    """
    props = report.target_props
    n = len(props)
    if witnessed_rows is None and c is not None:
        zfc_named, _, _ = _collect_named_space_rows(c, props, report.ambient)
        w_set = set(zfc_named.keys()) | _collect_study_witness_bits(c, props, report.ambient)
        wit_list = list(w_set)
    else:
        wit_list = list(witnessed_rows or ())

    def _find_minimal_excluding(
        row_bits: ProfileBits, candidate_indices: Sequence[int]
    ) -> list[tuple[tuple[str, bool], ...]]:
        if not wit_list:
            return []
        found: list[tuple[int, ...]] = []
        cand = list(candidate_indices)[:28]  # cap search space on 68-prop regions
        for sz in range(1, max_tuple_size + 1):
            for idxs in combinations(cand, sz):
                # Skip supersets of already found excluding tuples
                if any(all(x in idxs for x in prev) for prev in found):
                    continue
                mask = 0
                want = 0
                for idx in idxs:
                    mask |= 1 << idx
                    if (row_bits >> idx) & 1:
                        want |= 1 << idx
                if all((wb & mask) != want for wb in wit_list):
                    found.append(idxs)
                    if len(found) >= max_tuples_per_sink:
                        break
            if len(found) >= max_tuples_per_sink:
                break
        return [
            tuple((props[idx], bool((row_bits >> idx) & 1)) for idx in idxs)
            for idxs in found
        ]

    def _build_info(kind: str, rank: int, q: int, cone: set[int]) -> ObstructionInfo:
        rep_bits = report.unresolved_zfc_rows[report.sccs[q][0]]
        cone_rows_bits = [
            report.unresolved_zfc_rows[r_idx] for cq in cone for r_idx in report.sccs[cq]
        ]
        # Compute bits that are identical across all rows in the cone
        all_and = (1 << n) - 1
        all_or = 0
        for rb in cone_rows_bits:
            all_and &= rb
            all_or |= rb
        inv_lits: list[tuple[str, bool]] = []
        inv_indices: list[int] = []
        for i in range(n):
            if (all_and >> i) & 1:
                inv_lits.append((props[i], True))
                inv_indices.append(i)
            elif not ((all_or >> i) & 1):
                inv_lits.append((props[i], False))
                inv_indices.append(i)

        excl = _find_minimal_excluding(rep_bits, inv_indices if inv_indices else list(range(n)))
        return ObstructionInfo(
            kind=kind,
            rank=rank,
            scc_id=q,
            scc_size=len(report.sccs[q]),
            cone_rows=len(cone_rows_bits),
            cone_sccs=len(cone),
            in_degree=len(report.dag_in.get(q, ())),
            out_degree=len(report.dag_out.get(q, ())),
            representative_true=tuple(props[i] for i in range(n) if (rep_bits >> i) & 1),
            representative_false=tuple(props[i] for i in range(n) if not ((rep_bits >> i) & 1)),
            cone_invariant_literals=tuple(inv_lits),
            minimal_excluding_tuples=tuple(excl),
        )

    top_sinks_q = sorted(
        report.sinks,
        key=lambda q: (-report.cone_row_count(report.down_cones[q]), -len(report.sccs[q]), q),
    )[:top_k]
    top_sources_q = sorted(
        report.sources,
        key=lambda q: (-report.cone_row_count(report.up_cones[q]), -len(report.sccs[q]), q),
    )[:top_k]

    sinks_info = [_build_info("sink", r, q, report.down_cones[q]) for r, q in enumerate(top_sinks_q, 1)]
    sources_info = [
        _build_info("source", r, q, report.up_cones[q]) for r, q in enumerate(top_sources_q, 1)
    ]
    return sinks_info, sources_info


# ---------------------------------------------------------------------------
# 5. Global Bounds & Multi-Operator Lower-Bound Assessment
# ---------------------------------------------------------------------------


@dataclass
class GlobalBoundsReport:
    """Global #SAT upper bounds, symbolic SCC reductions, strata, and witness lower bounds."""

    scope: str
    n_props: int
    u_zfc: int
    u_cons: int
    backend: str
    strata_zfc: dict[str, int]
    l_named_complete_zfc: int
    l_named_complete_cons: int
    l_named_distinct_zfc: int
    l_named_distinct_cons: int
    u_zfc_reduced: int | None = None
    symbolic_reductions: tuple[SymbolicReduction, ...] = ()
    l_closure_zfc: int | None = None
    l_closure_details: dict[str, int] = field(default_factory=dict)
    family_counts: dict[str, dict[str, int]] = field(default_factory=dict)
    elapsed_seconds: float = 0.0

    def closure_lower_cons(self, extra_zfc: int = 0) -> int | None:
        """Different proof sources can overlap, so take their best individual bound."""
        if not self.family_counts:
            return None
        return max(extra_zfc, self.l_closure_zfc or 0, self.l_named_complete_cons,
                   self.l_named_distinct_cons, *(max(c.values()) for c in self.family_counts.values()))

    def to_summary_dict(self) -> dict:
        def b(n: int | None) -> float | None:
            return round(math.log2(n), 4) if n and n > 0 else None

        best_l = max(self.l_named_distinct_zfc, self.l_closure_zfc or 0)
        eff_u = self.u_zfc_reduced if self.u_zfc_reduced is not None else self.u_zfc
        return {
            "scope": self.scope,
            "n_props": self.n_props,
            "backend": self.backend,
            "u_zfc": self.u_zfc,
            "log2_u_zfc": b(self.u_zfc),
            "u_zfc_reduced": self.u_zfc_reduced,
            "log2_u_zfc_reduced": b(self.u_zfc_reduced),
            "symbolic_reduction_saved_rows": (
                (self.u_zfc - self.u_zfc_reduced) if self.u_zfc_reduced is not None else None
            ),
            "symbolic_reductions": [r.to_dict() for r in self.symbolic_reductions],
            "u_cons": self.u_cons,
            "log2_u_cons": b(self.u_cons),
            "strata_zfc": {
                k: {"count": v, "pct": round(100.0 * v / self.u_zfc, 2) if self.u_zfc else 0.0, "log2": b(v)}
                for k, v in self.strata_zfc.items()
            },
            "l_named_complete_zfc": self.l_named_complete_zfc,
            "l_named_complete_cons": self.l_named_complete_cons,
            "l_named_distinct_zfc": self.l_named_distinct_zfc,
            "l_named_distinct_cons": self.l_named_distinct_cons,
            "l_closure_zfc": self.l_closure_zfc,
            "log2_best_l_zfc": b(best_l),
            "remaining_bits_zfc": round(math.log2(self.u_zfc / best_l), 4) if best_l > 0 and self.u_zfc > 0 else None,
            "remaining_bits_zfc_reduced": (
                round(math.log2(eff_u / best_l), 4) if best_l > 0 and eff_u > 0 else None
            ),
            "l_closure_details": dict(self.l_closure_details),
            "family_counts": self.family_counts,
            "elapsed_seconds": round(self.elapsed_seconds, 3),
        }


def _greedy_distinct_count(
    profiles: Sequence[Mapping[str, bool]],
    *,
    seed_profiles: Sequence[Mapping[str, bool]] = (),
) -> int:
    """Count provably pairwise-distinct profiles, optionally seeded by complete profiles.

    Every kept profile disagrees with every earlier kept profile on at least one
    shared settled property, guaranteeing a sound lower bound on the number of
    distinct complete profiles realised.
    """
    distinct: list[Mapping[str, bool]] = list(seed_profiles)
    ordered = sorted(profiles, key=len, reverse=True)
    for prof in ordered:
        if not prof:
            continue
        if all(any(p in other and other[p] != v for p, v in prof.items()) for other in distinct):
            distinct.append(prof)
    return len(distinct)


def count_study_distinct_profiles(
    target_props: Sequence[str],
    ambient: Sequence[str],
    space_rows: SpaceRowCache,
    *,
    complete_zfc_bits: Iterable[ProfileBits] = (),
    complete_cons_bits: Iterable[ProfileBits] = (),
) -> tuple[int, int, int, int]:
    """Compute pairwise-distinct named & closure lower bounds on a study (including partial spaces).

    Returns ``(l_zfc_named_distinct, l_zfc_total, l_cons_named_distinct, l_cons_total)``.
    """
    amb_req = [(a[1:], False) if a.startswith("~") else (a, True) for a in ambient]
    zfc_partials: list[dict[str, bool]] = []
    all_partials: list[dict[str, bool]] = []
    for _sid, is_zfc, vals in space_rows:
        if any(vals.get(ap) is not aval for ap, aval in amb_req):
            continue
        sub = {p: vals[p] for p in target_props if p in vals}
        if not sub:
            continue
        all_partials.append(sub)
        if is_zfc:
            zfc_partials.append(sub)

    zfc_seed = [decode_profile(b, target_props) for b in complete_zfc_bits]
    cons_seed = [decode_profile(b, target_props) for b in complete_cons_bits]
    l_zfc_named = _greedy_distinct_count(zfc_partials)
    l_cons_named = _greedy_distinct_count(all_partials)
    l_zfc_total = _greedy_distinct_count(zfc_partials, seed_profiles=zfc_seed)
    l_cons_total = _greedy_distinct_count(all_partials, seed_profiles=cons_seed)
    return l_zfc_named, l_zfc_total, l_cons_named, l_cons_total


def assess_global_bounds(
    c: Content,
    target_props: Sequence[str],
    *,
    scope: str = "custom",
    theory: TheoryCNF | None = None,
    engine: OperatorEngine | None = None,
    space_rows: SpaceRowCache | None = None,
    run_symbolic_reductions: bool = True,
    run_unary_and_sum_closure: bool = False,
    run_profile_families: bool = False,
    closure_cap: int = 500_000,
) -> GlobalBoundsReport:
    """Compute exact global #SAT bounds, symbolic SCC reductions, strata, and witness lower bounds."""
    t0 = time.perf_counter()
    t_props = tuple(target_props)
    th = theory if theory is not None else extract_theory_cnf(c)
    proj = None if len(t_props) == th.nvars else t_props

    u_zfc, backend = th.count_zfc(proj)
    u_cons, _ = th.count_all_conditional_union(proj)

    strata_defs = [
        ("~t0", ("~t0",)),
        ("t0 & ~t1", ("t0", "~t1")),
        ("t1 & ~t2", ("t1", "~t2")),
        ("t2", ("t2",)),
    ]
    strata_zfc: dict[str, int] = {}
    if all(p in th.var for p in ("t0", "t1", "t2")):
        for sname, amb in strata_defs:
            cnt, _ = th.count_zfc(proj, ambient=amb)
            strata_zfc[sname] = cnt

    rows_cache = space_rows if space_rows is not None else precompute_space_rows(c)

    # Named space lower bounds
    complete_zfc: set[ProfileBits] = set()
    complete_any: set[ProfileBits] = set()
    partial_zfc: list[dict[str, bool]] = []
    partial_any: list[dict[str, bool]] = []

    for _sid, is_zfc, rvals in rows_cache:
        vals = {p: rvals[p] for p in t_props if p in rvals}
        partial_any.append(vals)
        if is_zfc:
            partial_zfc.append(vals)
        if len(vals) == len(t_props):
            bits = encode_profile(vals, t_props)
            complete_any.add(bits)
            if is_zfc:
                complete_zfc.add(bits)

    l_dist_zfc = _greedy_distinct_count(partial_zfc)
    l_dist_any = _greedy_distinct_count(partial_any)

    own_engine = engine is None and (run_symbolic_reductions or run_unary_and_sum_closure)
    eng = engine if engine is not None else (OperatorEngine(c, th) if own_engine else None)

    u_zfc_reduced: int | None = None
    reductions: list[SymbolicReduction] = []
    l_closure: int | None = None
    closure_details: dict[str, int] = {}

    try:
        if run_symbolic_reductions and eng is not None:
            reductions = discover_symbolic_reductions(
                eng, t_props, count_collapsed=(len(t_props) <= 100)
            )
            if reductions:
                extra_blocks = [r.blocking_clause for r in reductions]
                u_zfc_reduced, _ = th.count_zfc(proj, extra_clauses=extra_blocks)
            else:
                u_zfc_reduced = u_zfc

        if run_unary_and_sum_closure and eng is not None:
            realised, closure_details = fast_global_closure(
                c,
                t_props,
                theory=th,
                engine=eng,
                space_rows=rows_cache,
                closure_cap=closure_cap,
            )
            l_closure = len(realised)
    finally:
        if own_engine and eng is not None:
            eng.close()

    families = profile_family_counts(c, t_props) if run_profile_families else {}
    if families:
        l_closure = max(l_closure or 0, len(complete_zfc), l_dist_zfc,
                        *(counts["zfc"] for counts in families.values()))
    return GlobalBoundsReport(
        scope=scope,
        n_props=len(t_props),
        u_zfc=u_zfc,
        u_cons=u_cons,
        backend=backend,
        strata_zfc=strata_zfc,
        l_named_complete_zfc=len(complete_zfc),
        l_named_complete_cons=len(complete_any),
        l_named_distinct_zfc=l_dist_zfc,
        l_named_distinct_cons=l_dist_any,
        u_zfc_reduced=u_zfc_reduced,
        symbolic_reductions=tuple(reductions),
        l_closure_zfc=l_closure,
        l_closure_details=closure_details,
        family_counts=families,
        elapsed_seconds=time.perf_counter() - t0,
    )


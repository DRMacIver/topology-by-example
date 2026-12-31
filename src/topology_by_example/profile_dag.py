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
import multiprocessing
import os
import time
from collections import Counter, defaultdict
from concurrent.futures import ProcessPoolExecutor
from dataclasses import dataclass, field
from typing import Any, Iterable, Mapping, Sequence

from itertools import combinations
from pysat.solvers import Solver

from .content import (
    SIDE_CONDITION_LITERAL,
    Content,
    ProfileFamily,
    Theorem,
    consistency_covered,
    induced_clauses,
)
from .modelcount import count_models as _fallback_count_models

try:  # the Rust unit propagation of ``OperatorEngine.evaluate_edge_literals``
    from ._query import UnitPropagator as _NATIVE_UNIT
    from ._query import shift_clauses as _NATIVE_SHIFT_CLAUSES
    from ._query import arg_literals as _NATIVE_ARG_LITS
except ImportError:  # no extension, or one built before the kernel
    _NATIVE_UNIT = None
    _NATIVE_SHIFT_CLAUSES = None
    _NATIVE_ARG_LITS = None

try:
    from ._query import ModelCounter as _NATIVE_MODEL_COUNTER
except ImportError:
    _NATIVE_MODEL_COUNTER = None

try:
    from ._query import SatSolver as _NATIVE_SAT
    from ._query import check_conditional_exclusions as _NATIVE_COND_EXCL
except ImportError:
    _NATIVE_SAT = None
    _NATIVE_COND_EXCL = None

try:
    from ._query import sum_closure as _NATIVE_SUM_CLOSURE
except ImportError:
    _NATIVE_SUM_CLOSURE = None

try:
    import pyganak as _pyganak
except ImportError:  # pragma: no cover - optional fast #SAT backend
    _pyganak = None


Clause = tuple[int, ...]
ProfileBits = int  # bitmask over target property list


#: Projected counts over several axiom contexts use the native counter up to this many properties.
NATIVE_COPIES_UP_TO = 100


def has_pyganak() -> bool:
    """Return True if the fast ``pyganak`` exact #SAT backend is importable."""
    return _pyganak is not None


#: Counts of a theory over more variables than this are divided into cubes (:func:`split_model_count`).
SPLIT_COUNT_ABOVE = 200
#: Divide a cube until propagation leaves at most this many of the counted variables open.
#: On the theory with 312 counted properties this gave some 50 cubes, most taking a few seconds.
SPLIT_COUNT_OPEN = 160


def _ganak_count(nvars: int, clauses: Sequence[Clause], sampling_set: Sequence[int] | None,
                 cube: Sequence[int] = ()) -> int:
    cnt = _pyganak.Counter(verbose=0)
    cnt.new_vars(nvars)
    cnt.add_clauses(clauses)
    if cube:
        cnt.add_clauses([[lit] for lit in cube])
    if sampling_set is not None:
        cnt.set_sampling_set(list(sampling_set))
    return int(cnt.count())


def _strongest_contexts(base: Sequence[Clause], contexts: Sequence[Sequence[Clause]]) -> list[Sequence[Clause]]:
    """Omit contexts whose clauses all follow from ``base`` and another context that is kept.

    An assignment that extends to a model of the stronger context extends to one of the weaker.
    """
    kept = list(range(len(contexts)))
    solvers = [Solver(name="g4", bootstrap_with=[*base, *clauses]) for clauses in contexts]
    try:
        for weak in sorted(kept, key=lambda i: len(contexts[i])):
            negations = [[-lit for lit in cl] for cl in contexts[weak]]
            if any(strong != weak and not any(solvers[strong].solve(assumptions=neg) for neg in negations)
                   for strong in kept):
                kept.remove(weak)
    finally:
        for solver in solvers:
            solver.delete()
    return [contexts[i] for i in kept]


def split_cubes(nvars: int, clauses: Sequence[Clause], counted: Sequence[int],
                max_open: int = SPLIT_COUNT_OPEN) -> list[list[int]]:
    """Cover the models by disjoint cubes, each with at most ``max_open`` counted variables open.

    Every cube is a list of literals on counted variables. Branch on the variable with the
    most consequences on both sides. The most open cubes come first.
    """
    cubes: list[tuple[int, list[int]]] = []
    with Solver(name="g4", bootstrap_with=clauses) as solver:
        # The variables may be absent from every clause, but must be known to the solver.
        solver.add_clause([nvars, -nvars])
        if not solver.solve():
            return []

        def extend(lits: list[int]) -> set[int] | None:
            ok, forced = solver.propagate(assumptions=lits)
            return set(forced) if ok else None

        # propagate() is silent about literals fixed at the root, even when assumed.
        def settled(v: int) -> bool:
            return any((forced := extend([lit])) is None or lit not in forced for lit in (v, -v))

        candidates = [v for v in counted if not settled(v)]
        pending: list[list[int]] = [[]]
        while pending:
            lits = pending.pop()
            forced = extend(lits)
            if forced is None:
                continue
            free = [v for v in candidates if v not in forced and -v not in forced]
            if len(free) <= max_open:
                cubes.append((len(free), lits))
                continue

            def gain(v: int) -> int:
                sides = [len(free) if (side := extend([*lits, lit])) is None else len(side) - len(forced)
                         for lit in (v, -v)]
                return (min(sides) + 1) * (sum(sides) + 1)

            pivot = max(free, key=gain)
            pending += [[*lits, pivot], [*lits, -pivot]]
    cubes.sort(key=lambda cube: -cube[0])
    return [lits for _, lits in cubes]


def _count_cube(cube: Sequence[int]) -> int:
    return _ganak_count(*_CUBE_PROBLEM, cube)


_CUBE_PROBLEM: tuple = ()


def _set_cube_problem(*problem: Any) -> None:
    global _CUBE_PROBLEM
    _CUBE_PROBLEM = problem


def split_model_count(nvars: int, clauses: Sequence[Clause], sampling_set: Sequence[int] | None = None,
                      *, max_open: int = SPLIT_COUNT_OPEN, jobs: int | None = None) -> int:
    """Count (projected) models as a sum over disjoint cubes, using one process per CPU.

    The cubes only fix counted variables, so no projected model is counted twice. Fixing a few
    central properties makes the rest far easier: the sum is much faster even on one CPU.
    """
    counted = range(1, nvars + 1) if sampling_set is None else sorted(set(sampling_set))
    cubes = split_cubes(nvars, clauses, counted, max_open)
    jobs = min(len(cubes), jobs or getattr(os, "process_cpu_count", os.cpu_count)() or 1)
    if jobs <= 1:
        return sum(_ganak_count(nvars, clauses, sampling_set, cube) for cube in cubes)
    # Fresh processes: the caller may have solvers, extension state or threads of its own.
    with ProcessPoolExecutor(jobs, mp_context=multiprocessing.get_context("spawn"),
                             initializer=_set_cube_problem,
                             initargs=(nvars, clauses, sampling_set)) as pool:
        return sum(pool.map(_count_cube, cubes))


def exact_model_count(
    nvars: int,
    clauses: Sequence[Clause],
    sampling_set: Sequence[int] | None = None,
    *,
    prefer_pyganak: bool = True,
    split: bool = False,
) -> tuple[int, str]:
    """Count exact models (or projected models) of a CNF.

    ``split`` allows counts over many variables to be divided into cubes. This suits theories,
    whose central properties settle many others. Loosely constrained sets give too many cubes.

    Returns ``(count, backend_name)`` where ``backend_name`` is ``'pyganak'``
    or ``'modelcount'``.
    """
    if prefer_pyganak and _pyganak is not None:
        if split and (nvars if sampling_set is None else len(sampling_set)) > SPLIT_COUNT_ABOVE:
            return split_model_count(nvars, clauses, sampling_set), "pyganak"
        return _ganak_count(nvars, clauses, sampling_set), "pyganak"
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


_FAMILY_WITNESS_CACHE: dict[int, tuple[ProfileFamily, dict[str, tuple[int, bool]], dict[str | None, list[tuple[str, int]]]]] = {}


def family_witness(family: ProfileFamily, requested: Mapping[str, bool],
                   assume: str | None = None) -> tuple[str, ...] | None:
    """Return the proved inputs for an exact or partial request, or None if unavailable."""
    fid = id(family)
    cached = _FAMILY_WITNESS_CACHE.get(fid)
    if cached is None or cached[0] is not family:
        if len(_FAMILY_WITNESS_CACHE) >= 256:
            _FAMILY_WITNESS_CACHE.clear()
        prop_info = {pid: (1 << i, initial) for i, (pid, initial) in enumerate(family.initial, 1)}
        cached = _FAMILY_WITNESS_CACHE[fid] = (family, prop_info, {})
    _, prop_info, active_cache = cached
    keep = 0
    change = 0
    for pid, val in requested.items():
        info = prop_info.get(pid)
        if info is None:
            return None
        bit, initial = info
        if val == initial:
            keep |= bit
        else:
            change |= bit
    # The largest permitted union covers the request iff any union does.
    active = active_cache.get(assume)
    if active is None:
        active = active_cache[assume] = [
            (g.lean, sum(1 << b for b in g.changes)) for g in family.active(assume)
        ]
    selected = []
    for lean, gmask in active:
        if not (keep & gmask) and (change & gmask):
            selected.append(lean)
            change &= ~gmask
            if not change:
                break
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
    _native_zfc_counter: Any = field(default=None, init=False, repr=False, compare=False)
    _native_zfc_sat: Any = field(default=None, init=False, repr=False, compare=False)

    def __getstate__(self):
        return {
            "all_props": self.all_props,
            "var": self.var,
            "zfc_clauses": self.zfc_clauses,
            "conditional_clauses": self.conditional_clauses,
            "_native_zfc_counter": None,
            "_native_zfc_sat": None,
        }

    def _get_native_zfc_counter(self):
        if _NATIVE_MODEL_COUNTER is None:
            return None
        cnt = self._native_zfc_counter
        if cnt is None:
            cnt = _NATIVE_MODEL_COUNTER(self.nvars, [list(c) for c in self.zfc_clauses])
            object.__setattr__(self, "_native_zfc_counter", cnt)
        return cnt

    def _get_native_zfc_sat(self):
        if _NATIVE_SAT is None:
            return None
        sat = self._native_zfc_sat
        if sat is None:
            sat = _NATIVE_SAT(self.zfc_clauses)
            object.__setattr__(self, "_native_zfc_sat", sat)
        return sat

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
        proj = None if target_props is None else [self.var[p] for p in target_props]
        if _pyganak is None:
            cnt = self._get_native_zfc_counter()
            if cnt is not None:
                extra = [list(c) for c in self.ambient_units(ambient)] + [list(c) for c in extra_clauses]
                n, _, _, _ = cnt.count(extra, proj, self.nvars)
                return int(n), "modelcount"
        clauses = list(self.zfc_clauses) + self.ambient_units(ambient) + list(extra_clauses)
        return exact_model_count(self.nvars, clauses, proj, split=True)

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
            return exact_model_count(self.nvars, clauses, None, split=True)

        proj = [self.var[p] for p in target_props]
        proj_set = set(proj)
        if not active_ctxs:
            return exact_model_count(self.nvars, base_clauses, proj, split=True)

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
                    base_extra = [*amb_units, *extra_clauses]
                    if _NATIVE_COND_EXCL is not None:
                        nb = max(1, (len(proj) + 7) // 8)
                        row_bytes = [bits.to_bytes(nb, "little") for bits in rows]
                        ctx_list = [list(extra_cls) for extra_cls in allowed_map.values()]
                        bad_indices = _NATIVE_COND_EXCL(
                            list(self.zfc_clauses), base_extra, ctx_list, proj, row_bytes
                        )
                        excluded = {rows[i] for i in bad_indices}
                    else:
                        base_with_extra = list(self.zfc_clauses) + base_extra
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

        active_ctxs = _strongest_contexts(base_clauses, active_ctxs)

        # A pure auxiliary can be set to satisfy all its occurrences. Recompute
        # purity in each context, including that context's clauses from the
        # first round. A new guard may prevent an earlier pure assignment
        # and thereby invalidate every later step that depended on it.
        def pure_auxiliaries(context: Sequence[Clause]) -> set[int]:
            remaining = [*base_clauses, *context]
            pure = set()
            while True:
                literals = {v for cl in remaining for v in cl}
                found = {v for v in literals if abs(v) not in proj_set and -v not in literals}
                if not found:
                    return pure
                pure.update(found)
                remaining = [cl for cl in remaining if found.isdisjoint(cl)]

        shared_cond: list[Clause] = []
        aux_ctxs: list[list[Clause]] = []
        for c_list in active_ctxs:
            ctx_safe_pure = pure_auxiliaries(c_list)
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
            return exact_model_count(self.nvars, base_clauses + shared_cond, proj, split=True)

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

        # The copies share few variables, which suits the native counter's component cache.
        # On the 68 main properties it is ten times faster than pyganak.
        return exact_model_count(next_var - 1, all_clauses, proj, split=True,
                                 prefer_pyganak=len(proj) > NATIVE_COPIES_UP_TO)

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
        base_sat = self._get_native_zfc_sat()
        if base_sat is not None and len(t_vars) <= 64 and hasattr(base_sat, "enumerate_projected_u64"):
            s = base_sat.clone_solver()
            extra = [list(c) for c in self.ambient_units(ambient)] + [list(c) for c in extra_clauses]
            if extra:
                s.add_clauses(extra)
            return s.enumerate_projected_u64(t_vars, limit)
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


def extract_theory_cnf(c: Content, *, include_induced: bool = True,
                       include_reuse: bool = True) -> TheoryCNF:
    """Build :class:`TheoryCNF` from all Lean-verified implications in ``c``."""
    cacheable = isinstance(c, Content)
    cache_key = ("_theory_cnf", include_induced, include_reuse, len(c.properties), len(c.theorems))
    if cacheable:
        cached = c.__dict__.get(cache_key)
        if cached is not None:
            return cached
    all_props = tuple(sorted(c.properties.keys()))
    var = {p: i + 1 for i, p in enumerate(all_props)}

    def lit(p: str, val: bool) -> int:
        return var[p] if val else -var[p]

    zfc_set: set[Clause] = set()
    cond_sets: dict[tuple[str, ...], set[Clause]] = defaultdict(set)
    var_get = var.get
    side_get = SIDE_CONDITION_LITERAL.get
    # Induced clauses (tens of thousands) share ~150 distinct (hypotheses, conditions) prefixes;
    # cache normalized sorted literal tuples + tautology flag per prefix to skip redundant sorting.
    prefix_cache: dict[tuple, tuple[int, ...] | None] = {}
    ax_cache: dict[tuple[str, ...], tuple[str, ...]] = {}

    theorems: list[Theorem] = list(c.theorems.values())
    if include_induced:
        theorems.extend(ic.theorem for ic in induced_clauses(c))

    for t in theorems:
        if t.kind != "implication" or t.status != "lean":
            continue
        conds = t.conditions or ()
        hyps = t.hypotheses
        pkey = (hyps, conds)
        pref = prefix_cache.get(pkey, False)
        if pref is False:
            lits_p: list[int] = []
            ok = True
            for p, val in hyps:
                v = var_get(p)
                if v is None:
                    ok = False
                    break
                lits_p.append(-v if val else v)
            if ok and conds:
                for _target, cond_name in conds:
                    sc = side_get(cond_name)
                    if sc is not None:
                        cp, cval = sc
                        v = var_get(cp)
                        if v is None:
                            ok = False
                            break
                        lits_p.append(-v if cval else v)
                    else:
                        v = var_get(cond_name)
                        if v is None:
                            ok = False
                            break
                        lits_p.append(-v)
            if not ok:
                pref = None
            else:
                nl = len(lits_p)
                if nl <= 1:
                    pref = tuple(lits_p)
                elif nl == 2:
                    a, b = lits_p
                    if a == -b:
                        pref = None
                    elif a == b:
                        pref = (a,)
                    else:
                        pref = (a, b) if abs(a) < abs(b) else (b, a)
                else:
                    s = set(lits_p)
                    if any(-x in s for x in s):
                        pref = None
                    else:
                        pref = tuple(sorted(s, key=abs))
            prefix_cache[pkey] = pref
        if pref is None:
            continue
        concl = t.conclusion
        if concl is None:
            if not pref:
                continue
            cl: Clause = pref
        else:
            cv = var_get(concl[0])
            if cv is None:
                continue
            c_lit = cv if concl[1] else -cv
            if not pref:
                cl = (c_lit,)
            elif len(pref) == 1:
                a = pref[0]
                if a == -c_lit:
                    continue
                if a == c_lit:
                    cl = (a,)
                else:
                    cl = (a, c_lit) if abs(a) < cv else (c_lit, a)
            else:
                # Insert c_lit into already-sorted deduplicated `pref` in O(len(pref)).
                # Reject tautology (-c_lit in pref) or keep `pref` unchanged if c_lit already present.
                taut = False
                dup = False
                pos = len(pref)
                for idx_l, x in enumerate(pref):
                    ax = x if x > 0 else -x
                    if ax == cv:
                        if x == -c_lit:
                            taut = True
                        else:
                            dup = True
                        break
                    if ax > cv:
                        pos = idx_l
                        break
                if taut:
                    continue
                cl = pref if dup else (*pref[:pos], c_lit, *pref[pos:])
        tax = t.axioms
        if tax:
            ctx = ax_cache.get(tax)
            if ctx is None:
                ctx = ax_cache[tax] = tuple(sorted(tax))
            cond_sets[ctx].add(cl)
        else:
            zfc_set.add(cl)

    cond_sorted = {ctx: tuple(sorted(cls)) for ctx, cls in sorted(cond_sets.items())}
    if not include_reuse:
        theory = TheoryCNF(
            all_props=all_props,
            var=var,
            zfc_clauses=tuple(sorted(zfc_set)),
            conditional_clauses=cond_sorted,
        )
        if cacheable:
            c.__dict__[cache_key] = theory
        return theory
    from .content import CONTENT_DIR
    from .profile_clauses import by_cases, checked_clauses, operator_exclusions, quotient_inputs

    if c.root.resolve() != CONTENT_DIR.resolve():
        theory = TheoryCNF(
            all_props=all_props,
            var=var,
            zfc_clauses=tuple(sorted(zfc_set)),
            conditional_clauses=cond_sorted,
        )
        if cacheable:
            c.__dict__[cache_key] = theory
        return theory
    # Both input and output satisfy the independently checked clauses. Keep
    # the operator queries themselves out of the theory used to verify them.
    zfc_set.update(checked_clauses(c, var))
    premises = TheoryCNF(
        all_props=all_props,
        var=var,
        zfc_clauses=tuple(zfc_set),
        conditional_clauses=cond_sorted,
    )
    extra = set(operator_exclusions(c, premises))
    if any(t.operator == "kolmogorov-quotient" for t in c.theorems.values()):
        extra.update(operator_exclusions(c, premises, quotient_inputs(premises.var)))
    extra.update(by_cases(c, premises, "ch"))
    out = TheoryCNF(
        all_props=all_props,
        var=var,
        zfc_clauses=tuple(sorted(zfc_set | extra)),
        conditional_clauses=cond_sorted,
    )
    if cacheable:
        c.__dict__[cache_key] = out
    return out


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
    _clauses: tuple[Clause, ...] | None = None
    arg1_offset: int = 0
    arg2_offset: int | None = None
    result_offset: int = 0
    theorem_count: int = 0
    #: the clauses among them that the theory about the arguments and the result does not hold
    #: (the transfer clauses), in order
    own_clauses: tuple[Clause, ...] = ()
    _theory_clauses: list[Clause] = field(default_factory=list, repr=False)

    @property
    def clauses(self) -> tuple[Clause, ...]:
        if self._clauses is None:
            self._clauses = tuple(self._theory_clauses) + self.own_clauses
        return self._clauses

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


#: The verified theorem that the operators it concerns do not change the Kolmogorov quotient.
SAME_QUOTIENT = "blow-ups-same-kolmogorov-quotient"

_THEORY_COPIES_CACHE: dict[tuple[int, int, int], tuple[tuple[Clause, ...], frozenset[Clause], list[Clause]]] = {}


class OperatorEngine:
    """Evaluates Lean-verified unary operators and binary sections via SAT propagation."""

    def __init__(self, content: Content, theory: TheoryCNF, *, only: set[str] | None = None):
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
        self._shift_cache: dict[tuple[int, int], list[Clause]] = {}
        self._compile_all(only)

    def close(self) -> None:
        for s in self._solvers.values():
            s.delete()
        self._solvers.clear()
        self._propagators.clear()
        for held in self._reduction_solvers.values():
            for s in held["solvers"].values():
                if hasattr(s, "delete"):
                    s.delete()
        self._reduction_solvers.clear()
        self._shift_cache.clear()

    def __enter__(self) -> OperatorEngine:
        return self

    def __exit__(self, *_exc) -> None:
        self.close()

    def _compile_all(self, only: set[str] | None) -> None:
        c = self.content
        if isinstance(c, Content):
            op_cache_key = (id(c), len(c.theorems), len(c.properties), len(c.operators))
            theory_dict = self.theory.__dict__
            cached_bucket = theory_dict.get("_compiled_ops_cache")
            if cached_bucket is None or cached_bucket[0] != op_cache_key or cached_bucket[1] is not c:
                cached_bucket = (op_cache_key, c, {})
                theory_dict["_compiled_ops_cache"] = cached_bucket
            op_cache: dict[str, CompiledOperator | None] | None = cached_bucket[2]
        else:
            op_cache = None

        by_op: dict[str, list[Theorem]] | None = None
        n = self.theory.nvars
        # the theory about each argument and the result, shared by the operators of an arity:
        # arity -> (its clauses, the same in order)
        theory_copies: dict[int, tuple[frozenset[Clause], list[Clause]]] = {}

        def theory_at(arity: int) -> tuple[frozenset[Clause], list[Clause]]:
            held = theory_copies.get(arity)
            if held is None:
                zfc = self.theory.zfc_clauses
                ckey = (id(zfc), n, arity)
                cached = _THEORY_COPIES_CACHE.get(ckey)
                if cached is not None and cached[0] is zfc:
                    held = theory_copies[arity] = (cached[1], cached[2])
                else:
                    # `zfc` is already deduplicated, and the variable blocks [1..n], [n+1..2n],
                    # [2n+1..3n] are pairwise disjoint, so shifted copies never collide and
                    # need no 75k-element set/sort.
                    zfc_set = frozenset(zfc)
                    if _NATIVE_SHIFT_CLAUSES is not None:
                        s_list = _NATIVE_SHIFT_CLAUSES(zfc, n, 2 if arity == 2 else 1)
                    else:
                        s_list = list(zfc)
                        s_extend = s_list.extend
                        offsets = (n, 2 * n) if arity == 2 else (n,)
                        for offset in offsets:
                            shifted: list[Clause] = []
                            s_add = shifted.append
                            for cl in zfc:
                                k = len(cl)
                                if k == 2:
                                    a, b = cl
                                    s_add((a + offset if a > 0 else a - offset,
                                           b + offset if b > 0 else b - offset))
                                elif k == 3:
                                    a, b, c_ = cl
                                    s_add((a + offset if a > 0 else a - offset,
                                           b + offset if b > 0 else b - offset,
                                           c_ + offset if c_ > 0 else c_ - offset))
                                elif k == 1:
                                    a = cl[0]
                                    s_add((a + offset if a > 0 else a - offset,))
                                else:
                                    s_add(tuple(l + offset if l > 0 else l - offset for l in cl))
                            s_extend(shifted)
                    if len(_THEORY_COPIES_CACHE) > 8:
                        _THEORY_COPIES_CACHE.clear()
                    _THEORY_COPIES_CACHE[ckey] = (zfc, zfc_set, s_list)
                    held = theory_copies[arity] = (zfc_set, s_list)
            return held

        # A blow-up Y of X has the same Kolmogorov quotient as X, namely X itself when X is T0. So
        # each theorem on the quotient also relates Y to X, with no theorem of its own.
        same = self.content.theorems.get(SAME_QUOTIENT)
        blow_ups = (set(same.concerns.get("operators", ())) - {"kolmogorov-quotient"}
                    if same is not None and same.status == "lean" and "t0" in self.theory.var else set())

        for op_id, op in sorted(self.content.operators.items()):
            if only is not None and op_id not in only:
                continue
            if op_cache is not None and op_id in op_cache:
                cached_op = op_cache[op_id]
                if cached_op is not None:
                    self.operators[op_id] = cached_op
                    if cached_op.arity not in self._theory_copies:
                        self._theory_copies[cached_op.arity] = theory_at(cached_op.arity)[1]
                continue
            if by_op is None:
                by_op = defaultdict(list)
                for t in self.content.theorems.values():
                    if t.kind == "transfer" and t.status == "lean" and not t.axioms and t.operator:
                        by_op[t.operator].append(t)
            theorems = by_op.get(op_id, [])
            derived = [(t, False) for t in theorems]
            if op_id in blow_ups:
                derived += [(t, True) for t in by_op.get("kolmogorov-quotient", ())]
            if not derived:
                if op_cache is not None:
                    op_cache[op_id] = None
                continue
            arity = op.arity
            if arity not in (1, 2):
                if op_cache is not None:
                    op_cache[op_id] = None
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
            for t, swapped in derived:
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
                    if swapped:
                        # The blow-up is the argument of the quotient and X, being T0, its result.
                        # An unconditional equivalence passes through both quotients, so needs no T0.
                        guard = [] if t.rule == "iff-all" and not cond_lits else [-self.theory.var["t0"]]
                        swap = {0: res_off, 1: arg1_off}
                        raw_clauses = [
                            guard + [(1 if x > 0 else -1) * (swap[(abs(x) - 1) // n] + (abs(x) - 1) % n + 1)
                                     for x in rc]
                            for rc in raw_clauses
                        ]
                    for rc in raw_clauses:
                        s = set(rc)
                        if s and not any(-x in s for x in s):
                            cl = tuple(sorted(s, key=abs))
                            # Check whether `cl` lies wholly in one variable block and is already in `zfc`.
                            block = (abs(cl[0]) - 1) // n
                            if block == 0:
                                in_theory = all(abs(x) <= n for x in cl) and cl in theory_set
                            else:
                                lo = block * n
                                hi = lo + n
                                if all(lo < abs(x) <= hi for x in cl):
                                    unshifted = tuple(x - lo if x > 0 else x + lo for x in cl)
                                    in_theory = unshifted in theory_set
                                else:
                                    in_theory = False
                            if not in_theory:
                                clauses.add(cl)

            if used:
                compiled_op = CompiledOperator(
                    operator_id=op_id,
                    arity=arity,
                    n_props=n,
                    _clauses=None,
                    own_clauses=tuple(sorted(clauses)),
                    _theory_clauses=theory_sorted,
                    arg1_offset=arg1_off,
                    arg2_offset=arg2_off,
                    result_offset=res_off,
                    theorem_count=used,
                )
                self.operators[op_id] = compiled_op
                if op_cache is not None:
                    op_cache[op_id] = compiled_op
            elif op_cache is not None:
                op_cache[op_id] = None

    def _theory_solver(self, arity: int) -> Any:
        solvers = self.theory.__dict__.setdefault("_theory_solvers", {})
        s = solvers.get(arity)
        if s is None:
            s = _NATIVE_SAT()
            n = self.theory.nvars
            s.add_shifted_copies(self.theory.zfc_clauses, [k * n for k in range(arity + 1)])
            solvers[arity] = s
        return s

    def _solver(self, op_id: str) -> Any:
        s = self._solvers.get(op_id)
        if s is None:
            op = self.operators[op_id]
            if _NATIVE_SAT is not None:
                s = self._theory_solver(op.arity).clone_solver()
                if op.own_clauses:
                    s.add_clauses(op.own_clauses)
            else:
                s = Solver(name="g4", bootstrap_with=op.clauses)
            self._solvers[op_id] = s
        return s

    def coded_results(self, op_id: str, seconds: Sequence[tuple[Mapping[str, bool], bool]],
                      firsts: Sequence[tuple[Mapping[str, bool], bool]], code: Any,
                      ) -> set[tuple[str, bool]] | None:
        """:meth:`forced_result_literals` for every pair of arguments of a binary operator, as
        rows coded by ``code`` (``finite_sums.RowCode``). Each argument comes with a flag, and a
        result is flagged if either of its arguments is. ``None`` without the Rust kernel."""
        if op_id in self._solvers or not hasattr(_NATIVE_UNIT, "sign_rows"):
            return None
        op = self.operators[op_id]
        propagator, op_given = self._propagator(op.arity)
        units = {self.theory.all_props[abs(cl[0]) - 1]: cl[0] > 0
                 for cl in self.theory.zfc_clauses if len(cl) == 1}
        rows = propagator.sign_rows(
            op_given[op_id],
            [(self.arg_literals(row, op.arg2_offset), flag) for row, flag in seconds],
            [(self.arg_literals(row, op.arg1_offset), flag) for row, flag in firsts],
            code.columns(self.theory.var, op.result_offset, units),
        )
        if rows is None:
            raise ValueError(f"inconsistent {op_id} of unconditional sum inputs")
        return set(rows)

    def arg_literals(self, vals: Mapping[str, bool], offset: int = 0) -> list[int]:
        """The assumption literals stating ``vals`` of the argument whose variables start after
        ``offset`` (0 for the first argument, ``theory.nvars`` for the second of a binary
        operator). They depend on the offset only, not on the operator, so a caller applying
        many operators to one row makes them once (:meth:`evaluate_edge_literals`)."""
        if _NATIVE_ARG_LITS is not None and type(vals) is dict:
            return _NATIVE_ARG_LITS(vals, self.theory.var, offset)
        var_get = self.theory.var.get
        if offset == 0:
            return [idx if v else -idx for p, v in vals.items() if (idx := var_get(p)) is not None]
        return [
            (offset + idx) if v else -(offset + idx)
            for p, v in vals.items()
            if (idx := var_get(p)) is not None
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
            propagator, op_given = self._propagator(op.arity)
            return propagator.edge_bits(op_given[op_id], assumps, op.result_offset, *plan)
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
            propagator, op_given = self._propagator(op.arity)
            return propagator.edge_bits_each(
                op_given[op_id], shared, each, op.result_offset, *plan
            )
        return [self._edge_literals_reference(op_id, shared + lits, plan) for lits in each]

    def evaluate_edge_literals_matrix_unique(
        self,
        op_id: str,
        shared_list: Sequence[list[int]],
        each: Sequence[list[int]],
        plan: tuple[tuple[int, ...], tuple[int, ...]] | None,
    ) -> list[ProfileBits]:
        """Parallel matrix evaluation over ``shared_list x each``, returning unique hits."""
        if plan is None or not shared_list or not each:
            return []
        if _NATIVE_UNIT is not None and op_id not in self._solvers:
            op = self.operators[op_id]
            propagator, op_given = self._propagator(op.arity)
            return propagator.edge_bits_matrix_unique(
                op_given[op_id], shared_list, each, op.result_offset, *plan
            )
        found: set[ProfileBits] = set()
        for shared in shared_list:
            for img in self.evaluate_edge_literals_each(op_id, shared, each, plan):
                if img is not None:
                    found.add(img)
        return sorted(found)

    def evaluate_edge_literals_ops_unique(
        self,
        op_ids: Sequence[str],
        each: Sequence[list[int]],
        plan: tuple[tuple[int, ...], tuple[int, ...]] | None,
    ) -> list[ProfileBits]:
        """Parallel evaluation across multiple same-arity operators × ``each``, returning unique hits."""
        if plan is None or not op_ids or not each:
            return []
        if _NATIVE_UNIT is not None:
            native_ops = [op_id for op_id in op_ids if op_id not in self._solvers]
            fallback_ops = [op_id for op_id in op_ids if op_id in self._solvers]
            if native_ops:
                arity = self.operators[native_ops[0]].arity
                offset = self.operators[native_ops[0]].result_offset
                propagator, op_given = self._propagator(arity)
                if hasattr(propagator, "edge_bits_multi_given_unique"):
                    givens = [op_given[op_id] for op_id in native_ops]
                    found_list = propagator.edge_bits_multi_given_unique(givens, each, offset, *plan)
                    if not fallback_ops:
                        return found_list
                    found = set(found_list)
                    for op_id in fallback_ops:
                        for img in self.evaluate_edge_literals_each(op_id, [], each, plan):
                            if img is not None:
                                found.add(img)
                    return sorted(found)
        found = set()
        for op_id in op_ids:
            for img in self.evaluate_edge_literals_each(op_id, [], each, plan):
                if img is not None:
                    found.add(img)
        return sorted(found)

    def evaluate_edge_literals_matrix_indexed(
        self,
        op_id: str,
        shared_list: Sequence[list[int]],
        each: Sequence[list[int]],
        plan: tuple[tuple[int, ...], tuple[int, ...]] | None,
    ) -> list[list[ProfileBits | None]]:
        """Parallel matrix evaluation over ``shared_list x each``, returning indexed rows."""
        if plan is None or not shared_list or not each:
            return [[None] * len(each) for _ in shared_list]
        if _NATIVE_UNIT is not None and op_id not in self._solvers:
            op = self.operators[op_id]
            propagator, op_given = self._propagator(op.arity)
            fn = getattr(propagator, "edge_bits_matrix_indexed", None)
            if fn is not None:
                return fn(op_given[op_id], shared_list, each, op.result_offset, *plan)
        return [self.evaluate_edge_literals_each(op_id, shared, each, plan) for shared in shared_list]

    def _propagator(self, arity: int) -> tuple[Any, dict[str, tuple[int, ...]]]:
        """The Rust unit propagator (``_query.UnitPropagator``) for the operators of ``arity``,
        and the assumption tuple selecting each of them (turning all other operators' selectors
        off so their guarded clauses are satisfied at level 1)."""
        held = self._propagators.get(arity)
        if held is None:
            top = (3 if arity == 2 else 2) * self.theory.nvars
            selector: dict[str, int] = {}
            clauses: list[Clause] = list(self._theory_copies[arity])
            for op_id, op in self.operators.items():
                if op.arity == arity:
                    top += 1
                    selector[op_id] = top
                    clauses.extend((-top, *cl) for cl in op.own_clauses)
            op_given = {
                op_id: (sel, *(-v for k, v in selector.items() if k != op_id))
                for op_id, sel in selector.items()
            }
            held = self._propagators[arity] = (_NATIVE_UNIT(clauses), op_given)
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

    def _backbone_cache(self) -> dict[tuple[str, frozenset[int]], dict[str, bool] | None] | None:
        c = self.content
        if not isinstance(c, Content):
            return None
        sig = (id(c), len(c.theorems), len(c.properties), len(c.operators))
        td = self.theory.__dict__
        bucket = td.get("_forced_op_backbone_cache")
        if bucket is None or bucket[0] != sig or bucket[1] is not c:
            bucket = (sig, c, {})
            td["_forced_op_backbone_cache"] = bucket
        return bucket[2]

    def prefetch_result_backbones(
        self,
        op_id: str,
        arg_pairs: Sequence[tuple[Mapping[str, bool], Mapping[str, bool] | None]],
    ) -> list[dict[str, bool] | None] | None:
        """Batch-populate the exact SAT backbone cache for ``op_id`` across many independent inputs.

        Returns the list of backbone dicts (aligned with ``arg_pairs``) when the native batch path
        is available, or ``None`` otherwise."""
        if not arg_pairs:
            return []
        solver = self._solver(op_id)
        if not hasattr(solver, "forced_literals_batch"):
            return None
        cache = self._backbone_cache()
        if cache is None:
            return None
        op = self.operators[op_id]
        ordered_keys: list[tuple[str, frozenset[int]]] = []
        pending_keys: list[tuple[str, frozenset[int]]] = []
        pending_assumps: list[list[int]] = []
        seen: set[frozenset[int]] = set()
        for arg1, arg2 in arg_pairs:
            assumps = self.arg_literals(arg1, op.arg1_offset)
            if arg2 is not None:
                assert op.arg2_offset is not None
                assumps += self.arg_literals(arg2, op.arg2_offset)
            fkey = frozenset(assumps)
            ckey = (op_id, fkey)
            ordered_keys.append(ckey)
            if ckey in cache or fkey in seen:
                continue
            seen.add(fkey)
            pending_keys.append(ckey)
            pending_assumps.append(assumps)
        if pending_keys:
            res_off = op.result_offset
            var = self.theory.var
            all_props = self.theory.all_props
            probe_vars = [res_off + var[p] for p in all_props]
            results = solver.forced_literals_batch(pending_assumps, probe_vars)
            for ckey, res in zip(pending_keys, results, strict=True):
                if res is None:
                    cache[ckey] = None
                else:
                    cache[ckey] = {
                        all_props[(l if l > 0 else -l) - res_off - 1]: (l > 0)
                        for l in res
                    }
        return [cache[ckey] for ckey in ordered_keys]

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
        assumps = self.arg_literals(arg1_vals, op.arg1_offset)
        if arg2_vals is not None:
            assert op.arg2_offset is not None
            assumps += self.arg_literals(arg2_vals, op.arg2_offset)

        if not full_sat_backbone and _NATIVE_UNIT is not None and op_id not in self._solvers:
            prop, op_given = self._propagator(op.arity)
            # Base unit clauses of zfc_clauses (if any) are omitted from UnitPropagator.propagate;
            # compute them lazily once per theory.
            base_units = self.theory.__dict__.get("_zfc_unit_lits")
            if base_units is None:
                base_units = tuple(cl[0] for cl in self.theory.zfc_clauses if len(cl) == 1)
                self.theory.__dict__["_zfc_unit_lits"] = base_units
            ok, prop_lits = prop.propagate([*op_given[op_id], *assumps])
            if not ok:
                return None
            res_off = op.result_offset
            n = op.n_props
            forced: dict[str, bool] = {}
            all_props = self.theory.all_props
            top = res_off + n
            for l in base_units:
                if l > 0:
                    forced[all_props[l - 1]] = True
                else:
                    forced[all_props[-l - 1]] = False
            for l in prop_lits:
                if l > res_off:
                    if l <= top:
                        forced[all_props[l - res_off - 1]] = True
                elif l < -res_off and l >= -top:
                    forced[all_props[-l - res_off - 1]] = False
            if check_props is not None:
                allowed = set(check_props)
                return {p: v for p, v in forced.items() if p in allowed}
            return forced

        solver = self._solver(op_id)
        res_off = op.result_offset
        if full_sat_backbone and hasattr(solver, "forced_literals"):
            var = self.theory.var
            all_props = self.theory.all_props
            cache = self._backbone_cache()
            cache_key = (op_id, frozenset(assumps)) if cache is not None else None
            if cache_key is not None and cache_key in cache:
                cached = cache[cache_key]
                if cached is None:
                    return None
                if check_props is None:
                    return dict(cached)
                return {p: cached[p] for p in check_props if p in cached}
            targets = all_props if (check_props is None or cache_key is not None) else check_props
            probe_vars = [res_off + var[p] for p in targets]
            res = solver.forced_literals(assumps, probe_vars)
            if res is None:
                if cache_key is not None:
                    cache[cache_key] = None
                return None
            out = {
                all_props[(l if l > 0 else -l) - res_off - 1]: (l > 0)
                for l in res
            }
            if cache_key is not None:
                cache[cache_key] = out
                if check_props is not None:
                    return {p: out[p] for p in check_props if p in out}
                return dict(out)
            return out

        ok, prop_lits = solver.propagate(assumptions=assumps)
        if not ok:
            return None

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
            model = solver.get_model()
            var = self.theory.var
            mlen = len(model)
            # Every unforced target property already has one satisfiable sign in `model`,
            # so only its negation needs testing and each SAT counter-model eliminates ~half
            # of the remaining candidates (reducing ~600 SAT calls to ~15).
            rest_lits: set[int] = set()
            lit_to_prop: dict[int, str] = {}
            for p in targets:
                if p in forced:
                    continue
                rv = res_off + var[p]
                if rv > mlen:
                    continue
                mlit = model[rv - 1]
                rest_lits.add(mlit)
                lit_to_prop[mlit] = p
            known = list(assumps)
            while rest_lits:
                lit = rest_lits.pop()
                if solver.solve(assumptions=known + [-lit]):
                    rest_lits.intersection_update(solver.get_model())
                else:
                    known.append(lit)
                    forced[lit_to_prop[lit]] = lit > 0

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
    return [tuple([l + offset if l > 0 else l - offset for l in cl]) for cl in clauses]


def _shift_clauses_cached(engine: OperatorEngine, clauses: Sequence[Clause], offset: int) -> list[Clause]:
    key = (id(clauses), offset)
    hit = engine._shift_cache.get(key)
    if hit is not None:
        return hit
    out = _shift_clauses(clauses, offset)
    engine._shift_cache[key] = out
    return out


def _unary_transfer_clauses(
    engine: OperatorEngine,
    op_id: str,
    arg_offset: int,
    res_offset: int,
    *,
    own_only: bool = False,
) -> list[Clause]:
    """Extract the clauses of unary ``op_id`` mapped to ``(arg_offset, res_offset)``.

    When ``own_only`` is true, only the operator's non-theory transfer clauses
    (``op.own_clauses``) are shifted — skipping the two full ZFC theory copies
    that callers already include once in their shared solver base.
    """
    op = engine.operators[op_id]
    if op.arity != 1:
        raise ValueError(f"Expected unary operator, got {op_id} (arity={op.arity})")
    src = op.own_clauses if own_only else op.clauses
    n = op.n_props
    if res_offset - arg_offset == n:  # the same shift of the argument and of the result
        return list(src) if arg_offset == 0 else _shift_clauses_cached(engine, src, arg_offset)
    out: list[Clause] = []
    for cl in src:
        out.append(tuple([
            (arg_offset + l if l > 0 else -(arg_offset - l))
            if -n <= l <= n
            else (res_offset + (l - n) if l > 0 else -(res_offset + (-l - n)))
            for l in cl
        ]))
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
    #
    # Variable layout (k = len(target_props)):
    #   1..6n          : 6 copies of the theory (X1, Q1, Y1, X2, Q2, Y2)
    #   6n+1, 6n+2     : tie_q, tie_f (6-copy agreement selectors)
    #   6n+3           : any_rt  (s3 gate: ⋁ d_rt[i], where d_rt[i] -> (vx_i != vy_i))
    #   6n+4           : any_inv (s6 gate: ⋁ d_inv[i], where d_inv[i] -> (y1_i != y2_i))
    #   6n+5           : any_fwd (s6 gate: ⋁ d_fwd[i], where d_fwd[i] -> (q1_i != q2_i))
    #   6n+6 .. +3k-1  : d_rt[0..k-1], d_inv[0..k-1], d_fwd[0..k-1]
    #   6n+6+3k ..     : per-inverse-operator selectors
    # One-directional indicators `d -> (a != b)` (only the 2 clauses `(-a, -b, -d)` and `(a, b, -d)`)
    # let us assume `-d` for already-found mismatches without constraining `a == b`!
    k = len(target_props)
    tie_q, tie_f = 6 * n + 1, 6 * n + 2
    any_rt, any_inv, any_fwd = 6 * n + 3, 6 * n + 4, 6 * n + 5
    d_rt_base = 6 * n + 6
    d_inv_base = d_rt_base + k
    d_fwd_base = d_inv_base + k
    sel_base = d_fwd_base + k

    key = (canonical_op, tuple(ambient), tuple(target_props))
    state = engine._reduction_solvers.get(key)
    if state is None:
        # 3-copy CNF: copy 0 = X (0), copy 1 = Q = F(X) (n), copy 2 = Y = G(Q) (2n).
        # The three shifted copies of `th.zfc_clauses` use pairwise-disjoint variable blocks,
        # and `canonical_op.own_clauses` contains only clauses not already in copies 0/1.
        canon_own = _unary_transfer_clauses(engine, canonical_op, 0, n, own_only=True)
        t_vars = tuple(th.var[p] for p in target_props)
        if _NATIVE_SAT is not None:
            state = engine._reduction_solvers[key] = {
                "canon_own": canon_own,
                "amb_units": amb_units,
                "t_vars": t_vars,
                "selectors": {},
                "extra": {},
                "solvers": {},
            }
        else:
            zfc_01 = engine._theory_copies.get(1)
            if zfc_01 is None:
                zfc_01 = [*th.zfc_clauses, *_shift_clauses_cached(engine, th.zfc_clauses, n)]
            common: list[Clause] = [
                *zfc_01,
                *_shift_clauses_cached(engine, th.zfc_clauses, 2 * n),
                *amb_units,
                *canon_own,
            ]
            state = engine._reduction_solvers[key] = {
                "common": common,
                "t_vars": t_vars,
                "selectors": {},
                "extra": {},
                "solvers": {},
            }
    solvers: dict[str, Solver] = state["solvers"]
    selectors: dict[str, int] = state["selectors"]
    t_vars: tuple[int, ...] = state["t_vars"]

    def guarded(op: str, doubled: bool) -> list[Clause]:
        """The clauses of the inverse operator ``op`` that the common part does not hold,
        guarded by its selector, for the 3-copy solver or (``doubled``) the 6-copy one."""
        extra = state["extra"][op]
        guard_lit = -selectors[op]
        out = [(*cl, guard_lit) for cl in extra]
        if doubled:
            out.extend((*cl, guard_lit) for cl in _shift_clauses_cached(engine, extra, 3 * n))
        return out

    if inverse_op not in selectors:
        # `common` already holds all ZFC clauses on copies 1 (n) and 2 (2n), so only
        # `inverse_op.own_clauses` shifted to (n, 2n) are new.
        state["extra"][inverse_op] = _unary_transfer_clauses(
            engine, inverse_op, n, 2 * n, own_only=True
        )
        selectors[inverse_op] = sel_base + len(selectors)
        guard_lit = -selectors[inverse_op]
        for name, held in solvers.items():
            if _NATIVE_SAT is not None:
                held.add_shifted_copies(
                    state["extra"][inverse_op],
                    [0, 3 * n] if name == "s6" else [0],
                    guard_lit,
                )
            else:
                held.append_formula(guarded(inverse_op, name == "s6"))
    select = [selectors[inverse_op], *(-v for op, v in selectors.items() if op != inverse_op)]

    def solver(name: str) -> Solver:
        """The solver ``name``: ``s3`` holds one copy of the base; ``s6`` holds two, with the
        target properties of the copies at offset ``n`` (and ``4n``) forced to agree under the
        selector ``tie_q``, and those at offset 0 (and ``3n``) under ``tie_f``."""
        s = solvers.get(name)
        if s is None:
            if _NATIVE_SAT is not None:
                s = _NATIVE_SAT()
                is_s6 = name == "s6"
                s.add_shifted_copies(
                    th.zfc_clauses,
                    [0, n, 2 * n, 3 * n, 4 * n, 5 * n] if is_s6 else [0, n, 2 * n],
                )
                base_shifts = [0, 3 * n] if is_s6 else [0]
                if state["amb_units"]:
                    s.add_shifted_copies(state["amb_units"], base_shifts)
                if state["canon_own"]:
                    s.add_shifted_copies(state["canon_own"], base_shifts)
                extra_clauses: list[Clause] = []
                if not is_s6:
                    if k:
                        disj = [-any_rt]
                        for i, vx in enumerate(t_vars):
                            vy = vx + 2 * n
                            d = d_rt_base + i
                            extra_clauses.append((-vx, -vy, -d))
                            extra_clauses.append((vx, vy, -d))
                            disj.append(d)
                        extra_clauses.append(tuple(disj))
                else:
                    for tie, tied in ((tie_q, n), (tie_f, 0)):
                        for v in t_vars:
                            a, b = v + tied, v + tied + 3 * n
                            extra_clauses.append((-a, b, -tie))
                            extra_clauses.append((-b, a, -tie))
                    if k:
                        disj_inv = [-any_inv]
                        disj_fwd = [-any_fwd]
                        for i, v in enumerate(t_vars):
                            y1, y2 = v + 2 * n, v + 5 * n
                            di = d_inv_base + i
                            extra_clauses.append((-y1, -y2, -di))
                            extra_clauses.append((y1, y2, -di))
                            disj_inv.append(di)
                            q1, q2 = v + n, v + 4 * n
                            df = d_fwd_base + i
                            extra_clauses.append((-q1, -q2, -df))
                            extra_clauses.append((q1, q2, -df))
                            disj_fwd.append(df)
                        extra_clauses.append(tuple(disj_inv))
                        extra_clauses.append(tuple(disj_fwd))
                if extra_clauses:
                    s.add_clauses(extra_clauses)
                for op in selectors:
                    s.add_shifted_copies(state["extra"][op], base_shifts, -selectors[op])
                solvers[name] = s
                return s
            clauses: list[Clause] = list(state["common"])
            if name == "s3":
                if k:
                    disj = [-any_rt]
                    for i, vx in enumerate(t_vars):
                        vy = vx + 2 * n
                        d = d_rt_base + i
                        clauses.append((-vx, -vy, -d))
                        clauses.append((vx, vy, -d))
                        disj.append(d)
                    clauses.append(tuple(disj))
            else:
                clauses.extend(_shift_clauses_cached(engine, state["common"], 3 * n))
                for tie, tied in ((tie_q, n), (tie_f, 0)):
                    for v in t_vars:
                        a, b = v + tied, v + tied + 3 * n
                        clauses.append((-a, b, -tie))
                        clauses.append((-b, a, -tie))
                if k:
                    disj_inv = [-any_inv]
                    disj_fwd = [-any_fwd]
                    for i, v in enumerate(t_vars):
                        y1, y2 = v + 2 * n, v + 5 * n
                        di = d_inv_base + i
                        clauses.append((-y1, -y2, -di))
                        clauses.append((y1, y2, -di))
                        disj_inv.append(di)
                        q1, q2 = v + n, v + 4 * n
                        df = d_fwd_base + i
                        clauses.append((-q1, -q2, -df))
                        clauses.append((q1, q2, -df))
                        disj_fwd.append(df)
                    clauses.append(tuple(disj_inv))
                    clauses.append(tuple(disj_fwd))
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
    if s3.solve(assumptions=[*guard_3, -any_rt, canon_l]):
        return False, ["<guard_overlaps_canonical>"], False
    # Check 1b: guard(X) implies canonical_lit(Q)
    q_canon_l = (abs(canon_l) + n) * (1 if canon_l > 0 else -1)
    if s3.solve(assumptions=[*guard_3, -any_rt, -q_canon_l]):
        return False, ["<canonical_op_misses_canonical_lit>"], False
    # Check 1c: ambient(Y) must also hold on Y = G(Q)
    for (al,) in amb_units:
        y_al = (abs(al) + 2 * n) * (1 if al > 0 else -1)
        if s3.solve(assumptions=[*guard_3, -any_rt, -y_al]):
            return False, ["<ambient_not_preserved>"], False

    # Check 2: exact round-trip identity on ALL target_props.
    # Harvest all mismatching target_props from each SAT model while disabling their
    # one-directional indicator `-d_rt[i]` (which leaves `vx_i, vy_i` unconstrained).
    if k:
        found_idx: set[int] = set()
        assumps_rt = [*guard_3, any_rt]
        while s3.solve(assumptions=assumps_rt):
            model = s3.get_model()
            assert model is not None
            added = False
            for i, vx in enumerate(t_vars):
                if i not in found_idx and (model[vx - 1] > 0) != (model[vx + 2 * n - 1] > 0):
                    found_idx.add(i)
                    assumps_rt.append(-(d_rt_base + i))
                    added = True
            if not added:
                break
        if found_idx:
            return False, [target_props[i] for i in sorted(found_idx)], False

    # Check 3: inverse-determinism on target_props over Q = F(X)
    # Two copies (X1, Q1, Y1) at offsets (0, n, 2n) and (X2, Q2, Y2) at offsets (3n, 4n, 5n)
    # constrained so Q1 and Q2 agree on all target_props -> Y1 and Y2 must agree on all target_props!
    s6 = solver("s6")
    if k and s6.solve(assumptions=[*guard_6q, any_inv, -any_fwd]):
        model = s6.get_model()
        assert model is not None
        for i, v in enumerate(t_vars):
            if (model[v + 2 * n - 1] > 0) != (model[v + 5 * n - 1] > 0):
                return False, [f"<inv_nondet:{target_props[i]}>"], False
        return False, [f"<inv_nondet:{target_props[0]}>"], False

    # Optional bonus check: is forward map F also deterministic on target_props (literal 1-to-1 SCC)?
    det_fwd = not (k and s6.solve(assumptions=[*guard_6f, -any_inv, any_fwd]))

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
        # Countable extent lifts from the quotient, so its failure survives
        # passage to the quotient. Blowing up a single point preserves it both ways.
        "countable-extent": [(("countable-extent", False),)],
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
    if "second-category" in t_set:
        # Duplicating an isolated point can destroy density of isolated points.
        # On the meagre stratum neither space can have even one isolated point.
        refinements["dense-isolated-points"] = [(("second-category", False),)]
    if {"countable", "pseudonormal"} <= t_set:
        # A countable closed discrete set in a pseudonormal space can be separated.
        refinements["collectionwise-hausdorff"] = [(("countable", True), ("pseudonormal", True))]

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
                        base_sat = th._get_native_zfc_sat()
                        if base_sat is not None:
                            sg = base_sat.clone_solver()
                            amb_u = [list(cl) for cl in th.ambient_units(ambient)]
                            if amb_u:
                                sg.add_clauses(amb_u)
                            held["solvers"]["sg"] = sg
                        else:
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
        # The quotient may lose information about the sizes of indistinguishability
        # classes. On countable spaces both it and the finite blow-up are σ-discrete.
        if {"countable", "anticompact", "limit-point-compact"} <= t_set:
            candidates.append(
                (
                    "single-point-blowup",
                    [("t0", False), ("countable", True), ("anticompact", True), ("limit-point-compact", False)],
                )
            )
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

    def native_rules(self) -> tuple[tuple[int, int, int], list[tuple[int, tuple[int, ...], list[bool]]]]:
        """The masks and the tables indexed by ``a_sub | (b_sub << len(deps))``."""
        tables = [(bit, deps, [bool(lut[a, b]) for b in range(1 << len(deps)) for a in range(1 << len(deps))])
                  for bit, deps, lut in self.table_rules]
        return (self.const_one_mask, self.and_mask, self.or_mask), tables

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
    trial_rules: Iterable[tuple[str, str]] = (),
    include_conditional: bool = False,
    part: str | None = None,
) -> tuple[Any, dict[str, Any]]:
    """Count certified sum outputs, including incomplete and constructed inputs.

    Replay bounded extensions and products on unconditional verified inputs.
    A partner is available only through its formal named input in space_rows.
    The fixed projection from the review competes with the previous winning
    projections. Conditional rows may only be combined under a common guard,
    recovered from the content when include_conditional is set. Trial rules are reserved
    for hypothetical estimates in bounds_gain, never for snapshots.

    With ``part``, one of finite_sums.SUM_PARTS, return the layout and that part of
    the matrix counts, to be merged over all parts for finite_sums.combine_sums.
    """
    from .finite_sums import PRODUCT_PARTNERS, count_projections, count_projections_part
    from .profile_seeds import compound_rows
    from itertools import chain

    if not zfc_only and any(not zfc for _, zfc, _ in space_rows):
        raise ValueError("conditional sums require a common certified assumption")
    rows = chain((v for _, zfc, v in space_rows if zfc),
                 (v for _, v in compound_rows(engine.content)))
    partners = [v for sid, zfc, v in space_rows if zfc and sid in PRODUCT_PARTNERS]
    options = dict(partners=partners, extra_keep_sets=extra_keep_sets, trial_rules=trial_rules,
                   named=space_rows, conditional=include_conditional)
    if part is not None:
        return count_projections_part(engine, target_props, rows, part, **options)
    return count_projections(engine, target_props, rows, **options)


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
                gen_list = list(dict.fromkeys(generators))
                if _NATIVE_SUM_CLOSURE is not None and len(t_props) <= 128:
                    pool |= set(_NATIVE_SUM_CLOSURE(
                        list(pool), list(pool), gen_list, *compiled_sum.native_rules(), rounds, closure_cap
                    ))
                    return
                frontier = set(pool)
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
                    if _NATIVE_SUM_CLOSURE is not None and len(t_props) <= 128:
                        new_sum.update(_NATIVE_SUM_CLOSURE(
                            list(nonempty_realised), list(post_unary_new), base_generators,
                            *compiled_sum.native_rules(), 1, closure_cap,
                        ))
                        new_sum -= nonempty_realised
                    else:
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
    #: Unresolved rows equivalent to T0 rows, with the T0 rows they wait for. ``sccs`` and the
    #: DAG cover the other unresolved rows only (see :mod:`topology_by_example.pending`).
    pending: dict[ProfileBits, tuple[ProfileBits, ...]] = field(default_factory=dict)
    #: Unresolved rows that no space has, because no T0 space can be the quotient of one.
    excluded: frozenset[ProfileBits] = frozenset()
    #: How many of these have neither a conditional witness nor a conditional exclusion.
    settled_cons: int = 0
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
            "pending": len(self.pending),
            "excluded_by_quotient": len(self.excluded),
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
    from .content import prefetch_space_rows
    from .profile_seeds import named_rows

    prefetch_space_rows(c, c.spaces)
    return list(named_rows(c))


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
    dedup_lits = [engine.arg_literals(vals) for _sid, vals in dedup_full]
    witnessed.update(engine.evaluate_edge_literals_ops_unique(unary_ops, dedup_lits, plan))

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
        for img in engine.evaluate_edge_literals_ops_unique(unary_ops, frontier_lits, plan):
            if img not in witnessed:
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
            for img in engine.evaluate_edge_literals_matrix_unique(op_id, bin_lits, frontier_lits, plan):
                if img not in witnessed:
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

    if _NATIVE_COND_EXCL is not None:
        nb = max(1, (len(t_vars) + 7) // 8)
        row_bytes = [bits.to_bytes(nb, "little") for bits in rows]
        ctx_list = [list(extra_cls) for extra_cls in theory.conditional_clauses.values()]
        bad_indices = _NATIVE_COND_EXCL(list(theory.zfc_clauses), amb_units, ctx_list, t_vars, row_bytes)
        return {rows[i] for i in bad_indices}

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
) -> tuple[set[ProfileBits], set[ProfileBits]]:
    """Return independently replayed unconditional and guarded witness sets."""
    from . import compact_profiles
    from .content import CONTENT_DIR, prefetch_space_rows
    from .catalogue_recipes import solution_ids, substitute
    from .sparse_studies import (
        check_witness, conditional_witnesses, load_witnesses_config,
        prefetch_recipes, solution_catalogue, word,
    )

    prefetch_space_rows(c, c.spaces)
    unconditional, conditional = set(), set()
    for sl in c.slices.values():
        if tuple(sl.properties) != tuple(target_props) or set(sl.ambient) != set(ambient):
            continue
        if not sl.sparse:
            continue
        config = sl.sparse.manifest or load_witnesses_config(sl.sparse.path, sl.properties)
        catalogue = solution_catalogue(c, config["witnesses"])
        checked = prefetch_recipes(
            c,
            [(w["recipe"], ()) for w in config["witnesses"] if not solution_ids(w["recipe"])]
            + [(e.recipe, e.axioms) for e in sl.sparse.conditional_recipes],
        )
        for witness in config["witnesses"]:
            check_witness(c, sl, witness, checked=checked, catalogue=catalogue)
            unconditional.add(word(witness["pattern"]))
        if (sl.id == compact_profiles.STUDY and sl.sparse.manifest
                and c.root.resolve() == CONTENT_DIR.resolve()):
            unconditional.update(compact_profiles.construction_words(
                sl.sparse.candidates, set(sl.sparse.witnesses)))
        conditional.update(conditional_witnesses(c, sl, checked=checked))
    return unconditional, conditional - unconditional


def _pending_rows(
    engine: OperatorEngine,
    target_props: Sequence[str],
    ambient: Sequence[str],
    rows: Iterable[ProfileBits],
) -> tuple[dict[ProfileBits, tuple[ProfileBits, ...]], frozenset[ProfileBits]]:
    """The rows waiting for T0 rows, and those excluded by the T0 quotient."""
    from .pending import EXCLUDED, PENDING, T0Reduction

    reduction = T0Reduction.build(engine, target_props, ambient)
    if reduction is None:
        return {}, frozenset()
    pending: dict[ProfileBits, tuple[ProfileBits, ...]] = {}
    excluded: set[ProfileBits] = set()
    with reduction:
        t0_bit = 1 << reduction.props.index("t0")
        for row in rows:
            if row & t0_bit:
                continue
            kind = reduction.classify(reduction.literals(row))
            if kind == PENDING:
                targets, complete = reduction.targets(row)
                # An incomplete list proves the row pending but supports no edges.
                pending[row] = tuple(targets) if complete else ()
            elif kind == EXCLUDED:
                excluded.add(row)
    return pending, frozenset(excluded)


def _contract_pending(
    n_rows: int,
    adj: Mapping[int, set[int]],
    idx_of: Mapping[ProfileBits, int],
    pending: Mapping[ProfileBits, tuple[ProfileBits, ...]],
    settled: set[int],
) -> tuple[list[int], dict[int, set[int]]]:
    """Remove settled rows from the reachability graph, keeping the implications through them."""
    full = {i: set(js) for i, js in adj.items()}
    for row, targets in pending.items():
        i = idx_of[row]
        for target in targets:
            j = idx_of.get(target)
            if j is None:
                continue
            full.setdefault(j, set()).add(i)
            if len(targets) == 1:
                full.setdefault(i, set()).add(j)
    nodes = [i for i in range(n_rows) if i not in settled]
    out: dict[int, set[int]] = {}
    for i in nodes:
        reached: set[int] = set()
        through: set[int] = set()
        stack = list(full.get(i, ()))
        while stack:
            j = stack.pop()
            if j not in settled:
                reached.add(j)
            elif j not in through:
                through.add(j)
                stack.extend(full.get(j, ()))
        reached.discard(i)
        out[i] = reached
    return nodes, out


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
            selected, guarded = _collect_study_witness_bits(c, t_props, amb)
            conditional_rows.update(guarded)
            for sb in selected:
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

        if not full_sat_backbone:
            plan = eng.slice_plan(t_props, amb)
            nvars = eng.theory.nvars
            unresolved_lits = [
                eng.arg_literals({**amb_vals, **decode_profile(bits, t_props)})
                for bits in unresolved_rows
            ]
            # 1. Unary operators (batched across all unresolved rows)
            for op_id in unary_ops:
                for i, img in enumerate(eng.evaluate_edge_literals_each(op_id, [], unresolved_lits, plan)):
                    if img is not None and img in idx_of:
                        j = idx_of[img]
                        if j != i and j not in adj[i]:
                            adj[i].add(j)
                            edges[(i, j)] = EdgeProvenance(operator=op_id)
                            edge_by_op[op_id] += 1
            # 2. Binary operator sections G(-, S) (batched across all fixed anchors S)
            section_lits = [(sid, eng.arg_literals(svals, nvars)) for sid, svals in section_spaces]
            s_lits_only = [s_lits for _, s_lits in section_lits]
            for op_id in binary_ops:
                matrix = eng.evaluate_edge_literals_matrix_indexed(op_id, s_lits_only, unresolved_lits, plan)
                for (sid, _), imgs in zip(section_lits, matrix):
                    for i, img in enumerate(imgs):
                        if img is not None and img in idx_of:
                            j = idx_of[img]
                            if j != i and j not in adj[i]:
                                adj[i].add(j)
                                edges[(i, j)] = EdgeProvenance(operator=op_id, fixed_space=sid)
                                edge_by_op[f"{op_id}(-, S)"] += 1
        else:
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

        pending, excluded = _pending_rows(eng, t_props, amb, unresolved_rows)
        settled = {idx_of[r] for r in (*pending, *excluded)}
        nodes, adj = _contract_pending(len(unresolved_rows), adj, idx_of, pending, settled)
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
            pending=pending,
            excluded=excluded,
            settled_cons=sum(
                1 for r in (*pending, *excluded) if r not in cond_only and r not in excluded_cons
            ),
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
        selected, _ = _collect_study_witness_bits(c, props, report.ambient)
        w_set = set(zfc_named) | selected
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
    #: The complete rows behind the operator closure, when it was enumerated.
    closure_rows: frozenset[ProfileBits] = field(default=frozenset(), repr=False)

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
    bit: dict[str, int] = {}

    def masks(profile: Mapping[str, bool]) -> tuple[int, int]:
        """The settled properties and the true ones."""
        settled = true = 0
        for p, v in profile.items():
            b = bit.setdefault(p, 1 << len(bit))
            settled |= b
            if v:
                true |= b
        return settled, true

    distinct = [masks(prof) for prof in seed_profiles]
    for prof in sorted(profiles, key=len, reverse=True):
        if not prof:
            continue
        settled, true = masks(prof)
        if all(settled & known & (true ^ other) for known, other in distinct):
            distinct.append((settled, true))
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
    count_strata: bool = True,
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
    if count_strata and all(p in th.var for p in ("t0", "t1", "t2")):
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
    realised: Iterable[ProfileBits] = ()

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
        closure_rows=frozenset(realised),
        elapsed_seconds=time.perf_counter() - t0,
    )


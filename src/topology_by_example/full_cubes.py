"""Full projections obtained from finite sums, with a separate SAT frontier.

Normalize an AND property by calling false a change, and an OR property
by calling true a change. The changes in a sum are the union of the
changes in its summands. A full projection requires the empty change set
and each singleton. Consequently *one* summand per such request suffices
and is necessary in the pool. A '?' cannot supply either sign.
"""

from __future__ import annotations

from collections import Counter
from collections.abc import Iterable, Mapping, Sequence
from contextlib import ExitStack
from dataclasses import dataclass
from itertools import combinations, product
from random import Random

from pysat.card import CardEnc
from pysat.examples.rc2 import RC2
from pysat.formula import WCNF
from pysat.solvers import Solver

from .content import axiom_closure, consistency_covered
from .finite_sums import HFPP
from .profile_dag import TheoryCNF

try:
    from . import _query as _native_query
    _NATIVE_CUBE_POOL_GROW = getattr(_native_query, "cube_pool_grow", None)
except ImportError:
    _NATIVE_CUBE_POOL_GROW = None


@dataclass(frozen=True)
class Cube:
    properties: tuple[str, ...]
    # One bit per input. First the neutral witnesses, then the single changes.
    witnesses: tuple[int, ...]

    def certificate(self, labels, *, marked=False):
        if not all(self.witnesses):
            raise ValueError("missing cube witness")
        witnesses = [labels[(bits & -bits).bit_length() - 1] for bits in self.witnesses]
        return {"marker" if marked else "base": witnesses[0],
                "changes": dict(zip(self.properties, witnesses[1:], strict=True))}


class Pool:
    """A vertical index over ternary rows, optionally requiring a neutral marker.

    For the latter, use only the marker-compatible suppliers from
    finite_sums.RowCode.matrices. An unchanged marker gives HFPP true, and doubling
    gives HFPP false. A changed supplier need not itself be a marker.
    """

    def __init__(self, properties: Sequence[str], rows: Sequence[str], *, marked=False):
        self.properties = tuple(properties)
        self.marked = marked
        width = len(properties) + int(marked)
        if len(set(properties)) != len(properties):
            raise ValueError("duplicate property")
        if not rows or any(len(r) != width or r.strip("01?") for r in rows):
            raise ValueError("expected a nonempty rectangular ternary matrix")
        self.neutral, self.changed = {}, {}
        columns = zip(*(r.encode() for r in reversed(rows)))
        for p in properties:
            col = bytes(next(columns))
            self.neutral[p] = int(col.translate(bytes.maketrans(b"01?", b"100")), 2)
            self.changed[p] = int(col.replace(b"?", b"0"), 2)
        base = (1 << len(rows)) - 1
        if marked:
            base = int(bytes(next(columns)).replace(b"?", b"0"), 2)
            if not base:
                raise ValueError("no eligible marker")
        self.root = Cube((), (base,))
        self.suppliers = (1 << len(rows)) - 1

    def append(self, cube: Cube, p: str) -> Cube:
        """Keep all choices for the old requirements and introduce one new one."""
        if p in cube.properties:
            raise ValueError(f"duplicate property {p}")
        neutral = self.neutral[p]
        # The neutral row can be restricted to markers. Single changes
        # have no such restriction, including the newly introduced one.
        changed = self.changed[p]
        for q in cube.properties:
            changed &= self.neutral[q]
        return Cube((*cube.properties, p), (*(w & neutral for w in cube.witnesses), changed))

    def build(self, properties: Iterable[str]) -> Cube:
        cube = self.root
        for p in properties:
            cube = self.append(cube, p)
        return cube

    def candidates(self, cube, remaining):
        """Every returned extension has a simultaneous certificate for all its faces."""
        suppliers = self.suppliers
        for q in cube.properties:
            suppliers &= self.neutral[q]
        return [p for p in remaining if p not in cube.properties
                and self.changed[p] & suppliers
                and all(w & self.neutral[p] for w in cube.witnesses)]

    def search(self, *, required=(), seed=0, restarts=8, swaps=40, nodes=0):
        """Greedy growth and local replacements, then bounded exact search.

        The bound uses every remaining legal extension of the current prefix.
        Absence from this pool can prune this search only, never the SAT theory.
        """
        if restarts < 1 or min(swaps, nodes) < 0:
            raise ValueError("invalid search budget")
        rng = Random(seed)
        root = self.build(required)
        if not all(root.witnesses):
            raise ValueError("required projection is missing witnesses")
        available = self.candidates(root, self.properties)
        best = root

        def grow(cube):
            for p in rng.sample(available, len(available)):
                if p in cube.properties:
                    continue
                if not all(w & self.neutral[p] for w in cube.witnesses):
                    continue
                larger = self.append(cube, p)
                if larger.witnesses[-1]:
                    cube = larger
            return cube

        for _ in range(restarts):
            current = grow(root)
            for i in range(swaps + 1):
                if len(current.properties) > len(best.properties):
                    best = current
                if i == swaps:
                    break
                tail = list(current.properties[len(root.properties):])
                rng.shuffle(tail)
                prefix = (*root.properties, *tail[:-rng.randint(1, 4)])
                proposal = grow(self.build(prefix))
                if len(proposal.properties) >= len(current.properties) or rng.random() < 0.02:
                    current = proposal

        visited = 0

        def visit(cube, remaining):
            nonlocal visited, best
            if len(cube.properties) > len(best.properties):
                best = cube
            if len(cube.properties) + len(remaining) <= len(best.properties):
                return True
            if visited == nodes:
                return False
            visited += 1
            remaining = self.candidates(cube, remaining)
            while len(cube.properties) + len(remaining) > len(best.properties):
                p = remaining.pop()
                if not visit(self.append(cube, p), remaining):
                    return False
            return True

        complete = visit(root, sorted(available, key=lambda p: p in best.properties))
        # A budget can expire just after finding a larger prefix.
        if not complete:
            best = grow(best)
        return self.build(sorted(best.properties)), visited, complete

    def grow(self, *, required=(), seed=0, restarts=8, swaps=40, nodes=None):
        """Grow certified prefixes, using a SAT decision only to prune branches.

        Start with greedy one-axis walks. Each recursive step keeps all
        suppliers of every face, so the marker and the old witnesses may
        change. A missing supplier excludes a set only in this pool.
        """
        return self._grow(required, seed, restarts, swaps, nodes, ties=None)

    def maxima(self, *, required=(), seed=0, restarts=8, swaps=40):
        """Exhaust all largest witnessed sets of axes, including equal-size siblings."""
        ties = set()
        _, visited, complete = self._grow(required, seed, restarts, swaps, None, ties)
        assert complete
        return sorted(ties), visited

    def layer(self, size, *, required=()):
        """Enumerate all witnessed sets at one dimension, including nonmaximal faces.

        Size counts the columns of the pool, excluding independent switches.
        Stop each branch on first reaching this layer. A larger incumbent
        elsewhere must never hide a smaller branch that can still reach it.
        """
        required = tuple(required)
        if size < len(required):
            raise ValueError("layer size is smaller than the required projection")
        found = set()
        _, visited, complete = self._grow(required, 0, 0, 0, None, found, layer=size)
        assert complete
        return sorted(found), visited

    def _grow(self, required, seed, restarts, swaps, nodes, ties, *, layer=None):
        if nodes is not None and nodes < 0:
            raise ValueError("invalid search budget")
        required = tuple(required)
        root = self.build(required)
        if not all(root.witnesses):
            raise ValueError("required projection is missing witnesses")
        best = root
        if layer is None:
            best, _, _ = self.search(required=required, seed=seed, restarts=restarts, swaps=swaps)
        if ties is not None and (layer is None or layer == len(required)):
            ties.add(tuple(sorted(best.properties)))
        if layer == len(required):
            return root, 0, True

        def target():
            return layer if layer is not None else len(best.properties) + int(ties is None)

        axes = self.candidates(root, self.properties)
        if not axes or len(root.properties) + len(axes) < target():
            return best, 0, True
        common = self.suppliers
        for p in required:
            common &= self.neutral[p]
        neutral = [self.neutral[p] for p in axes]
        changes = [self.changed[p] & common for p in axes]
        if nodes is None and type(self) is Pool and _NATIVE_CUBE_POOL_GROW is not None:
            n_rows = self.suppliers.bit_length()
            n_bytes = max(1, (n_rows + 7) // 8)
            rw_bytes = [w.to_bytes(n_bytes, "little") for w in root.witnesses]
            nu_bytes = [m.to_bytes(n_bytes, "little") for m in neutral]
            ch_bytes = [m.to_bytes(n_bytes, "little") for m in changes]
            init_best_extra = len(best.properties) - len(required)
            layer_extra = None if layer is None else layer - len(required)
            best_idx, ties_idx, visited = _NATIVE_CUBE_POOL_GROW(
                n_rows,
                rw_bytes,
                nu_bytes,
                ch_bytes,
                init_best_extra,
                layer_extra,
                ties is not None,
            )
            if best_idx is not None:
                best = self.build((*required, *(axes[i] for i in best_idx)))
                if ties is not None:
                    ties.clear()
            if ties is not None:
                for idxs in ties_idx:
                    ties.add(tuple(sorted((*required, *(axes[i] for i in idxs)))))
            return self.build(sorted(best.properties)), visited, True
        visited = 0
        with Solver(name="cadical195") as sat:
            # Layer one is axes. Only try triples with three validated pairs.
            conflicts = [set() for _ in axes]
            for cut in _small_conflicts(root.witnesses, neutral, changes):
                sat.add_clause([-i - 1 for i in cut])
                if len(cut) == 2:
                    i, j = cut
                    conflicts[i].add(j)
                    conflicts[j].add(i)
            bins = _partition(conflicts)
            indicators = list(range(len(axes) + 1, len(axes) + len(bins) + 1))
            for flag, group in zip(indicators, bins):
                sat.add_clause([-flag, *(i + 1 for i in group)])

            def improve():
                need = target() - len(required)
                if need > len(bins):
                    sat.add_clause([])
                else:
                    sat.append_formula(CardEnc.atleast(indicators, bound=need,
                                                       top_id=sat.nof_vars()).clauses)

            def learn(indices, witnesses):
                # Each failure is a witness set with empty intersection
                # against the new neutrality constraints. Shrink that set
                # only, independently of any other failed obligation.
                for j, mask in enumerate(witnesses):
                    if mask:
                        continue
                    if j < len(root.witnesses):
                        cut = _empty_intersection(root.witnesses[j], indices, neutral)
                    else:
                        others = list(indices)
                        i = others.pop(j - len(root.witnesses))
                        cut = [i, *_empty_intersection(changes[i], others, neutral)]
                    sat.add_clause([-i - 1 for i in cut])

            fast_pool = type(self) is Pool
            all_axis_indices = frozenset(range(len(axes)))

            def visit(cube, chosen, remaining, chosen_neutral):
                nonlocal visited, best
                size = len(cube.properties)
                if layer == size:
                    ties.add(tuple(sorted(cube.properties)))
                    return True
                if size > len(best.properties):
                    best = cube
                    if layer is None:
                        improve()
                        if ties is not None:
                            ties.clear()
                if layer is None and ties is not None and size == len(best.properties):
                    ties.add(tuple(sorted(cube.properties)))
                if not remaining or size + len(remaining) < target():
                    return True
                if visited == nodes:
                    return False
                visited += 1
                children = []
                child_cubes = {}
                witnesses = cube.witnesses
                if fast_pool:
                    for i in remaining:
                        ni = neutral[i]
                        chg = changes[i] & chosen_neutral
                        if chg:
                            nw = [w & ni for w in witnesses]
                            if all(nw):
                                children.append(i)
                                nw.append(chg)
                                child_cubes[i] = tuple(nw)
                                continue
                            nw.append(chg)
                            learn((*chosen, i), tuple(nw))
                        else:
                            nw = [w & ni for w in witnesses]
                            nw.append(0)
                            learn((*chosen, i), tuple(nw))
                else:
                    for i in remaining:
                        child = self.append(cube, axes[i])
                        if all(child.witnesses):
                            children.append(i)
                            child_cubes[i] = child
                        else:
                            learn((*chosen, i), child.witnesses)
                # Every descendant must use a subset of these validated
                # children. Never read a model or expand an unverified set.
                assumptions = [i + 1 for i in chosen]
                assumptions.extend(-i - 1 for i in all_axis_indices.difference(chosen, children))
                while children and size + len(children) >= target():
                    if not sat.solve(assumptions=assumptions):
                        break
                    i = children.pop()
                    if fast_pool:
                        child_cube = Cube((*cube.properties, axes[i]), child_cubes[i])
                    else:
                        child_cube = child_cubes[i]
                    if not visit(child_cube, (*chosen, i), children, chosen_neutral & neutral[i]):
                        return False
                    assumptions.append(-i - 1)
                return True

            improve()
            order = sorted(range(len(axes)), key=lambda i: -len(conflicts[i]))
            complete = visit(root, (), order[::-1], self.suppliers)
        return self.build(sorted(best.properties)), visited, complete


def _partition(conflicts):
    """Partition the remaining axes into cliques of pairwise incompatibility."""
    left = set(range(len(conflicts)))
    groups = []
    while left:
        choices = left.copy()
        group = []
        while choices:
            i = min(choices, key=lambda j: len(conflicts[j] & choices))
            group.append(i)
            left.remove(i)
            choices &= conflicts[i]
        groups.append(group)
    return groups


def _empty_intersection(source, indices, neutral):
    """Shrink an empty intersection by deletion, caching each prefix."""
    prefixes = [source]
    for i in indices:
        prefixes.append(prefixes[-1] & neutral[i])
    kept = []
    suffix = source
    for i, before in zip(reversed(indices), reversed(prefixes[:-1])):
        if before & suffix:
            kept.append(i)
            suffix &= neutral[i]
    return kept


def _small_conflicts(bases, neutral, changes):
    """Seed the optimisation with the minimal failures of size two and three."""
    neighbours = [set() for _ in neutral]
    for i, j in combinations(range(len(neutral)), 2):
        common = neutral[i] & neutral[j]
        if (changes[i] & neutral[j] and changes[j] & neutral[i]
                and all(common & w for w in bases)):
            neighbours[i].add(j)
        else:
            yield i, j
    for i, later in enumerate(neighbours):
        for j in sorted(later):
            common = neutral[i] & neutral[j]
            left, right = changes[i] & neutral[j], changes[j] & neutral[i]
            old = [common & w for w in bases]
            for k in sorted(later & neighbours[j]):
                nk = neutral[k]
                if not (common & changes[k] and left & nk and right & nk
                        and all(nk & w for w in old)):
                    yield i, j, k


def contexts(content, theory):
    """Distinct applicable clause sets, one per jointly supported assumption set."""
    yield (), theory.zfc_clauses
    seen = {frozenset()}
    bases = [tuple(r.axioms) for r in content.consistency]
    bases.extend((lit,) for a in content.axioms for lit in (a, "~" + a))
    for guard in sorted(bases, key=lambda g: (len(g), g)):
        if not consistency_covered(content, guard):
            continue
        reach = axiom_closure(content, guard)
        extra = frozenset(cl for g, cs in theory.conditional_clauses.items()
                          if reach.issuperset(g) for cl in cs)
        if extra not in seen:
            seen.add(extra)
            yield guard, theory.zfc_clauses + tuple(sorted(extra))


def _largest_compatible(pending, exclusions):
    """Maximise axis membership subject to forbidden subsets."""
    if not exclusions:
        return list(pending)
    index = {p: i for i, p in enumerate(pending, 1)}
    formula = WCNF()
    for i in index.values():
        formula.append([i], weight=1)
    for block in exclusions:
        formula.append([-index[p] for p in block])
    with RC2(formula) as solver:
        chosen = set(solver.compute())
    return [p for p, i in index.items() if i in chosen]


def _missing_projection(theory, clauses, axes):
    """Find a forbidden signed subassignment, or cover the whole projection.

    Make both polarities of each projected variable independent positive
    selectors. Disable the false polarity of a fixed axis. On a free axis
    disable *both*, so a satisfying hidden assignment covers the entire
    remaining subcube. Otherwise split on a free axis in the UNSAT core.
    A core with only fixed axes also fails in the original CNF, since the
    remaining selectors can all be enabled without breaking any clause.
    """
    n = theory.nvars
    projected = {theory.var[p] for p in axes}
    freq = Counter(abs(x) for clause in clauses for x in clause)
    encoded = [[n - x if -x in projected else x for x in clause] for clause in clauses]
    calls = 0
    try:
        from ._query import SatSolver as _NativeSat
    except ImportError:
        _NativeSat = None
    ctx = _NativeSat(encoded) if _NativeSat is not None else Solver(name="g4", bootstrap_with=encoded)
    with ctx as sat:
        def visit(free, fixed):
            nonlocal calls
            calls += 1
            disabled = [lit for i in sorted(free) for lit in (-i, -n-i)]
            if sat.solve(assumptions=fixed + disabled):
                return None
            core = sat.get_core() or []
            choices = free.intersection(-x if -x <= n else -x-n for x in core)
            if not choices:
                return {theory.all_props[(-x-1) % n]: -x > n for x in core}
            i = max(choices, key=lambda j: (freq[j], -j))
            bad = visit(free - {i}, fixed + [-i])
            if bad is not None:
                return bad
            return visit(free - {i}, fixed + [-n-i])

        return visit(projected, []), calls


class Frontier(ExitStack):
    """Test signed rows in separate models and cache inclusion-minimal obstructions."""

    def __init__(self, theory: TheoryCNF, regimes):
        super().__init__()
        self.theory = theory
        self.regimes = [(guard, tuple(clauses)) for guard, clauses in regimes]
        self.solvers = []
        self.cores = {}
        try:
            from ._query import SatSolver as _NativeSat
        except ImportError:
            _NativeSat = None
        with ExitStack() as stack:
            for guard, clauses in self.regimes:
                if _NativeSat is not None:
                    solver = stack.enter_context(_NativeSat([list(c) for c in clauses]))
                else:
                    solver = stack.enter_context(Solver(name="g4", bootstrap_with=clauses))
                if not solver.solve():
                    raise ValueError(f"inconsistent theory under {guard}")
                self.solvers.append((guard, solver))
            self.enter_context(stack.pop_all())

    def obstruction(self, row: Mapping[str, bool]):
        lits = frozenset(self.theory.lit(p, v) for p, v in row.items())
        if len(self.cores) > 1 << len(lits):
            for n in range(1, len(lits) + 1):
                for subset in combinations(lits, n):
                    if result := self.cores.get(frozenset(subset)):
                        return result
        else:
            for core, result in self.cores.items():
                if core <= lits:
                    return result
        for guard, solver in self.solvers:
            if solver.solve(assumptions=sorted(lits, key=abs)):
                continue
            core = solver.get_core()
            for lit in core.copy():
                if lit in core and not solver.solve(assumptions=[x for x in core if x != lit]):
                    core = solver.get_core()
            result = {"assumptions": list(guard),
                      "forbidden": {self.theory.all_props[abs(x)-1]: x > 0
                                    for x in sorted(core, key=abs)}}
            self.cores[frozenset(core)] = result
            return result
        return None

    def pair_bound(self, pending, rows):
        """Upper bound on simultaneous additions from the sampled conflict graph.

        Only use the unconditional theory here. Each discovered edge has a
        signed witness, and incomplete sampling can only make the bound looser.
        The MaxSAT variables express membership, not signs of the properties.
        """
        conflicts = []
        with Frontier(self.theory, [((), self.theory.zfc_clauses)]) as sat:
            for p, q in combinations(pending, 2):
                for row in rows:
                    core = next((bad for x, y in product((False, True), repeat=2)
                                 if (bad := sat.obstruction({**row, p: x, q: y}))), None)
                    if core:
                        conflicts.append({"pair": [p, q], **core})
                        break
        return len(_largest_compatible(pending, [c["pair"] for c in conflicts])), conflicts

    def exact_bound(self, neutral, pending, conflicts=()):
        """Maximum extension in the recorded theories, allowing different completions.

        Each failed projection contributes a hard exclusion, rechecked in the
        original CNF. A passing maximum proves tightness for this SAT problem
        only. Both the number of exclusions and a projection can be exponential.
        """
        blocks = [c["pair"] for c in conflicts]
        learned = []
        while True:
            added = _largest_compatible(pending, blocks)
            checks = []
            for guard, clauses in self.regimes:
                bad, calls = _missing_projection(self.theory, clauses, [*neutral, *added])
                if bad is not None:
                    core = self.obstruction(bad)
                    if core is None:
                        raise AssertionError("invalid projected obstruction")
                    block = [p for p in added if p in core["forbidden"]]
                    if not block:
                        raise ValueError("obstruction to the starting cube itself")
                    blocks.append(block)
                    learned.append(core)
                    break
                checks.append({"assumptions": list(guard), "calls": calls})
            else:
                return {"dimension": len(neutral) + len(added), "additions": added,
                        "learned": learned, "checks": checks}

    def probe(self, neutral, *, samples, seed, pairs=False, exact=False, properties=None):
        """Screen all one-coordinate extensions by ``properties`` (default: the whole theory),
        including non-sum properties.

        Try both signs with the same chosen assignments on the old cube.
        A failed SAT query is conclusive. A survivor still needs constructions.
        """
        rng = Random(seed)
        n = len(neutral)
        full = (1 << n) - 1
        masks = [0, full]
        for i in range(n):
            masks.extend((1 << i, full ^ (1 << i)))
        masks.extend(rng.getrandbits(n) for _ in range(samples))
        rows = [{p: v != bool(mask & (1 << i)) for i, (p, v) in enumerate(neutral.items())}
                for mask in dict.fromkeys(masks)]
        excluded, pending = {}, []
        for p in self.theory.all_props if properties is None else sorted(properties):
            if p in neutral:
                continue
            for row in rows:
                core = self.obstruction({**row, p: True}) or self.obstruction({**row, p: False})
                if core:
                    if p not in core["forbidden"]:
                        raise ValueError("obstruction to the starting cube itself")
                    excluded[p] = core
                    break
            else:
                pending.append(p)
        result = {"samples_per_sign": len(rows), "excluded": excluded, "pending": pending}
        if pairs:
            limit, conflicts = self.pair_bound(pending, rows)
            result.update(upper_dimension=n + limit, conflicts=conflicts)
        if exact:
            projection = self.exact_bound(neutral, pending, result.get("conflicts", ()))
            result.update(upper_dimension=projection["dimension"], sat_projection=projection)
        return result

    def extensions(self, pool, cube, laws, deferred=()):
        """Separate exclusions, research decisions and missing summands.

        For a failed extension descend to a minimal missing subprojection.
        Every immediate deletion there has a certificate. Inspect every
        missing corner rather than sampling exponentially many ordinary rows.
        """
        if not all(cube.witnesses):
            raise ValueError("start from a full cube")
        out = {"validated": [], "excluded": {}, "deferred": {}, "pending": {}}
        for p in pool.properties:
            if p in cube.properties:
                continue
            larger = pool.append(cube, p)
            if all(larger.witnesses):
                out["validated"].append(p)
                continue
            block = next((d for d in deferred if set(d) <= set(larger.properties)), None)
            if block is not None:
                out["deferred"][p] = block
                continue
            missing = []
            for change, w in zip((None, *larger.properties), larger.witnesses, strict=True):
                if w:
                    continue
                row = {q: laws[q] != (q == change) for q in larger.properties}
                core = self.obstruction(row)
                if not core and pool.marked:
                    core = (self.obstruction({**row, HFPP: True}) or
                            self.obstruction({**row, HFPP: False}))
                if core:
                    out["excluded"][p] = core
                    break
                missing.append(row)
            else:
                minimal = larger
                for q in cube.properties:
                    child = pool.build(x for x in minimal.properties if x != q)
                    if not all(child.witnesses):
                        minimal = child
                out["pending"][p] = {"missing": missing, "minimal": minimal.properties}
        return out

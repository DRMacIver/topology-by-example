"""Count projections certified by nonempty finite sums of partially known inputs.

Normalise AND by marking false, OR by marking true. For each summand the
changed set contains every 1 and is contained in the support of 1 and ?.
An output Y is certified iff there is a summand with support in Y and, for
every bit of Y, such a summand marking it 1. Take all such summands. The
nonempty condition matters also for Y empty.

For the positive HFPP branch, a required extra bit selects a nontrivial
connected marker with HFPP. Every supplier needed for a change not on the
marker is either totally disconnected or connected and non-homeomorphic
to it. For the negative branch double the sum. See SumCoordinates in
Theorems/FiniteSumMarker.lean. Only add these counts when HFPP is observed.

Within either class we can refine the projection for spaces with finitely
many clopens. Count the refined outputs and subtract their old projections
before adding them. See Theorems/ProjectionGroups.lean.
"""

from __future__ import annotations

from collections.abc import Iterable, Mapping, Sequence
from pathlib import Path
import shutil
import subprocess
from tempfile import TemporaryDirectory
from typing import TYPE_CHECKING

from pysat.solvers import Solver

from .profile_clauses import irredundant_prefix

if TYPE_CHECKING:
    from .profile_dag import OperatorEngine, TheoryCNF

HFPP = "homeomorphism-fixed-point-property"
EMPTY = "empty-space-property"
GROUPS = ("finitely-many-orbits", "compact-open-homeo-group")


def sum_laws(engine: OperatorEngine, target: Sequence[str]) -> dict[str, bool]:
    """Neutral values for nonconstant AND/OR columns on nonempty spaces."""
    if "sum" not in engine.operators or EMPTY not in engine.theory.var:
        return {}
    op = engine.operators["sum"]
    solver = engine._solver("sum")
    var = engine.theory.var
    guard = [-op.var_for(role, var[EMPTY]) for role in ("arg1", "arg2")]

    def possible(*lits):
        return solver.solve(assumptions=guard + list(lits))

    if not possible() or possible(op.var_for("result", var[EMPTY])):
        return {}
    laws = {}
    for p in target:
        if p not in var:
            continue
        a, b, z = (op.var_for(role, var[p]) for role in ("arg1", "arg2", "result"))
        if possible(z) and possible(-z):
            for d in (1, -1):
                if (not possible(d*a, d*b, -d*z) and not possible(-d*a, d*z)
                        and not possible(-d*b, d*z)):
                    laws[p] = d == 1
                    break
    return laws


def forced_rows(theory: TheoryCNF, rows: Iterable[Mapping[str, bool]]):
    """Deduplicate and add literals true in every completion of each partial row."""
    seen = set()
    prop = {i: p for p, i in theory.var.items()}
    with Solver(name="g4", bootstrap_with=irredundant_prefix(theory.zfc_clauses)) as solver:
        solver.add_clause([theory.nvars, -theory.nvars])
        for row in rows:
            key = frozenset(theory.lit(p, v) for p, v in row.items())
            if key in seen:
                continue
            seen.add(key)
            known = sorted(key)
            if not solver.solve(assumptions=known):
                raise ValueError(f"inconsistent sum input: {row}")
            model = solver.get_model()
            rest = {model[i-1] for p, i in theory.var.items() if p not in row}
            result = dict(row)
            while rest:
                lit = rest.pop()
                if solver.solve(assumptions=known + [-lit]):
                    # Disagreements between two models cannot be forced.
                    rest.intersection_update(solver.get_model())
                else:
                    known.append(lit)
                    result[prop[abs(lit)]] = lit > 0
            yield result


def matrices(rows, laws, keep, split):
    """Encode deduplicated ternary rows and a separate mandatory marker column."""
    general, marked = set(), set()
    for row in rows:
        if row.get(EMPTY) is not False:
            continue
        bits = "".join("?" if p not in row else "0" if row[p] == laws[p] else "1"
                       for p in keep)
        general.add(bits)
        if split and (row.get("connected") or row.get("totally-disconnected")):
            marker = row.get("connected") and row.get("subsingleton") is False and row.get(HFPP)
            marked.add(bits + ("1" if marker else "0"))
    return general, marked


def count_cnf(rows: set[str], marker: bool) -> int:
    """Independent portable counter. Each auxiliary variable is fixed by the output."""
    from .profile_dag import exact_model_count

    if not rows:
        return 0
    n = len(next(iter(rows)))
    covers = [[] for _ in range(n)]
    clauses = [(n,)] if marker else []
    if not marker and "0" * n not in rows:
        clauses.append(tuple(range(1, n + 1)))
    for j, row in enumerate(sorted(rows), n + 1):
        support = [i for i, bit in enumerate(row, 1) if bit != "0"]
        clauses.extend((-j, i) for i in support)
        clauses.append((j, *(-i for i in support)))
        for i, bit in enumerate(row):
            if bit == "1":
                covers[i].append(j)
    clauses.extend((-i, *cover) for i, cover in enumerate(covers, 1))
    return exact_model_count(n + len(rows), clauses)[0]


def count_matrices(cases, *, native=None):
    """Count a batch, compiling the bounded-width accelerator once per large batch."""
    cases = list(cases)
    width = max((len(next(iter(rows))) for rows, _ in cases if rows), default=0)
    if native is None:
        native = 24 < width <= 256 and shutil.which("g++") is not None
    if not native:
        return [count_cnf(rows, marker) for rows, marker in cases]
    data = []
    for rows, marker in cases:
        n = len(next(iter(rows))) if rows else 1
        data.extend([f"{n} {len(rows)} {int(marker)}", *sorted(rows)])
    with TemporaryDirectory(prefix="tbe-sums-") as tmp:
        exe = Path(tmp) / "count"
        subprocess.run(["g++", "-O3", "-std=c++20", "-march=native",
                        Path(__file__).with_suffix(".cpp"), "-o", exe], check=True)
        result = subprocess.run([exe], input="\n".join(data) + "\n", text=True,
                                stdout=subprocess.PIPE, check=True)
    return [count_cnf(rows, marker) if token == "overflow" else int(token)
            for token, (rows, marker) in zip(result.stdout.split(), cases, strict=True)]


def group_refinement(rows, laws, keep, split, extras):
    """Count splits within a subset whose two extra AND laws are justified.

    A connected or finite space has finitely many clopens. This condition is
    preserved by sums. Require known extra bits on each input, so forgetting
    them maps the refined outputs onto exactly the restricted coarse outputs.
    Each coarse output already contributes one to the unrestricted count.
    """
    restricted = [r for r in rows if (r.get("connected") or r.get("finite"))
                  and r.keys() >= set(extras)]
    coarse = matrices(restricted, laws, keep, split)
    fine = matrices(restricted, laws | dict.fromkeys(extras, True), (*keep, *extras), split)
    for branch in range(1 + split):
        yield (coarse[branch], bool(branch)), (fine[branch], bool(branch))


def count_projections(engine, target, rows, *, extra_keep_sets=(), trial_rules=()):
    """Keep the best single projection, retaining prior winners for monotonicity."""
    laws = sum_laws(engine, target)
    for prop, rule in trial_rules:  # Only for the bounds_gain what-if command.
        if prop not in target or rule not in ("AND", "OR"):
            raise ValueError("invalid trial sum rule")
        laws.setdefault(prop, rule == "AND")
    if not laws:
        return 0, {}
    # HFPP is the distinguishing bit. Never count it twice, even if a future
    # theory makes it a sum column or a query supplies a hypothetical law.
    eligible = list(forced_rows(engine.theory, rows))
    split = (HFPP in target and HFPP not in laws and
             any(row.get(HFPP) and row.get("connected") and row.get("subsingleton") is False
                 and row.get(EMPTY) is False for row in eligible))
    # A fixed high-yield projection from the review. Preserve previous winners
    # even if the population or the set of sum laws changes.
    omit = {"h-space", "cardinality-less-than-c"}
    preferred = [p for p in laws if p not in omit] if len(laws) > 24 else list(laws)
    extras = tuple(p for p in GROUPS if p in target and p not in laws
                   and engine.content.properties[p].lean_invariant)
    keeps = {}
    cases = []
    for subset in [preferred, *extra_keep_sets]:
        chosen = set(subset)
        keep = tuple(p for p in laws if p in chosen)
        if not keep or keep in keeps:
            continue
        use_marker = split and all(engine.content.properties[p].lean_invariant for p in keep)
        general, marked = matrices(eligible, laws, keep, use_marker)
        keeps[keep] = (len(cases), len(general), use_marker)
        cases.append((general, False))
        if use_marker:
            cases.append((marked, True))
        if extras:
            for pair in group_refinement(eligible, laws, keep, use_marker, extras):
                cases.extend(pair)
    counts = count_matrices(cases)
    best, info = 0, {}
    for keep, (i, seeds, use_marker) in keeps.items():
        positive = counts[i+1] if use_marker else 0
        refinements = []
        if extras:
            j = i + 1 + use_marker
            for branch in range(1 + use_marker):
                coarse, fine = counts[j:j+2]
                if not coarse <= fine or coarse > counts[i+branch]:
                    raise ValueError("inconsistent group refinement counts")
                refinements.append(fine - coarse)
                j += 2
        total = counts[i] + positive + sum(refinements)
        if total > best:
            best = total
            info = dict(ao_props=len(keep), uniq_seeds=seeds, sum_semilattice=total,
                        best_keep=list(keep), unmarked=counts[i], hfpp=positive,
                        group_refinements=refinements)
    return best, info

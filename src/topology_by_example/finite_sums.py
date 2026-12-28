"""Count projections certified by nonempty finite sums of partially known inputs.

Normalise AND by marking false, OR by marking true. For each summand the
changed set contains every 1 and is contained in the support of 1 and ?.
On a fixed projection an output Y is certified iff there is a summand with support in Y and, for
every bit of Y, such a summand marking it 1. Take all such summands. The
nonempty condition matters also for Y empty.

For the positive HFPP branch, a required extra bit selects a nontrivial
connected marker with HFPP. Every supplier needed for a change not on the
marker is totally disconnected, connected and non-homeomorphic to it,
or a product with a connected factor failing HFPP. Such a factor acts
without fixed points on every clopen subset of the product. See
SumCoordinates.realise_with_hfpp in Theorems/FiniteSumMarker.lean.
For the negative branch double the sum. Only add these counts when HFPP is observed.

In adaptive mode distinct paths can use different projections. A bit with
no supplier can be forgotten, since fully certified extensions must give
it 0. Likewise all suppliers of an already selected bit may require the
same free bit, which must be 1 in every fully certified extension. Forgetting
these bits never merges two fully certified outputs. Each pair of leaves
disagrees on a bit decided on both paths, even if later decisions differ.

Within either class we can refine the projection for spaces with finitely
many clopens. Each step counts the refined outputs and subtracts their
immediate projections on the same restricted inputs. See the proofs in
Theorems/ProjectionGroups.lean and Theorems/ProjectionGroupSizes.lean.

Adjust the Euler characteristic by repeating summands of characteristic
one and minus one. A point, an interval or a two-sphere together with a
figure-eight supplies the positive unit. Use a figure-eight for the negative
unit. See Theorems/EulerSuppliers.lean and the realisation theorems
SumCoordinates.realise_unmarked_signed and SumCoordinates.realise_marked_avoiding.

Finally, connected_images counts projections copied to connected spaces
and deducts a bound on possible overlaps with the marker-only outputs.
"""

from __future__ import annotations

from collections.abc import Iterable, Mapping, Sequence
from concurrent.futures import ProcessPoolExecutor, ThreadPoolExecutor
from dataclasses import asdict, dataclass, replace
from itertools import islice
import multiprocessing
from operator import itemgetter
import os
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
EULER = "euler-characteristic-zero"
FG = "finitely-generated-homology"
GROUPS = ("finitely-many-orbits", "compact-open-homeo-group")
GROUP_SIZES = ("finite-homeomorphism-group", "countable-homeomorphism-group",
               "torsion-homeomorphism-group")

# A fixed list keeps product generation linear in the witness pool.
# The first five partners account for most of the gain on the current alphabet.
PRODUCT_PARTNERS = (
    "indiscrete-pair", "indiscrete-reals", "cofinite-naturals", "cofinite-reals",
    "one-point-open-extension", "unit-interval", "circle", "sphere", "rationals",
    "cantor-set", "sierpinski-space", "omega-one", "real-line", "sequential-fan",
    "baire-space", "discrete-reals", "sorgenfrey-line", "long-line",
    "topologists-sine-curve", "hilbert-cube", "discrete-naturals",
    "descending-comb", "nat-upper-alexandrov", "particular-point-finite",
    "rationals-open-extension", "finite-support-sequences", "right-order-bounded-real",
    "right-order-reverse-naturals", "discrete-power-set-reals", "indiscrete-power-set-reals",
)


def sum_laws(engine: OperatorEngine, target: Sequence[str]) -> dict[str, bool]:
    """Neutral values for nonconstant AND/OR columns on nonempty spaces."""
    if "sum" not in engine.operators or EMPTY not in engine.theory.var:
        return {}
    op = engine.operators["sum"]
    var = engine.theory.var
    theory_dict = engine.theory.__dict__
    cache_bucket = theory_dict.setdefault("_sum_laws_cache", {})
    cached = cache_bucket.get(id(op))
    if cached is None or cached[0] is not op:
        if len(cache_bucket) >= 16:
            cache_bucket.clear()
        cached = [op, None, {}]  # [op, valid_bool_or_None, prop -> bool | None]
        cache_bucket[id(op)] = cached
    valid: bool | None = cached[1]
    law_cache: dict[str, bool | None] = cached[2]

    if valid is False:
        return {}
    missing = [p for p in target if p in var and p not in law_cache]
    if valid is None or missing:
        solver = engine._solver("sum")
        guard = [-op.var_for(role, var[EMPTY]) for role in ("arg1", "arg2")]

        def possible(*lits):
            return solver.solve(assumptions=guard + list(lits))

        if valid is None:
            valid = bool(possible() and not possible(op.var_for("result", var[EMPTY])))
            cached[1] = valid
            if not valid:
                return {}
        if len(missing) >= 4 and hasattr(solver, "sum_laws_batch"):
            triples = [
                (op.var_for("arg1", var[p]), op.var_for("arg2", var[p]), op.var_for("result", var[p]))
                for p in missing
            ]
            for p, found in zip(missing, solver.sum_laws_batch(guard, triples), strict=True):
                law_cache[p] = found
        else:
            for p in missing:
                a, b, z = (op.var_for(role, var[p]) for role in ("arg1", "arg2", "result"))
                found: bool | None = None
                if possible(z) and possible(-z):
                    for d in (1, -1):
                        if (not possible(d * a, d * b, -d * z) and not possible(-d * a, d * z)
                                and not possible(-d * b, d * z)):
                            found = d == 1
                            break
                law_cache[p] = found
    return {p: val for p in target if (val := law_cache.get(p)) is not None}


def _row_key(row: Mapping[str, bool], var: Mapping[str, int]) -> bytes:
    """Encode a partial row in the theory's one-based SAT variable order.

    Keep every property, including uncounted ones, since it may affect
    closure. Zero denotes unknown. A byte per variable avoids keeping a
    set of hundreds of (name, sign) tuples per input in the backbone cache.
    """
    key = bytearray(len(var) + 1)
    for prop, value in row.items():
        key[var[prop]] = 1 if value else 2
    return bytes(key)


def forced_rows(theory: TheoryCNF, rows: Iterable[Mapping[str, bool]]):
    """Deduplicate and add literals true in every completion of each partial row."""
    seen = set()
    all_props = theory.all_props
    var = theory.var
    nvars = theory.nvars
    cache: dict[bytes, dict[str, bool]] = theory.__dict__.setdefault("_forced_rows_cache", {})
    ordered_keys: list[bytes] = []
    pending: list[tuple[bytes, Mapping[str, bool]]] = []
    for row in rows:
        key = _row_key(row, var)
        if key in seen:
            continue
        seen.add(key)
        ordered_keys.append(key)
        if key not in cache:
            pending.append((key, row))
    if pending:
        base_sat = theory._get_native_zfc_sat() if hasattr(theory, "_get_native_zfc_sat") else None
        if base_sat is not None and hasattr(base_sat, "forced_literals"):
            probe_vars = theory.__dict__.get("_forced_probe_vars")
            if probe_vars is None:
                probe_vars = theory.__dict__["_forced_probe_vars"] = list(range(1, nvars + 1))
            lit_to_kv = theory.__dict__.get("_forced_lit_to_kv")
            if lit_to_kv is None:
                lit_to_kv = {}
                for i, p in enumerate(all_props, 1):
                    lit_to_kv[i] = (p, True)
                    lit_to_kv[-i] = (p, False)
                theory.__dict__["_forced_lit_to_kv"] = lit_to_kv
            lit_get = lit_to_kv.__getitem__
            if len(pending) >= 4 and hasattr(base_sat, "forced_literals_batch"):
                batch_known = [sorted([var[p] if v else -var[p] for p, v in row.items()]) for _, row in pending]
                batch_res = base_sat.forced_literals_batch(batch_known, probe_vars)
                for (key, row), res in zip(pending, batch_res, strict=True):
                    if res is None:
                        raise ValueError(f"inconsistent sum input: {row}")
                    result = dict(row)
                    result.update(map(lit_get, res))
                    cache[key] = result
            else:
                for key, row in pending:
                    known = sorted([var[p] if v else -var[p] for p, v in row.items()])
                    res = base_sat.forced_literals(known, probe_vars)
                    if res is None:
                        raise ValueError(f"inconsistent sum input: {row}")
                    result = dict(row)
                    result.update(map(lit_get, res))
                    cache[key] = result
        else:
            import weakref

            solver = theory.__dict__.get("_forced_rows_solver")
            if solver is None:
                solver = Solver(name="g4", bootstrap_with=irredundant_prefix(theory.zfc_clauses))
                solver.add_clause([nvars, -nvars])
                theory.__dict__["_forced_rows_solver"] = solver
                weakref.finalize(theory, solver.delete)
            for key, row in pending:
                known = sorted([var[p] if v else -var[p] for p, v in row.items()])
                ok, prop_lits = solver.propagate(assumptions=known)
                if not ok:
                    raise ValueError(f"inconsistent sum input: {row}")
                result = dict(row)
                for l in prop_lits:
                    idx = l if l > 0 else -l
                    if idx <= nvars:
                        p = all_props[idx - 1]
                        if p not in result:
                            result[p] = l > 0
                            known.append(l)
                if not solver.solve(assumptions=known):
                    raise ValueError(f"inconsistent sum input: {row}")
                model = solver.get_model()
                rest = {model[i - 1] for p, i in var.items() if p not in result}
                while rest:
                    lit = rest.pop()
                    if solver.solve(assumptions=known + [-lit]):
                        # Disagreements between two models cannot be forced.
                        rest.intersection_update(solver.get_model())
                    else:
                        known.append(lit)
                        result[all_props[abs(lit) - 1]] = lit > 0
                cache[key] = result
    for key in ordered_keys:
        yield dict(cache[key])


class RowCode:
    """Partial rows as strings of signs, restricted to what the matrices depend on.

    The columns are those of the laws, with ``0`` for the neutral value, then the refining
    properties, with ``0`` for true, then the certificates below, with ``1`` for true. An
    unknown value is ``?``. A coded row is a pair of such a string and whether the row avoids
    every marker. Many rows share a code, so work with sets of them.
    """

    CERTIFICATES = (EMPTY, HFPP, "connected", "totally-disconnected", "subsingleton", "finite",
                    FG, EULER, "noetherian", "pseudocompact", "open-components")

    def __init__(self, laws, extras=()):
        self.zeros = [*laws.items(), *((p, True) for p in extras),
                      *((p, False) for p in self.CERTIFICATES)]
        self.index = {p: i for i, p in enumerate((*laws, *extras))}
        self.extras = tuple(extras)
        start = len(self.index)
        self.at = {p: start + i for i, p in enumerate(self.CERTIFICATES)}

    def encode(self, rows, avoids_marker=frozenset()):
        out = set()
        for i, row in enumerate(rows):
            get = row.get
            signs = "".join(["?" if (v := get(p)) is None else "0" if v == zero else "1"
                             for p, zero in self.zeros])
            out.add((signs, i in avoids_marker))
        return out

    def columns(self, var, offset, units):
        """The columns for ``UnitPropagator.sign_rows``, given the unit clauses of the theory."""
        return [(var[p] + offset if p in var else 0, zero, units.get(p)) for p, zero in self.zeros]

    def matrices(self, coded, keep, split):
        """Encode deduplicated ternary rows and a separate mandatory marker column."""
        indices = [self.index[p] for p in keep]
        if indices == list(range(len(indices))):
            stop = len(indices)
            project = lambda signs: signs[:stop]  # noqa: E731
        else:
            pick = itemgetter(*indices, indices[0])
            project = lambda signs: "".join(pick(signs)[:-1])  # noqa: E731
        empty, hfpp, connected, scattered, single = (
            self.at[p] for p in (EMPTY, HFPP, "connected", "totally-disconnected", "subsingleton"))
        general, marked = set(), set()
        for signs, avoids in coded:
            if signs[empty] != "0":
                continue
            bits = project(signs)
            general.add(bits)
            if not split:
                continue
            if avoids:
                marked.add(bits + "0")
            elif signs[connected] == "1" or signs[scattered] == "1":
                marker = signs[connected] == "1" and signs[single] == "0" and signs[hfpp] == "1"
                marked.add(bits + ("1" if marker else "0"))
        return general, marked

    def finite_clopens(self, signs):
        """The conditions of :func:`_finite_clopens`."""
        at = self.at
        return (any(signs[at[p]] == "1" for p in ("connected", "finite", FG, EULER, "noetherian"))
                or signs[at["pseudocompact"]] == signs[at["open-components"]] == "1")

    def projection_cases(self, coded, keep, split):
        """The matrices on ``keep``: the plain one, the marked one, and those of the refinements."""
        general, marked = self.matrices(coded, keep, split)
        yield general, False
        if split:
            yield marked, True
        if self.extras:
            # Marker avoidance alone supplies no bound on the clopen algebra.
            # Preserve the original, independently certified refinement family.
            for pair in self._group_refinement(coded, keep, split):
                yield from pair

    def _group_refinement(self, coded, keep, split):
        """Count successive splits on nested sets of eligible suppliers.

        Having finitely many clopens is preserved by sums.
        Require known extra bits on each input, so forgetting
        them maps the refined outputs onto exactly the restricted coarse outputs.
        Each such projection is already counted at the preceding step. A row
        missing a group size can still distinguish two orbit profiles. Dropping
        it at the outset would sacrifice those distinctions.
        """
        restricted = {(signs, False) for signs, _ in coded if self.finite_clopens(signs)}
        for layer in _group_layers(self.extras):
            required = [self.index[p] for p in layer]
            restricted = {row for row in restricted if all(row[0][i] != "?" for i in required)}
            coarse = self.matrices(restricted, keep, split)
            keep = (*keep, *layer)
            fine = self.matrices(restricted, keep, split)
            for branch in range(1 + split):
                yield (coarse[branch], bool(branch)), (fine[branch], bool(branch))


def _moves_clopens(row):
    """This factor acts without fixed points on every clopen set of a product."""
    return row.get("connected") is True and row.get(HFPP) is False


def _product_batches(engine, eligible, partners, *, share=None, code=None):
    """Use only the original unconditional inputs as factors, one partner at a time.

    Share (k, n) has the products with every nth partner from the kth on.
    With a RowCode, yield instead a single set of coded rows.
    """
    from .profile_dag import OperatorEngine

    if not partners or "product" not in engine.operators:
        return
    op = engine.content.operators["product"]
    if op.arity != 2 or op.stub or not op.lean:
        return
    # Unit propagation depends on the clause presentation. Use the same
    # reduced CNF in bounds_gain and snapshots, with no prior solver history.
    theory = replace(engine.theory, zfc_clauses=irredundant_prefix(engine.theory.zfc_clauses))
    with OperatorEngine(engine.content, theory, only={"product"}) as products:
        k, n = share or (0, 1)
        partners = islice(forced_rows(theory, partners), k, None, n)
        if code is not None:
            yield _coded_products(products, eligible, partners, code)
            return
        for partner in partners:
            if partner.get(EMPTY) is not False:
                continue
            batch = []
            avoids_marker = set()
            partner_moves = _moves_clopens(partner)
            for row in eligible:
                if row.get(EMPTY) is not False:
                    continue
                product = products.forced_result_literals("product", row, partner)
                if product is None:
                    raise ValueError("inconsistent product of unconditional sum inputs")
                if partner_moves or _moves_clopens(row):
                    if product.get(HFPP) is True:
                        raise ValueError("product with a fixed-point-free factor has HFPP")
                    avoids_marker.add(len(batch))
                batch.append(product)
            yield batch, avoids_marker


def _coded_products(products, eligible, partners, code):
    """The products as coded rows, checked as in :func:`_product_batches`.

    There are hundreds of thousands, so the extension also encodes and deduplicates them.
    """
    factors = [[(row, _moves_clopens(row)) for row in rows if row.get(EMPTY) is False]
               for rows in (partners, eligible)]
    coded = products.coded_results("product", *factors, code)
    if coded is None:
        coded = set()
        for partner, partner_moves in factors[0]:
            results = [products.forced_result_literals("product", row, partner) for row, _ in factors[1]]
            if None in results:
                raise ValueError("inconsistent product of unconditional sum inputs")
            avoids = {i for i, (_, moves) in enumerate(factors[1]) if moves or partner_moves}
            coded |= code.encode(results, avoids)
    if any(avoids and signs[code.at[HFPP]] == "1" for signs, avoids in coded):
        raise ValueError("product with a fixed-point-free factor has HFPP")
    return coded


def _compact(rows: set[str]) -> set[str]:
    """Preserve every certified output while reducing a large ternary matrix.

    Equal supports are usable together. A bit already supplied by a smaller
    support can be dropped from the supplies but must remain a requirement.
    Preserve the zero row, which witnesses the empty output. Apply separately
    to each matrix so a supplier never crosses a marker or group restriction.
    """
    if not rows:
        return set()
    from . import _query

    native_compact = getattr(_query, "compact_ternary_rows", None)
    if native_compact is not None:
        return set(native_compact(list(rows)))
    width = len(next(iter(rows)))
    grouped = {}
    for row in rows:
        support = int(row.replace("?", "1"), 2)
        supplies = int(row.replace("?", "0"), 2)
        grouped[support] = grouped.get(support, 0) | supplies
    kept = []
    for support in sorted(grouped, key=int.bit_count):
        supplies = grouped[support]
        for required, given in kept:
            if required & support == required:
                supplies &= ~given
                if not supplies:
                    break
        if supplies or not support:
            kept.append((support, supplies))
    bits = [1 << i for i in reversed(range(width))]
    return {"".join("1" if supplies & b else "?" if support & b else "0" for b in bits)
            for support, supplies in kept}


def count_cnf(rows: set[str], marker: int, *, project: Iterable[int] | None = None) -> int:
    """Count distinct certified outputs, optionally on selected zero-based columns.

    All columns must have known signs before projection. Dropping columns
    from the input rows instead can certify additional coarse outputs.
    Each auxiliary variable is fixed by the full output.
    """
    from .profile_dag import exact_model_count

    if not rows:
        return 0
    n = len(next(iter(rows)))
    indices: list[int] | None = None
    if project is not None:
        indices = sorted(set(project))
        if not indices or indices[0] < 0 or indices[-1] >= n:
            raise ValueError("expected a nonempty projection onto output columns")
    if 24 < n <= 256 and 0 <= marker <= 2:
        try:
            from ._query import (
                count_finite_sums as _rust_count_finite_sums,
                count_finite_sums_projected as _rust_count_finite_sums_projected,
            )
        except ImportError:
            _rust_count_finite_sums = None
            _rust_count_finite_sums_projected = None
        if indices is None and _rust_count_finite_sums is not None:
            val = _rust_count_finite_sums([(sorted(rows), int(marker))], False)[0]
            if val is not None:
                return val
        elif indices is not None and _rust_count_finite_sums_projected is not None:
            val = _rust_count_finite_sums_projected(sorted(rows), int(marker), indices)
            if val is not None:
                return val
    covers = [[] for _ in range(n)]
    clauses = [(n - j,) for j in range(marker)]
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
    if indices is None:
        return exact_model_count(n + len(rows), clauses)[0]
    return exact_model_count(n + len(rows), clauses, [i + 1 for i in indices])[0]


def count_matrices(cases, *, native=None, adaptive=False):
    """Count (matrix, number of mandatory final columns) pairs.

    Without the accelerator use the fully certified projection, a valid
    lower bound also for an adaptive request. Each native process owns a
    potentially large memo table, so its parallelism is opt-in. The extension
    uses every CPU and shares one table between the matrices.
    """
    cases = list(cases)
    width = max((len(next(iter(rows))) for rows, _ in cases if rows), default=0)
    try:
        from ._query import count_finite_sums as _rust_count_finite_sums
    except ImportError:
        _rust_count_finite_sums = None
    if native is None:
        native = 24 < width <= 256 and (_rust_count_finite_sums is not None or shutil.which("g++") is not None)
    if not native:
        return [count_cnf(rows, marker) for rows, marker in cases]
    if _rust_count_finite_sums is not None:
        prepared = [(sorted(rows), int(marker)) for rows, marker in cases]
        raw = _rust_count_finite_sums(prepared, bool(adaptive))
        return [
            count_cnf(rows, marker) if val is None else val
            for val, (rows, marker) in zip(raw, cases, strict=True)
        ]
    with TemporaryDirectory(prefix="tbe-sums-") as tmp:
        exe = Path(tmp) / "count"
        subprocess.run(["g++", "-O3", "-std=c++20", "-march=native",
                        Path(__file__).with_suffix(".cpp"), "-o", exe], check=True)
        command = [exe, "--adaptive"] if adaptive else [exe]

        def run(batch):
            data = []
            for rows, marker in batch:
                n = len(next(iter(rows))) if rows else max(1, int(marker))
                data.extend([f"{n} {len(rows)} {int(marker)}", *sorted(rows)])
            result = subprocess.run(command, input="\n".join(data) + "\n", text=True,
                                    stdout=subprocess.PIPE, check=True)
            return [count_cnf(rows, marker) if token == "overflow" else int(token)
                    for token, (rows, marker) in zip(result.stdout.split(), batch, strict=True)]

        jobs = min(len(cases), int(os.getenv("TBE_SUM_JOBS", "1")))
        if jobs <= 1:
            return run(cases)
        with ThreadPoolExecutor(max_workers=jobs) as pool:
            return [n for (n,) in pool.map(run, ([case] for case in cases))]


def _group_layers(extras):
    return [layer for group in (GROUPS, GROUP_SIZES)
            if (layer := tuple(p for p in group if p in extras))]


def _finite_clopens(row):
    """Sufficient conditions from ProjectionGroups and FiniteClopenTests."""
    return (row.get("connected") or row.get("finite") or row.get(FG) or row.get(EULER)
            or row.get("noetherian") or (row.get("pseudocompact") and row.get("open-components")))


def _euler_cases(theory, named, laws, extras, rows, *, marked=False):
    """Disjoint projections with the figure-eight and a positive correction.

    A point supplies an isolated point and an H-space structure. An interval
    supplies only the latter, so exclude isolated points from every summand.
    The sphere and figure-eight together have Euler characteristic 1 and
    allow sums with no H-space structure. Check the separating signs even
    when the available laws vary.

    FG implies finitely many clopens, so even a supplier with some unknown
    group signs is eligible. Only the output needs all signs certified.
    """
    columns = (*laws, *extras)
    code = RowCode(laws, extras)

    def signature(name):
        row = next((v for sid, zfc, v in named if zfc and sid == name), None)
        if row is None:
            return None
        values = next(forced_rows(theory, [row]))
        if not values.get(FG) or values.get(EMPTY) is not False:
            return None
        bits = next(iter(code.matrices(code.encode([values]), columns, False)[0]))
        if "?" in bits:
            return None
        if marked:
            if name != "one-point-space" and not values.get("connected"):
                return None
            if bits + "0" not in rows and bits + "1" not in rows:
                return None
        elif bits not in rows:
            return None
        return bits

    eight = signature("figure-eight")
    if eight is None:
        return
    previous = []
    for name, absent in (("one-point-space", None), ("unit-interval", "has-isolated-point"),
                         ("sphere", "h-space")):
        if absent is not None and laws.get(absent) is not False:
            continue
        other = signature(name)
        if other is None:
            continue
        changed = {i for i, pair in enumerate(zip(eight, other, strict=True)) if "1" in pair}
        inputs = rows
        if absent is not None:
            i = code.index[absent]
            if i in changed or any(i not in earlier for earlier in previous):
                continue
            # No summand may change this coordinate, even inadvertently.
            inputs = (row for row in rows if row[i] == "0")
        previous.append(changed)
        # FG guarantees positive width even for a constant projection.
        keep = [j for j in range(len(columns)) if j not in changed]
        # A nontrivial marker automatically avoids a singleton. For the
        # sphere correction it must avoid both connected components.
        avoid = (eight,) if name == "one-point-space" else (eight, other)
        yield _project_euler(inputs, keep, marked, avoid)


def _project_euler(rows, keep, marked, avoid):
    """Retain a marker only with a known difference from each correction."""
    def project(row):
        bits = "".join(row[i] for i in keep)
        if not marked:
            return bits
        # Test before projection, since the distinguishing bit may be one
        # of the changes made compulsory by the corrections.
        distinct = row[-1] == "1" and all(
            any(x != "?" and x != y for x, y in zip(row[:-1], correction, strict=True))
            for correction in avoid
        )
        return bits + ("1" if distinct else "0")

    return {project(row) for row in rows}


def _projection_cases(rows, laws, keep, split, extras, *, avoids_marker=frozenset()):
    code = RowCode(laws, extras)
    return code.projection_cases(code.encode(rows, avoids_marker), keep, split)


@dataclass(frozen=True)
class SumLayout:
    """How the counts of the matrices named in :func:`_sum_cases` combine. Holds no matrix."""

    full: tuple[str, ...]
    #: projection -> its first matrix and whether it has a marked branch
    keeps: dict[tuple[str, ...], tuple[int, bool]]
    branches: int
    layers: int
    #: (branch, index of its Euler refinement) for each eligible branch
    euler: tuple[tuple[int, int], ...]
    sizes: tuple[int, ...]
    images: tuple
    marker_caps: dict[tuple[str, ...], int]
    group_width: int
    conditional: bool

    def to_json(self) -> dict:
        """Plain lists and dicts. JSON has no tuple keys, so mappings become pairs."""
        return asdict(self) | {
            "keeps": [[list(keep), *entry] for keep, entry in self.keeps.items()],
            "marker_caps": [[list(keep), cap] for keep, cap in self.marker_caps.items()],
        }

    @classmethod
    def from_json(cls, raw: dict) -> SumLayout:
        from .connected_images import Image

        return cls(**raw | dict(
            full=tuple(raw["full"]), sizes=tuple(raw["sizes"]),
            euler=tuple(tuple(pair) for pair in raw["euler"]),
            keeps={tuple(keep): (i, marked) for keep, i, marked in raw["keeps"]},
            marker_caps={tuple(keep): cap for keep, cap in raw["marker_caps"]},
            images=tuple(Image(**image | {"copied": tuple(image["copied"])}) for image in raw["images"]),
        ))


#: Independent shares of the matrices, of similar cost. The "ch" parts have one matrix each,
#: without and with the marker, and are the only ones to need the inputs guarded by CH.
SUM_PARTS = ("zfc", "ch-0", "ch-1", "rest")


def _part_of(name: str) -> str:
    kind, index = name.split(":")
    part = f"ch-{index}" if kind == "ch" else kind
    return part if part in SUM_PARTS else "rest"


def _coded(batches, code):
    """Code the batches that are not sets of coded rows yet."""
    for batch in batches:
        yield batch if isinstance(batch, set) else code.encode(*batch)


#: The pending call of _build_matrices, inherited by its forked workers.
_BUILD = None


def _build_share(share):
    batches, initial, additions = _BUILD
    out = initial()
    for batch in batches(share):
        for rows, extra in zip(out, additions(batch), strict=True):
            rows.update(extra)
    return out


def _build_matrices(cases, batches, additions, *, large):
    """Add the matrices of every batch to ``cases``, a list of sets, in place.

    ``batches(share)`` yields sets of coded rows in one share of the work. On large pools
    use a process per CPU. Forking avoids sending the engine and the inputs.
    """
    global _BUILD
    jobs = getattr(os, "process_cpu_count", os.cpu_count)() or 1
    # The longest shares come first.
    shares = ["nested", "unary", *((k, 2 * jobs) for k in range(2 * jobs))]
    _BUILD = batches, lambda: [set() for _ in cases], additions
    try:
        if large and jobs > 1 and "fork" in multiprocessing.get_all_start_methods():
            with ProcessPoolExecutor(jobs, mp_context=multiprocessing.get_context("fork")) as pool:
                results = list(pool.map(_build_share, shares))
        else:
            results = [_build_share(share) for share in ("nested", "unary", (0, 1))]
    finally:
        _BUILD = None
    for result in results:
        for rows, extra in zip(cases, result, strict=True):
            rows.update(extra)


def _sum_cases(engine, target, rows, *, partners=(), extra_keep_sets=(), trial_rules=(),
               named=(), conditional=False, part=None):
    """The matrices to count by name, and the layout that combines their counts.

    With ``part``, omit guarded matrices belonging to other parts, which are costly to build.
    """
    from .connected_images import connected_images, project
    from .sum_witnesses import (
        CH_CONTEXT, _context_theory, construction_batches, disjoint_under_not_ch,
        extension_product_batches, guarded_batches, guarded_rows, require_uncountable,
    )

    laws = sum_laws(engine, target)
    for prop, rule in trial_rules:  # Only for the bounds_gain what-if command.
        if prop not in target or rule not in ("AND", "OR"):
            raise ValueError("invalid trial sum rule")
        laws.setdefault(prop, rule == "AND")
    if not laws:
        return None, {}
    laws = {p: laws[p] for p in target if p in laws}
    # HFPP is the distinguishing bit. Never count it twice, even if a future
    # theory makes it a sum column or a query supplies a hypothetical law.
    eligible = list(forced_rows(engine.theory, rows))
    split = HFPP in target and HFPP not in laws
    extras = tuple(p for p in GROUPS + GROUP_SIZES if p in target and p not in laws
                   and engine.content.properties[p].lean_invariant)
    code = RowCode(laws, extras)
    coded = code.encode(eligible)
    keeps = {}
    cases = []
    for subset in [laws, *extra_keep_sets]:
        chosen = set(subset)
        keep = tuple(p for p in laws if p in chosen)
        if not keep or keep in keeps:
            continue
        use_marker = split and all(engine.content.properties[p].lean_invariant for p in keep)
        keeps[keep] = (len(cases), use_marker)
        cases.extend(code.projection_cases(coded, keep, use_marker))

    full = tuple(laws)
    branches = 1 + int(keeps[full][1])
    use_euler = EULER in target and laws.get(FG) and EULER not in laws and HFPP not in laws

    def euler_inputs(batch):
        # Unlike the nested group refinements, require FG instead of known
        # group signs. Preserve certificates of marker avoidance.
        fg = code.index[FG]
        return code.matrices(((s, a) for s, a in batch if s[fg] == "0"),
                             (*full, *extras), branches == 2)[:branches]

    suppliers = euler_inputs(coded) if use_euler else ()
    if getattr(engine, "operators", None):
        originals = [v for _, zfc, v in named if zfc]
        inputs = list(forced_rows(engine.theory, originals))
        pair = next((v for sid, zfc, v in named if zfc and sid == "indiscrete-pair"), None)
        if pair is not None:
            pair = next(forced_rows(engine.theory, [pair]))
            if pair.get(EMPTY) is not False:
                pair = None

        def batches(share):
            if share == "nested":
                found = extension_product_batches(engine, inputs, named)
            else:
                found = construction_batches(engine, eligible, partners, named=inputs,
                                             indiscrete=pair, share=share, code=code)
            return _coded(found, code)

        def additions(batch):
            matrices = [matrix for keep, (_, use_marker) in keeps.items()
                        for matrix, _ in code.projection_cases(batch, keep, use_marker)]
            if use_euler:
                matrices.extend(euler_inputs(batch))
            return matrices

        _build_matrices([matrix for matrix, _ in cases] + list(suppliers),
                        batches, additions, large=len(eligible) > 1000)

    layers = len(_group_layers(extras))
    euler = []
    for branch, matrix in enumerate(suppliers):
        marker = bool(branch)
        for correction in _euler_cases(engine.theory, named, laws, extras, matrix, marked=marker):
            euler.append((branch, len(cases)))
            cases.append((correction, marker))
    sizes = [len(rows) for rows, _ in cases]
    images = list(connected_images(engine, target, laws)) if split else []
    image_cases = [(_compact(project(cases[0][0], laws, image)), False) for image in images]
    # Charge every distinct marker signature on each projection *before*
    # compaction. One representative per signature works for every use of
    # this marker in that matrix. The fine group layers can use new markers.
    marker_caps = {}
    if images:
        for keep, (i, use_marker) in keeps.items():
            # Each layer has four matrices, ending with the fine marked
            # one. The first marked matrix precedes the layers.
            indices = range(i + 1, i + 2 + 4 * layers, 4) if use_marker else ()
            marker_caps[keep] = sum(row.endswith("1") for k in indices for row in cases[k][0])
    cases = [(_compact(rows), marker) for rows, marker in cases]
    layout = SumLayout(full=full, keeps=keeps, branches=branches, layers=layers,
                       euler=tuple(euler), sizes=tuple(sizes), images=tuple(images),
                       marker_caps=marker_caps, group_width=len(extras), conditional=conditional)
    # Only the unrestricted branches use adaptive counting. Each fully
    # certified coarse group output has its own leaf. Replace that leaf by
    # all its fine witnesses, which preserve every sign on the path.
    chosen = {f"zfc:{i}" if i < branches else f"fixed:{i}": case for i, case in enumerate(cases)}
    chosen |= {f"image:{i}": case for i, case in enumerate(image_cases)}
    if conditional:
        if trial_rules:
            raise ValueError("conditional counting requires verified sum rules")
        theory = _context_theory(engine, CH_CONTEXT)
        if theory is not None:
            if part is None or part.startswith("ch-"):
                guarded = [rows.copy() for rows, _ in cases[:branches]]
                inputs = guarded_rows(engine, named, eligible, theory)
                _build_matrices(
                    guarded,
                    lambda share: () if share == "nested" else
                    _coded(guarded_batches(engine, inputs, partners, theory, share=share, code=code), code),
                    lambda batch: code.matrices(batch, full, branches == 2)[:branches],
                    large=len(inputs) > 1000,
                )
                chosen |= {f"ch:{i}": (_compact(rows), i) for i, rows in enumerate(guarded)}
            if disjoint_under_not_ch(engine, theory, target, full, laws):
                # In the second context only the unconditional inputs are
                # available. Do not combine suppliers across contexts.
                chosen |= {f"not-ch:{i}": require_uncountable(rows, full, marker)
                           for i, (rows, marker) in enumerate(cases[:branches])}
    if part is not None:
        chosen = {name: case for name, case in chosen.items() if _part_of(name) == part}
    return layout, chosen


def _count_cases(layout, cases):
    """Count each matrix with the method that its place in the layout calls for."""
    # On small alphabets preserve the exact portable semantics. The native
    # decision tree is a lower bound, and can change as the pool grows.
    fixed = [name for name in cases if name.startswith("fixed:")]
    adaptive = [name for name in cases if name not in fixed]
    results = count_matrices([cases[name] for name in adaptive], adaptive=len(layout.full) > 24)
    return dict(zip(adaptive, results, strict=True)) | dict(
        zip(fixed, count_matrices([cases[name] for name in fixed]), strict=True))


def combine_sums(layout, counts):
    """The best certified total over the projections, given the count of every matrix."""
    from .connected_images import extra_profiles

    if layout is None:
        return 0, {}
    branches, images, sizes = layout.branches, layout.images, layout.sizes
    image_counts = [counts[f"image:{i}"] for i in range(len(images))]
    contexts = [n for name, n in counts.items() if name.startswith(("ch:", "not-ch:"))]
    counts = [counts[f"zfc:{i}" if i < branches else f"fixed:{i}"]
              for i in range(len(sizes))]
    best, info, conditional_count = 0, {}, 0
    for keep, (i, use_marker) in layout.keeps.items():
        positive = counts[i+1] if use_marker else 0
        refinements = []
        if layout.group_width:
            j = i + 1 + use_marker
            previous = counts[i:j]
            refinements = [0] * len(previous)
            for _ in range(layout.layers):
                for branch, limit in enumerate(previous):
                    coarse, fine = counts[j:j+2]
                    if not coarse <= fine or coarse > limit:
                        raise ValueError("inconsistent group refinement counts")
                    refinements[branch] += fine - coarse
                    previous[branch] = fine
                    j += 2
        euler = 0
        if keep == layout.full:
            # Old representatives are pairwise distinguished on the laws,
            # group coordinates and HFPP. Thus each fully certified signature
            # here can coincide with at most one of them, even when it was
            # absent from the finest restricted group count. Both Euler signs
            # occur on disconnected sums, so at least one is additional and
            # neither can collide with a connected image.
            # The counts of one branch are of disjoint sets, by the
            # separating signs in _euler_cases, so they can be added.
            by_branch = [0] * branches
            for branch, refined in layout.euler:
                by_branch[branch] += counts[refined]
                if counts[refined] < 0 or by_branch[branch] > counts[branch] << layout.group_width:
                    raise ValueError("inconsistent Euler refinement count")
            euler = sum(by_branch)
        total = counts[i] + positive + sum(refinements) + euler
        if keep == layout.full and contexts:
            # Each ZFC refinement remains valid in the first context.
            conditional_count = sum(contexts) + sum(refinements) + euler
        # The guarded pool may have additional markers. Only the ZFC
        # count below uses the cap on unconditional markers.
        gain = extra_profiles(images, image_counts, layout.marker_caps[keep]) if images else 0
        total += gain
        if total > best:
            best = total
            info = dict(ao_props=len(keep), uniq_seeds=sizes[i], sum_semilattice=total,
                        best_keep=list(keep), unmarked=counts[i], hfpp=positive,
                        group_refinements=refinements)
            if euler:
                info["euler_refinement"] = euler
            if images:
                info["connected_images"] = dict(zip((im.name for im in images), image_counts))
                info["marker_cap"] = layout.marker_caps[keep]
                info["connected_gain"] = gain
    if layout.conditional:
        info["conditional_count"] = max(best, conditional_count)
    return best, info


def count_projections(engine, target, rows, **options):
    """Compare the preferred projection with previous winners on the current inputs."""
    layout, cases = _sum_cases(engine, target, rows, **options)
    return combine_sums(layout, _count_cases(layout, cases) if cases else {})


def count_projections_part(engine, target, rows, part, **options):
    """The layout and one of the SUM_PARTS of the counts that :func:`combine_sums` needs."""
    layout, cases = _sum_cases(engine, target, rows, part=part, **options)
    return layout, _count_cases(layout, cases) if cases else {}

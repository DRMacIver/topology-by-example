"""Count possible profiles of marked row spaces with local generic points.

Run from the repository root with
    uv run --with pyganak==2.12.0 python notes/full-cubes/local_attachments.py
Use --partition to repeat the main T0 count in disjoint cases.

The count uses the current checkout's theory and its most recent snapshot.
Use the 273-property checkout at adcabeeff4 to reproduce the original
calculation. No witnesses or implications are added by this script.
"""

from __future__ import annotations

import argparse
from itertools import product
from math import log2
from pathlib import Path

from pysat.solvers import Solver

from topology_by_example import finite_sums as fs
from topology_by_example.connected_images import connected_images
from topology_by_example.content import load_content
from topology_by_example.scoring import SnapshotMeasurement, load_bounds_history

HISTORY = Path("data/bounds-history/snapshots.yaml")

# GridRestrictions in Theorems/CoreCube/Restrictions.lean. Each unit below
# is forced, including for non-T0 attachments. T0 is a separate restriction.
UNITS = """
    path-connected separable homeomorphism-fixed-point-property
    ~strongly-connected ~d-space ~baire ~has-countable-dispersion-set
    ~countably-metacompact ~collectionwise-hausdorff ~finite-dimensional
    ~limit-point-compact ~semiregular ~van-douwen-d-space
    ~weakly-locally-compact ~k-menger ~core-compact ~t-d
    ~fixed-point-property ~open-orbits ~finitely-many-orbits
    ~pseudonormal ~has-isolated-point ~r0 ~well-filtered
""".split()
CLAUSES = (
    "~alpha-4 countable-pi-character",
    "~countable-fan-tightness countable-pi-character",
    "~radial countable-pi-character",
    "~lindelof ~second-category has-cut-point",
    "second-category ~has-cut-point",
    "~second-category ~injectively-path-connected",
    "~second-category ~locally-injectively-path-connected",
    "second-category ~cozero-complemented ~locally-path-connected injectively-path-connected",
    "second-category ~cozero-complemented ~locally-path-connected locally-injectively-path-connected",
)
# For countably many sites the cut criterion needs no Lindelöf hypothesis.
SMALL = ("~second-category has-cut-point",)
# The extra implication uses the unchanged zero fibre when the tag is present.
ROOT = (*CLAUSES, "second-category ~cozero-complemented injectively-path-connected")
# Countable Alexandrov vertex and the original time axis.
FIXED = (
    "~injectively-path-connected cozero-complemented",
    "~locally-injectively-path-connected cozero-complemented",
)


def threshold(zfc: int, cons: int) -> int:
    """Least n for which adding n to each lower count gains a bit."""
    lo, hi = 0, max(zfc, cons)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if (zfc + mid) * (cons + mid) >= 4 * zfc * cons:
            hi = mid
        else:
            lo = mid
    return hi


def grid_clauses(theory, clauses: tuple[str, ...] = CLAUSES) -> list[tuple[int, ...]]:
    return [tuple(c[0] for c in theory.ambient_units(line.split())) for line in clauses]


def forced_sum_signs(m: SnapshotMeasurement) -> list[str]:
    """Which of the ordinary sum laws have a fixed output?

    If the grid cannot have the neutral sign of an AND/OR law, that law
    has the opposite sign on every sum containing it.
    """
    theory = m.theory
    laws = fs.sum_laws(m.engine, m.all_ids)
    extra = grid_clauses(theory)
    clauses = [*theory.zfc_clauses, *theory.ambient_units(UNITS), *extra]
    with Solver(name="g4", bootstrap_with=clauses) as solver:
        assert solver.solve()
        return [
            ("~" if neutral else "") + prop for prop, neutral in laws.items()
            if not solver.solve(assumptions=[theory.lit(prop, neutral)])
        ]


def sum_projections(m: SnapshotMeasurement) -> None:
    """Count on the coordinates used by the finite-sum estimator.

    A preconnected summand also reflects finiteness of the orbit set by
    IndependentProjection.finitelyManyOrbits_sum_iff_of_connected_left.
    """
    theory = m.theory
    laws = fs.sum_laws(m.engine, m.all_ids)
    extra = grid_clauses(theory)
    forced = forced_sum_signs(m)
    print(f"Ordinary sums, {len(forced)} of {len(laws)} sum laws fixed by the grid")
    forced.append("~finitely-many-orbits")
    print("Columns          Direct grids       Ordinary sums        Sums with T0")
    projection = set(laws)
    for layer in ((), (fs.EULER, fs.HFPP), fs.GROUPS, fs.GROUP_SIZES):
        projection.update(layer)
        target = sorted(projection)
        direct = theory.count_zfc(target, ambient=UNITS, extra_clauses=extra)[0]
        outer = theory.count_zfc(target, ambient=forced)[0]
        t0 = theory.count_zfc(target, ambient=[*forced, "t0"])[0]
        print(f"{len(target):>7} {direct:>21,} {outer:>19,} {t0:>19,}", flush=True)

    # Each image only copies some of the signs of a doubled sum. Bound
    # those projections before any deductions for overlap with markers.
    total = 0
    for image in connected_images(m.engine, m.all_ids, laws):
        n = theory.count_zfc(sorted(image.copied), ambient=forced)[0]
        print(f"{image.name}, {len(image.copied)} copied signs, {n:,} candidates")
        total += n
    print(f"Connected images combined {total:,}", flush=True)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--partition", action="store_true")
    args = parser.parse_args()
    snap = load_bounds_history(HISTORY)[-1]
    bounds = snap.scoring_bounds
    zfc, cons = bounds.l_zfc_eff, bounds.l_cons_eff
    need = threshold(zfc, cons)
    print(f"{snap.id}   {bounds.n_props} properties   {bounds.remaining_bits:.7f} bits")
    print(f"Lower counts {zfc:,} and {cons:,}   Target {need:,} extra in both", flush=True)

    def show(label: str, n: int, *, unconditional: int | None = None) -> None:
        u = n if unconditional is None else unconditional
        gain = log2((1 + u / zfc) * (1 + n / cons)) / 2
        print(f"{label:<36} {u:>19,} {n:>19,}   {gain:.7f} bits", flush=True)

    with SnapshotMeasurement(load_content()) as m:
        if len(m.all_ids) != bounds.n_props or bounds.n_props != 273 or snap.pending:
            raise ValueError("Use the 273-property snapshot's checkout for this calculation.")
        assert len(set(UNITS)) == len(UNITS) == 24
        theory = m.theory

        def count(units: list[str], clauses: tuple[str, ...] = CLAUSES,
                  *, laver: bool = False) -> int:
            extra = grid_clauses(theory, clauses)
            if laver:
                extra.extend(theory.conditional_clauses[("laver-principles",)])
            return theory.count_zfc(m.all_ids, ambient=units, extra_clauses=extra)[0]

        broad = ["t0", *UNITS]
        original = ["locally-contractible", *UNITS]
        print(f"{'Scope':<36} {'Added to L_ZFC':>19} {'Added to L_cons':>19}   Gain")
        for prefix, extra in (("Countably many sites", SMALL), ("Any family of sites", ())):
            print(prefix)
            basic = count(["t0", *original], ROOT + FIXED + extra)
            show("Original T0", basic)
            other = count(["~t0", *original], ROOT + FIXED + extra)
            show("Original non-T0", other)
            show("Original, either sign of T0", basic + other)
            if extra:
                small = count(broad, CLAUSES + SMALL)
                show("T0, arbitrary early fibres", small)
        weak = [*broad, "weakly-locally-contractible"]
        show("T0, weak local, original zero", count(weak, ROOT))
        root = count(broad, ROOT)
        show("T0, original zero fibre", root)
        show("T0, weakly locally contractible", count(weak))
        wide = count(broad)
        show("T0, arbitrary early fibres", wide)
        print(f"Additional room from sites {wide - small:,}", flush=True)
        print(f"Additional room at zero {wide - root:,}", flush=True)
        global_units = ["t0", "has-generic-point"]
        generic = count(global_units, ())
        show("Any T0 with a generic point", generic)
        local = count(["~t0", *original])
        show("Non-T0, locally contractible", local)
        total = wide + local + generic
        show("Combined upper estimate", total)
        print(f"Short of the target by {need - total:,} profiles", flush=True)
        assert basic <= root <= wide and other <= local
        assert (zfc + total) * (cons + total) < 4 * zfc * cons

        semi = [*UNITS, "semilocally-contractible"]
        weak_both = [*UNITS, "weakly-locally-contractible"]
        show("Either T0 sign, weak local", count(weak_both))
        show("Either T0 sign, semilocal", count(semi))
        show("Either T0 sign, arbitrary fibres", count(UNITS))

        # A family distinguished unconditionally must still be distinguished
        # in any one consistent context. Use the Laver context on that side
        # only. Do not intersect contexts for partial witnesses.
        print("Supplementary estimates with the Laver principles on the ZFC side")
        weak_other = ["~t0", *weak_both]
        for label, cases in (
            ("Either sign, semilocal + generic", (semi,)),
            ("T0 + non-T0 weak local + generic", (broad, weak_other)),
        ):
            n = generic + sum(count(u) for u in cases)
            u = count(global_units, (), laver=True) + sum(count(v, laver=True) for v in cases)
            show(label, n, unconditional=u)
            assert (zfc + u) * (cons + n) < 4 * zfc * cons
        if args.partition:
            parts = []
            for cut, cz in product(("has-cut-point", "~has-cut-point"),
                                   ("cozero-complemented", "~cozero-complemented")):
                value = count([*broad, cut, cz])
                parts.append(value)
                print(f"  {cut} {cz}   {value:,}", flush=True)
            assert sum(parts) == wide
        sum_projections(m)


if __name__ == "__main__":
    main()

# Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.

"""Audit the 74 proposed direct sum coordinates for local attachments.

Run from the project root with
    uv run python notes/full-cubes/local_suppliers.py
Pass --rebuild to reconstruct the constraints from the 273-property checkout.
This repeats the expensive input expansion and needs several GB of RAM.
The default checks the reduced certificate and enumerates its unions.

Only ordinary, nonempty sum laws supply the column orientations. Applying
these laws to attachments is a forecast. No witness is added by this test.
"""

from __future__ import annotations

import argparse
import hashlib
import json
from collections import defaultdict
from itertools import chain
from operator import itemgetter
from pathlib import Path

from local_attachments import UNITS, grid_clauses
from pysat.solvers import Solver

from topology_by_example import finite_sums as fs
from topology_by_example.content import load_content
from topology_by_example.profile_seeds import compound_rows
from topology_by_example.scoring import SnapshotMeasurement
from topology_by_example.sum_witnesses import construction_batches, extension_product_batches

CERTIFICATE = Path(__file__).with_suffix(".json")
AND = """
    2-markov-menger alexandrov alpha-1 alpha-1-5 alpha-2 alpha-3 alpha-4
    anticompact artinian coherent compact compact-open-basis core-compact
    countable countable-dimensional countable-extent countable-fan-tightness
    countable-k-network countable-network countable-spread countable-strong-fan-tightness
    countable-tightness countably-compact d-space finite finite-cantor-bendixson-rank
    finitely-many-open-sets first-countable frechet-urysohn hemicompact
    hereditarily-lindelof hereditarily-separable k-omega-1-space k1-space k2-space
    limit-point-compact lindelof locally-compact locally-countable locally-finite
    markov-k-menger markov-k-rothberger markov-menger markov-rothberger menger
    noetherian p-space pseudoradial quasi-sober radial rothberger scattered
    second-countable sequential sequentially-compact sigma-compact sigma-locally-compact
    sigma-locally-finite-k-network sigma-locally-finite-network sober spectral
    strategically-k-menger strategically-k-rothberger strategically-menger
    strategically-rothberger t-d t0 w-space weakly-first-countable weakly-locally-compact
    weight-at-most-c well-filtered
""".split()
OR = ["contains-beta-nat", "has-nontrivial-convergent-sequence"]
COLUMNS = sorted(AND + OR)
assert len(set(COLUMNS)) == len(COLUMNS) == 74


def rebuild_pool(m: SnapshotMeasurement):
    """Use the ZFC suppliers from the named, replay, extension and product batches."""
    engine = m.engine
    laws = fs.sum_laws(engine, m.all_ids)
    assert len(laws) == 222 and all(laws[p] == (p in AND) for p in COLUMNS)
    extras = fs.GROUPS + fs.GROUP_SIZES
    more = sorted(set(m.all_ids) - laws.keys() - set(extras))
    code = fs.RowCode(laws, extras + tuple(more))
    named = m.rows
    inputs = list(fs.forced_rows(engine.theory, (row for _, zfc, row in named if zfc)))
    replay = (row for _, row in compound_rows(m.content))
    eligible = list(fs.forced_rows(engine.theory, chain(inputs, replay)))
    partners = [row for sid, zfc, row in named if zfc and sid in fs.PRODUCT_PARTNERS]
    pair = next(fs.forced_rows(engine.theory, [
        row for sid, zfc, row in named if zfc and sid == "indiscrete-pair"
    ]))
    coded = code.encode(eligible)
    print(f"{len(eligible):,} eligible rows, {len(coded):,} distinct codes", flush=True)
    for share in ("nested", "unary", (0, 1)):
        if share == "nested":
            batches = extension_product_batches(engine, inputs, named)
        else:
            batches = construction_batches(
                engine, eligible, partners, named=inputs, indiscrete=pair, share=share, code=code
            )
        for batch in fs._coded(batches, code):
            coded.update(batch)
        print(f"After {share} batches, {len(coded):,} codes", flush=True)
    return code, coded


def constraints(rows: set[str]) -> dict[int, int]:
    """For each required bit keep only the inclusion-minimal allowed masks."""
    required = defaultdict(int)
    for row in rows:
        required[int(row.replace("?", "1"), 2)] |= int(row.replace("?", "0"), 2)
    result = defaultdict(int)
    supports = defaultdict(list)
    for hi in sorted(required, key=lambda k: (k.bit_count(), k)):
        bits = required[hi]
        while bits:
            bit = bits & -bits
            bits ^= bit
            if not any(other & hi == other for other in supports[bit]):
                supports[bit].append(hi)
                result[hi] |= bit
    return dict(result)


def bit(p: str) -> int:
    """Read the alphabet from the most to the least significant bit."""
    return 1 << (len(COLUMNS) - 1 - COLUMNS.index(p))


def live_columns(theory) -> int:
    """Which of the 74 signs can take both values on a grid in the profile test?"""
    clauses = [*theory.zfc_clauses, *theory.ambient_units(UNITS), *grid_clauses(theory)]
    with Solver(name="g4", bootstrap_with=clauses) as solver:
        assert solver.solve()
        return sum(bit(p) for p in COLUMNS if all(
            solver.solve(assumptions=[theory.lit(p, sign)]) for sign in (False, True)
        ))


def summarize(code: fs.RowCode, coded, theory) -> dict:
    pick = itemgetter(*(code.index[p] for p in COLUMNS))
    empty = code.at[fs.EMPTY]
    rows = {"".join(pick(s)) for s, _ in coded if s[empty] == "0"}
    needed = constraints(rows)
    return {
        "codes": len(coded),
        "columns": COLUMNS,
        "projected": len(rows),
        "known_t0": sum(row[COLUMNS.index("t0")] == "0" for row in rows),
        "projected_sha256": hashlib.sha256("\n".join(sorted(rows)).encode("ascii")).hexdigest(),
        "grid_mask": hex(live_columns(theory)),
        "allowed_required": [f"{hi:x} {lo:x}" for hi, lo in sorted(needed.items())],
    }


def check_inputs(code: fs.RowCode, coded, theory) -> None:
    """Check the input digest, grid mask and all reduced cover constraints."""
    data = json.loads(CERTIFICATE.read_text())
    del data["generators"]
    if summarize(code, coded, theory) != data:
        raise ValueError("Supplier pool differs from the adcabeeff4 certificate.")
    print("Verified the supplier pool and reduced constraints", flush=True)


def check_cover(needed: dict[int, int], generators: set[int]) -> None:
    """Every supplier can be completed by a union of generators."""
    for hi, lo in needed.items():
        covered = 0
        for g in generators:
            if g & hi == g:
                covered |= g
        assert lo & covered == lo and covered & hi == covered


def unions(generators: set[int]) -> set[int]:
    """Explicit enumeration, independent of the native finite-sum counter."""
    results = {0}
    for g in sorted(generators, key=lambda k: (k.bit_count(), k), reverse=True):
        results |= {x | g for x in results}
    return results


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rebuild", action="store_true")
    args = parser.parse_args()
    data = json.loads(CERTIFICATE.read_text())
    generators = {int(s, 16) for s in data.pop("generators")}
    assert data["columns"] == COLUMNS
    if args.rebuild:
        with SnapshotMeasurement(load_content()) as m:
            code, coded = rebuild_pool(m)
            check_inputs(code, coded, m.theory)
            del coded
    needed = dict(tuple(int(s, 16) for s in pair.split()) for pair in data["allowed_required"])
    check_cover(needed, generators)
    print(f"{data['codes']:,} input codes, {data['projected']:,} partial signatures, "
          f"{data['known_t0']:,} with known T0")
    print(f"{len(needed):,} reduced constraints, {len(generators):,} generators", flush=True)
    result = unions(generators)
    matrix = {format(x, f"0{len(COLUMNS)}b") for x in generators | {0}}
    assert len(result) == fs.count_matrices([(matrix, 0)], native=True)[0]
    grid = int(data["grid_mask"], 16)
    t0 = {x for x in result if not x & bit("t0")}
    for name, n in (
        ("All", len(result)),
        ("Known T0", len(t0)),
        (f"Grid ({grid.bit_count()} columns)", len({x & grid for x in result})),
        ("Grid, known T0", len({x & grid for x in t0})),
    ):
        print(f"{name:<24} {n:>9,}   with twenty independent choices {n * 2**20:>17,}")


if __name__ == "__main__":
    main()

# Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.

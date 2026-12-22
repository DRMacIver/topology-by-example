"""Replay or query the complete partition-space classification.

Run with uv run python -m notes.partitions.classify [signed-property ...].
The keys use the same property order and bit convention as notes/artinian.
"""

from __future__ import annotations

import argparse
import json
from collections import Counter
from functools import cache
from itertools import product
from pathlib import Path

from pysat.solvers import Solver

from topology_by_example.content import axiom_closure, consistency_covered, load_content
from topology_by_example.profile_dag import extract_theory_cnf
from topology_by_example.property_clamp import enumerate_models

from notes.artinian.classify import Profiles

HERE = Path(__file__).resolve().parent

RULES = (
    "partition-torsion-finite-opens",
    "partition-abelian-finite-opens",
    "partition-fixed-limit-point-compact",
    "partition-dispersion-locally-countable",
    "partition-dispersion-closed-discrete",
    "partition-local-paths-finite-orbits",
)

# These are the conclusions of PartitionModels.Profile and UniformProfile,
# with the cardinal comparisons read from their total size. The mixed case
# does not need a T0 test: in a partition space T0 implies homogeneity.
TESTS = """
    countable cardinality-aleph-one cardinality-less-than-c cardinality-c
    cardinality-at-most-c cardinality-less-than-2-to-c cardinality-2-to-c
    cardinality-at-most-2-to-c below-measurable homogeneous
    second-countable weight-at-most-c has-isolated-point
    homeomorphism-fixed-point-property limit-point-compact countable-extent
    closed-discrete-continuum locally-finite locally-countable
    locally-injectively-path-connected has-countable-dispersion-set finitely-many-orbits
""".split()

# Order symbols, never numerical approximations of infinite cardinals.
# ONE denotes aleph-one strictly below c. In the CH case use C for both.
W, ONE, TWO, C, GAP, POWER, HIGH, MEAS = range(4, 12)
SIZES = {W: "ℵ₀", ONE: "ℵ₁", TWO: "ℵ₂", C: "c", GAP: "ℵ_ω", POWER: "2^c",
         HIGH: "exists_room", MEAS: "measurable"}
NO_CH = "~ch"
BIG_POWER = ("power-continuum-at-least-aleph-omega", "~continuum-at-least-aleph-omega")
MEASURABLE = "~no-measurable-cardinals"

# Each record gives a sufficient hypothesis for the recipe and a context
# excluding its full assignment. The two measurable contexts are assumptions
# in their own right, not entries in the ZFC consistency registry.
CONTEXTS = {
    "zfc": ((), ()),
    "ch": (("ch",), (NO_CH,)),
    NO_CH: ((NO_CH,), ("ch",)),
    "continuum-above-aleph-two": (("continuum-above-aleph-two",), ("ch",)),
    "gap_c_power": (BIG_POWER, ("gch",)),
    "gap_c_power+~ch": ((*BIG_POWER, NO_CH), ("gch",)),
    "room_gap": (BIG_POWER, ("gch",)),
    "room_gap+~ch": ((*BIG_POWER, NO_CH), ("gch",)),
    "room_power": (BIG_POWER, ("gch",)),
    "room_power+~ch": ((*BIG_POWER, NO_CH), ("gch",)),
    MEASURABLE: ((MEASURABLE,), ("no-measurable-cardinals",)),
    MEASURABLE + "+~ch": ((MEASURABLE, NO_CH), ("no-measurable-cardinals",)),
}


def size(x):
    return SIZES.get(x, str(x))


def recipes():
    """Instantiate four Lean existence theorems, keeping the weakest hypotheses first."""
    result = {}
    for k, guard in (
        (W, "zfc"), (C, "ch"), (ONE, NO_CH), (TWO, "continuum-above-aleph-two"),
        (C, NO_CH), (GAP, "gap_c_power"), (POWER, "zfc"), (HIGH, "zfc"),
        (MEAS, MEASURABLE),
    ):
        cardinal = (k == W, k == ONE or guard == "ch", k < C, k == C, k <= C,
                    k < POWER, k == POWER, k <= POWER, k < MEAS)
        # Only the singleton count or the common size of equal blocks may
        # need an uncountable cardinal strictly below the continuum.
        for extra in (False, True):
            if extra and k <= C:
                continue
            small = [0, 1, 2, W, C, k]
            if extra or guard in (NO_CH, "continuum-above-aleph-two"):
                small.append(ONE)

            def record(tests, recipe, *, needs_room=False):
                requirement = guard
                if needs_room and k in (GAP, POWER):
                    requirement = "room_gap" if k == GAP else "room_power"
                if extra:
                    requirement = NO_CH if requirement == "zfc" else requirement + "+~ch"
                signature = cardinal + tests
                assert len(signature) == len(TESTS)
                witness = dict(k=size(k), **recipe)
                if k == GAP and not needs_room:
                    witness = {p: "c⁺" if x == size(GAP) else x for p, x in witness.items()}
                result.setdefault(signature, (requirement, witness))

            indices = [x for x in (W, C, k) if x <= k]
            for d, a in product(indices, small):
                if a == 0 or max(d, a) != k:
                    continue
                # uniform_blocks d a
                one = a == 1
                record((True, d <= W, d <= C, one, False, not one, not one or d <= W,
                        one and C <= d, a < W, a <= W, one or C <= a,
                        one or (a <= W and d <= W), True),
                       dict(theorem="uniform_blocks", d=size(d), a=size(a)))

            for s, b in product(small, indices):
                d = max(s, b)
                if d > k:
                    continue
                base = (False, d <= W, d <= C, s != 0, s == 1, s < W, s <= W, C <= s)
                args = dict(s=size(s), b=size(b))
                for x, few in product((3, W, k), (True, False)):
                    if max(d, x) == k:
                        record(base + (x < W, x <= W, False, x <= W and b <= W, few),
                               dict(theorem="without_paths", **args, x=size(x), few=few))
                if k >= C and (s or k > C):
                    record(base + (False, False, True, False, True),
                           dict(theorem="few_with_paths", **args))
                if k > C:
                    record(base + (False, False, True, False, False),
                           dict(theorem="many_with_paths", **args), needs_room=True)
    return result


def key(model):
    return sum(1 << (v - 1) for v in model if v > 0)


def frozen_clause(clause, names, var):
    """Rewrite a clause of the current theory on the frozen properties, or return
    ``None`` if it uses a property added later."""
    if any(names[abs(v) - 1] not in var for v in clause):
        return None
    return tuple(var[names[abs(v) - 1]] * (1 if v > 0 else -1) for v in clause)


def project_live(th, var, limit):
    """The restrictions to the frozen properties of the partition models of the
    current ZFC theory, or ``None`` when there are more than ``limit``."""
    back = {th.var[p]: v for p, v in var.items()}
    found = set()
    pad = [[v, -v] for v in back]
    units = [[th.var["partition-topology"]]]
    with Solver(name="g4", bootstrap_with=[*map(list, th.zfc_clauses), *pad, *units]) as solver:
        while solver.solve():
            model = [v for v in solver.get_model() if abs(v) in back]
            if len(found) == limit:
                return None
            found.add(frozenset(back[abs(v)] * (1 if v > 0 else -1) for v in model))
            solver.add_clause([-v for v in model])
    return found


def replay(c):
    """Verify exclusions, uniqueness of each completion and opposing conditional laws.

    All assignments use the 312 frozen properties. Later laws and properties enter
    only through the theory they imply on these coordinates."""
    if not __debug__:
        raise RuntimeError("The classification requires Python assertions")
    th = extract_theory_cnf(c)
    art = Profiles()
    var = art.var
    assert len(var) == 312 and var.keys() <= th.var.keys()
    baseline = [art.parse(line) for line in (HERE / "baseline.cnf").read_text().splitlines()]
    candidates = enumerate_models(baseline, len(var), (), 1327)
    assert candidates is not None and len(candidates) == 1327

    # Count each exclusion once, at the first law it violates.
    rows = {}
    for name in RULES:
        law = c.theorems[name]
        assert law.status == "lean" and law.kind == "implication" and law.lean
        assert not law.axioms and not law.conditions and law.conclusion
        clause = {-var[p] if b else var[p] for p, b in law.hypotheses}
        clause.add(var[law.conclusion[0]] * (1 if law.conclusion[1] else -1))
        removed = [m for m in candidates if m.isdisjoint(clause)]
        assert removed, name
        for m in removed:
            rows[key(m)] = dict(status="zfc_refuted", theorem=name)
        candidates = [m for m in candidates if not m.isdisjoint(clause)]

    # A second enumeration against the actual full theory detects both
    # unexpected exclusions and missing assignments in the saved search.
    live = project_live(th, var, 1327)
    assert live is not None and live == set(candidates)

    @cache
    def clauses(context):
        if not context:
            return ()
        if MEASURABLE not in context:
            assert consistency_covered(c, context), context
        closure = axiom_closure(c, context)
        group = (cl for guard, laws in th.conditional_clauses.items()
                 if closure.issuperset(guard) for cl in laws)
        return tuple(cl for law in group
                     if (cl := frozen_clause(law, th.all_props, var)) is not None)

    tests = [var[name] for name in TESTS]
    models = recipes()
    for m in candidates:
        finite = var["finitely-many-open-sets"] in m
        assert finite == (var["artinian"] in m)
        if finite:
            answer = art.explain(key(m))
            guard = answer["guard"]
            witness = dict(theorem="artinian", key=answer["key"])
        else:
            # Pop once: if two live models had the same tests the second
            # would fail here. Conversely every recipe must be used.
            guard, witness = models.pop(tuple(v in m for v in tests))
            if witness["theorem"] == "uniform_blocks":
                assert (var["t0"] in m) == (witness["a"] == "1")
        positive, negative = CONTEXTS[guard]
        assert not any(m.isdisjoint(cl) for cl in clauses(positive)), (guard, witness)
        if negative:
            assert any(m.isdisjoint(cl) for cl in clauses(negative)), (guard, witness)
        if guard.endswith("+~ch"):
            assert any(m.isdisjoint(cl) for cl in clauses(("ch",))), (guard, witness)
        status = ("zfc_witness" if not positive else
                  "large_cardinal" if MEASURABLE in positive else "independent")
        rows[key(m)] = dict(status=status, guard=guard, witness=witness,
                            sufficient=positive, excluded_by=negative)
    assert not models and len(rows) == 1327
    return rows


def select(rows, literals):
    """Restrict the complete search, allowing arbitrary signs on the 312 properties."""
    props = Profiles()
    signs = [props.literal(s) for s in literals]
    return {k: r for k, r in rows.items()
            if all(bool(k & (1 << (abs(v) - 1))) == (v > 0) for v in signs)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("properties", nargs="*")
    parser.add_argument("--key", help="one 78-digit hexadecimal key, as in notes/artinian")
    parser.add_argument("--all", action="store_true", help="include all matching decisions")
    parser.add_argument("--show", action="store_true", help="include the signed properties")
    parser.add_argument("--proofs", action="store_true", help="check the Lean construction interfaces")
    args = parser.parse_args()
    c = load_content(study_manifests=False)
    if args.proofs:
        from notes.partitions.proofs import check

        check(c)
    rows = replay(c)
    try:
        selected = select(rows, args.properties)
        if args.key:
            k = int(args.key, 16)
            if k not in selected:
                parser.error("Key outside this search")
            selected = {k: selected[k]}
    except ValueError as err:
        parser.error(str(err))
    out = dict(count=len(selected), by_status=Counter(r["status"] for r in selected.values()),
               by_guard=Counter(r["guard"] for r in selected.values() if "guard" in r),
               by_exclusion=Counter(r["theorem"] for r in selected.values() if "theorem" in r))
    if args.key or args.all or args.show:
        props = Profiles()
        out["rows"] = {f"{k:078x}": r for k, r in sorted(selected.items())}
        if args.show:
            for k, row in selected.items():
                row["profile"] = [props.signed(v if k & (1 << (v - 1)) else -v)
                                  for v in props.var.values()]
    print(json.dumps(out, ensure_ascii=False, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()

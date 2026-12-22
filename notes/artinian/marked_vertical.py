"""Double the fixed points of the motion in a single factor."""

from collections import defaultdict
from topology_by_example.profile_dag import OperatorEngine, decode_profile
import chains
import ends
import marked_support
import products
from marked import guard, solve_quotients
from marked_infinite import SIZES, BY_SIG
from marked_motion import (
    ABELIAN,
    CLOSED,
    CUT,
    CWH,
    FINITE,
    HFPP,
    KERNEL,
    OPEN,
    PSEUDO,
    STAB,
    TORSION,
)


def products_with_motion(c, th, decisions):
    mask = sum(1 << (th.var[p] - 1) for p in ("finite", "t0", "rigid"))
    sources = defaultdict(list)
    for i, (h, n) in decisions.items():
        if (i & mask) != mask:
            continue
        x = decode_profile(i, th.all_props)
        if x["subsingleton"]:
            continue
        assert h == "zfc"
        sources[x[PSEUDO], x[CWH]].append((i, n))
    tails = list(marked_support.partners())
    picked = set()
    projected = tuple(p for p in th.all_props if p not in (STAB, HFPP))
    with OperatorEngine(c, th, only={"product"}) as e:
        op = e.operators["product"]
        plan = e.slice_plan(projected)
        for cases in sources.values():
            x = decode_profile(cases[0][0], th.all_props)
            left = [products.literals(i, th.nvars, op.arg1_offset) for i, _ in cases]
            right = []
            for y, large, h, n in tails:
                assert not y["rigid"] and y[ABELIAN] and y[CWH] and y[FINITE] == y[TORSION]
                result = ends.conclusions(x, y, large)
                result.update({FINITE: y[FINITE], TORSION: y[TORSION], CUT: False})
                right.append(
                    e.arg_literals(y, op.arg2_offset) + e.arg_literals(result, op.result_offset)
                )
            matrix = e.evaluate_edge_literals_matrix_indexed("product", left, right, plan)
            for (_, name), outputs in zip(cases, matrix, strict=True):
                for (y, _, hyp, n), z in zip(tails, outputs, strict=True):
                    if z is None or z in picked:
                        continue
                    picked.add(z)
                    r = decode_profile(z, projected)
                    k = SIZES[BY_SIG[tuple(r[p] for p in chains.SIZE)]]
                    assert guard(k) == hyp
                    yield r, k, name, n


def applications(c, th, decisions):
    for r, k, name, n in products_with_motion(c, th, decisions):
        facts = {
            **k.facts(),
            OPEN: False,
            CLOSED: False,
            CWH: True,
            KERNEL: False,
            STAB: True,
            CUT: False,
            HFPP: False,
            "t0": False,
            "artinian": True,
            "finitely-many-open-sets": False,
            "second-countable": k.countable,
            "weight-at-most-c": k.c_cmp <= 0,
            FINITE: r[FINITE],
            ABELIAN: True,
            TORSION: r[TORSION],
            PSEUDO: r[PSEUDO],
            "locally-finite": r["locally-finite"],
            "locally-countable": r["locally-countable"],
            "locally-injectively-path-connected": False,
        }
        key = tuple(th.lit(p, b) for p, b in r.items())
        yield key, k, facts, f"vertical({name},{n})"


def marked_vertical(c, th, decisions):
    pages = {
        "product-second-coordinate-marks": "vertical_tests",
        "ordinal-sum-invariant-fixed-points": "ordered_motion",
        "sum-invariant-fixed-points": "disjoint_motion",
        "artinian-rotating-levels": "levels_motion",
        "sum-rigid-copies-fixed-points": "doubled",
        "infinite-moving-marked-indiscrete-fibres": "Marks.realize",
    }
    for page, name in pages.items():
        t = c.theorems[page]
        if (
            t.status != "lean"
            or t.kind != "general"
            or t.axioms
            or t.lean != "TopologyByExample.MarkedFibres.Moving." + name
        ):
            raise ValueError("unexpected theorem linkage", page)
    return solve_quotients(c, th, applications(c, th, decisions))

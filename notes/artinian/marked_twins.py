"""Exchange two copies of the same rigid branch at a fixed closed point."""

from topology_by_example.profile_dag import OperatorEngine, decode_profile

from itertools import product

import attachments
import chains
import ends
import products
from ends import ABELIAN, CLOSED, CWH, DIM, FINITE, HFPP, PSEUDO, STAB, TORSION
from marked import guard, solve_quotients
from marked_infinite import BY_SIG, SIZES

ALGEBRAIC = (
    "connected", "path-connected", "simply-connected", "aspherical", "weakly-contractible",
    "abelian-fundamental-group", "finite-fundamental-group", "torsion-free-fundamental-group",
    "acyclic", "rationally-acyclic", "trivial-first-homology", "torsion-free-homology",
    "euler-characteristic-zero", "contractible", "pointed-contractions", "h-space", DIM,
)
COVERS = ("locally-countable", "coherent", "compact", "countably-compact", "lindelof")


def compact_parts(c, th, decisions):
    """Rigid F, or F × Y with a compact countable coherent end."""
    include = sum(1 << (th.var[p] - 1) for p in ("finite", "rigid", "connected", "t0"))
    forbid = 1 << (th.var["empty-space-property"] - 1)
    seen = set()
    partners = [(y, large, name) for y, large, h, name in ends.models()
                if h == "zfc" and y["coherent"] and y["compact"] and y["countable"]
                and y["ultraconnected"] and y[ABELIAN] and y["rigid"] == y[TORSION]]
    with OperatorEngine(c, th, only={"product"}) as engine:
        op = engine.operators["product"]
        fields = (*ALGEBRAIC, "countable", "finite", "compact", "coherent", "locally-finite",
                  ABELIAN, TORSION, FINITE, "rigid", CLOSED, "artinian", "t0")
        plan = engine.slice_plan(fields)
        for key, (hyp, w) in sorted(decisions.items()):
            if key & include != include or key & forbid:
                continue
            x = decode_profile(key, th.all_props)
            assert x[CLOSED] and hyp == "zfc"
            sig = tuple(x[p] for p in ALGEBRAIC)
            if sig not in seen:
                seen.add(sig)
                yield x, w
            if x["subsingleton"]:
                continue
            left = products.literals(key, th.nvars, op.arg1_offset)
            for y, large, name in partners:
                ys = engine.arg_literals(y, op.arg2_offset)
                ys += engine.arg_literals(ends.conclusions(x, y, large), op.result_offset)
                z = engine.evaluate_edge_literals("product", left + ys, plan)
                if z is None or z in seen:
                    continue
                seen.add(z)
                r = decode_profile(z, fields)
                assert r["connected"] and r["artinian"] and r["t0"] and r[CLOSED]
                assert r["countable"] and r["compact"] and r["coherent"] and not r["finite"]
                assert r[ABELIAN] and r["rigid"] == r[FINITE] == r[TORSION] == y["rigid"]
                yield r, f"product({w},{name})"


def applications(c, th, decisions):
    tails = [(t, h, label) for t, _, h, label in ends.models()
             if t["rigid"] and not t[CLOSED] and t["ultraconnected"]]
    for x, name in compact_parts(c, th, decisions):
        for t, h, label in tails:
            k = SIZES[BY_SIG[tuple(t[p] for p in chains.SIZE)]]
            assert guard(k) == h
            r = {
                **k.facts(), **{p: x[p] for p in ALGEBRAIC}, **{p: t[p] for p in COVERS},
                "t0": True, "artinian": True, CLOSED: True, PSEUDO: False, attachments.ED: False,
                "locally-finite": x["locally-finite"] and t["locally-finite"],
            }
            orig = tuple(th.lit(p, b) for p, b in r.items())
            for n, cut in product((2, 3), (True, False)):
                facts = {
                    **k.facts(), "t0": False, "artinian": True, "finitely-many-open-sets": False,
                    "second-countable": k.countable, "weight-at-most-c": k.c_cmp <= 0,
                    "locally-countable": r["locally-countable"],
                    "locally-finite": r["locally-finite"],
                    "locally-injectively-path-connected": False, "has-isolated-point": True,
                    CLOSED: False, CWH: True, PSEUDO: False, "van-douwen-d-space": False,
                    HFPP: False, STAB: True, ABELIAN: n == 2, TORSION: x[TORSION],
                    FINITE: x["finite"], attachments.CUT: cut,
                }
                yield orig, k, facts, f"exchange({name},{label},{n},{int(cut)})"


def marked_twins(c, th, decisions):
    pages = {
        **ends.DEPENDENCIES,
        "artinian-removing-isolated-cuts": "MinChains.suppression",
        "artinian-moving-marks-without-cuts": "MarkedFibres.Moving.suppress",
        "product-moving-compact-part": "Branches.product_motion",
        "artinian-interchangeable-branches": "Branches.twin_tests",
        "artinian-rotating-levels": "MarkedFibres.Moving.levels_motion",
        "ordinal-sum-invariant-fixed-points": "MarkedFibres.Moving.ordered_motion",
        "infinite-moving-marked-indiscrete-fibres": "MarkedFibres.Moving.Marks.realize",
    }
    for page, name in pages.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample." + name):
            raise ValueError("unexpected theorem linkage", page)
    return solve_quotients(c, th, applications(c, th, decisions))

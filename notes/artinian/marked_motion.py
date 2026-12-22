"""Indiscrete fibres on a product carrying a motion of its marked points."""

from collections import defaultdict
from functools import cache

from pysat.solvers import Solver
from topology_by_example.profile_dag import OperatorEngine

import attachments
import chains
import ends
import moving
import poles
from ends import ABELIAN, CLOSED, CWH, DIM, FINITE, HFPP, PSEUDO, STAB, TORSION
from marked import guard
from marked_infinite import BY_SIG, SIZES, collect
from products import hypotheses

CUT = "has-cut-point"
KERNEL = "van-douwen-d-space"
OPEN = "has-isolated-point"


def motion_models(th, decisions):
    """Motion models and the pole models already checked by poles.check."""
    yield from moving.models(th, decisions)
    for rule, term, w, flags in poles.models():
        if rule not in ("apartWord", "connectedWord"):
            continue
        p, s, a, d, c, ab = flags
        if not c and not s:
            yield rule, term.replace(" ", "-"), w, (p, s, a, True, False, d, c, ab)


def bases(c, th, selected, partners):
    """Use Moving.Certified or Poles.Output for the left factor and an end with |F|+2 initial points.

    The finite Motion certificate supplies a nonidentity symmetry and a
    pair of different closed points with a common generisation. Thus
    rigidity, collectionwise Hausdorffness and pseudonormality all fail.
    Omit the action coordinates and ordinary fixed-point coordinate that can
    depend on the particular witness. Retain its endpoint tests.
    """
    n = th.nvars
    by_left = defaultdict(list)
    seen = set()
    for rule, name, w, flags in selected:
        p, s, a, b, h, d, _, controlled = flags
        # Pole models can leave the ordinary fixed-point sign free.
        body = tuple(
            v for v in moving.body(th, w, p, s) if abs(v) != th.var["fixed-point-property"]
        )
        key = (body, a, b, h, d, controlled)
        if key in seen:
            continue
        seen.add(key)
        digits = "".join(str(int(v)) for v in flags)
        by_left[body].append(((a, b, h, d, controlled), f"{rule}({name},{w},{digits})"))
    with OperatorEngine(c, th, only={"product"}) as engine:
        op = engine.operators["product"]
        assert op.arg1_offset == 0 and op.arg2_offset == n and op.result_offset == 2 * n
        projected = tuple(
            p for p in th.all_props if p not in {STAB, HFPP, ABELIAN, "fixed-point-property"}
        )
        plan = engine.slice_plan(projected)
        left = [[*body, -th.var[PSEUDO], -th.var[CWH], -th.var["rigid"]] for body in by_left]
        right = []
        for y, large, _, _ in partners:
            extra = {
                PSEUDO: large,
                CWH: not y[CLOSED],
                FINITE: y[FINITE],
                TORSION: y[TORSION],
                CUT: False,
            }
            right.append(engine.arg_literals(y, n) + engine.arg_literals(extra, 2 * n))
        matrix = engine.evaluate_edge_literals_matrix_indexed("product", left, right, plan)
        for models, outputs in zip(by_left.values(), matrix, strict=True):
            for (y, large, hyp, label), z in zip(partners, outputs, strict=True):
                if z is None:
                    raise ValueError("Missing product literals", models, label)
                yield models, projected, z, y, large, hyp, label


def quotients(c, th, selected, partners):
    """Attach a predecessor in the closed case or keep the product unchanged."""
    with Solver(name="g4", bootstrap_with=th.zfc_clauses) as sat:
        for yes in (False, True):
            assert not sat.solve(
                assumptions=[
                    th.var["artinian"],
                    th.var["t0"],
                    th.lit("compact", yes),
                    th.lit(KERNEL, not yes),
                ]
            )
    seen = defaultdict(set)
    info = {}
    for rows, projected, z, y, large, hyp, label in bases(c, th, selected, partners):
        if z not in info:
            r = {p: bool(z >> i & 1) for i, p in enumerate(projected)}
            lo = BY_SIG[tuple(r[p] for p in chains.SIZE)]
            keys = [tuple(th.lit(p, b) for p, b in r.items())]
            if r[CLOSED] and r["connected"]:
                q = {
                    p: r[p] for p in (*attachments.PRESERVED, CWH, PSEUDO, DIM, "normal") if p in r
                }
                q.update({CLOSED: True, CUT: True, attachments.ED: False})
                keys.append(tuple(th.lit(p, b) for p, b in q.items()))
            info[z] = r, lo, keys
        r, lo, keys = info[z]
        assert r[CLOSED] == y[CLOSED] and r[PSEUDO] == large
        for i, key in enumerate(keys):
            cap = bool(i)
            new = []
            sigs = seen[z, cap, hyp]
            for (a, b, h, d, controlled), model in rows:
                if cap and not b:
                    continue
                signs = (
                    a or cap,
                    b and r[CLOSED],
                    h or not r[CLOSED],
                    d and r["compact"],
                    b,
                    controlled,
                )
                if signs not in sigs:
                    sigs.add(signs)
                    new.append((signs, model))
            if new:
                yield new, r, large, hyp, label, lo, cap, key


@cache
def sizes(lo, controlled, case, hyp):
    out = []
    for k in [chains.CELLS[2]] if controlled else [chains.CELLS[3], *SIZES]:
        if k.finite or k.countable:
            total = SIZES[lo]
        else:
            if SIZES.index(k) < lo:
                continue
            total = k
        if case is None:
            if hyp not in hypotheses(guard(total)):
                continue
        elif total.c_cmp <= 0:
            continue
        out.append((k, total, total.facts()))
    return out


def applications(c, th, quotient_rows, case):
    """Give the unmarked points fibres of size two, three or an infinite cardinal.

    The rigid end leaves every point unshifted, so there are infinitely
    many omissions. Product separation and the two marked cone tests give
    the exact pseudonormality sign. In the capped case retain a closed
    singleton over a cut point.
    """
    for rows, r, large, hyp, label, lo, cap, key in quotient_rows:
        if case is not None and hyp != case:
            continue
        for (opened, closed, h, d, b, controlled), model in rows:
            facts = {
                OPEN: opened,
                CLOSED: closed,
                CWH: h,
                KERNEL: d,
                STAB: True,
                CUT: cap,
                HFPP: False,
                "t0": False,
                "artinian": True,
                "finitely-many-open-sets": False,
                "countable-homeomorphism-group": False,
                "second-countable": r["countable"],
                "weight-at-most-c": r["cardinality-at-most-c"],
            }
            witness = f"stripes({model},{label},{int(cap)}"
            for k, total, card in sizes(lo, controlled, case, hyp):
                f = {
                    **facts,
                    **card,
                    ABELIAN: controlled,
                    TORSION: bool(k.finite),
                    PSEUDO: large or (not b and not k.countable),
                    "locally-finite": bool(k.finite) and r["locally-finite"],
                    "locally-countable": k.countable and r["locally-countable"],
                    "locally-injectively-path-connected": k.c_cmp >= 0 and not opened,
                }
                yield key, total, f, f"{witness},{k.name})"


def marked_motion(c, th, decisions, *, proofs=False):
    """Take the identity motion of each rigid end with at most one closed point."""
    pages = {
        "infinite-moving-marked-indiscrete-fibres": "Marks.realize",
        "product-moving-marked-points": "product_tests",
        "product-moving-marked-closed-cuts": "capped_product",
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
    selected = list(motion_models(th, decisions))
    if proofs:
        moving.check(list(moving.models(th, decisions)))
    partners = [t for t in ends.models() if t[0]["rigid"] and t[0][CWH]]
    return collect(c, th, list(quotients(c, th, selected, partners)), applications)

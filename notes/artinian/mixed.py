"""Exchange just the two singleton summands in a double with different actions."""

from collections import defaultdict
from itertools import batched

from topology_by_example.profile_dag import OperatorEngine, decode_profile

import paired
import sums
from sums import ABELIAN, CLOSED, CWH, EULER, FINITE, HFPP, PSEUDO, STAB, TORSION

PAGES = {
    "sum-invariant-connected-lines": "HomeoGroups.sum_invariant_of_lines",
    "sum-euler-replacing-contractible-factor": "IndependentProjection.mixed_double_iff",
    "sum-avoid-euler-cancellation": "HomeoGroups.avoid_cancellation",
}


def partners():
    """One pair of free actions for each choice of covers and period test."""
    for y, large, hyp, w in paired.intervals():
        if large:
            yield y, hyp, w
            for t in (False, True):
                yield {**y, STAB: True, FINITE: False, TORSION: t}, hyp, f"levels({w},1,{int(t)})"


def components(e, th, grouped):
    """Return V(Y)=(S×Y) ⊔ 1. The stabilizer test on V(Y) is immaterial.

    The connectedness of S need not be known. Since S is rigid, the
    product group is abelian even if S is disconnected. The product
    has no closed points, so adjoining one point preserves its group.
    """
    op = e.operators["product"]
    add = e.operators["sum"]
    geometry = tuple(p for p in sums.GEOMETRY if p != STAB)
    point = {"subsingleton": True, "empty-space-property": False}
    right = e.arg_literals(point, add.arg2_offset)
    models = list(partners())
    each = []
    for y, _, _ in models:
        facts = {FINITE: y[FINITE], ABELIAN: True, TORSION: y[TORSION], PSEUDO: True}
        each.append(e.arg_literals(y, op.arg2_offset) + e.arg_literals(facts, op.result_offset))
    for signs, variants in grouped.items():
        x = dict(signs)
        x.update({PSEUDO: False, CWH: False, HFPP: True, STAB: False, ABELIAN: True})
        left = e.arg_literals(x, op.arg1_offset)
        results = e.evaluate_edge_literals_each("product", left, each, e.slice_plan(geometry))
        for (y, hyp, tail), z in zip(models, results, strict=True):
            if z is None:
                raise ValueError("incomplete paired product", signs, tail)
            w = decode_profile(z, geometry)
            assert not w[CLOSED] and not w[HFPP] and not w["rigid"]
            group = {p: w[p] for p in sums.GROUP if p != STAB}
            group[HFPP] = True
            fixed = e.arg_literals(group, add.result_offset)
            for extra, algebra, name in variants:
                probe = e.arg_literals({**w, **extra}, add.arg1_offset) + right + fixed
                probe += e.arg_literals(algebra, add.result_offset)
                yield probe, hyp, name, tail, y[FINITE], y[TORSION]


def edges(e, th, grouped):
    """Reassociate as (S×Y₁ ⊔ S×Y₂) ⊔ (1 ⊔ 1) to compute the action.

    Y₁ has a free involution and finite group. Y₂ is connected with infinite
    group. Vertical lines distinguish the products. Closed points distinguish
    their union from the doubleton. Euler vanishing agrees with V(Y₁) since
    Y₁ and Y₂ are contractible. This uses the same S in both summands.
    """
    add = e.operators["sum"]
    target = tuple(p for p in th.all_props if p != STAB)
    plan = e.slice_plan(target)
    first = {}
    for batch in batched(components(e, th, grouped), 2048):
        outputs = e.evaluate_edge_literals_each("sum", [], [r[0] for r in batch], plan)
        for z, (_, hyp, name, tail, finite, torsion) in zip(outputs, batch, strict=True):
            if z is None:
                raise ValueError("incomplete sum with point", name, tail)
            v = decode_profile(z, target)
            if finite:
                first[name] = hyp, tail, v
                continue
            g, left, u = first[name]
            assert g == hyp and tail.startswith(f"levels({left},") and u[EULER] == v[EULER]
            facts = {
                FINITE: False, ABELIAN: True, HFPP: False, TORSION: torsion, STAB: True,
                EULER: u[EULER],
            }
            probe = e.arg_literals(u, add.arg1_offset) + e.arg_literals(v, add.arg2_offset)
            probe += e.arg_literals(facts, add.result_offset)
            yield probe, hyp, f"mixed({name},{left},{tail})"


def mixed(c, th, decisions):
    for page, name in (sums.PAGES | paired.PAGES | PAGES).items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample." + name):
            raise ValueError("unexpected theorem linkage", page)
    split, _, simple = sums.inputs(th, decisions)
    with OperatorEngine(c, th, only={"product", "sum"}) as e:
        grouped = defaultdict(list)
        for x, extra, alg, w in sums.bases(e, split, simple):
            grouped[tuple(sorted(x.items()))].append((extra, alg, w))
        return sums.finish(e, th, edges(e, th, grouped))

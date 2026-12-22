"""Replace a unit component, then form sums with prescribed homeomorphism groups."""

from collections import defaultdict
from itertools import batched

from pysat.solvers import Solver
from topology_by_example.profile_dag import OperatorEngine, decode_profile

import chains
import ends
import products
from attachments import ED
from ends import ABELIAN, CLOSED, CWH, DIM, FINITE, HFPP, PSEUDO, STAB, TORSION

EULER = "euler-characteristic-zero"
ALG = (
    "abelian-fundamental-group", "aspherical", EULER, "finite-fundamental-group",
    "torsion-free-fundamental-group", "torsion-free-homology", "trivial-first-homology",
)
GROUP = ("rigid", FINITE, "countable-homeomorphism-group", ABELIAN, TORSION, STAB, HFPP)
GEOMETRY = (
    *chains.SIZE, *GROUP, "artinian", "t0", "coherent", "locally-countable", "locally-finite",
    "compact", "countably-compact", "lindelof", "normal", ED, DIM, CLOSED, PSEUDO, CWH,
)
PAGES = {
    "product-initial-chain-actions": "InitialChain.actions",
    "product-nonpseudonormal-factor": "ProductSeparation.pseudonormal_iff",
    "finite-rigid-split-unit": "ArtinianSpace.split_rigid_unit",
    "finite-rigid-high-factor": "ArtinianSpace.rigid_high_factor",
    "artinian-replace-component": "ArtinianSpace.replace_component",
    "sum-invariant-closed-point": "HomeoGroups.sum_invariant_of_closed_points",
    "sum-invariant-action-tests": "HomeoGroups.sum_action_tests",
    "sum-double-action-tests": "HomeoGroups.double_tests",
}


def inputs(th, decisions):
    """Keep the actual finite witnesses, including the four contractible left factors."""
    mask = sum(1 << (th.var[p] - 1) for p in ("finite", "t0"))
    split, right, simple = {}, {}, {}
    for k, (hyp, label) in decisions.items():
        if k & mask != mask:
            continue
        assert hyp == "zfc"
        x = decode_profile(k, th.all_props)
        if x["empty-space-property"]:
            continue
        if x["rigid"] and not x["normal"]:
            if x["h-space"] and not x["connected"]:
                split.setdefault(tuple(x[p] for p in (*ALG, DIM)), (x, label))
            if x["contractible"]:
                simple.setdefault((x[ED], x[DIM]), (x, label))
        if x["normal"] and x[ED] and x["contractible"] and x["van-douwen-d-space"]:
            right.setdefault(tuple(x[p] for p in GROUP), (x, label))
    return split, right, simple


def forced(e, op, solver, left, right, result, targets):
    """Test consequences for one argument of a known decomposition or for the product."""
    assumptions = (e.arg_literals(left, op.arg1_offset) + e.arg_literals(right, op.arg2_offset)
                   + e.arg_literals(result, op.result_offset))
    assert solver.solve(assumptions=assumptions)
    for offset, p, b in targets:
        assert not solver.solve(assumptions=assumptions + e.arg_literals({p: not b}, offset)), p


def bases(e, split, simple):
    """From S ⊔ P preserve the algebraic properties of the whole sum, not of S alone."""
    basic = {"t0": True, "finite": True, "rigid": True, "empty-space-property": False}
    rigid = {**basic, "normal": False, ED: False}
    for (ed, dim), (_, label) in simple.items():
        yield {**rigid, ED: ed, DIM: dim}, {"contractible": True}, {}, label
    # The split does not specify which contractible component is used.
    # Deduce the required signs on its complement for *every* possible split.
    op = e.operators["sum"]
    factor = {"finite": True, "t0": True, "contractible": True}
    with Solver(name="g4", bootstrap_with=e.operators["product"].clauses) as s:
        prod = e.operators["product"]
        forced(e, prod, s, rigid, factor, {}, [(prod.result_offset, p, False) for p in ("normal", ED)])
    with Solver(name="g4", bootstrap_with=op.clauses) as s:
        for x, w in split.values():
            if x["aspherical"] and x["finite-fundamental-group"]:
                continue
            assert not x[ED]
            tests = ["normal", ED] + ([DIM] if x[DIM] else [])
            forced(e, op, s, basic, factor, x, [(op.arg1_offset, p, x[p]) for p in tests])
            if x[DIM]:
                label = f"complement({w})"
            else:
                # Multiply by the rigid contractible factor with an initial chain.
                high = simple[False, False][1]
                label = f"raise(complement({w}),{high})"
            yield {**rigid, DIM: x[DIM]}, {}, {p: x[p] for p in ALG}, label


def sum_action(x, y):
    """Under invariance of both summands."""
    result = {p: x[p] and y[p] for p in GROUP if p not in (STAB, HFPP)}
    result[STAB] = (x[STAB] or not y["rigid"]) and (y[STAB] or not x["rigid"])
    result[HFPP] = x[HFPP] or y[HFPP]
    return result


def final_edges(e, right, grouped, partners):
    op = e.operators["product"]
    add = e.operators["sum"]
    plan = e.slice_plan(GEOMETRY)
    for signs, variants in grouped.items():
        x = dict(signs)
        x.update({PSEUDO: False, CWH: False, HFPP: True, STAB: False, ABELIAN: True})
        left = e.arg_literals(x, op.arg1_offset)
        each = [e.arg_literals(y, op.arg2_offset) +
                e.arg_literals(ends.conclusions(x, y, True), op.result_offset)
                for y, _, _, _ in partners]
        results = e.evaluate_edge_literals_each("product", left, each, plan)
        for (_, _, hyp, tail), z in zip(partners, results, strict=True):
            if z is None:
                raise ValueError("incomplete product", signs, tail)
            w = decode_profile(z, GEOMETRY)
            assert not w[CLOSED]
            for y, wy in right.values():
                assert y["van-douwen-d-space"]
                fixed = e.arg_literals(y, add.arg2_offset)
                fixed += e.arg_literals(sum_action(w, y), add.result_offset)
                for extra, algebra, name in variants:
                    probe = e.arg_literals({**w, **extra}, add.arg1_offset) + fixed
                    probe += e.arg_literals(algebra, add.result_offset)
                    yield probe, hyp, f"sum(product({name},{tail}),{wy})"


def finish(e, th, edges):
    plan = e.slice_plan(th.all_props)
    out = products.Decisions(th)
    for batch in batched(edges, 1024):
        answers = e.evaluate_edge_literals_each("sum", [], [a for a, _, _ in batch], plan)
        for z, (_, hyp, label) in zip(answers, batch, strict=True):
            if z is None:
                raise ValueError("incomplete sum", label)
            out.offer(z, label, hyp)
    return out.complete


def double_edges(e, th, decisions):
    op = e.operators["sum"]
    for key, (hyp, label) in decisions.items():
        x = decode_profile(key, th.all_props)
        assert x["finitely-generated-homology"] and not x["connected"]
        extra = {FINITE: x[FINITE], TORSION: x[TORSION], ABELIAN: x["rigid"], HFPP: False,
                 STAB: True, EULER: x[EULER]}
        probe = products.literals(key, th.nvars, op.arg1_offset)
        probe += products.literals(key, th.nvars, op.arg2_offset)
        probe += e.arg_literals(extra, op.result_offset)
        yield probe, hyp, f"copies({label})"


def sums(c, th, decisions):
    for page, name in PAGES.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample." + name):
            raise ValueError("unexpected theorem linkage", page)
    split, right, simple = inputs(th, decisions)
    partners = [r for r in ends.models() if r[1] and r[0]["ultraconnected"]]
    with OperatorEngine(c, th, only={"product", "sum"}) as e:
        grouped = defaultdict(list)
        for x, extra, alg, w in bases(e, split, simple):
            grouped[tuple(sorted(x.items()))].append((extra, alg, w))
        out = finish(e, th, final_edges(e, right, grouped, partners))
        out.update(finish(e, th, double_edges(e, th, out)))
        return out

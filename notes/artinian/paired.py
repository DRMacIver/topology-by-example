"""Two-sheeted interval spaces, with long initial chains at both minima."""

from collections import defaultdict

from topology_by_example.profile_dag import OperatorEngine, decode_profile

import chains
import marked
import products
from ends import ABELIAN, CLOSED, FINITE, HFPP, PSEUDO, STAB

PAGES = {
    "artinian-paired-intervals": "PairedInterval.properties",
    "artinian-minimal-chains": "MinChains.properties",
    "artinian-paired-intervals-initial-chains": "MinChains.interval_properties",
    "product-action-chain-retraction": "RigidChainProduct.action_of_bounds",
    "product-countable-closed-subsets": "RigidChainProduct.countable_closed_iff",
    "product-parallel-initial-chains": "InitialChains.preserves",
    "product-parallel-chain-actions": "InitialChains.actions",
    "product-nonpseudonormal-factor": "ProductSeparation.pseudonormal_iff",
    "ordinal-lower-topology-sizes-and-covers": "LowerOrdinal.properties",
    "ordinal-lower-closed-tails": "LowerOrdinal.closed_tests",
    "ordinal-lower-countable-sum": "LowerOrdinal.countable_sum_initial",
}


def ordinals(k):
    """Code, locally countable, Lindelöf, all nonempty closed sets uncountable."""
    if k.countable:
        yield "omega", True, True, False
    if k.aleph_one:
        yield "omega1", True, False, True
    yield "plus-omega", k.countable, True, False
    if not k.countable:
        yield "times-omega", False, True, True
        yield "plus-omega1", False, False, True


def models():
    """I(a), I(ω) × a, or I(a) × ω, with the chains added last."""
    for k in chains.CELLS:
        if k.finite is not None:
            continue
        for a, lc, lind, large in ordinals(k):
            # I(a) has the same covers and the same closed-set test as a.
            # The diagonal exchange is the only nonidentity homeomorphism.
            facts = {
                **k.facts(), "artinian": True, "t0": True, "ultraconnected": True,
                "locally-finite": a == "omega", "locally-countable": lc,
                "coherent": a == "omega", "compact": False, "countably-compact": not lind,
                "lindelof": lind, CLOSED: False, "has-cut-point": False, HFPP: False,
                STAB: False, FINITE: True, ABELIAN: True,
            }
            yield facts, large, marked.guard(k), f"pair({k.name},{a},intervals)"
            if a != "omega":
                # The ordinal fails local finiteness, unlike I(ω).
                base = {**facts, "coherent": True, "countably-compact": False}
                yield base, large, marked.guard(k), f"pair({k.name},{a},second)"
            if not lind:
                # I(a) is countably compact, unlike ω.
                base = {**facts, "countably-compact": False}
                yield base, large, marked.guard(k), f"pair({k.name},{a},first)"


def conclusions(x, large):
    """The second factor is nonrigid with finite abelian group acting freely."""
    result = {
        FINITE: True, STAB: x[STAB] or not x["connected"], PSEUDO: x[PSEUDO] or large,
    }
    if x["connected"] or x["rigid"]:
        result[ABELIAN] = x[ABELIAN]
    return result


def paired(c, th, decisions, seeds=None):
    """Over a finite base X, use chains of length |X| + 2 at both minima."""
    for page, decl in PAGES.items():
        t = c.theorems[page]
        if (t.kind != "general" or t.status != "lean" or t.axioms
                or t.lean != "TopologyByExample." + decl):
            raise ValueError("unexpected theorem linkage", page)
    mask = sum(1 << (th.var[p] - 1) for p in ("t0", "finite"))
    group = defaultdict(list)
    for key, (hyp, witness) in decisions.items():
        if key & mask != mask:
            continue
        x = decode_profile(key, th.all_props)
        if x["empty-space-property"]:
            continue
        assert hyp == "zfc" and x[FINITE]
        group[tuple(x[p] for p in (PSEUDO, "connected", "rigid", STAB, ABELIAN))].append(
            (key, witness))
    out = products.Decisions(th)
    partners = list(models())
    with OperatorEngine(c, th, only={"product"}) as e:
        op = e.operators["product"]
        plan = e.slice_plan(th.all_props, ("artinian", "t0", "~finite"))
        for left in group.values():
            x = decode_profile(left[0][0], th.all_props)
            right = [e.arg_literals(y, op.arg2_offset) +
                     e.arg_literals(conclusions(x, large), op.result_offset)
                     for y, large, _, _ in partners]
            inputs = [products.literals(key, th.nvars, op.arg1_offset) for key, _ in left]
            matrix = e.evaluate_edge_literals_matrix_indexed("product", inputs, right, plan)
            for (key, wx), outputs in zip(left, matrix, strict=True):
                for (_, large, hyp, wy), z in zip(partners, outputs, strict=True):
                    if z is None:
                        continue
                    witness = f"product({wx},{wy})"
                    if seeds is not None and out.needed(z) == hyp:
                        seeds.setdefault((z, large), (hyp, witness))
                    if z not in decisions and z not in out.complete:
                        out.offer(z, witness, hyp)
    return out.complete

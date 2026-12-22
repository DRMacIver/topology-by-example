"""Artinian spaces built from an initial chain, finite levels and ordinal tails."""

from collections import defaultdict
from itertools import product

from topology_by_example.profile_dag import OperatorEngine, decode_profile

import chains
import marked
import products

ABELIAN = "abelian-homeomorphism-group"
FINITE = "finite-homeomorphism-group"
TORSION = "torsion-homeomorphism-group"
HFPP = "homeomorphism-fixed-point-property"
STAB = "nontrivial-point-stabilizers"
CWH = "collectionwise-hausdorff"
PSEUDO = "pseudonormal"
CLOSED = "has-closed-point"
DIM = "dim-at-most-one"

DEPENDENCIES = {
    "artinian-countable-level-actions": "Levels.realize",
    "artinian-ordinal-sum-properties": "ArtinianEnds.End.properties",
    "ordinal-lower-topology-sizes-and-covers": "LowerOrdinal.properties",
    "ordinal-lower-closed-tails": "LowerOrdinal.closed_tests",
    "ordinal-lower-countable-sum": "LowerOrdinal.countable_sum_initial",
    "artinian-ordinal-grid": "LowerOrdinal.grid_properties",
    "artinian-split-end-collectionwise": "ArtinianEnds.End.split_collectionwise",
    "artinian-split-end-dimension": "ArtinianEnds.End.split_dimension",
    "artinian-split-end-fixed-point": "ArtinianEnds.End.split_not_fixed",
    "artinian-split-end-pseudonormal": "ArtinianEnds.End.split_not_pseudo",
    "sum-smaller-rigid-summand": "HomeoGroups.sum_actions_of_smaller",
    "product-initial-chain-actions": "InitialChain.actions",
    "product-collectionwise-hausdorff-closed-point-test": "ProductSeparation.collectionwise_iff",
    "product-nonpseudonormal-factor": "ProductSeparation.pseudonormal_iff",
}

# name, compact, countably compact, Lindelöf, closed point, ultraconnected,
# every nonempty closed subset uncountable, uncountable, locally countable.
TAILS = (
    ("point", True, True, True, True, True, False, False, True),
    ("omega-point", False, False, True, True, False, False, False, True),
    ("omega1-point", False, True, False, True, False, False, True, True),
    ("grid-point", False, False, False, True, False, False, True, True),
    ("omega", False, False, True, False, True, False, False, True),
    ("omega1-omega", False, False, False, False, False, False, True, True),
    ("omega1", False, True, False, False, True, True, True, True),
    ("times-omega", False, False, True, False, True, True, True, False),
    ("grid", False, False, False, False, True, True, True, True),
)


def tails():
    """Use a rigid countable chain or an infinite group on countably many levels."""
    for k in chains.CELLS:
        if k.finite is not None:
            continue
        if k.countable:
            for point in (False, True):
                yield k, "local-point" if point else "local", True, True, True, (
                    False, False, True, point, not point, False)
        yield k, "fork", False, k.countable, False, (True, True, True, True, False, False)
        for name, compact, cc, lind, point, ultra, large, unc, lc in TAILS:
            if k.countable and unc:
                continue
            for coherent in (False, True):
                signs = compact, cc, lind, point, ultra, large
                if k.countable or (k.aleph_one and unc and lc):
                    yield k, name, False, True, coherent, signs
                if not k.countable:
                    yield k, name, False, False, coherent, signs


def models():
    for k, name, lf, lc, coh, signs in tails():
        compact, cc, lind, point, ultra, large = signs
        for rigid, a, t in [(True, True, True), *((False, a, t) for a, t in
                                                product((False, True), repeat=2))]:
            facts = {
                **k.facts(), "artinian": True, "t0": True, "has-generic-point": True,
                "locally-finite": lf, "locally-countable": lc, "coherent": coh,
                "compact": compact, "countably-compact": cc, "lindelof": lind,
                CLOSED: point, "ultraconnected": ultra, "rigid": rigid,
                CWH: name != "fork", DIM: True, PSEUDO: ultra,
                FINITE: rigid, ABELIAN: a, TORSION: t, HFPP: True,
            }
            if name == "fork":
                facts["fixed-point-property"] = False
            group = "R" if rigid else f"{int(a)}{int(t)}"
            label = f"end({k.name},{group},{int(lc)},{int(coh)},{name})"
            yield facts, large, marked.guard(k), label


def conclusions(x, y, large):
    """Consequences for X × Y, with Y starting with a chain of length |X|+2."""
    result = {}
    if not x[PSEUDO]:
        result[PSEUDO] = large
    if not x[CWH]:
        result[CWH] = not y[CLOSED]
    if y["rigid"]:
        result[FINITE] = True
        result["rigid"] = x["rigid"]
        result[STAB] = x[STAB]
    if x[HFPP]:
        result[HFPP] = True
    if y[TORSION]:
        result[TORSION] = True
    if x[ABELIAN] and y[ABELIAN] and (x["connected"] or x["rigid"] or y["rigid"]):
        result[ABELIAN] = True
    return result


def end_products(c, th, decisions, seeds=None):
    """Use each checked ordinal sum with all finite nontrivial T₀ inputs."""
    for page, decl in DEPENDENCIES.items():
        t = c.theorems[page]
        if (t.kind != "general" or t.status != "lean" or t.axioms
                or t.lean != "TopologyByExample." + decl):
            raise ValueError("unexpected theorem linkage", page)
    mask = sum(1 << (th.var[p] - 1) for p in ("t0", "finite"))
    group = defaultdict(list)
    for key, (hyp, witness) in sorted(decisions.items()):
        if key & mask != mask:
            continue
        x = decode_profile(key, th.all_props)
        if x["subsingleton"]:
            continue
        assert hyp == "zfc" and x[FINITE] and x[TORSION]
        sig = tuple(x[p] for p in (PSEUDO, CWH, "rigid", STAB, HFPP, ABELIAN, "connected",
                                    "discrete"))
        group[sig].append((key, witness))
    partners = list(models())
    out = products.Decisions(th)
    with OperatorEngine(c, th, only={"product"}) as e:
        op = e.operators["product"]
        plan = e.slice_plan(th.all_props, ("artinian", "t0", "~finite"))
        for left in group.values():
            x = decode_profile(left[0][0], th.all_props)
            right = [e.arg_literals(y, op.arg2_offset) +
                     e.arg_literals(conclusions(x, y, large), op.result_offset)
                     for y, large, _, _ in partners]
            inputs = [products.literals(key, th.nvars, op.arg1_offset) for key, _ in left]
            matrix = e.evaluate_edge_literals_matrix_indexed("product", inputs, right, plan)
            for (_, wx), outputs in zip(left, matrix, strict=True):
                for (y, large, hyp, wy), z in zip(partners, outputs, strict=True):
                    if z is None:
                        continue
                    if seeds is not None:
                        sig = (z, x["discrete"], y[CLOSED], y["ultraconnected"], large)
                        if sig not in seeds and out.needed(z) == hyp:
                            seeds[sig] = hyp, f"product({wx},{wy})"
                    if z not in decisions and z not in out.complete:
                        out.offer(z, f"product({wx},{wy})", hyp)
    return out.complete

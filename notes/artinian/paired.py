"""Two-sheeted interval spaces, with long initial chains at both minima."""

from collections import defaultdict
from itertools import product

from topology_by_example.profile_dag import OperatorEngine, decode_profile

import attachments
import chains
import marked
import products
from ends import ABELIAN, CLOSED, CWH, DIM, FINITE, HFPP, PSEUDO, STAB, TORSION

PAGES = {
    "artinian-paired-intervals": "PairedInterval.properties",
    "artinian-minimal-chains": "MinChains.properties",
    "artinian-paired-intervals-initial-chains": "MinChains.interval_properties",
    "artinian-rotating-level-actions": "MinChains.local_levels",
    "artinian-rotating-levels-paired-intervals": "MinChains.levelled_properties",
    "artinian-terminal-arms-several-minima": "MultiMarks.terminal_extension",
    "artinian-unbounded-arms-several-minima": "MultiMarks.branch_choice",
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


def intervals():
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
                STAB: False, FINITE: True, ABELIAN: True, TORSION: True,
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


def models():
    """Use the free involution, or add levels with a prescribed infinite group."""
    for y, large, hyp, label in intervals():
        yield y, large, hyp, label
        for a, t in product((False, True), repeat=2):
            z = {**y, STAB: True, FINITE: False, ABELIAN: a, TORSION: t}
            yield z, large, hyp, f"levels({label},{int(a)},{int(t)})"


def conclusions(x, y, large):
    """Act on vertical lines. The first factor has a finite group."""
    result = {
        FINITE: y[FINITE], TORSION: y[TORSION],
        STAB: x[STAB] or y[STAB] or not x["connected"], PSEUDO: x[PSEUDO] or large,
    }
    if x["connected"] or x["rigid"] or not y[ABELIAN]:
        result[ABELIAN] = x[ABELIAN] and y[ABELIAN]
    return result


def paired(c, th, decisions, seeds=None):
    """Over a finite base X, use chains of length |X| + 2 at both minima."""
    fields = (PSEUDO, "connected", "rigid", STAB, ABELIAN)
    return multiply(c, th, decisions, PAGES, list(models()), fields, conclusions, seeds)


def multiply(c, th, decisions, pages, partners, fields, facts, seeds=None):
    """Apply products in batches, grouping by the first-factor signs needed by facts."""
    for page, decl in pages.items():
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
        group[tuple(x[p] for p in fields)].append((key, witness))
    out = products.Decisions(th)
    with OperatorEngine(c, th, only={"product"}) as e:
        op = e.operators["product"]
        plan = e.slice_plan(th.all_props, ("artinian", "t0", "~finite"))
        for left in group.values():
            x = decode_profile(left[0][0], th.all_props)
            right = [e.arg_literals(y, op.arg2_offset) +
                     e.arg_literals(facts(x, y, large), op.result_offset)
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


def applications(th, seeds):
    """Add terminal arms or unbounded branches at all minimal points."""
    bits = {p: 1 << (th.var[p] - 1) for p in (*attachments.PRESERVED, DIM)}
    mask = sum(bits.values())
    seen = set()
    for (key, large), (hyp, witness) in seeds.items():
        sig = key & mask, large, hyp
        if sig in seen:
            continue
        seen.add(sig)
        w = {p: bool(key & v) for p, v in bits.items()}
        assert not w[HFPP]
        fixed = {**w, CWH: True, attachments.ED: False, "normal": False}
        for cut in ((False, True) if w["connected"] else (False,)):
            f = {**fixed, CLOSED: True, attachments.CUT: cut, PSEUDO: False}
            yield f, hyp, f"terminal({witness},{int(cut)})"
        if w["connected"]:
            for pseudo in (False, True):
                if (pseudo and not large) or (not pseudo and w["countably-compact"]):
                    continue
                f = {**fixed, CLOSED: False, attachments.CUT: True, PSEUDO: pseudo}
                yield f, hyp, f"unbounded({witness},{int(pseudo)})"


def extend(c, th, decisions):
    seeds = {}
    out = paired(c, th, decisions, seeds)
    for extra in (attachments.close(th, applications(th, seeds)),
                  attachments.forks(c, th, seeds, paired=True)):
        for key, value in extra.items():
            assert out.setdefault(key, value)[0] == value[0]
    return out

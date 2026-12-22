"""Attach short chains to a product with a long initial chain."""

from itertools import batched

from pysat.solvers import Solver

import chains
import products
from ends import ABELIAN, CWH, CLOSED, DIM, FINITE, HFPP, PSEUDO, STAB, TORSION

ED = "extremally-disconnected"
CUT = "has-cut-point"
PRESERVED = (
    *chains.SIZE, "artinian", "t0", "locally-finite", "locally-countable", "coherent",
    "compact", "countably-compact", "lindelof", "connected", "path-connected",
    "simply-connected", "aspherical", "weakly-contractible", "abelian-fundamental-group",
    "finite-fundamental-group", "torsion-free-fundamental-group", "acyclic",
    "rationally-acyclic", "trivial-first-homology", "torsion-free-homology",
    "euler-characteristic-zero", "contractible", "pointed-contractions", "h-space",
    "fixed-point-property", "rigid", STAB, HFPP, FINITE, "countable-homeomorphism-group",
    ABELIAN, TORSION,
)


def consequences(w, discrete, closed, ultra, cut):
    """Signs given simultaneously by ChainAttachment.product_extension."""
    assert not closed or cut
    return {
        **{p: w[p] for p in PRESERVED},
        CLOSED: True,
        CUT: w["connected"] and cut,
        CWH: not closed or w[CWH],
        PSEUDO: closed and w[PSEUDO],
        DIM: w[DIM] and (closed or ultra),
        "normal": closed and w["normal"],
        ED: discrete and not closed,
    }


def applications(th, seeds):
    """Retain one actual pair F,Y for each input to the extension theorem."""
    bits = {p: 1 << (th.var[p] - 1) for p in (*PRESERVED, CWH, PSEUDO, DIM, "normal")}
    mask = sum(bits.values())
    seen = set()
    for (key, discrete, closed, ultra, _), (hyp, witness) in seeds.items():
        sig = key & mask, discrete, closed, ultra, hyp
        if sig in seen:
            continue
        seen.add(sig)
        w = {p: bool(key & v) for p, v in bits.items()}
        for cut in ((False, True) if w["connected"] and not closed else (True,)):
            f = consequences(w, discrete, closed, ultra, cut)
            yield f, hyp, f"attach({witness},{int(cut)})"


def branch_applications(th, seeds):
    """Use branches without last points, retaining a cut point."""
    bits = {p: 1 << (th.var[p] - 1) for p in (*PRESERVED, DIM)}
    mask = sum(bits.values())
    seen = set()
    for (key, _, closed, ultra, large), (hyp, witness) in seeds.items():
        if closed or not key & bits["connected"]:
            continue
        sig = key & mask, ultra, large, hyp
        if sig in seen:
            continue
        seen.add(sig)
        w = {p: bool(key & v) for p, v in bits.items()}
        for pseudo in (False, True):
            if (pseudo and not large) or (not pseudo and w["countably-compact"]):
                continue
            f = {**w, CLOSED: False, CUT: True, CWH: True, ED: False, "normal": False,
                 DIM: w[DIM] and ultra, PSEUDO: pseudo}
            yield f, hyp, f"branch({witness},{int(pseudo)})"


def close(th, applications):
    """Propagate proved signs. Use a SAT uniqueness test on incomplete results."""
    try:
        from topology_by_example._query import UnitPropagator
        matrix = getattr(UnitPropagator(th.zfc_clauses), "edge_bits_matrix_indexed", None)
    except ImportError:
        matrix = None
    out = products.Decisions(th)
    targets = list(range(1, th.nvars + 1))
    units = [c[0] for c in th.zfc_clauses if len(c) == 1]
    with Solver(name="g4", bootstrap_with=th.zfc_clauses) as sat:
        for batch in batched(applications, 2048):
            probes = [units + [th.lit(p, b) for p, b in f.items()] for f, _, _ in batch]
            results = (matrix([], probes, [[]], 0, [], targets) if matrix is not None
                       else [(None,)] * len(batch))
            for (_, hyp, w), probe, (z,) in zip(batch, probes, results, strict=True):
                if z is None:
                    if not sat.solve(assumptions=probe):
                        raise ValueError("inconsistent construction", w, sat.get_core())
                    row = sat.get_model()[:th.nvars]
                    flag = sat.nof_vars() + 1
                    sat.add_clause([-flag, *(-i for i in row)])
                    other = sat.solve(assumptions=[*probe, flag])
                    sat.add_clause([-flag])
                    if other:
                        continue
                    z = sum(1 << i for i, b in enumerate(row) if b > 0)
                out.offer(z, w, hyp)
    return out.complete


def extensions(c, th, seeds):
    t = c.theorems["artinian-product-closed-cut-points"]
    if (t.kind != "general" or t.status != "lean" or t.axioms
            or t.lean != "TopologyByExample.ChainAttachment.product_extension"):
        raise ValueError("unexpected theorem linkage", t.lean)
    return close(th, applications(th, seeds))


def branches(c, th, seeds):
    t = c.theorems["artinian-cut-point-pseudonormal-choice"]
    if (t.kind != "general" or t.status != "lean" or t.axioms
            or t.lean != "TopologyByExample.Branches.product_choice"):
        raise ValueError("unexpected theorem linkage", t.lean)
    return close(th, branch_applications(th, seeds))


def forks(c, th, seeds, *, paired=False):
    """Place two closed tips at each mark, with an optional intervening cut point."""
    for page, decl in (("artinian-product-two-stage-chains", "properties"),
                       ("artinian-disconnected-two-stage-chains", "disconnected")):
        t = c.theorems[page]
        if (t.kind != "general" or t.status != "lean" or t.axioms
                or t.lean != "TopologyByExample.ForkArms." + decl):
            raise ValueError("unexpected theorem linkage", t.lean)
    bits = {p: 1 << (th.var[p] - 1) for p in (*PRESERVED, DIM)}
    mask = sum(bits.values())

    def inputs():
        seen = set()
        for (key, *tail), (hyp, witness) in seeds.items():
            if paired:
                assert len(tail) == 1
                ultra = True
            else:
                _, closed, ultra, _ = tail
                if closed or (not ultra and key & bits["connected"]):
                    continue
            sig = key & mask, ultra, hyp
            if sig in seen:
                continue
            seen.add(sig)
            w = {p: bool(key & v) for p, v in bits.items()}
            # In the disconnected case a single arm length suffices.
            # All unpaired factors have a generic point, so the stronger
            # dimension test applies even when they fail ultraconnectedness.
            for m in ((0, 1) if w["connected"] else (0,)):
                f = {**w, CLOSED: True, CWH: False, PSEUDO: False, ED: False, "normal": False,
                     DIM: w[DIM] and ultra, CUT: w["connected"] and m == 0}
                yield f, hyp, f"forkarms({witness},{m})"

    return close(th, inputs())

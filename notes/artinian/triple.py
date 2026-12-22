"""Choose a pair of closed points to retain and a third one to omit."""

from itertools import product

from topology_by_example.profile_dag import OperatorEngine, decode_profile

import attachments
import chains
import products
import generic
from attachments import ED, CUT
from ends import ABELIAN, CLOSED, CWH, DIM, FINITE, HFPP, PSEUDO, STAB, TORSION
from marked import guard, solve_quotients
from marked_sparse import sparse_facts
from marked_infinite import BY_SIG, SIZES, large_facts, collect


def initial(th, decisions):
    """Add a spur over each closed point, then extend the minima to chains."""
    keep = (*attachments.PRESERVED, DIM)
    bits = {p: 1 << (th.var[p] - 1) for p in keep}
    mask = sum(bits.values())
    required = sum(1 << (th.var[p] - 1) for p in ("t0", "artinian", "compact", "connected", ABELIAN))
    forbid = sum(1 << (th.var[p] - 1) for p in ("finite", CWH))
    seen = set()
    for key, (hyp, w) in decisions.items():
        if key & required != required or key & forbid:
            continue
        sig = (key & mask, hyp)
        if sig in seen:
            continue
        seen.add(sig)
        y = {p: bool(key & bit) for p, bit in bits.items()}
        y.update({ED: False, CLOSED: True, CWH: False, PSEUDO: False, "normal": False})
        yield y, hyp, w


def triples(c, th, decisions):
    """Take the product with the three-element chain to remove all cut points."""
    (left,) = [key for key, (_, w) in decisions.items() if w == "chain(ordinal,3,-,-,-)"]
    x = decode_profile(left, th.all_props)
    assert all(
        x[p]
        for p in (
            "rigid",
            "connected",
            "has-generic-point",
            "has-focal-point",
            "at-least-three-points",
            "finite",
            "t0",
            "alexandrov",
            CLOSED,
            FINITE,
            ABELIAN,
            TORSION,
            HFPP,
        )
    )
    assert not x[STAB]
    out = {}
    with OperatorEngine(c, th, only={"product"}) as e:
        op = e.operators["product"]
        plan = e.slice_plan(th.all_props, ("artinian", "t0", "~finite"))
        arg = [products.literals(left, th.nvars, op.arg1_offset)]
        info = list(initial(th, decisions))
        right = []
        for y, _, _ in info:
            # InitialChains.actions gives the forward directions and
            # reflects the stabilizer test. Ordinary product transfers
            # supply the reverse implications for nonempty factors.
            z = {p: True for p in ("rigid", ABELIAN, FINITE, TORSION, HFPP) if y[p]}
            if not y[STAB]:
                z[STAB] = False
            right.append(e.arg_literals(y, op.arg2_offset) + e.arg_literals(z, op.result_offset))
        (matrix,) = e.evaluate_edge_literals_matrix_indexed("product", arg, right, plan)
        for (y, hyp, w), key in zip(info, matrix, strict=True):
            if key is None:
                continue
            r = decode_profile(key, th.all_props)
            assert r[ABELIAN] and not r[CUT] and r[CLOSED] and not r[CWH]
            out.setdefault(key, (hyp, f"triple({w})"))

    def caps():
        for key, (hyp, w) in out.items():
            r = decode_profile(key, th.all_props)
            f = {p: r[p] for p in (*attachments.PRESERVED, DIM, CLOSED, CWH, PSEUDO, "normal")}
            yield {**f, ED: False, CUT: True}, hyp, f"cap({w})"

    add = attachments.close(th, caps())
    out.update(add)
    # In these arms every point is controlled. A generic point and
    # dimension exceeding one give the triple. Any cut is isolated.
    for key, record in generic.generic(c, th, decisions).items():
        r = decode_profile(key, th.all_props)
        if r["compact"] and not r[DIM] and r[ABELIAN]:
            out[key] = record
    return out


def common(r, a):
    return {
        CLOSED: True,
        CWH: False,
        PSEUDO: False,
        "has-isolated-point": a,
        "van-douwen-d-space": False,
        HFPP: True,
        CUT: r[CUT],
        STAB: True,
    }


def small(th, bases):
    for key, (hyp, w) in bases.items():
        r = decode_profile(key, th.all_props)
        k = SIZES[BY_SIG[tuple(r[p] for p in chains.SIZE)]]
        if guard(k) != hyp:
            continue
        for a, n in product((False, True), (2, 3)):
            if not a and r[generic.GENERIC] and r[CUT]:
                continue
            f = {**sparse_facts(r, k, n), **common(r, a), FINITE: r[FINITE], TORSION: r[TORSION]}
            yield key, k, f, f"partial({w},{int(a)},{n})"
        if r["rigid"]:
            yield key, k, {**sparse_facts(r, k, 2), **common(r, True), STAB: False}, f"omit({w})"


def large(c, th, bases, case):
    for key, (hyp, w) in bases.items():
        if case is not None and hyp != case:
            continue
        r = decode_profile(key, th.all_props)
        if not r["rigid"]:
            continue
        lo = BY_SIG[tuple(r[p] for p in chains.SIZE)]
        for j in ([0] if lo else []) + list(range(lo, len(SIZES))):
            k, total = SIZES[j], SIZES[max(lo, j)]
            if case is None:
                if hyp not in products.hypotheses(guard(total)):
                    continue
            elif total.c_cmp <= 0:
                continue
            for a, paths in [(True, False), (False, False)] + ([(False, True)] if k.c_cmp >= 0 else []):
                if not a and r[generic.GENERIC] and r[CUT]:
                    continue
                f = {
                    **large_facts(r, total, k),
                    **common(r, a),
                    "locally-injectively-path-connected": paths,
                }
                yield key, total, f, f"part-large({w},{k.name},{int(a)},{int(paths)})"


def triple(c, th, decisions):
    """Retain a conflicting closed pair while omitting a third closed point."""
    ns = "MarkedFibres.InfiniteBase."
    links = {
        "closed-triple-attachment": "ClosedTriple.attachment",
        "closed-triple-product": "ClosedTriple.prod",
        "compact-generic-closed-triple": "ClosedTriple.of_dimension",
        "artinian-isolated-cut-beside-closed-point": "ChainAttachment.isolated_spurs",
        "artinian-removing-isolated-cuts": "MinChains.suppression",
        "product-parallel-initial-chains": "InitialChains.preserves",
        "product-parallel-chain-actions": "InitialChains.actions",
        "generic-focal-middle": ns + "middle_of_three",
        "product-rigid-lines-control": ns + "controlled_of_rigid_lines",
        "artinian-chains-below-all-closed-points": "ChainAttachment.all_closed_cuts",
        "indiscrete-fibres-finite-closed-triple": ns + "finite_triple",
        "indiscrete-fibres-single-closed-triple": ns + "double_third",
        "indiscrete-fibres-large-closed-triple": ns + "large_triple",
    }
    for page, name in links.items():
        t = c.theorems[page]
        if (
            t.status != "lean"
            or t.kind != "general"
            or t.axioms
            or t.lean != "TopologyByExample." + name
        ):
            raise ValueError("unexpected theorem linkage", page)
    base = triples(c, th, decisions)
    out = solve_quotients(c, th, small(th, base))
    out.update(collect(c, th, base, large))
    return out

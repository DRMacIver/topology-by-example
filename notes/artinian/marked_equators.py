"""Rigid equators with a pair of interchangeable cofinal arms."""

from topology_by_example import catalogue
from topology_by_example.finite_profiles import COORDINATES
from topology_by_example.profile_dag import OperatorEngine, decode_profile

import attachments
import chains
import ends
import generic
import poles
from ends import ABELIAN, CLOSED, CWH, DIM, FINITE, HFPP, PSEUDO, STAB, TORSION
from finite import apply
from marked import guard, solve_quotients
from marked_infinite import BY_SIG, SIZES
from marked_motion import sizes

MODULE = "TopologyByExample.Slices.FiniteT0.ArtinianFreePoleSource"


def check(selected):
    """Check each equator at its exact homotopy, homology and pointed signs."""
    checks = []
    for term, w, p in selected:
        target = apply(poles.PREFIX + "Equators", str(w), str(p).lower())
        checks.append(catalogue.claim(
            f"artinian/equators/{w}/{int(p)}", [], target,
            f"by apply {poles.PREFIX}freeWord {term}; decide +kernel",
        ))
    catalogue.run_checks(checks, [MODULE])


def arms(c, th):
    """Covering tests come from the disjoint sum of the two arms."""
    with OperatorEngine(c, th, only={"sum"}) as e:
        op = e.operators["sum"]
        plan = e.slice_plan(generic.COVERS)
        for t, large, h, name in ends.models():
            if not (t["rigid"] and t["ultraconnected"] and large):
                continue
            assert t["artinian"] and t["t0"] and t[generic.GENERIC]
            assert not t[CLOSED] and not t["countable"]
            probe = e.arg_literals(t, op.arg1_offset) + e.arg_literals(t, op.arg2_offset)
            z = e.evaluate_edge_literals("sum", probe, plan)
            if z is None:
                raise ValueError("incomplete sum of arms", name)
            r = decode_profile(z, generic.COVERS)
            lo = BY_SIG[tuple(t[p] for p in chains.SIZE)]
            assert guard(SIZES[lo]) == h and not r["compact"]
            yield r, lo, h, name


def applications(c, th, selected):
    for r, lo, hyp, name in arms(c, th):
        for _, w, p in selected:
            a = {
                **SIZES[lo].facts(), **r, "t0": True, "artinian": True,
                CLOSED: False, PSEUDO: True, attachments.ED: False,
                DIM: True, "connected": True, "pointed-contractions": p,
                "contractible": bool(w & (1 << 21)),
                **{COORDINATES[i]: bool(w & (1 << i)) for i in range(21, 32)},
            }
            key = tuple(th.lit(q, b) for q, b in a.items())
            for ab in (True, False):
                for k, total, card in sizes(lo, ab, None, hyp):
                    for opened, cut in ((False, False), (True, True), (True, False)):
                        facts = {
                            **card, "artinian": True, "t0": False, "finitely-many-open-sets": False,
                            "second-countable": False, "weight-at-most-c": SIZES[lo].c_cmp <= 0,
                            "locally-countable": k.countable and r["locally-countable"],
                            "locally-finite": bool(k.finite) and r["locally-finite"],
                            "locally-injectively-path-connected": k.c_cmp >= 0 and not opened,
                            "has-isolated-point": opened, attachments.CUT: cut,
                            CLOSED: False, CWH: True, PSEUDO: True,
                            HFPP: False, STAB: True, ABELIAN: ab, TORSION: bool(k.finite),
                            FINITE: bool(k.finite),
                        }
                        label = f"equator({w},{int(p)},{name},{k.name},{int(opened)},{int(cut)})"
                        yield key, total, facts, label


def marked_equators(c, th, *, proofs=False):
    pages = {
        **ends.DEPENDENCIES,
        "artinian-moving-equators": "ArtinianEnds.End.FreePoles.models",
        "finite-rigid-equator-signatures": "FinitePoset.Extended.Poles.freeWord",
        "infinite-moving-marked-indiscrete-fibres": "MarkedFibres.Moving.Marks.realize",
    }
    for page, name in pages.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample." + name):
            raise ValueError("unexpected theorem linkage", page)
    selected = list(poles.singles())
    if proofs:
        check(selected)
    return solve_quotients(c, th, applications(c, th, selected))

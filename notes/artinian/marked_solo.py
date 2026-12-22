"""Move points on a single branch and omit all endpoints."""

from topology_by_example.profile_dag import decode_profile

import attachments
import chains
import ends
import paired
from ends import ABELIAN, CLOSED, CWH, FINITE, HFPP, PSEUDO, STAB, TORSION
from marked import guard, solve_quotients
from marked_infinite import BY_SIG, SIZES
from marked_twins import ALGEBRAIC, COVERS


def single_tails():
    """Use a free exchange or nonperiodic rotating levels and a rigid tail."""
    yield from paired.intervals()
    for t, large, h, label in ends.models():
        if (not t[TORSION] and t[ABELIAN] and t["ultraconnected"] and not t[CLOSED]):
            yield t, large, h, label


def applications(c, th, decisions):
    tails = list(single_tails())
    required = ("finite", "t0", "rigid", "connected")
    include = sum(1 << (th.var[p] - 1) for p in required)
    mask = sum(1 << (th.var[p] - 1) for p in (*ALGEBRAIC, "subsingleton"))
    forbid = 1 << (th.var["empty-space-property"] - 1)
    seen = set()
    for key, (hyp, name) in decisions.items():
        if key & include != include or key & forbid or key & mask in seen:
            continue
        seen.add(key & mask)
        x = decode_profile(key, th.all_props)
        assert hyp == "zfc" and x[CLOSED]
        for t, _, h, label in tails:
            k = SIZES[BY_SIG[tuple(t[p] for p in chains.SIZE)]]
            assert guard(k) == h and t[FINITE] == t[TORSION]
            assert not t[FINITE] or not t[HFPP]
            r = {
                **k.facts(), **{p: x[p] for p in ALGEBRAIC}, **{p: t[p] for p in COVERS},
                "t0": True, "artinian": True, CLOSED: True, PSEUDO: False,
                "locally-finite": t["locally-finite"],
            }
            if x["subsingleton"]:
                r["has-generic-point"] = True
            else:
                r[attachments.ED] = False
            orig = tuple(th.lit(p, b) for p, b in r.items())
            for n in (2, 3):
                facts = {
                    **k.facts(), "t0": False, "artinian": True, "finitely-many-open-sets": False,
                    "second-countable": k.countable, "weight-at-most-c": k.c_cmp <= 0,
                    "locally-countable": r["locally-countable"],
                    "locally-finite": r["locally-finite"],
                    "locally-injectively-path-connected": False, "has-isolated-point": False,
                    CLOSED: False, CWH: True, PSEUDO: False, "van-douwen-d-space": False,
                    HFPP: False, STAB: True, ABELIAN: n == 2, TORSION: t[TORSION],
                    FINITE: t[FINITE], attachments.CUT: False,
                }
                yield orig, k, facts, f"single-motion({name},{label},{n})"


def marked_solo(c, th, decisions):
    pages = {
        **ends.DEPENDENCIES,
        **paired.PAGES,
        "artinian-single-moving-branch": "Branches.solo_tests",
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

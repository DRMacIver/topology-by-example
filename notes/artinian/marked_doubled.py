"""Double all closed endpoints so their fibres still obstruct pseudonormality."""

from topology_by_example.profile_dag import OperatorEngine, decode_profile

import attachments
import chains
import marked_caps
from ends import CLOSED, CWH, HFPP, PSEUDO
from marked import KQ, guard
from marked_infinite import BY_SIG, SIZES, collect, large_facts
from products import hypotheses


def sources(c, th, decisions):
    """Use spaces with no cuts, generic arms with a cut, and isolated spurs."""
    n = th.nvars
    with OperatorEngine(c, th, only={KQ}) as engine:
        cnf = engine.operators[KQ].clauses
        mask = sum(1 << j for j in {abs(i) - n - 1 for cl in cnf if any(abs(l) <= n for l in cl)
                                     for i in cl if abs(i) > n})
    extra = (*chains.SIZE, "locally-countable", HFPP, attachments.CUT)
    mask |= sum(1 << (th.var[p] - 1) for p in set(extra))
    must = sum(1 << (th.var[p] - 1) for p in ("t0", "connected", "artinian", CLOSED))
    never = sum(1 << (th.var[p] - 1) for p in (CWH, "finite"))
    cut = 1 << (th.var[attachments.CUT] - 1)
    seen = set()
    spurs = attachments.close(th, marked_caps.applications(th, decisions, False))
    for src, spur in ((decisions, False), (spurs, True)):
        for key, (hyp, w) in src.items():
            if key & must != must or key & never:
                continue
            if key & cut and not spur and not w.startswith("arms("):
                continue
            state = key & mask, hyp
            if state in seen:
                continue
            seen.add(state)
            r = decode_profile(key, th.all_props)
            lo = BY_SIG[tuple(r[p] for p in chains.SIZE)]
            yield key, hyp, w, r, lo


def applications(c, th, bases, case):
    for key, hyp, w, r, lo in bases:
        if case is not None and hyp != case:
            continue
        for j in ([0] if lo else []) + list(range(lo, len(SIZES))):
            k, total = SIZES[j], SIZES[max(lo, j)]
            if case is None:
                if hyp not in hypotheses(guard(total)):
                    continue
            elif total.c_cmp <= 0:
                continue
            facts = {
                **large_facts(r, total, k),
                "has-isolated-point": True,
                CLOSED: False,
                CWH: True,
                "van-douwen-d-space": False,
                "locally-injectively-path-connected": False,
                PSEUDO: False,
                attachments.CUT: r[attachments.CUT],
            }
            for h in (True,) if r[HFPP] else (False, True):
                yield key, total, {**facts, HFPP: h}, f"twice({w},{k.name},{int(h)})"


def marked_doubled(c, th, decisions):
    pages = {
        "artinian-generic-arms": "GenericRoot.properties",
        "artinian-isolated-cut-beside-closed-point": "ChainAttachment.isolated_spurs",
        "indiscrete-fibres-double-closed-endpoints": "MarkedFibres.InfiniteBase.realize_doubled",
    }
    for page, name in pages.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample." + name):
            raise ValueError("unexpected theorem linkage", page)
    return collect(c, th, list(sources(c, th, decisions)), applications)

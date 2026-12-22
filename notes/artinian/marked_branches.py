"""A simultaneous motion on a product with unbounded branches."""

from itertools import chain

import attachments
import chains
import ends
import marked_support
from marked_infinite import BY_SIG, collect
from marked_motion import (
    motion_models,
    ABELIAN,
    CLOSED,
    CUT,
    CWH,
    DIM,
    FINITE,
    HFPP,
    KERNEL,
    OPEN,
    PSEUDO,
    STAB,
    TORSION,
    bases,
    sizes,
)


def inputs(c, th, decisions):
    """Choose a finite marked space with a marked closed point and an open end."""
    selected = [t for t in motion_models(th, decisions) if t[3][3]]
    rigid = (t for t in ends.models() if t[0]["rigid"])
    partners = [t for t in chain(rigid, marked_support.partners()) if not t[0][CLOSED]]
    return bases(c, th, selected, partners)


def operations(r, y, large, arms):
    """Return forced signs of the modified quotient, and a name encoding the choice."""
    base = {p: r[p] for p in attachments.PRESERVED if p in r}
    base.update({attachments.ED: False, "normal": False, DIM: r[DIM] and y["ultraconnected"]})
    if not arms:
        if not r["connected"]:
            return
        for pseudo in (False, True):
            if (pseudo and not large) or (not pseudo and r["countably-compact"]):
                continue
            yield (
                {**base, CLOSED: False, CUT: True, CWH: True, PSEUDO: pseudo},
                "sprout",
                str(int(pseudo)),
            )
        return
    for cut in (False, True) if r["connected"] else (False,):
        for cwh in (False, True):
            yield (
                {**base, CLOSED: True, CUT: cut, CWH: cwh, PSEUDO: False},
                "tips",
                f"{int(cwh)},{int(not cut)}",
            )


def quotients(c, th, decisions, arms=False):
    """Attach unbounded branches or terminal arms. Retain the omission test."""
    seen = set()
    for rows, projected, z, y, large, hyp, label in inputs(c, th, decisions):
        r = {p: bool(z >> i & 1) for i, p in enumerate(projected)}
        assert not r[CLOSED] and not r["compact"] and r[FINITE] == r[TORSION] == y[FINITE]
        lo = BY_SIG[tuple(r[p] for p in chains.SIZE)]
        for q, op, code in operations(r, y, large, arms):
            key = tuple(th.lit(p, b) for p, b in q.items())
            for (a, b, _, d, controlled), model in rows:
                assert b
                finite = y[FINITE] and not y["rigid"] and (d or arms)
                # Controlled endpoints or the connected case suffice for doubletons.
                small = controlled and (r["connected"] or not a or y["rigid"])
                for doubles in (True, False) if small else (False,):
                    sig = key, hyp, doubles, finite
                    if sig in seen:
                        continue
                    seen.add(sig)
                    yield (key, hyp, lo, q, doubles, finite, f"{op}({model},{label},{code}")


def applications(c, th, quotient_rows, case):
    """All fibres over a marked branch are singletons, including the cut."""
    for key, hyp, lo, r, controlled, finite, label in quotient_rows:
        if case is not None and hyp != case:
            continue
        facts = {
            OPEN: True,
            CLOSED: r[CLOSED],
            CUT: r[CUT],
            CWH: r[CWH],
            KERNEL: False,
            PSEUDO: r[PSEUDO],
            STAB: True,
            HFPP: False,
            "t0": False,
            "artinian": True,
            "finitely-many-open-sets": False,
            "second-countable": r["countable"],
            "weight-at-most-c": r["cardinality-at-most-c"],
            "locally-injectively-path-connected": False,
            ABELIAN: controlled,
        }
        for k, total, card in sizes(lo, controlled, case, hyp):
            f = {
                **facts,
                **card,
                FINITE: bool(k.finite) and finite,
                TORSION: bool(k.finite) and r[TORSION],
                "locally-finite": bool(k.finite) and r["locally-finite"],
                "locally-countable": k.countable and r["locally-countable"],
            }
            yield key, total, f, f"{label},{k.name})"


def marked_branches(c, th, decisions, *, arms=False):
    """Use the same motions of the ends as in marked_motion and marked_support."""
    pages = {
        "infinite-moving-marked-indiscrete-fibres": "Marks.realize",
        "product-moving-marked-points": "product_tests",
        "product-moving-unbounded-branches": "branch_product",
        "product-moving-terminal-arms": "product_arms",
        "product-unmarked-endpoints": "controlled_endpoints",
    }
    for page, name in pages.items():
        t = c.theorems[page]
        if (
            t.status != "lean"
            or t.kind != "general"
            or t.axioms
            or t.lean != "TopologyByExample.MarkedFibres.Moving." + name
        ):
            raise ValueError("unexpected theorem linkage", page)
    return collect(c, th, list(quotients(c, th, decisions, arms)), applications)

"""Unbounded finite fibres over a discrete pair followed by the first infinite ordinal."""

import chains
from marked import solve_quotients
from normal import matching, CN, ED
from ends import ABELIAN, HFPP, TORSION


def isolated_growth(c, th, decisions):
    for page, decl in {
        "artinian-infinite-chain-above-finite-space": "ArtinianEnds.End.finite_chain",
        "indiscrete-fibres-moving-growth": "MarkedFibres.InfiniteBase.moving_growth",
    }.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample." + decl):
            raise ValueError("unexpected theorem linkage", page)
    left = matching(
        th, decisions, ("finite", "discrete", CN),
        ("subsingleton", "at-least-three-points", HFPP, "has-generic-point"), (),
    )
    right = matching(
        th, decisions, ("artinian", "t0", "hereditarily-connected", "locally-finite", "countable"),
        ("finite",), (),
    )
    (_, a, x), (_, b, y) = next(left), next(right)
    assert a == b == "zfc"
    k = next(cell for cell in chains.CELLS if cell.name == "aleph0")
    base = {**k.facts(), "artinian": True, "t0": True, "ultraconnected": True, CN: True, ED: False}
    key = tuple(th.lit(prop, value) for prop, value in base.items())
    facts = {
        **k.facts(), "artinian": True, "t0": False, "locally-finite": True,
        HFPP: False, ABELIAN: False, TORSION: False,
    }
    outputs = solve_quotients(c, th, (
        (key, k, {**facts, "has-isolated-point": opened}, f"moving-growth({x},{y},{int(opened)})")
        for opened in (True, False)
    ))
    assert len(outputs) == 2
    return outputs

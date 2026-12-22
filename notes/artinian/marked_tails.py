"""Tagged chains above selected closed points of a moving pole model."""

from itertools import product

from topology_by_example import catalogue
from pysat.solvers import Solver
from topology_by_example.profile_dag import decode_profile

import chains
import moving
import poles
from attachments import ED
from ends import ABELIAN, CLOSED, CWH, DIM, FINITE, HFPP, PSEUDO, STAB
from marked import guard, solve_quotients
from marked_infinite import BY_SIG, SIZES
from marked_motion import CUT, KERNEL, OPEN

KEEP = (
    "connected",
    "aspherical",
    "h-space",
    "abelian-fundamental-group",
    "finite-fundamental-group",
    "torsion-free-fundamental-group",
    "acyclic",
    "rationally-acyclic",
    "trivial-first-homology",
    "torsion-free-homology",
    "euler-characteristic-zero",
    "normal",
    ED,
    DIM,
)
TAIL = (
    *chains.SIZE,
    "locally-countable",
    "locally-finite",
    "compact",
    "countably-compact",
    "lindelof",
)


def retained():
    """Leave the entire noncontractible second component unmarked."""
    seen = set()
    for left, right in product(poles.connected(), repeat=2):
        x, _, u, a, z = left
        y, _, v, b, r = right
        if v:
            continue
        data = tuple(
            False if i in (0, 5, 6) else first and second
            for i, (first, second) in enumerate(zip(a, b, strict=True))
        )
        w = poles.word(False, u, data, z + r)
        if w in seen:
            continue
        seen.add(w)
        yield f"{x} {y}", w


def check():
    """Check every retained conflict at its packed values."""
    checks = [
        catalogue.claim(
            f"artinian/poles/retained/{w}",
            [],
            poles.apply(poles.PREFIX + "Retained", str(w), "false"),
            f"by apply {poles.PREFIX}retainedWord {term}; decide +kernel",
        )
        for term, w in retained()
    ]
    catalogue.run_checks(checks, ["TopologyByExample.Slices.FiniteT0.ArtinianMarkedRetained"])


def finite_seeds(th):
    """Use the same disconnected models as in poles.check and moving.applications."""
    for rule, term, w, flags in poles.models():
        if rule != "apartWord":
            continue
        p, s, a, d, c, ab = flags
        if not ab or s or c:
            continue
        assert d
        body = set(moving.body(th, w, p, s))
        facts = {f: th.var[f] in body for f in KEEP}
        assert all(th.lit(f, v) in body for f, v in facts.items())
        assert not facts["connected"] and not facts[ED] and not facts["normal"]
        digits = "".join(str(int(v)) for v in flags)
        yield facts, a, False, f"{rule}({term},{w},{digits})".replace(" ", "-")
    for term, w in retained():
        body = set(moving.body(th, w, False, False))
        facts = {f: th.var[f] in body for f in KEEP}
        assert all(th.lit(f, v) in body for f, v in facts.items())
        assert not facts["connected"] and not facts[ED] and not facts["normal"]
        yield facts, False, True, f"retainedWord({term},{w})".replace(" ", "-")


def ordinals(th, decisions):
    """Only the uncountable tails of ordinal chains are needed."""
    for key, (hyp, label) in decisions.items():
        if not label.startswith("chain(ordinal,"):
            continue
        y = decode_profile(key, th.all_props)
        if y["countable"] or y[CLOSED] or y["lindelof"]:
            continue
        assert y["t0"] and y["artinian"] and y["hereditarily-connected"] and y["coherent"]
        assert ",omega1," in label or ",initial," in label
        k = SIZES[BY_SIG[tuple(y[p] for p in chains.SIZE)]]
        assert guard(k) == hyp
        yield {p: y[p] for p in TAIL}, k, label


def applications(th, decisions, seeds=finite_seeds):
    for y, k, tail in ordinals(th, decisions):
        for facts, opened, remaining, seed in seeds(th):
            for closed in [False] if opened or remaining else [False, True]:
                q = {
                    **facts,
                    **y,
                    "artinian": True,
                    "t0": True,
                    "coherent": True,
                    FINITE: True,
                    PSEUDO: not closed and not remaining,
                    CLOSED: closed or remaining,
                }
                key = tuple(th.lit(p, v) for p, v in q.items())
                total = {
                    **k.facts(),
                    "artinian": True,
                    "t0": False,
                    "locally-countable": y["locally-countable"],
                    "locally-finite": y["locally-finite"],
                    "second-countable": k.countable,
                    "weight-at-most-c": k.c_cmp <= 0,
                    "finitely-many-open-sets": False,
                    "locally-injectively-path-connected": False,
                    CLOSED: closed,
                    OPEN: opened,
                    CWH: not closed,
                    CUT: False,
                    KERNEL: False,
                    PSEUDO: not closed and not remaining,
                    FINITE: True,
                    ABELIAN: True,
                    STAB: True,
                    HFPP: False,
                }
                yield key, k, total, f"upper-tails({seed},{tail},{int(closed)})"


def marked_tails(c, th, decisions, *, proofs=False):
    if proofs:
        check()
    pages = {
        "artinian-moving-upper-tails": "UpperTails.extend",
        "artinian-moving-all-closed": "UpperTails.all_sites",
        "artinian-moving-some-closed": "UpperTails.some_sites",
        "ordinal-lower-closed-tails": "LowerOrdinal.closed_tests",
        "infinite-moving-marked-indiscrete-fibres": "MarkedFibres.Moving.Marks.realize",
    }
    for page, name in pages.items():
        t = c.theorems[page]
        if (
            t.status != "lean"
            or t.kind != "general"
            or t.axioms
            or t.lean != "TopologyByExample." + name
        ):
            raise ValueError("unexpected theorem linkage", page)
    with Solver(name="g4", bootstrap_with=th.zfc_clauses) as sat:
        assert not sat.solve(
            assumptions=[th.var["artinian"], th.var["t0"], -th.var["compact"], th.var[KERNEL]]
        )
    return solve_quotients(c, th, applications(th, decisions))

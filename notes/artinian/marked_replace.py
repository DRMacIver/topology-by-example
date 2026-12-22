"""Replace a whole contractible summand after changing the size of fibres elsewhere."""

from collections import defaultdict
from itertools import batched, product

from topology_by_example.profile_dag import OperatorEngine, decode_profile

import chains
import ends
import marked_commuting
import marked_sparse
import products
import sums
from ends import ABELIAN, CLOSED, CWH, DIM, FINITE, HFPP, PSEUDO, STAB, TORSION
from marked_motion import OPEN, CUT, KERNEL
from sums import ALG, GROUP, GEOMETRY
from marked import KQ, guard
from marked_infinite import SIZES, BY_SIG, large_facts
from marked_sparse import sparse_facts
from pysat.solvers import Solver

LIPC = "locally-injectively-path-connected"
OPEN_FIN = "finitely-many-open-sets"
WEIGHT = "weight-at-most-c"
SECOND = "second-countable"
FIELDS = (*GEOMETRY, LIPC, OPEN, CUT, KERNEL, OPEN_FIN, WEIGHT, SECOND)


def contractible(th, decisions):
    """Representatives of the contractible summands with finite quotient."""
    required = sum(1 << (th.var[p] - 1) for p in ("artinian", "contractible", OPEN_FIN))
    seen = {}
    for key, (hyp, name) in decisions.items():
        if key & required != required:
            continue
        y = decode_profile(key, th.all_props)
        assert y["compact"] and y["connected"] and y[WEIGHT] and y[SECOND]
        facts = {p: y[p] for p in FIELDS}
        facts["contractible"] = True
        sig = (tuple(facts.items()), hyp)
        seen.setdefault(sig, (y, hyp, name))
    return list(seen.values())


def quotients(e, th, decisions):
    """The variants carry the algebra of the original sum, including Euler vanishing."""
    split, _, simple = sums.inputs(th, decisions)
    grouped = defaultdict(list)
    for x, _, alg, label in sums.bases(e, split, simple):
        if not alg:
            continue
        grouped[tuple(sorted(x.items()))].append((alg, label))
    op = e.operators["product"]
    partners = [m for m in ends.models() if m[0][CWH]]
    plan = e.slice_plan(FIELDS)
    for signs, variants in grouped.items():
        x = dict(signs)
        x.update({PSEUDO: False, CWH: False, HFPP: True, STAB: False, ABELIAN: True})
        left = e.arg_literals(x, op.arg1_offset)
        each = [
            e.arg_literals(y, op.arg2_offset)
            + e.arg_literals(ends.conclusions(x, y, large), op.result_offset)
            for y, large, _, _ in partners
        ]
        results = e.evaluate_edge_literals_each("product", left, each, plan)
        for (y, large, hyp, tail), z in zip(partners, results, strict=True):
            if z is None:
                raise ValueError("incomplete product", x, tail)
            w = decode_profile(z, FIELDS)
            assert not w[CUT] and w[OPEN] and not w[LIPC] and w[KERNEL] == w["compact"]
            assert w[HFPP] and w[CWH] != w[CLOSED] and w[PSEUDO] == large
            yield w, hyp, tail, variants


COUNT_G = "countable-homeomorphism-group"
CORE = ("compact", "countably-compact", "lindelof", "coherent", "normal", sums.ED, DIM)


def transfers(e, th):
    """The quotient preserves the core, the replacement invariants and contractibility."""
    op = e.operators[KQ]
    with Solver(name="g4", bootstrap_with=op.clauses) as s:
        for p in (*CORE, *ALG, "contractible"):
            for sign in (1, -1):
                assert not s.solve(
                    assumptions=[
                        th.var["artinian"],
                        sign * th.var[p],
                        -sign * (th.var[p] + op.result_offset),
                    ]
                )
    with Solver(name="g4", bootstrap_with=th.zfc_clauses) as s:
        for bad in (
            [th.var["artinian"], th.var[COUNT_G], -th.var[FINITE]],
            [th.var[FINITE], -th.var[TORSION]],
            [th.var["finite"], th.var["t0"], -th.var["normal"], th.var[PSEUDO]],
            [th.var["finite"], th.var["t0"], -th.var["normal"], th.var[CWH]],
        ):
            assert not s.solve(assumptions=bad)
        for p in (TORSION, COUNT_G):
            assert not s.solve(
                assumptions=[th.var["artinian"], -th.var["t0"], -th.var[p], -th.var[STAB]]
            )


def inflate(w):
    """All left spaces have quotient X=F×R and fixed points for every homeomorphism."""
    yield w, "zfc", "id"
    lo = BY_SIG[tuple(w[p] for p in chains.SIZE)]
    small = SIZES[lo]
    core = {p: w[p] for p in CORE}
    core.update({HFPP: True, STAB: True, "rigid": False})
    if w["rigid"]:
        yield (
            {
                **core,
                **sparse_facts(w, small, 2),
                STAB: False,
                OPEN: True,
                CLOSED: w[CLOSED],
                CWH: w[CWH],
                KERNEL: w[KERNEL],
                COUNT_G: True,
                TORSION: True,
            },
            "zfc",
            "double(0,0)",
        )
    for a, b in product((False, True), (0, 1, 2)):
        if b and not w[CLOSED]:
            continue
        assert b != 1 or not w[CWH]
        # The factor R is nontrivial and connected. Thus X has no clopen singleton.
        # The initial chain also supplies both controls since R is collectionwise Hausdorff.
        base = {
            **core,
            **sparse_facts(w, small, 3),
            OPEN: a,
            CLOSED: bool(b),
            CWH: b != 2 or w[CWH],
            KERNEL: b == 2 and w[KERNEL],
        }
        code = f"{int(a)},{b}"
        if w[ABELIAN]:
            yield (
                {**base, ABELIAN: True, FINITE: w[FINITE], COUNT_G: w[FINITE], TORSION: w[TORSION]},
                "zfc",
                f"commuting({code})",
            )
        if w[FINITE]:
            yield {**base, COUNT_G: True, TORSION: True}, "zfc", f"sparse(3,{code},1)"
        for n in (2, 3) if w["rigid"] else (3,):
            yield (
                {**base, ABELIAN: n == 2, FINITE: False, COUNT_G: False, TORSION: w[TORSION]},
                "zfc",
                f"bounded({n},{code},1)",
            )
    for j in ([0] if lo else []) + list(range(lo, len(SIZES))):
        k = SIZES[j]
        total = SIZES[max(lo, j)]
        base = {**core, **large_facts(w, total, k), FINITE: False, COUNT_G: False}
        for a in (1, 2, 3):
            if a == 2 and k.c_cmp < 0:
                continue
            marked = {**base, OPEN: a == 1, LIPC: a == 3 and k.c_cmp >= 0}
            for b in (False, True):
                if b and not w[CLOSED]:
                    continue
                assert not b or not w[CWH]
                yield (
                    {
                        **marked,
                        CLOSED: b,
                        CWH: not b or w[CWH],
                        KERNEL: b and w[KERNEL],
                        PSEUDO: w[PSEUDO] if b or k.countable else True,
                    },
                    guard(k),
                    f"layers({k.name},{a},{int(b)},1)",
                )
            if not w[CWH]:
                for beta in (1, 2):
                    yield (
                        {
                            **marked,
                            CLOSED: beta == 1,
                            CWH: True,
                            KERNEL: False,
                            PSEUDO: w[PSEUDO] if k.countable else False,
                        },
                        guard(k),
                        f"middle({k.name},{a},{beta},1)",
                    )


def choices(e, th, decisions):
    """Thin the search by anticipated geometry. No prediction enters the proof literals."""
    right = {}
    for y, h, w in contractible(th, decisions):
        if not (y["finite"] or y["cardinality-c"] and y[LIPC]):
            continue
        if not (y[DIM] and y[HFPP]):
            continue
        sig = tuple(
            y[p]
            for p in (
                CWH,
                PSEUDO,
                OPEN,
                CLOSED,
                LIPC,
                KERNEL,
                *GROUP,
                "t0",
                "finite",
                "locally-countable",
            )
        )
        right.setdefault((h, sig), (y, h, w))

    seen = set()
    done = set()
    forever = set()
    modes = {}
    for w, hx, tail, variants in quotients(e, th, decisions):
        mode = modes.setdefault(tuple(tuple(alg.items()) for alg, _ in variants), len(modes))
        for r, hk, code in inflate(w):
            assert set(r) == set(FIELDS)
            key = (tuple(r[p] for p in FIELDS), hx, hk, mode)
            if key in seen:
                continue
            seen.add(key)
            # Each right summand has size at most |r|, so the cardinal condition
            # required of the result will be that for |r|.
            k = SIZES[BY_SIG[tuple(r[p] for p in chains.SIZE)]]
            needed = products.hypotheses(guard(k))
            for y, hy, b in right.values():
                if r["t0"] and y["t0"]:
                    continue
                if not y["finite"] and (not r[LIPC] or k.c_cmp < 0):
                    continue
                extra = {hx, hk, hy} - needed
                if extra and extra not in ({"ch"}, {"~ch"}):
                    continue
                if ("ch" in extra and "~ch" in needed) or ("~ch" in extra and "ch" in needed):
                    continue
                act = sums.sum_action(r, y)
                sig = (
                    k.name,
                    mode,
                    r[OPEN] or y[OPEN],
                    r[CLOSED] or y[CLOSED],
                    r[KERNEL] and y[KERNEL],
                    r[LIPC] and y[LIPC],
                    r["locally-finite"] and y["locally-finite"],
                    r["locally-countable"] and y["locally-countable"],
                    r[CWH] and y[CWH],
                    r[PSEUDO] and y[PSEUDO],
                    tuple(r[p] for p in (*CORE, SECOND, WEIGHT)),
                    tuple(act.values()),
                )
                key = sig, tuple(extra)
                if key in done or sig in forever:
                    continue
                done.add(key)
                if not extra:
                    forever.add(sig)
                yield r, y, act, (hx, hk, hy), tail, code, b, variants


def substitutions(e, th, decisions):
    op = e.operators["sum"]
    plan = e.slice_plan(th.all_props)
    out = products.Decisions(th)

    def cases():
        for r, y, act, guards, tail, code, b, variants in choices(e, th, decisions):
            probe = e.arg_literals(r, op.arg1_offset) + e.arg_literals(y, op.arg2_offset)
            probe += e.arg_literals({**act, "homogeneous": False}, op.result_offset)
            for alg, name in variants:
                yield (
                    probe + e.arg_literals(alg, op.result_offset),
                    guards,
                    f"substitute({name},{tail},{code},{b})",
                )

    for batch in batched(cases(), 1024):
        results = e.evaluate_edge_literals_each("sum", [], [a for a, _, _ in batch], plan)
        for z, (_, guards, label) in zip(results, batch, strict=True):
            if z is None:
                raise ValueError("incomplete substitution", label)
            out.offer(z, label, *guards)
    return out.complete


def marked_replace(c, th, decisions):
    fibres = (
        marked_commuting.PAGES
        | marked_sparse.PAGES
        | {
            "infinite-endpoint-indiscrete-fibres": "realize_layers",
            "infinite-marked-indiscrete-fibres": "realize",
            "bounded-marked-indiscrete-fibres": "realize_bounded",
        }
    )
    pages = {p: "MarkedFibres.InfiniteBase." + name for p, name in fibres.items()}
    pages.update(
        {
            "sum-kolmogorov-quotients": "HomeoGroups.sum_quotient",
            "sum-invariant-infinite-quotient-lines": "HomeoGroups.sum_invariant_of_infinite_quotient_lines",
        }
    )
    for page, name in (ends.DEPENDENCIES | sums.PAGES | pages).items():
        t = c.theorems[page]
        if (
            t.status != "lean"
            or t.kind != "general"
            or t.axioms
            or t.lean != "TopologyByExample." + name
        ):
            raise ValueError("unexpected theorem linkage", page)
    with OperatorEngine(c, th, only={"sum", "product", KQ}) as e:
        transfers(e, th)
        return substitutions(e, th, decisions)

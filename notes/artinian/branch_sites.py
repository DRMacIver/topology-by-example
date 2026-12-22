"""Unbounded chains attached at moving marked closed points."""

from topology_by_example.profile_dag import OperatorEngine

import chains
import moving
from finite import bit
from marked import guard
from marked_infinite import SIZES, collect
from marked_motion import (
    ABELIAN, CLOSED, CUT, CWH, DIM, FINITE, HFPP, KERNEL, OPEN, PSEUDO, STAB, TORSION, sizes,
)
from paired import ordinals


def finite_inputs(th, decisions):
    """Use an actual moving certificate, retaining all required assumptions."""
    seen = set()
    for rule, name, w, flags in moving.models(th, decisions):
        p, s, a, b, h, d, c, controlled = flags
        if not (bit(w, "connected") and a and b and controlled) or d or c or s:
            continue
        facts = {k: bit(w, k) for k in (
            "connected", DIM, "h-space", "simply-connected", "aspherical",
            "abelian-fundamental-group", "finite-fundamental-group",
            "torsion-free-fundamental-group", "acyclic", "rationally-acyclic",
            "torsion-free-homology", "trivial-first-homology", "euler-characteristic-zero",
        )}
        facts["pointed-contractions"] = p
        key = tuple(facts.values()), h
        if key in seen:
            continue
        seen.add(key)
        digits = "".join(str(int(v)) for v in flags)
        yield facts, h, f"{rule}({name},{w},{digits})"


def extensions(th, decisions):
    """The finite space gives homotopy and dimension. The chain gives size and covers.

    Use the lower ordinal ω₁ or λ+ω₁, with λ the initial ordinal of size
    k. Both are countably compact and noncompact. They differ on local
    countability and have no largest point.
    """
    for facts, h, name in finite_inputs(th, decisions):
        for lo, k in enumerate(SIZES):
            for shape, lc, lind, _ in ordinals(k):
                if lind:
                    continue
                r = {
                    **facts, **k.facts(), "artinian": True, "t0": True, "compact": False,
                    "coherent": True, "lindelof": lind, "countably-compact": not lind,
                    "locally-countable": lc,
                    "locally-finite": False, PSEUDO: False, FINITE: True,
                    "extremally-disconnected": False, OPEN: True, CLOSED: True, CUT: True,
                }
                yield r, lo, h, f"{name},{k.name},{shape}"


def bases(c, th, decisions):
    """Optionally multiply by Sierpiński space to remove all cuts."""
    rows = list(extensions(th, decisions))
    projected = tuple(rows[0][0])
    right = {**chains.CELLS[2].facts(), "t0": True, "connected": True,
             "has-generic-point": True, "has-focal-point": True}
    with OperatorEngine(c, th, only={"product"}) as engine:
        n = th.nvars
        op = engine.operators["product"]
        assert op.arg1_offset == 0 and op.arg2_offset == n and op.result_offset == 2 * n
        plan = engine.slice_plan(projected)
        a = [engine.arg_literals(r, 0) for r, *_ in rows]
        b = engine.arg_literals(right, n)
        b += engine.arg_literals({FINITE: True, CUT: False}, 2 * n)
        matrix = engine.evaluate_edge_literals_matrix_indexed("product", a, [b], plan)
        for (r, lo, h, name), (z,) in zip(rows, matrix, strict=True):
            yield r, lo, h, name
            if z is None:
                raise ValueError("Incomplete Sierpiński product", r)
            q = {p: bool(z >> i & 1) for i, p in enumerate(projected)}
            assert q == {**r, CUT: False}
            yield q, lo, h, name


def applications(c, th, rows, case):
    """Use all new marks, omit the isolated points, or retain only closed marks."""
    for r, lo, h, label in rows:
        hyp = guard(SIZES[lo])
        if case is not None and case != hyp:
            continue
        key = tuple(th.lit(p, v) for p, v in r.items())
        for variant in ("full", "hidden", "closed"):
            opened = variant == "full"
            facts = {
                OPEN: opened, CLOSED: True, CWH: h, KERNEL: False, CUT: r[CUT], PSEUDO: False,
                STAB: True, HFPP: False, "t0": False, "artinian": True,
                "finitely-many-open-sets": False, "second-countable": r["countable"],
                "weight-at-most-c": r["cardinality-at-most-c"],
            }
            for ab in (False, True) if opened else (False,):
                for k, total, card in sizes(lo, ab, case, hyp):
                    if variant == "closed" and not k.finite:
                        continue
                    for hide in (False, True) if not opened and k.c_cmp >= 0 else (False,):
                        f = {
                            **facts, **card,
                            FINITE: bool(k.finite) and variant != "closed",
                            TORSION: bool(k.finite), ABELIAN: ab,
                            "locally-finite": bool(k.finite) and r["locally-finite"],
                            "locally-countable": k.countable and r["locally-countable"],
                            "locally-injectively-path-connected": (
                                not opened and k.c_cmp >= 0 and not hide
                            ),
                        }
                        w = f"branches-at({label},{int(r[CUT])},{variant},{k.name},{int(hide)})"
                        yield key, total, f, w


def branch_sites(c, th, decisions):
    """All finite inputs are included in moving.check."""
    pages = {
        "artinian-moving-branches-at-closed-points": "site_models",
        "product-sierpinski-linear-closures": "vertical_action",
        "infinite-moving-marked-indiscrete-fibres": "Marks.realize",
        "moving-double-isolated-points": "Marks.small_isolated",
    }
    for page, decl in pages.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample.MarkedFibres.Moving." + decl):
            raise ValueError("unexpected theorem linkage", page)
    return collect(c, th, list(bases(c, th, decisions)), applications)

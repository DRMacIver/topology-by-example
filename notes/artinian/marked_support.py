"""Finite or nonperiodic actions on products carrying moving marks."""

import chains
import ends
import paired
from marked import guard, solve_quotients
from marked_infinite import SIZES
from marked_motion import (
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
    quotients,
    motion_models,
)


def mobile_tails():
    """A free involution on each of the paired or doubled spaces."""
    for y, large, hyp, label in paired.intervals():
        yield y, large, hyp, label
    for y, large, hyp, label in ends.models():
        if y["rigid"] and not y[CLOSED]:
            yield {**y, "ultraconnected": False}, large, hyp, f"twins({label})"


def finite_partners():
    """Prepend a finite stem, optionally add one closed point.

    For a terminal point, put it above the entire space. For a split
    point, insert it as a separate summand before prepending the stem.
    In the doubled case first prepend a point to the twins to make a
    connected space for the smaller-summand theorem.
    """
    seen = set()
    for y, large, hyp, label in mobile_tails():
        common = {
            p: y[p]
            for p in (
                *chains.SIZE,
                "artinian",
                "t0",
                "locally-finite",
                "locally-countable",
                "coherent",
                "compact",
                "countably-compact",
                "lindelof",
                "ultraconnected",
                CLOSED,
            )
        }
        common.update(
            {
                "has-generic-point": True,
                CWH: True,
                "rigid": False,
                FINITE: True,
                ABELIAN: True,
                TORSION: True,
                HFPP: True,
            }
        )
        for mode in ("open", "split", "top"):
            f = common.copy()
            if mode == "split":
                f.update({CLOSED: True, "ultraconnected": False})
            elif mode == "top":
                f.update(
                    {
                        CLOSED: True,
                        "ultraconnected": True,
                        "locally-finite": False,
                        "locally-countable": y["countable"],
                        "compact": True,
                        "countably-compact": True,
                        "lindelof": True,
                    }
                )
            if f["ultraconnected"]:
                f.update({PSEUDO: True, DIM: True})
            elif f[CLOSED]:
                f.update({PSEUDO: False})
            total_large = large and mode == "open"
            key = tuple(f.items()), total_large, hyp
            if key not in seen:
                seen.add(key)
                yield f, total_large, hyp, f"stem({label},{mode})"


def partners():
    yield from finite_partners()
    for y, large, hyp, label in ends.models():
        if not y[TORSION] and y[ABELIAN] and y[CWH]:
            yield y, large, hyp, label


def applications(c, th, selected, models):
    for rows, r, large, hyp, label, lo, cap, key in quotients(c, th, selected, models):
        k = SIZES[lo]
        assert hyp == guard(k)
        finite = r[FINITE]
        assert r[TORSION] == finite
        for (opened, closed, h, d, b, controlled), model in rows:
            if controlled and not r["connected"] and opened and b:
                continue
            f = {
                **k.facts(),
                OPEN: opened,
                CLOSED: closed,
                CWH: h,
                KERNEL: d,
                STAB: True,
                CUT: cap,
                HFPP: False,
                "t0": False,
                "artinian": True,
                "finitely-many-open-sets": False,
                "second-countable": r["countable"],
                "weight-at-most-c": r["cardinality-at-most-c"],
                FINITE: finite,
                ABELIAN: controlled,
                TORSION: finite,
                PSEUDO: large,
                "locally-finite": r["locally-finite"],
                "locally-countable": r["locally-countable"],
                "locally-injectively-path-connected": False,
            }
            yield key, k, f, f"stripes({model},{label},{int(cap)},{2 if controlled else 3})"


def marked_support(c, th, decisions):
    """Use a motion with finitely many fixed points or of infinite order."""
    pages = {
        "ordinal-sum-invariant-fixed-points": "ordered_motion",
        "sum-invariant-fixed-points": "disjoint_motion",
        "artinian-rotating-levels": "levels_motion",
        "sum-rigid-copies-fixed-points": "doubled",
        "product-unmarked-endpoints": "controlled_endpoints",
        "infinite-moving-marked-indiscrete-fibres": "Marks.realize",
        "product-moving-marked-points": "product_tests",
        "product-moving-marked-closed-cuts": "capped_product",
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
    return solve_quotients(
        c, th, applications(c, th, list(motion_models(th, decisions)), list(partners()))
    )

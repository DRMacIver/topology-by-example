"""Infinite spaces with finite orders as quotients and two marked sets."""

import csv
from pathlib import Path

from topology_by_example import catalogue

from finite import apply
from marked import SIZES, solve_quotients
from masks import BASE, PREFIX as MASKS, packed


MODULE = "TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitLargeMaskTests"
PREFIX = MASKS + "Large."
TOTAL = (
    "has-isolated-point", "has-closed-point", "collectionwise-hausdorff", "van-douwen-d-space",
    "homeomorphism-fixed-point-property", "pseudonormal", "locally-injectively-path-connected",
    "has-cut-point",
)


def models():
    """Decode principal ideals, singleton and large sites, a cut and a permutation."""
    with Path(__file__).with_name("large_masks.tsv").open() as table:
        for r in csv.DictReader(table, delimiter="\t"):
            rows = tuple(map(int, r["principal_ideals"].split()))
            move = () if r["motion"] == "-" else tuple(map(int, r["motion"].split()))
            n = len(rows)
            assert not move or len(move) == n
            p, q, s = int(r["marks"]), int(r["large"]), int(r["partition"])
            assert all(0 <= x < 1 << n for x in (p, q, s))
            w, u = int(r["base"]), int(r["total"])
            assert 0 <= w < 1 << len(BASE) and 0 <= u < 1 << len(TOTAL)
            yield w, u, n, packed(rows), p, q, s, packed(move)


def check(selected):
    checks = []
    for w, u, *params in selected:
        target = apply(PREFIX + "Realizes", str(w), str(u))
        values = " ".join(map(str, params))
        checks.append(catalogue.claim(
            f"artinian/large-masks/{w}/{u}", [], target,
            f"by apply {PREFIX}from_bits {values}; decide +kernel",
        ))
    catalogue.run_checks(checks, [MODULE])


def applications(th, selected):
    """For each infinite cardinal, use both threshold rules in Large.Total."""
    for w, u, *params in selected:
        base = tuple(th.lit(p, bool(w >> i & 1)) for i, p in enumerate(BASE))
        base += (th.var["finite"], th.var["t0"])
        flags = {p: bool(u >> i & 1) for i, p in enumerate(TOTAL)}
        label = ",".join(map(str, params))
        for k in SIZES:
            if k.finite is not None:
                continue
            facts = {**k.facts(), "t0": False, **flags}
            if k.countable:
                facts["pseudonormal"] = bool(w & 1)
            if k.c_cmp < 0:
                facts["locally-injectively-path-connected"] = False
            yield base, k, facts, f"large_masks({k.name},{w},{u},{label})"

    # The discrete base Bool in PartitionTopologySpace.two_parts.
    base = tuple(th.var[p] for p in ("finite", "discrete", "nondegenerate"))
    for k in SIZES:
        if k.finite is not None or k.c_cmp <= 0:
            continue
        facts = {
            **k.facts(),
            "partition-topology": True,
            "homogeneous": False,
            "has-isolated-point": False,
            "locally-injectively-path-connected": True,
            "homeomorphism-fixed-point-property": False,
        }
        yield base, k, facts, f"two_parts({k.name})"


def large_masks(c, th, *, proofs=False):
    """Determine all remaining signs via the Kolmogorov quotient."""
    t = c.theorems["partition-two-unequal-large-parts"]
    if (t.status != "lean" or t.kind != "general" or t.axioms
            or t.lean != "TopologyByExample.PartitionTopologySpace.two_parts"):
        raise ValueError("unexpected theorem linkage", t.lean)
    selected = list(models())
    if proofs:
        check(selected)
    return solve_quotients(c, th, applications(th, selected))

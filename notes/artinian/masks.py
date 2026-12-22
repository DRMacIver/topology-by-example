"""Finite spaces obtained by specifying singleton fibres over finite orders."""

import csv
from pathlib import Path

from topology_by_example import catalogue

from finite import NS, apply
from marked import SIZES, solve_quotients

MODULE = "TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMasks"
PREFIX = NS + "Extended.Masks."
BASE = (
    "normal", "completely-normal", "extremally-disconnected", "dim-at-most-one",
    "semiregular", "connected", "hereditarily-connected", "hyperconnected", "ultraconnected",
)
TOTAL = (
    "has-isolated-point", "has-closed-point", "collectionwise-hausdorff", "van-douwen-d-space",
    "homeomorphism-fixed-point-property", "abelian-homeomorphism-group",
    "nontrivial-point-stabilizers", "has-cut-point",
)


def packed(xs):
    n = len(xs)
    assert all(0 <= x < 1 << n for x in xs)
    return sum(x << (n * i) for i, x in enumerate(xs))


def models():
    """Use the principal ideals, mark mask, cut partition and order automorphism."""
    with Path(__file__).with_name("masks.tsv").open() as table:
        for r in csv.DictReader(table, delimiter="\t"):
            rows = tuple(map(int, r["principal_ideals"].split()))
            move = tuple(map(int, r["motion"].split()))
            n = len(rows)
            assert not move or len(move) == n
            p, s = int(r["marks"]), int(r["partition"])
            assert 0 <= p < 1 << n and 0 <= s < 1 << n
            w, u = int(r["base"]), int(r["total"])
            assert 0 <= w < 1 << len(BASE) and 0 <= u < 1 << len(TOTAL)
            yield w, u, n, packed(rows), p, s, packed(move)


def check(selected):
    checks = []
    for w, u, *params in selected:
        target = apply(PREFIX + "Realizes", str(w), str(u))
        values = " ".join(map(str, params))
        checks.append(catalogue.claim(
            f"artinian/masks/{w}/{u}", [], target,
            f"by apply {PREFIX}from_bits {values}; decide +kernel",
        ))
    catalogue.run_checks(checks, [MODULE])


def applications(th, selected):
    k, = (k for k in SIZES if k.finite == 4)
    for w, u, *params in selected:
        base = tuple(th.lit(p, bool(w >> i & 1)) for i, p in enumerate(BASE))
        facts = {
            "finite": True, "t0": False, "at-least-four-points": True,
            **{p: bool(u >> i & 1) for i, p in enumerate(TOTAL)},
        }
        label = ",".join(map(str, params))
        yield base, k, facts, f"masks({w},{u},{label})"


def masks(c, th, *, proofs=False):
    """Determine all signs using the verified facts on the order and its total space."""
    selected = list(models())
    if proofs:
        check(selected)
    return solve_quotients(c, th, applications(th, selected))

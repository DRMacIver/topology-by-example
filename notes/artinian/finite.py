"""Finite T₀ witness refinements. Each proposed refinement has a Lean goal."""

import csv
from itertools import product
from pathlib import Path

from topology_by_example import catalogue
from topology_by_example.finite_profiles import COORDINATES

NS = "TopologyByExample.FinitePoset."
MODULES = ["TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnit" + suffix
           for suffix in ("Doubles", "Pairs", "Sum", "Diagonal", "AsphericalSum", "Models", "Codes")]


def bit(word, name):
    return bool(word & (1 << COORDINATES.index(name)))


def mask(*names):
    return sum(1 << COORDINATES.index(name) for name in names)


RIGID = mask("rigid")
ABELIAN = mask("abelian-homeomorphism-group")
SEMI = mask("semiregular")
HFPP = mask("homeomorphism-fixed-point-property")
EULER = mask("euler-characteristic-zero")

# Coordinate formulas in Compact.double, Compact.pair and Extended.controlWord.
COMMON = mask(*COORDINATES[8:13], *COORDINATES[23:27], *COORDINATES[29:31])
EITHER = mask("homeomorphism-fixed-point-property", "h-space")
KEEP = mask("dim-at-most-one", "connected", *COORDINATES[19:])


def decorate(w, rigid, abelian, semi, hfpp):
    return (w & (KEEP ^ HFPP) | RIGID * rigid | ABELIAN * abelian | SEMI * semi | HFPP * hfpp)


def extensions(words):
    """Map (profile, cut point, stabilizers) to (theorem, certified input words)."""
    results = {}

    def offer(rule, inputs, output, cut, stabilizers):
        assert output in words, (rule, inputs, output)
        results.setdefault((output, cut, stabilizers), (rule, inputs))

    rigid = []
    for w in sorted(words):
        connected = bit(w, "connected")
        fixed = bool(w & HFPP)
        if not bit(w, "discrete"):
            double = (w & (COMMON | mask("h-space") | EULER)) | ABELIAN * bool(w & RIGID)
            offer("doubleWord", (w,), double, False, not (w & RIGID and connected))
        if bit(w, "normal") or bit(w, "extremally-disconnected"):
            continue
        if w & RIGID:
            rigid.append(w)
            assert fixed and w & ABELIAN
            offer("singleRigidWord", (w,), w & (KEEP | RIGID | ABELIAN), connected, False)
            if not connected:
                offer("rigidDisconnectedWord", (w,), w, False, False)
        for semi in (False, True):
            twins = decorate(w, False, bool(w & RIGID), semi, fixed)
            offer("twinsWord", (w,), twins, connected, True)
        if not connected:
            continue
        for cut, semi in product((False, True), repeat=2):
            # Vary the stabilizer without changing the prescribed algebraic invariants.
            augmented = decorate(w, False, bool(w & ABELIAN), semi, fixed)
            offer("forceStabilizersWord", (w,), augmented, cut, True)
            if w & ABELIAN and not fixed:
                for a in (False, True):
                    moved = decorate(w, False, a, semi, False)
                    offer("diagonalWord", (w,), moved, cut, False)
            if w & RIGID:
                for g, a in ((False, False), (False, True), (True, True)):
                    marked = decorate(w, g, a, semi, True)
                    offer("controlRigidWord", (w,), marked, cut, False)

    # When one Euler characteristic vanishes, the sign for the sum equals
    # the conjunction. The first summand can be marked independently.
    for w, u in product(rigid, repeat=2):
        if not bit(w, "connected"):
            continue
        zero = (w | u) & EULER
        if not zero and (w != u or bit(w, "discrete") or not bit(w, "aspherical")
                         or not bit(w, "finite-fundamental-group")):
            continue
        for a, semi in product((False, True), repeat=2):
            if semi and not u & SEMI:
                continue
            left = decorate(w, False, a, semi, True)
            output = ((COMMON | RIGID | ABELIAN | EULER) & left & u) | (EITHER & (left | u))
            if zero:
                offer("sumRigidWord", (w, u), output, False, False)
            else:
                # Both summands are aspherical with finite fundamental groups.
                offer("sumRigidSelfWord", (w,), output, False, False)
    return results


def pointed_models():
    """Contractible finite models controlling every prescribed basepoint."""
    for d, g, a, semi, cut, stab, pointed in product((False, True), repeat=7):
        if g and (not a or stab):
            continue
        v = 2146967552 | mask("dim-at-most-one") * d | RIGID * g | ABELIAN * a | SEMI * semi
        yield v, cut, stab, pointed


def apply(fn, *args):
    for arg in args:
        fn = ["apply", fn, arg]
    return fn


def check(extended):
    """Check exact output signs with the actual input membership hypotheses."""
    def row(w):
        return apply(NS + "wordRow32", str(w))

    checks = []
    for (v, cut, stab), (rule, inputs) in extended.items():
        hypotheses = [["hyp", f"h{i}", ["mem", row(w), NS + "realisedRows"]]
                      for i, w in enumerate(inputs)]
        arguments = " ".join(h[1] for h in hypotheses)
        target = apply(NS + "Extended.Realises", row(v), str(cut).lower(), str(stab).lower())
        checks.append(catalogue.claim(
            f"artinian/{v}/{int(cut)}/{int(stab)}", hypotheses, target,
            f"by apply {NS}Extended.{rule} {arguments}; decide +kernel",
        ))
    for v, cut, stab, pointed in pointed_models():
        arguments = [str(b).lower() for b in (cut, stab, pointed)]
        checks.append(catalogue.claim(
            f"artinian/pointed/{v}/{int(cut)}/{int(stab)}/{int(pointed)}", [],
            apply(NS + "Extended.Pointed", row(v), *arguments),
            f"by apply {NS}Extended.unitWord; decide +kernel",
        ))
    checks.extend(order_checks())
    catalogue.run_checks(checks, MODULES)


def orders():
    """Enumerate the finite models encoded by principal ideals."""
    with Path(__file__).with_name("orders.tsv").open() as table:
        for r in csv.DictReader(table, delimiter="\t"):
            signs = tuple(r[p] == "1" for p in ("cut", "stabilizers", "door", "four"))
            masks = tuple(map(int, r["principal_ideals"].split()))
            n = len(masks)
            assert all(0 <= b < 1 << n for b in masks)
            packed = sum(b << (i * n) for i, b in enumerate(masks))
            yield int(r["word"]), signs, n, packed


def order_checks():
    """Every order also has a closed proof for its group action and cut points."""
    for v, signs, n, packed in orders():
        args = [str(b).lower() for b in signs]
        target = apply(NS + "Extended.SmallModels.realises", str(n), str(packed), str(v), *args)
        yield catalogue.claim(
            f"artinian/order/{n}/{packed}", [], target,
            f"by apply {NS}Extended.SmallModels.from_bits; decide +kernel",
        )


def order_facts(th, words):
    """Select signs determined by the finite theorem plus the four extra tests."""
    names = ("has-cut-point", "nontrivial-point-stabilizers", "door", "at-least-four-points")
    for v, signs, n, packed in orders():
        required = {th.lit(p, b) for p, b in zip(names, signs, strict=True)}
        matches = [m for m in words[v] if required <= m]
        assert len(matches) == 1, (v, signs)
        yield f"order({n},{packed})", matches[0]

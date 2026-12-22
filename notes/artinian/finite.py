"""Finite T₀ witness refinements. Each proposed refinement has a Lean goal."""

from topology_by_example import catalogue
from topology_by_example.finite_profiles import COORDINATES

NS = "TopologyByExample.FinitePoset."
MODULES = ["TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitExtensions"]


def bit(word, name):
    return bool(word & (1 << COORDINATES.index(name)))


def mask(*names):
    return sum(1 << COORDINATES.index(name) for name in names)


def extensions(words):
    """Map (profile, cut point, stabilizers) to (theorem, certified input word)."""
    extensions = {}
    keep = mask("dim-at-most-one", "connected", *COORDINATES[19:])
    single = keep | mask("rigid", "abelian-homeomorphism-group")
    for w in sorted(words):
        if bit(w, "normal") or bit(w, "extremally-disconnected"):
            continue
        connected = bit(w, "connected")
        twins = (w & keep) | mask("semiregular")
        if bit(w, "rigid"):
            twins |= mask("abelian-homeomorphism-group")
            extensions.setdefault((w & single, connected, False), ("singleRigidWord", w))
            if not connected:
                extensions.setdefault((w, False, False), ("rigidDisconnectedWord", w))
        for v in [twins, twins & single]:
            extensions.setdefault((v, connected, True), ("twinsWord", w))
    return extensions


def apply(fn, *args):
    for arg in args:
        fn = ["apply", fn, arg]
    return fn


def check(extended):
    """Check the exact output signs of each construction, given its 32-bit input."""
    def row(w):
        return apply(NS + "wordRow32", str(w))

    checks = []
    for (v, cut, stab), (rule, w) in extended.items():
        source = ["mem", row(w), NS + "realisedRows"]
        target = apply(NS + "Extended.Realises", row(v), str(cut).lower(), str(stab).lower())
        checks.append(catalogue.claim(
            f"artinian/{v}/{int(cut)}/{int(stab)}", [["hyp", "h", source]], target,
            "by apply " + NS + "Extended." + rule + " h; decide +kernel",
        ))
    catalogue.run_checks(checks, MODULES)

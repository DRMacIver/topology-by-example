"""Two isolated points restore vanishing Euler characteristic."""

from topology_by_example import catalogue

import moving
import poles
import marked_tails as upper
from marked import solve_quotients
from marked_sums import masks
from sums import STAB, HFPP, CLOSED, EULER

MODULE = "TopologyByExample.Slices.FiniteT0.ArtinianMarkedRetained"


def negative_two():
    """Two marked suspensions of Euler characteristics minus three and one."""
    for text, _, _, a, _ in poles.connected():
        if text.startswith("(.higher") and " (0) " in text:
            text = text.replace(" (0) ", " (-3) ")
        elif text == "(.circles 2)":
            text = "(.circles 3)"
        else:
            continue
        data = tuple(False if i in (0, 5, 6) else b for i, b in enumerate(a))
        yield f"{text} .weak", poles.word(False, False, data, -2)


def check():
    checks = [
        catalogue.claim(
            f"artinian/poles/negative-two/{w}",
            [],
            poles.apply(poles.PREFIX + "NegativeTwo", str(w), "false"),
            f"by apply {poles.PREFIX}negativeTwoWord {term}; decide +kernel",
        )
        for term, w in negative_two()
    ]
    checks.append(catalogue.claim(
        "artinian/poles/cancel-two",
        [],
        "∀ {X T Y : Type} [TopologicalSpace X] [TopologicalSpace T] [TopologicalSpace Y] "
        "{S : Set X}, TopologyByExample.IndependentProjection.HasEuler X (-2) → "
        "(SeparationQuotient Y ≃ₜ TopologyByExample.UpperTails.Space S T) → "
        "TopologyByExample.EulerCharacteristicZeroSpace (Y ⊕ Fin 2)",
        "@" + poles.PREFIX + "cancelTwo",
    ))
    catalogue.run_checks(checks, [MODULE])


def seeds(th):
    for term, w in negative_two():
        body = set(moving.body(th, w, False, False))
        facts = {f: th.var[f] in body for f in upper.KEEP}
        assert all(th.lit(f, v) in body for f, v in facts.items())
        assert not facts["connected"] and not facts[EULER]
        yield facts, False, False, f"negativeTwoWord({term},{w})".replace(" ", "-")


def marked_cancel(c, th, decisions, *, proofs=False):
    """Run after marked_tails, with all closed sites extended and no isolated marks."""
    if proofs:
        check()
    m = masks(c, th)
    apps = (
        a for a in upper.applications(th, decisions, seeds) if not a[2][CLOSED]
    )
    left = solve_quotients(c, th, apps)

    def bit(p):
        return 1 << (th.var[p] - 1)

    y = next(
        k for k, (h, _) in decisions.items()
        if h == "zfc"
        and k & bit("finite")
        and k & bit("discrete")
        and not k & (bit("at-least-three-points") | bit("subsingleton"))
    )
    assert y & bit("van-douwen-d-space") and not y & (bit(HFPP) | bit(EULER))
    assert m["euler"] == bit(EULER)
    out = {}
    for x, (h, witness) in left.items():
        assert not x & (bit(HFPP) | bit(EULER) | bit(CLOSED))
        z = (x & y & m["and"]) | ((x | y) & m["or"]) | bit(STAB) | bit(EULER)
        key = z | (x & m["x"]) | (y & m["y"]) | m["1"]
        out[key] = h, f"cancel-two({witness})"
    return out

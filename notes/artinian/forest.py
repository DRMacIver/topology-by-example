"""Disconnected completely normal spaces with prescribed component multiplicities."""

import attachments
import chains
from attachments import ED
from ends import ABELIAN, CLOSED, FINITE, HFPP, STAB
from normal import CN, matching

PAGES = {
    "ordinal-lower-topology-sizes-and-covers": "LowerOrdinal.properties",
    "ordinal-lower-repeated-component": "LowerOrdinal.repeat_order",
    "artinian-infinite-chain-above-finite-space": "ArtinianEnds.End.finite_chain",
    "sum-invariant-disjoint-components": "HomeoGroups.SeparateCopies.rules",
    "sum-invariant-action-tests": "HomeoGroups.sum_action_tests",
    "sum-double-action-tests": "HomeoGroups.double_tests",
    "sum-connected-double-action-tests": "HomeoGroups.connected_double_tests",
}
LOCAL = ("locally-finite", "locally-countable")
COVERS = ("countably-compact", "lindelof")


def models(th, decisions):
    """Use a rigid chain Y and a distinct rigid component Z.

    The two prefixes below are finite completely normal spaces with no
    generic point. The first is rigid, the other nonrigid abelian.
    The corresponding components are distinguished from Y by failure
    of extremal disconnectedness.
    """
    prefixes = {}
    for x, h, w in matching(
        th, decisions, ("finite", "t0", CN, ABELIAN),
        ("subsingleton", "has-generic-point"), ("rigid",),
    ):
        assert h == "zfc"
        prefixes[x["rigid"]] = w
    assert len(prefixes) == 2
    axes = (*chains.SIZE, *LOCAL, *COVERS)
    for y, hyp, name in matching(
        th, decisions, ("artinian", "t0", "hereditarily-connected"),
        ("finite", CLOSED), axes,
    ):
        # A lower ordinal without a last point is rigid, completely
        # normal, extremally disconnected, and has no closed point.
        base = {
            **y, "artinian": True, "t0": True, CN: True, CLOSED: False,
            "connected": False, FINITE: True,
        }

        def components(ed, z, w):
            """Z and W are two further types. Use W only for the last pattern."""
            a, b = f"copies({name})", f"copies({z})"
            cases = [
                (name, z, True, True, False, True),
                (a, z, False, True, False, True),
                (a, b, False, True, True, False),
                (f"copies({a})", z, False, False, True, True),
            ]
            if ed:
                cases.append((f"sum({a},{b})", w, False, True, True, True))
            else:
                cases.append((a, w, False, True, True, True))
            for left, right, rigid, ab, stab, fixed in cases:
                f = {
                    **base, ED: ed, "rigid": rigid, ABELIAN: ab, STAB: stab, HFPP: fixed,
                }
                yield f, hyp, f"sum({left},{right})"

        yield from components(
            False, f"prefix({prefixes[True]},{name})", f"prefix({prefixes[False]},{name})"
        )
        if not y[LOCAL[0]] and (not y[LOCAL[1]] or y["countable"]):
            # Use a, a+a, (a+a)+(a+a). The locality signs now agree.
            z = f"repeat-order({name})"
            yield from components(True, z, f"repeat-order({z})")
        if not y["countable"]:
            # Two pairs of countable chains of different order type,
            # and one uncountable chain. The pairs rule out countable compactness.
            f = {
                **base, "countably-compact": False, ED: True, "rigid": False,
                ABELIAN: True, STAB: True, HFPP: True,
            }
            yield f, hyp, f"sum(sum(copies(omega),copies(repeat-order(omega))),{name})"


def forest(c, th, decisions):
    for page, name in PAGES.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample." + name):
            raise ValueError("unexpected theorem linkage", page)
    return attachments.close(th, models(th, decisions))

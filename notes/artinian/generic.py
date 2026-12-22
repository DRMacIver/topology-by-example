"""A connected arm without a generic point and a rigid arm with one."""

from topology_by_example.profile_dag import OperatorEngine, decode_profile

import attachments
import chains
import ends
import normal
from attachments import CUT
from ends import ABELIAN, CLOSED, CWH, DIM, FINITE, HFPP, PSEUDO, STAB, TORSION

FPP = "fixed-point-property"
GENERIC = "has-generic-point"
ULTRA = "ultraconnected"
GROUP = ("rigid", STAB, FINITE, "countable-homeomorphism-group", ABELIAN, TORSION)
COVERS = ("locally-countable", "locally-finite", "compact", "countably-compact", "coherent",
          "lindelof")
PAGES = {
    "artinian-generic-arms": "GenericRoot.properties",
    "artinian-generic-arms-fixed": "GenericRoot.fixed",
    "artinian-generic-arm-retract": "GenericRoot.fixed_of_arm",
    "sum-invariant-generic-point": "GenericRoot.invariant",
    "sum-invariant-action-tests": "HomeoGroups.sum_action_tests",
    "sum-closed-point-controls": "GenericRoot.arm_control",
    "product-countable-closed-subsets": "RigidChainProduct.countable_closed_iff",
}


def first_arms(th, decisions, e):
    """U=F×Y. Restrict to upper arms with at most one closed point."""
    op = e.operators["product"]
    fields = ("artinian", "t0", *chains.SIZE, *COVERS, *GROUP, CLOSED, ULTRA, "connected", GENERIC, FPP)
    plan = e.slice_plan(fields)
    partners = [m for m in ends.models() if m[0][ULTRA]]
    inputs = normal.matching(th, decisions, ("finite", "t0", "connected"),
                             ("empty-space-property", GENERIC),
                             ("finite", "t0", "connected", "subsingleton", GENERIC,
                              "empty-space-property", *GROUP, HFPP, ULTRA, PSEUDO, CWH, FPP))
    for x, guard, label in inputs:
        assert guard == "zfc" and not x["subsingleton"]
        eligible = [m for m in partners if not m[0][CLOSED] or x[ULTRA]]
        left = e.arg_literals(x, op.arg1_offset)
        right = [e.arg_literals(y, op.arg2_offset)
                 + e.arg_literals(ends.conclusions(x, y, large), op.result_offset)
                 for y, large, _, _ in eligible]
        outputs = e.evaluate_edge_literals_each("product", left, right, plan)
        for (y, large, hyp, tail), z in zip(eligible, outputs, strict=True):
            if z is None:
                raise ValueError("incomplete first arm", label, tail)
            u = decode_profile(z, fields)
            assert u["connected"] and not u[GENERIC] and not u["finite"]
            assert not u[CLOSED] or u[ULTRA] and u[FPP]
            assert u[ULTRA] == x[ULTRA]
            yield u, large, hyp, f"product({label},{tail})", tail


def second_arms(th, decisions):
    """Two finite rigid choices and two countable rigid ends."""
    fields = ("artinian", "t0", *chains.SIZE, *COVERS, CLOSED, CWH, FPP, GENERIC, "rigid", ULTRA)
    for v, guard, name in normal.matching(
        th, decisions, ("finite", "t0", GENERIC, "rigid", FPP), (), fields
    ):
        if v["subsingleton"] or not v[CWH]:
            assert v[CLOSED] and guard == "zfc"
            yield v, False, name
    for v, large, g, name in ends.models():
        if name in ("end(aleph0,R,1,1,local)", "end(aleph0,R,1,0,fork)"):
            assert g == "zfc" and not large
            yield v, large, name


def applications(th, decisions, e):
    """Add a singleton or a two-point chain below the disjoint union of the arms."""
    small = list(second_arms(th, decisions))
    mirrors = {w: (v, large, w) for v, large, _, w in ends.models() if v["rigid"]}
    op = e.operators["sum"]
    fields = (*chains.SIZE, *COVERS, CLOSED)
    plan = e.slice_plan(fields)
    seen = set()
    for u, large, g, name, tail in first_arms(th, decisions, e):
        pieces = tail.split(",")
        pieces[1] = "R"
        mirror = mirrors[",".join(pieces)]
        for v, wide, w in [*small, mirror]:
            assert v[GENERIC] and v["rigid"]
            if v["compact"] and v[ULTRA] and not v["subsingleton"]:
                continue
            sig = tuple(u.values()), large, g, w
            if sig in seen:
                continue
            seen.add(sig)
            probe = e.arg_literals(u, op.arg1_offset) + e.arg_literals(v, op.arg2_offset)
            z = e.evaluate_edge_literals("sum", probe, plan)
            if z is None:
                raise ValueError("incomplete sum of arms", name, w)
            r = decode_profile(z, fields)
            if r["compact"]:
                assert u[FPP] and FPP in v
            group = {p: u[p] for p in GROUP}
            for cut in (False, True):
                facts = {
                    **r, **group, "artinian": True, "t0": True, GENERIC: True, HFPP: True,
                    "normal": False, FPP: r["compact"] and v[FPP], PSEUDO: large and wide,
                    CWH: v[CWH] and not (u[CLOSED] and v[CLOSED]), DIM: u[ULTRA] and v[ULTRA],
                    CUT: cut,
                }
                yield facts, g, f"arms({name},{w},{int(cut)})"


def generic(c, th, decisions):
    for page, decl in (ends.DEPENDENCIES | PAGES).items():
        t = c.theorems[page]
        if (t.kind != "general" or t.status != "lean" or t.axioms
                or t.lean != "TopologyByExample." + decl):
            raise ValueError("unexpected theorem linkage", page)
    with OperatorEngine(c, th, only={"product", "sum"}) as e:
        return attachments.close(th, applications(th, decisions, e))

"""Attach chains at closed points and retain closed or isolated cut points."""

import attachments
import ends
import chains
from marked_commuting import product_controls
from marked_cuts import ATTACH, PAGES, finite_apps, large_apps
from marked_infinite import SIZES, BY_SIG, collect
from marked import guard, solve_quotients, KQ
from products import hypotheses
from topology_by_example.profile_dag import decode_profile, OperatorEngine


def applications(th, decisions, closed):
    """Make every closed point a cut, or put an isolated cut beside each closed point."""

    names = set(attachments.PRESERVED) | {
        "collectionwise-hausdorff",
        "pseudonormal",
        "normal",
        "dim-at-most-one",
    }
    bits = {p: 1 << (th.var[p] - 1) for p in names}
    include = sum(
        1 << (th.var[p] - 1)
        for p in ("artinian", "connected", "t0", "has-closed-point")
    )
    forbid = 1 << (th.var["finite"] - 1)
    mask = sum(bits.values())
    seen = set()
    for key, (hyp, w) in decisions.items():
        if key & include != include or key & forbid:
            continue
        state = key & mask, hyp
        if state in seen:
            continue
        seen.add(state)
        f = {p: bool(key & b) for p, b in bits.items()}
        f.update(
            {"has-closed-point": True, "has-cut-point": True, "extremally-disconnected": False}
        )
        if closed:
            yield f, hyp, f"cap({w})"
        else:
            f.update({"normal": False, "pseudonormal": False, "collectionwise-hausdorff": False})
            yield f, hyp, f"spur({w})"


def sources(th, caps, case):
    models = {name: facts[ends.CWH] for facts, _, _, name in ends.models()}
    for key, (hyp, w) in caps.items():
        if case is not None and hyp != case:
            continue
        r = decode_profile(key, th.all_props)
        lo = BY_SIG[tuple(r[p] for p in chains.SIZE)]
        if w.startswith("spur("):
            # Only the closed points need be controlled since all isolated
            # points will be retained. This is supplied by isolated_spurs.
            yield key, hyp, r, w, lo, True
            continue
        assert w.startswith("cap(") and w.endswith(")")
        orig = w[4:-1]
        match = ATTACH.fullmatch(orig)
        control = models.get(match[2], False) if match else all(product_controls(orig))
        yield key, hyp, r, w, lo, control


def finite(c, th, caps):
    """Keep a closed point for cap, all nonclosed isolated points for spur."""

    for key, hyp, r, w, lo, control in sources(th, caps, None):
        k = SIZES[lo]
        if guard(k) != hyp:
            continue
        closed = w.startswith("cap(")
        for f, label in finite_apps(r, w, k, closed, control):
            if f["has-closed-point" if closed else "has-isolated-point"]:
                yield key, k, f, label


def large(c, th, caps, case):
    n = th.nvars
    with OperatorEngine(c, th, only={KQ}) as engine:
        cnf = engine.operators[KQ].clauses
        mask = sum(
            1 << j
            for j in {
                abs(i) - n - 1
                for cl in cnf
                if any(abs(l) <= n for l in cl)
                for i in cl
                if abs(i) > n
            }
        )
    extra = {
        "van-douwen-d-space",
        "collectionwise-hausdorff",
        "locally-countable",
        "pseudonormal",
        "homeomorphism-fixed-point-property",
        "countable",
        "cardinality-at-most-c",
    }
    mask |= sum(1 << (th.var[p] - 1) for p in extra)
    seen = set()
    for key, hyp, r, w, lo, _ in sources(th, caps, case):
        for j in ([0] if lo else []) + list(range(lo, len(SIZES))):
            k, total = SIZES[j], SIZES[max(lo, j)]
            if case is None:
                if hyp not in hypotheses(guard(total)):
                    continue
            elif total.c_cmp <= 0:
                continue
            state = key & mask, total.name, k.name
            if state in seen:
                continue
            seen.add(state)
            closed = w.startswith("cap(")
            for f, label in large_apps(r, w, total, k, closed):
                if f["has-closed-point" if closed else "has-isolated-point"]:
                    yield key, total, f, label


def marked_caps(c, th, decisions):
    pages = {
        **PAGES,
        "artinian-chains-below-all-closed-points": "ChainAttachment.all_closed_cuts",
        "artinian-isolated-cut-beside-closed-point": "ChainAttachment.isolated_spurs",
    }
    for page, name in pages.items():
        t = c.theorems[page]
        if (
            t.status != "lean"
            or t.kind != "general"
            or t.axioms
            or t.lean != "TopologyByExample." + name
        ):
            raise ValueError("unexpected theorem linkage", page)
    result = {}
    for closed in (True, False):
        caps = attachments.close(th, applications(th, decisions, closed))
        for part in (solve_quotients(c, th, finite(c, th, caps)), collect(c, th, caps, large)):
            for key, choice in part.items():
                if result.setdefault(key, choice)[0] != choice[0]:
                    raise ValueError("conflicting guards", key)
    return result

"""Marks at the ends of a quotient with a generic or focal point."""

from topology_by_example.profile_dag import decode_profile

import chains
from marked import guard
from marked_infinite import BY_SIG, SIZES, collect, large_facts
from marked_motion import (
    CLOSED, CUT, CWH, DIM, FINITE, HFPP, KERNEL, OPEN, PSEUDO, STAB, TORSION, sizes,
)
from marked_sparse import sparse_facts

GENERIC = "has-generic-point"
FOCAL = "has-focal-point"
PATHS = "locally-injectively-path-connected"


def sources(th, decisions):
    """Pick complete quotients with one of the two endpoints and a closed point."""
    required = sum(1 << (th.var[p] - 1) for p in ("artinian", "t0", CLOSED, "connected"))
    forbidden = 1 << (th.var["finite"] - 1)
    ends = sum(1 << (th.var[p] - 1) for p in (GENERIC, FOCAL))
    seen = set()
    for key, (hyp, name) in sorted(decisions.items()):
        if key & required != required or key & forbidden or not key & ends:
            continue
        r = decode_profile(key, th.all_props)
        if r[GENERIC] == r[FOCAL]:
            continue
        if not r[GENERIC] and not r[CUT]:
            continue
        lo = BY_SIG[tuple(r[p] for p in chains.SIZE)]
        if guard(SIZES[lo]) != hyp:
            continue
        sig = lo, tuple(r[p] for p in (
            GENERIC, FOCAL, "coherent", "compact", "countably-compact", "locally-countable",
            "locally-finite", "lindelof", CUT, DIM, CWH, "rigid", "completely-normal", PSEUDO,
        ))
        if sig in seen:
            continue
        seen.add(sig)
        yield key, r, lo, hyp, name


def generic(r, lo, hyp, name, case):
    """Doubling the sole closed point retains any cut at the generic point.

    Alternatively retain one closed point and prescribe the isolated fibre.
    Nonfocality then excludes both pseudonormality and the D property.
    """
    if r["rigid"] and r[CWH] and case is None:
        k = SIZES[lo]
        facts = {
            **sparse_facts(r, k, 2), CLOSED: False, OPEN: True, STAB: False,
            CUT: r[CUT], CWH: True, HFPP: True, KERNEL: False,
        }
        yield k, facts, f"double-unique-closed({name})"
    for k, total, _ in sizes(lo, False, case, hyp):
        if k.finite:
            continue
        for opened, paths in ((True, False), (False, True), (False, False)):
            if paths and k.c_cmp < 0:
                continue
            facts = {
                **large_facts(r, total, k), CLOSED: True, OPEN: opened, STAB: True, HFPP: True,
                CUT: opened and r[CUT], CWH: True, KERNEL: False, PSEUDO: False, PATHS: paths,
            }
            yield total, facts, f"keep-closed({name},{k.name},{int(opened)},{int(paths)})"


def focal(r, lo, hyp, name, case):
    """A retained focal point keeps the cut. Choose finite or cofinite support."""
    if not r["rigid"]:
        return
    for opened in (False, True):
        for ab in (False, True):
            for k, total, _ in sizes(lo, ab, case, hyp):
                facts = {
                    CLOSED: True, OPEN: opened, STAB: True, HFPP: True, CWH: True,
                    CUT: True, KERNEL: True, PSEUDO: True,
                }
                if k.finite:
                    for cofinite in (False, True):
                        f = {**sparse_facts(r, total, k.finite), **facts, TORSION: True,
                             FINITE: not cofinite}
                        yield total, f, f"focal({name},{k.name},{int(opened)},{int(cofinite)})"
                else:
                    for paths in (False, True) if not opened and k.c_cmp >= 0 else (False,):
                        f = {**large_facts(r, total, k), **facts, PATHS: paths}
                        yield total, f, f"focal({name},{k.name},{int(opened)},{int(paths)})"


def applications(c, th, seeds, case):
    for key, r, lo, hyp, name in seeds:
        if case is not None and hyp != case:
            continue
        use = generic if r[GENERIC] else focal
        for total, facts, label in use(r, lo, hyp, name, case):
            yield key, total, facts, label


def generic_marks(c, th, decisions):
    """Test the original closed-point and symmetry conclusions on each chosen quotient."""
    base = "MarkedFibres.InfiniteBase."
    pages = {
        "artinian-generic-unique-closed": base + "unique_closed",
        "artinian-double-closed-point": base + "double_closed",
        "generic-closed-point-not-cut": "HasGenericPoint.closed_not_cut",
        "indiscrete-fibres-retain-one-closed-point": base + "endpoint_tests",
        "indiscrete-fibres-retain-one-large": base + "endpoint_large",
        "indiscrete-fibres-retain-one-finite": base + "endpoint_finite",
    }
    for page, decl in pages.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample." + decl):
            raise ValueError("unexpected theorem linkage", page)
    return collect(c, th, list(sources(th, decisions)), applications)

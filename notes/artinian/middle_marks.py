"""Retain a single nonisolated point and leave all closed points unmarked."""

from topology_by_example.profile_dag import decode_profile

import chains
from marked import guard
from marked_infinite import BY_SIG, SIZES, collect, large_facts
from marked_motion import (
    ABELIAN, CLOSED, CUT, CWH, FINITE, HFPP, KERNEL, OPEN, PSEUDO, STAB, TORSION, sizes,
)
from marked_sparse import sparse_facts

GENERIC = "has-generic-point"
FOCAL = "has-focal-point"
PATHS = "locally-injectively-path-connected"


def sources(th, decisions):
    """Use complete quotients carrying a generic point, or lacking cuts."""
    required = sum(1 << (th.var[p] - 1) for p in ("artinian", "t0", "connected"))
    forbidden = 1 << (th.var["finite"] - 1)
    generic = 1 << (th.var[GENERIC] - 1)
    closed = 1 << (th.var[CLOSED] - 1)
    focal = 1 << (th.var[FOCAL] - 1)
    local = 1 << (th.var["locally-finite"] - 1)
    cut = 1 << (th.var[CUT] - 1)
    seen = set()
    for key, (hyp, name) in sorted(decisions.items()):
        if key & required != required or key & forbidden:
            continue
        keep = key & generic and key & closed and not key & focal
        finite = key & local and not key & cut and not key & closed
        if not (keep or finite):
            continue
        r = decode_profile(key, th.all_props)
        lo = BY_SIG[tuple(r[p] for p in chains.SIZE)]
        if guard(SIZES[lo]) != hyp:
            continue
        sig = lo, tuple(r[p] for p in (
            GENERIC, CLOSED, "coherent", "compact", "countably-compact", "locally-countable",
            "locally-finite", "lindelof", CUT, "dim-at-most-one", "completely-normal", PSEUDO,
            "ultraconnected", "hereditarily-connected", "contractible", "pointed-contractions",
        ))
        if sig in seen:
            continue
        seen.add(sig)
        yield key, r, lo, hyp, name


def applications(c, th, seeds, case):
    """An infinite maximum fibre size, or finite fibres without a uniform bound."""
    for key, r, lo, hyp, name in seeds:
        if case is not None and hyp != case:
            continue
        fixed = {CLOSED: False, STAB: True, HFPP: True, CWH: True, KERNEL: False}
        if not r[CLOSED]:
            if case is None:
                for opened in (False, True):
                    total = SIZES[lo]
                    f = {
                        **sparse_facts(r, total, 3), **fixed, OPEN: opened, TORSION: False,
                        FINITE: False, ABELIAN: False,
                    }
                    yield key, total, f, f"unbounded-middle({name},{int(opened)})"
            continue
        for k, total, _ in sizes(lo, False, case, hyp):
            if k.finite:
                continue
            for opened, paths in ((True, False), (False, True), (False, False)):
                if paths and k.c_cmp < 0:
                    continue
                facts = {
                    **large_facts(r, total, k), **fixed, OPEN: opened,
                    CUT: opened and r[CUT], PSEUDO: False, PATHS: paths,
                }
                label = f"keep-middle({name},{k.name},{int(opened)},{int(paths)})"
                yield key, total, facts, label


def middle_marks(c, th, decisions):
    """Choose one fixed singleton in addition to any retained isolated points."""
    pages = {
        "indiscrete-fibres-retain-middle": "middle_tests",
        "indiscrete-fibres-retain-middle-large": "middle_large",
        "indiscrete-fibres-retain-middle-growing": "growing_middle",
    }
    for page, decl in pages.items():
        t = c.theorems[page]
        if (t.status != "lean" or t.kind != "general" or t.axioms
                or t.lean != "TopologyByExample.MarkedFibres.InfiniteBase." + decl):
            raise ValueError("unexpected theorem linkage", page)
    return collect(c, th, list(sources(th, decisions)), applications)

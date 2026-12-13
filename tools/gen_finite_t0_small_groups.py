"""Reuse three small finite-group cores for the concrete catalogue."""

import argparse

import gen_finite_t0_compact as compact
import gen_finite_t0_cosets as cosets
import gen_finite_t0_finite_pi as finite

OUTPUT = finite.DIRECTORY / "FiniteT0SmallGroups.lean"


EIGHT = OUTPUT.with_name("FiniteT0SmallGroupsEight.lean")


def eight_rows():
    return {w: cosets.ROWS[w] for w in (2181046400, 2181047424, 2181046272, 2181047296)}


def rows():
    return {w: module.ROWS[w] for module, words in [
        (cosets.regular, [2182094976, 2182095040]),
        (cosets.reuse, [2182096000, 2182096064, 2182095872]),
        (cosets.regular, [2182094848]),
    ] for w in words}


def generate(eight=False):
    torsion = cosets.reuse.torsion
    orders = eight_rows() if eight else rows()
    cores, _ = torsion.partition(orders)
    target = "cosetPres3" if eight else "finiteAlt1"
    assert {cosets.target(c).lean for c in cores} == {target}
    imports = ["CompactCommon"] if eight else ["CompactPart1", "CompactPart5"]
    imports.extend(["FastPerm", "FastPairs", "FastPieces", "FastLiteral"])
    description = ("The order-eight presentation uses a coset table and its permutation action."
                   if eight else "The order-six presentation is shared with the support certificates.")
    header = finite.graphs.header(imports, "Cores with finite nonabelian fundamental group",
                                  description)
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_small_groups.py")
    em = cosets.gc.Emitter()
    em.add(header)
    if eight:
        groups = cosets.groups({target})
        em.add(groups[groups.index("namespace TopologyByExample.GroupCert.Examples"):])
    else:
        # The original module also imports declarations extracted into CompactCommon.
        forced = OUTPUT.with_name("FiniteT0ReducedForcedProducts.lean").read_text()
        em.add(forced.split("@[expose] public section", 1)[1])
    prefix = "SmallGroupEight" if eight else "SmallGroup"
    torsion.emit_components(em, list(enumerate(cores)), prefix, cosets.target)
    namespace = "TopologyByExample.FinitePoset.SmallGroups" + ("Eight" if eight else "")
    body = [em.render(), f"""namespace {namespace}

open MapSearch Pi1Cert.Examples
"""]
    named = [(f"{prefix[0].lower()}{prefix[1:]}{i}", c) for i, c in enumerate(cores)]
    text = finite.row_body(body, namespace, named, orders, sorted(orders), try_squares=True,
                           reuse_free_aut=True, sat_maps=True, reverse_domains=True, compact_maps=True)
    return compact.group_literals(compact.reuse_upper_sets(compact.column_checks(text), packed=True))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    check = parser.parse_args().check
    for path, eight in [(OUTPUT, False), (EIGHT, True)]:
        text = generate(eight)
        if check:
            if path.read_text() != text:
                raise SystemExit(f"Stale file {path}")
        else:
            path.write_text(text)

"""Reuse three small finite-group cores for the concrete catalogue."""

import argparse

import gen_finite_t0_compact as compact
import gen_finite_t0_cosets as cosets
import gen_finite_t0_finite_pi as finite

OUTPUT = finite.DIRECTORY / "FiniteT0SmallGroups.lean"


def rows():
    return {w: module.ROWS[w] for module, words in [
        (cosets.regular, [2182094976, 2182095040]),
        (cosets.reuse, [2182096000, 2182096064, 2182095872]),
        (cosets.regular, [2182094848]),
        (cosets, [2181046400, 2181047424, 2181046272, 2181047296]),
    ] for w in words}


def generate():
    torsion = cosets.reuse.torsion
    orders = rows()
    cores, _ = torsion.partition(orders)
    names = {cosets.target(c).lean for c in cores}
    assert names == {"finiteAlt1", "cosetPres3"}
    imports = ["CompactPart1", "CompactPart5", "CompactPart0", "FastPerm", "FastPairs",
               "FastPieces", "FastLiteral"]
    header = finite.graphs.header(imports, "Three cores with finite nonabelian fundamental groups",
                                  """The order-six presentation is shared with the support certificates.
The order-eight presentation uses a coset table and its permutation action.""")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_small_groups.py")
    em = cosets.gc.Emitter()
    em.add(header)
    # Importing the original module would redeclare the square checks
    # already extracted into CompactPart0.
    forced = OUTPUT.with_name("FiniteT0ReducedForcedProducts.lean").read_text()
    em.add(forced.split("@[expose] public section", 1)[1])
    groups = cosets.groups({"cosetPres3"})
    em.add(groups[groups.index("namespace TopologyByExample.GroupCert.Examples"):])
    torsion.emit_components(em, list(enumerate(cores)), "SmallGroup", cosets.target)
    namespace = "TopologyByExample.FinitePoset.SmallGroups"
    body = [em.render(), f"""namespace {namespace}

open MapSearch Pi1Cert.Examples
"""]
    named = [(f"smallGroup{i}", c) for i, c in enumerate(cores)]
    text = finite.row_body(body, namespace, named, orders, sorted(orders), try_squares=True,
                           reuse_free_aut=True, sat_maps=True, reverse_domains=True, compact_maps=True)
    return compact.group_literals(compact.reuse_upper_sets(compact.column_checks(text), packed=True))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    if parser.parse_args().check:
        if OUTPUT.read_text() != generate():
            raise SystemExit(f"Stale file {OUTPUT}")
    else:
        OUTPUT.write_text(generate())

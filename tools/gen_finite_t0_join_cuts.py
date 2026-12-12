"""Certify the homology of the join of two circles and two cuts."""

import argparse

from gen_finite_t0_klein import compact, finite

OUTPUT = finite.DIRECTORY / "FiniteT0FastJoinCuts.lean"


def generate() -> str:
    header = finite.graphs.header(
        ["FullHomologyCertValues"],
        "Homology of the double cylinder of the two torus projections",
        """The two circles occupy the first eight positions. The torus follows,
with the second coordinate varying fastest. Each cut removes one
cover of the origin in this torus.""")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_join_cuts.py")
    circle = (1, 2, 7, 11)
    caps = circle + tuple(mask << 4 for mask in circle)
    torus = tuple(sum(y << (4 * i) for i in range(4) if x >> i & 1)
                  for x in circle for y in circle)
    proofs = []
    for name, cut in (("JoinFull", None), ("JoinFirst", 8), ("JoinSecond", 2)):
        masks = caps + tuple(
            circle[j % 4] | circle[j // 4] << 4 | (m - (j == cut)) << 8
            for j, m in enumerate(torus)
        )
        description = "The whole join." if cut is None else f"Remove the edge from 8 to {8 + cut}."
        cert, _ = finite.hom.lean_fast_certificate(name, masks, description)
        proofs.append(cert)
    return compact.column_checks(header + """
namespace TopologyByExample.FinitePoset.HomologyCert

open Code

set_option linter.longDeclaration false

""" + "\n".join(proofs) + """
end TopologyByExample.FinitePoset.HomologyCert
""")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    if parser.parse_args().check:
        if OUTPUT.read_text() != generate():
            raise SystemExit(f"stale generated file {OUTPUT}")
    else:
        OUTPUT.write_text(generate())

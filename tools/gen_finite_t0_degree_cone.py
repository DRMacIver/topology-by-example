"""Certify the homology of a double cylinder followed by a cone."""

import argparse

from gen_finite_t0_klein import compact, finite

OUTPUT = finite.DIRECTORY / "FiniteT0FastDegreeCone.lean"


def product(a, b):
    """Principal ideals in lexicographic order."""
    return tuple(sum(y << (len(b) * i) for i in range(len(a)) if x >> i & 1)
                 for x in a for y in b)


def generate() -> str:
    header = finite.graphs.header(
        ["FullHomologyCertValues"],
        "Homology after attaching along a double cover of a circle",
        """The first eight points form a circle, followed by a sixteen-point
torus. The next thirty-two form their shared cylinder domain. Finally
there is a cone point and the horizontal attaching circle.""")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_degree_cone.py")
    circle = (1, 2, 7, 11)
    cover = (1, 2, 4, 8, 19, 38, 76, 137)
    degree = (0, 1, 0, 1, 2, 3, 2, 3)
    torus = product(circle, circle)
    domain = product(cover, circle)
    masks = cover + tuple(x << 8 for x in torus)
    masks += tuple(cover[i // 4] | torus[4 * degree[i // 4] + i % 4] << 8 | m << 24
                   for i, m in enumerate(domain))
    masks += (1 << 56,) + tuple(torus[4 * i] << 8 | 1 << 56 | m << 57
                              for i, m in enumerate(circle))
    cert, _ = finite.hom.lean_fast_certificate("DegreeCone", masks, "The mapping cone.")
    return compact.column_checks(header + """
namespace TopologyByExample.FinitePoset.HomologyCert

open Code

set_option linter.longDeclaration false

""" + cert + """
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

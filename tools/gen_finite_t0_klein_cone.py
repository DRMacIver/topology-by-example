"""Certify the homology of the cone on the vertical circle in the Klein bottle."""

import argparse

from gen_finite_t0_klein import KLEIN, compact, finite

OUTPUT = finite.DIRECTORY / "FiniteT0FastKleinCone.lean"


def generate() -> str:
    header = finite.graphs.header(
        ["FullHomologyCertValues"],
        "Homology of a mapping cone on the Klein bottle",
        """The first sixteen points form the Klein bottle. The next point is
the cone point. The last four points form the attaching circle.""")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_klein_cone.py")
    circle = (1, 2, 7, 11)
    axis = (0, 2, 8, 10)
    masks = KLEIN + (1 << 16,) + tuple(
        KLEIN[x] | (1 << 16) | (m << 17) for x, m in zip(axis, circle, strict=True))
    cert, _ = finite.hom.lean_fast_certificate("KleinCone", masks, "The mapping cone.")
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

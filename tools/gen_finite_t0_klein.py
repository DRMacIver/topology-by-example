"""Certify two semiregular extensions of the sixteen-point Klein bottle model."""

from __future__ import annotations

import argparse

import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite

OUTPUT = finite.DIRECTORY / "FiniteT0FastKlein.lean"
KLEIN = (1, 2, 4, 8, 19, 35, 76, 140, 261, 522, 1029, 2058, 4959, 9135, 19567, 35999)


def rows() -> dict[int, tuple[int, ...]]:
    # Split the edges labelled 4 and 8 into two-element chains to break
    # symmetries. The other model retains a fixed-point-free automorphism.
    split = (1, 2, 4, 8, 19, 51, 67, 140, 268, 517, 1541, 2058, 4101, 8202, 20159,
             36687, 78031, 143679)

    def decorate(core, points):
        return core + tuple((1 << i) | core[x] for i, x in enumerate(points, len(core)))

    return {2222990464: decorate(KLEIN, (0, 1, *range(4, 12))),
            2224039104: decorate(split, range(4, 14))}


def generate() -> str:
    header = finite.graphs.header(
        ["FullAsphericalCertExamples", "FullPi1CertKleinQuotient", "FullHomologyCertValues",
         "FastPerm", "FastPairs"],
        "Two semiregular spaces with the homotopy type of the Klein bottle model",
        """The two orders dismantle to the same quotient of a product of circles.
One is rigid. The other admits a fixed-point-free automorphism, and all its
automorphisms commute.""")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_klein.py")
    header = header.replace("module\n", "module\n\npublic import "
                            "TopologyByExample.Slices.FiniteT0.MapSearchCode\n", 1)
    cert, _ = finite.hom.lean_fast_certificate("Klein16", KLEIN, "The sixteen-point quotient.")
    namespace = "TopologyByExample.FinitePoset.FastKlein"
    body = [header, """namespace TopologyByExample.FinitePoset.HomologyCert

open Code

set_option linter.longDeclaration false
""", cert, f"""end TopologyByExample.FinitePoset.HomologyCert

namespace {namespace}

open MapSearch Pi1Cert.Examples

/-- All nine homotopy coordinates of the common core. -/
def kleinQuotientData : ComponentHomotopyData kleinQuotientCode :=
  .ofFast ⟨false, false, false, true⟩ true kleinQuotient_pi1Values
    (iff_of_true AsphericalCertExamples.kleinCode_aspherical rfl)
    HomologyCert.Klein16.ok HomologyCert.Klein16.low_ok
"""]
    text = finite.row_body(body, namespace, [("kleinQuotient", KLEIN)], rows(), sorted(rows()),
                           compact_maps=True)
    return compact.column_checks(text.replace("orderAutomorphismsCommute_of_involutions",
                                              "orderAutomorphismsCommute_of_run"))


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    text = generate()
    if args.check:
        if OUTPUT.read_text() != text:
            raise SystemExit(f"stale generated file {OUTPUT}")
    else:
        OUTPUT.write_text(text)


if __name__ == "__main__":
    main()

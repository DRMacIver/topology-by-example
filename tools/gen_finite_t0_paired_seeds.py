"""Certify the five summands used in the symmetric wedge orders."""

import argparse
from dataclasses import replace

import finite_t0_homology_certificates as hom
import finite_t0_pi1_certificates as pi
import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_regular as regular
import gen_finite_t0_witnesses as projected

OUTPUT = finite.DIRECTORY / "FiniteT0PairedSeeds.lean"

BLOCKS = {6: (1, 2, 7, 11, 31, 47),
 8: (1, 2, 7, 11, 31, 47, 127, 191),
 15: (1, 2, 7, 11, 19, 35, 87, 155, 271, 555, 1063, 3839, 4147, 13183, 21951),
 32: (1, 2, 4, 8, 16, 35, 67, 131, 274, 530, 1044, 2068, 4116, 8216, 16408, 32778,
      65546, 131084, 262156, 524309, 1048597, 2097177, 4334620, 8685854, 17109278,
      33753630, 67797567, 136610911, 269271199, 539168831, 1075126367, 2148745375),
 45: (1, 2, 4, 8, 16, 32, 64, 128, 256, 580, 1029, 2336, 4232, 8260, 16672, 32778,
      65808, 131105, 262273, 524291, 1048596, 2097424, 4194313, 8388865, 16777221,
      33554452, 67109024, 134217857, 268435466, 536871184, 1073741892, 2147483808,
      4294967362, 8589934611, 17179869505, 34359738442, 68719476904, 154690947563,
      360929493501, 652894609919, 1144772379647, 2285863708159, 4425378714111,
      8870226038271, 17607764121599)}


def opposite(order):
    return projected.restrict(projected.ups_of(order), list(reversed(range(len(order)))))


def targets():
    ico = regular.targets()[2]
    bundle = pi.gc.Bundle(ico.lean, ico.pres)
    rep = pi.gc.regular_rep(pi.gc.coset_table(bundle.kb), ico.pres.gens)
    exponent = next(k for k in range(1, rep.deg + 1) if rep.trace((0,) * k, 0) == 0)
    trivial = replace(pi.targets()["trivialPres"], own=False)
    return {6: trivial, 8: trivial, 15: trivial,
            32: replace(ico, own=True, torsion=((0,), exponent)), 45: pi.targets()["higmanPres"]}


def generate():
    imports = ["PairedBlocks", "FullPi1CertSphere", "FullHigmanPres", "FastLiteral"]
    header = finite.graphs.header(imports, "The five constituent orders of the paired wedges",
                                  """The 32-point order has group of order 120 and the 45-point
order has Higman's group. The remaining three orders are simply connected.""")
    em = pi.gc.Emitter()
    em.add(header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_paired_seeds.py"))
    em.add("""namespace TopologyByExample.FinitePoset.HomologyCert

open Code

set_option linter.longDeclaration false
""")
    for n, order in BLOCKS.items():
        cert, _ = hom.lean_fast_certificate(f"Seed{n}", order, f"The {n}-point summand.")
        em.add(cert)
    em.add("""end TopologyByExample.FinitePoset.HomologyCert

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples

open TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples
""")
    groups = targets()
    for n, order in BLOCKS.items():
        target = groups[n]
        model = pi.Model(f"seed{n}", "", f"the {n}-point summand", order, target.lean)
        cert = pi.certify_order(model, target, order, root=39 if n == 45 else 0)
        pi.emit_body(em, cert, existing_code=f"HomologyCert.Seed{n}.code")
    em.add(pi.FOOTER)
    em.add("""namespace TopologyByExample.FinitePoset.PairedBlocks

open Pi1Cert.Examples
""")
    for n, order in BLOCKS.items():
        sc, _, fin, tf = groups[n].values
        bits = " ".join(str(b).lower() for b in (sc, fin, tf, n != 15))
        em.add(projected.wrap(f"""/-- The {n}-point summand. -/
theorem seed{n} : Block seed{n}Code.Space {bits} :=
  ⟨seed{n}_pi1Values, HomologyCert.Seed{n}.agrees.trivialFirstHomology.mpr rfl,
    HomologyCert.Seed{n}.agrees.torsionFreeHomology⟩
"""))
        if n in (6, 8):
            em.add(f"""theorem centre{n} : Centre seed{n}Code.Space true true true true :=
  centreSphere seed{n} fun h ↦ Bool.false_ne_true
    (HomologyCert.Seed{n}.agrees.rationallyAcyclic.mp h)
""")
        else:
            rev = list(reversed(range(n)))
            em.add(projected.wrap(f"""/-- Order dual used for open gluings. -/
def dual{n} : Code := ⟨{list(opposite(order))}, by decide +kernel⟩

theorem piece{n} : Block dual{n}.Space {bits} :=
  seed{n}.reverse (e := {rev}) (g := {rev}) (by decide +kernel)
"""))
    em.add("end TopologyByExample.FinitePoset.PairedBlocks\n")
    return compact.group_literals(em.render())


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    if parser.parse_args().check:
        if OUTPUT.read_text() != generate():
            raise SystemExit(f"Stale file {OUTPUT}")
    else:
        OUTPUT.write_text(generate())

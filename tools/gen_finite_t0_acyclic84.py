"""Certify the archived 84-point acyclic order and its edge-path presentation."""

import argparse

import finite_t0_homology_certificates as hom
import finite_t0_pi1_certificates as pi
import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite

OUTPUT = finite.DIRECTORY / "FiniteT0Acyclic84.lean"

ORDER = (1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192, 16384, 32768, 65536,
 131072, 262144, 524288, 1048576, 2097152, 4194304, 8388608, 16777216, 50331649,
 67125252, 134283266, 285212928, 537003008, 1073762304, 2147518464, 4295008256,
 8590067712, 17180004352, 34359877632, 68736256000, 137439019017, 274877972528,
 549755820034, 1099511640576, 2199023256088, 4398046642212, 8796093056002,
 17592186071040, 35184372089192, 70368744186004, 140737488373120, 281474985361408,
 562949954732032, 1125899924144128, 2251799814471680, 4503599628156928,
 9007199261556736, 18014398518919168, 36028797036789760, 72057594048413696,
 144115188088438784, 288230376162197504, 576460752316006400, 1152921504624672768,
 2305843009236762624, 5800636320071024640, 9227875636482933312, 18453499473151394817,
 37974352058002702336, 73829197541363417088, 147659802457588629504,
 295735906405716856832, 590741666721830830080, 1181748482871710777472,
 2363759300421711036416, 4726707952910462877696, 16574381535829555150848,
 21220654917920172642432, 38378897053586209753051, 77035345889790550604930,
 152297476081027813212068, 306958162856567756554304, 609189617760225050231040,
 1216013963010553593184768, 3329281939934013158289404, 6355000177101134683439103,
 11493165487007719529381887)


def presentation():
    target = pi.targets()["higmanPres"]
    model = pi.Model("acyclic84", "", "the acyclic order", ORDER, target.lean)
    return pi.certify_order(model, target, ORDER, root=56)


def generate():
    imports = ["FullHigmanPres", "FullHomologyCertValues", "CompactPart1", "FastLiteral"]
    header = finite.graphs.header(imports, "An acyclic 84-point order with Higman's group",
                                  """The spanning tree rooted at point 56 gives an edge-path
presentation that reduces to the four cyclic relations of Higman's group.""")
    em = pi.gc.Emitter()
    em.add(header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_acyclic84.py")
           .replace("/-!", "import TopologyByExample.Crosswalk.AssertDecl\n\n/-!"))
    em.add("""namespace TopologyByExample.FinitePoset.HomologyCert

open Code

set_option linter.longDeclaration false
""")
    cert, _ = hom.lean_fast_certificate("Acyclic84", ORDER, "The archived 84-point order.")
    em.add(cert)
    em.add("""end TopologyByExample.FinitePoset.HomologyCert

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples

open TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples
""")
    pi.emit_body(em, presentation(), existing_code="HomologyCert.Acyclic84.code")
    em.add("""theorem acyclic84_acyclic : AcyclicSpace acyclic84Code.Space :=
  HomologyCert.Acyclic84.agrees.acyclic.mpr rfl

theorem acyclic84_fixed : OrderFixedPointProperty acyclic84Code.Space := by
  have : RationallyAcyclicSpace acyclic84Code.Space :=
    HomologyCert.Acyclic84.agrees.rationallyAcyclic.mpr rfl
  exact fixedPointProperty_iff.mp (FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace _)

assert_standard_axioms acyclic84_acyclic
assert_standard_axioms acyclic84_fixed
assert_standard_axioms acyclic84_pi1Values
""")
    em.add(pi.FOOTER)
    return compact.group_literals(em.render())


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    if parser.parse_args().check:
        if OUTPUT.read_text() != generate():
            raise SystemExit(f"Stale file {OUTPUT}")
    else:
        OUTPUT.write_text(generate())

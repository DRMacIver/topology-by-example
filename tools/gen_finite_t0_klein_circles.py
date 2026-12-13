"""Attach two exchanged circles to the Klein bottle and certify the marked orders."""

import argparse

import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_witnesses as projected
from finite_poset_constructions import add_maximal_points
from gen_finite_t0_klein import KLEIN
from gen_finite_t0_small_klein import comparison

OUTPUT = finite.DIRECTORY / "FiniteT0KleinCircles.lean"
CROWN = (1, 2, 4, 13, 22, 35)


def attach(order, joint):
    return CROWN[:-1] + tuple((m << 5) | (3 if i == joint else 0)
                             for i, m in enumerate(order))


HALF = attach(KLEIN, 12)
CORE = attach(HALF, 18)


def rows():
    return {75505792: add_maximal_points(CORE, [0, 5]),
            75506816: add_maximal_points(CORE, [0, 5, *range(14, 22)])}


def wedge(name, order, base, joint):
    n = len(order) - 5
    left = list(range(5, n + 5))
    right = list(range(5)) + [joint]
    return projected.wrap(f"""/-- Attach a six-point circle at point {joint}. -/
def {name}Code : Code := ⟨{projected.nat_list(order)}, by decide +kernel⟩

/-- The attached circle preserves these nine coordinates. -/
noncomputable def {name}Data : ComponentHomotopyData {name}Code :=
  ⟨values false false, attach (k := {base}Code) {base}Data.agrees
    ⟨{joint}, by decide⟩ (e := {left}) (f := {right})
    (m := {(2 ** n - 1) << 5}) (n := {sum(1 << j for j in right)})
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)⟩
""")


def generate():
    header = finite.graphs.header(
        ["SmallFibres", "FastPerfectWedge", "FastKlein", "FastPerm", "FastPairs", "FastPieces"],
        "Two exchanged circles on the Klein bottle",
        "One leaf on each circle breaks its reflection while retaining the free involution.")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_klein_circles.py")
    header = header.replace("/-!", "import TopologyByExample.Crosswalk.AssertDecl\n\n/-!")
    namespace = "TopologyByExample.FinitePoset.KleinCircles"
    body = [header, f"""namespace {namespace}

open MapSearch Pi1Cert.Examples FastKlein PerfectWedge

/-- The six-point circle. -/
def crown : Code := ⟨{list(CROWN)}, by decide +kernel⟩
""", comparison("Fold", "crown", "circle4Code", [0, 1, 2, 2, 2, 3],
                {"crown": CROWN, "circle4Code": (1, 2, 7, 11)}), """
private theorem connected {c : Code} (x : c.Space) (h : c.checkConnected = true) :
    PathConnectedSpace c.Space := by
  have : Nonempty c.Space := ⟨x⟩
  have := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr
    (c.checkConnected_eq_true_iff.mp h)
  exact PathPreconnectedSpace.pathConnectedSpace

theorem attach {c k : Code} {m n : ℕ} {e f : List ℕ}
    (a : (values false false).Agrees k.Space) (p : c.Space)
    (ha : c.embedCheck k e m = true) (hb : c.embedCheck crown f n = true)
    (hu : c.upperMask m = true) (hv : c.upperMask n = true)
    (hcov : m ||| n = 2 ^ c.n - 1) (hpt : m &&& n = 2 ^ p.val)
    (hc : c.checkConnected = true) (hk : k.checkConnected = true ∧ 0 < k.n) :
    (values false false).Agrees c.Space := by
  obtain ⟨u, hu'⟩ := Code.exists_equiv_of_embedCheck ha
  obtain ⟨v, hv'⟩ := Code.exists_equiv_of_embedCheck hb
  have := connected p hc
  have := connected (c := crown) ⟨0, by decide⟩ (by decide +kernel)
  have key := Code.wedge_of_masks p hu hv hcov hpt
  have := connected (c := k) ⟨0, hk.2⟩ hk.1
  have b := ReducedCircleComponents.circleData.agrees.of_sameCoordinates Fold.same
  exact agreesRight (r := true) (q := false) key
    ((finsetCoeHomeomorph _).trans (homeomorphOfOrderEquiv u hu').symm)
    ((finsetCoeHomeomorph _).trans (homeomorphOfOrderEquiv v hv').symm)
    a (b.aspherical.mpr rfl) b.trivialFirstHomology b.torsionFreeHomology
""", wedge("half", HALF, "kleinQuotient", 17), wedge("paired", CORE, "half", 23),
            "assert_standard_axioms pairedData\n"]
    text = finite.row_body(body, namespace, [("paired", CORE)], rows(), sorted(rows()),
                           compact_maps=True)
    text = text.replace("def row", "noncomputable def row")
    return compact.reuse_upper_sets(compact.column_checks(text), packed=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    if parser.parse_args().check:
        if OUTPUT.read_text() != generate():
            raise SystemExit(f"Stale file {OUTPUT}")
    else:
        OUTPUT.write_text(generate())

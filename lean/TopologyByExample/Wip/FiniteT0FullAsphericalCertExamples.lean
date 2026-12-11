/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.FiniteT0.Code
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertRetract
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertCovering
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertGraph
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertProduct

/-!
# Examples of the asphericity certificates

The four-point and eight-point circles have height one, so they are aspherical, and so is their
product. The product `C₈ × C₄` carries the free involution given by the half-turn of `C₈` and
the reflection of `C₄` exchanging its two maximal points; its quotient is a sixteen-point poset
`kleinCode` (it models the Klein bottle; this is not proved here). The quotient map satisfies
the order covering condition, checked by kernel computation, so `kleinCode` is aspherical.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.AsphericalCertExamples

/-- The four-point circle: two minimal points below two maximal points. -/
def circle4 : Code := ⟨[1, 2, 7, 11], by decide +kernel⟩

/-- The eight-point circle: minimal points `0, …, 3`, and maximal points `4, …, 7`, the point
`4 + i` above `i` and `i + 1 mod 4`. -/
def circle8 : Code := ⟨[1, 2, 4, 8, 19, 38, 76, 137], by decide +kernel⟩

/-- The quotient of `circle8 × circle4` by the free involution described in the module
docstring. -/
def kleinCode : Code :=
  ⟨[1, 2, 4, 8, 19, 35, 76, 140, 261, 522, 1029, 2058, 4959, 9135, 19567, 35999],
    by decide +kernel⟩

/-- The labels of the images of the points `(x, y)` of `circle8 × circle4`, at index `4x + y`. -/
def kleinTable : List ℕ :=
  [0, 1, 4, 5, 2, 3, 6, 7, 0, 1, 5, 4, 2, 3, 7, 6, 8, 9, 12, 13, 10, 11, 14, 15, 8, 9, 13, 12,
    10, 11, 15, 14]

/-- The quotient map `circle8 × circle4 → kleinCode`. -/
def kleinMap (p : circle8.Space × circle4.Space) : kleinCode.Space :=
  ⟨kleinTable.getD (4 * p.1.val + p.2.val) 0 % 16, Nat.mod_lt _ (by decide)⟩

instance : Nonempty circle4.Space := ⟨⟨0, by decide⟩⟩

instance : Nonempty circle8.Space := ⟨⟨0, by decide⟩⟩

theorem circle4_heightAtMostOne : HeightAtMostOne circle4.Space := by decide +kernel

theorem circle8_heightAtMostOne : HeightAtMostOne circle8.Space := by decide +kernel

theorem circle4_aspherical : AsphericalSpace circle4.Space :=
  asphericalSpace_of_heightAtMostOne circle4_heightAtMostOne

theorem circle8_aspherical : AsphericalSpace circle8.Space :=
  asphericalSpace_of_heightAtMostOne circle8_heightAtMostOne

theorem circle8_prod_circle4_aspherical : AsphericalSpace (circle8.Space × circle4.Space) :=
  CWComplexes.prod_aspherical_iff.mpr ⟨circle8_aspherical, circle4_aspherical⟩

theorem kleinMap_isOrderCovering : IsOrderCovering kleinMap := by decide +kernel

theorem kleinMap_surjective : Function.Surjective kleinMap := by decide +kernel

/-- The sixteen-point quotient `kleinCode` is aspherical. -/
theorem kleinCode_aspherical : AsphericalSpace kleinCode.Space :=
  have := circle8_prod_circle4_aspherical
  (kleinMap_isOrderCovering.asphericalSpace_iff kleinMap_surjective).mp this

assert_standard_axioms kleinMap_isOrderCovering
assert_standard_axioms kleinCode_aspherical
assert_standard_axioms TopologyByExample.FinitePoset.WeakComparison.holds_iff
assert_standard_axioms TopologyByExample.FinitePoset.sameWeakHomotopyCoordinates_of_comparability
assert_standard_axioms TopologyByExample.FinitePoset.holds_iff_of_anti
assert_standard_axioms TopologyByExample.FinitePoset.holds_iff_of_orderIso_prod
assert_standard_axioms TopologyByExample.FinitePoset.IsOrderCovering.asphericalSpace_iff
assert_standard_axioms TopologyByExample.FinitePoset.asphericalSpace_of_heightAtMostOne
assert_standard_axioms TopologyByExample.FinitePoset.isFreeGroup_fundamentalGroup_of_heightAtMostOne
assert_standard_axioms TopologyByExample.FinitePoset.not_asphericalSpace_of_monotone_retraction

end TopologyByExample.FinitePoset.AsphericalCertExamples

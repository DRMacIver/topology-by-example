/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.RothbergerTower
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.WeissCountablyCompact

/-!
# Weiss's theorem from the tower number

By Rothberger's theorem the pseudo-intersection number exceeds `ℵ₁` as soon as the tower number
does. Weiss's argument therefore gives compactness of every countably compact regular space with
closed sets `Gδ` under `𝔱 ≠ ℵ₁`, which `MA(ℵ₁)` implies.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample

/-- If the tower number is not `ℵ₁`, then neither is the pseudo-intersection number. -/
theorem aleph_one_lt_pseudoIntersectionNumber_of_towerNumber_ne (h : towerNumber ≠ aleph 1) :
    aleph 1 < CardinalCharacteristics.pseudoIntersectionNumber :=
  CardinalCharacteristics.aleph_one_le_pseudoIntersectionNumber.lt_of_ne fun he ↦
    h (CardinalCharacteristics.pseudoIntersectionNumber_eq_aleph_one_iff_towerNumber_eq.mp he.symm)

/-- Martin's axiom at `ℵ₁` makes the tower number larger than `ℵ₁`. -/
theorem towerNumber_ne_aleph_one_of_maAlephOne (h : SetTheory.MartinsAxiomKappa (aleph 1)) :
    towerNumber ≠ aleph 1 := fun he ↦
  (CardinalCharacteristics.aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne h).ne'
    (CardinalCharacteristics.pseudoIntersectionNumber_eq_aleph_one_iff_towerNumber_eq.mpr he)

/-- **Weiss.** If `𝔱 ≠ ℵ₁`, every countably compact regular space with closed sets `Gδ` is
compact. -/
theorem compactSpace_of_countablyCompact_regular_gdelta {X : Type*} [TopologicalSpace X]
    [CountablyCompactSpace X] [RegularSpace X] [h : GDeltaSpace X]
    (ht : towerNumber ≠ aleph 1) : CompactSpace X :=
  compactSpace_of_countablyCompact_regular_perfect (fun _ hs ↦ h.out hs)
    (aleph_one_lt_pseudoIntersectionNumber_of_towerNumber_ne ht)

end TopologyByExample

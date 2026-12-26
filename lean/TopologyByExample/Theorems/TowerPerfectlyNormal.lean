/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.RothbergerTower
public import TopologyByExample.Theorems.WeissCountablyCompact

/-!
# Countably compact perfectly normal spaces when the tower number exceeds `ℵ₁`

Weiss's theorem for `ℵ₁ < 𝔭` is `compactSpace_of_countablyCompact_regular_perfect`, proved by
Claude under the direction of Lucas Wiman. By Rothberger's theorem `𝔭 = ℵ₁` if and only if
`𝔱 = ℵ₁`, so the hypothesis can be stated with the tower number.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample

open CardinalCharacteristics

/-- If `ℵ₁ < 𝔱` then `ℵ₁ < 𝔭`. -/
theorem aleph_one_lt_pseudoIntersectionNumber_of_lt_towerNumber (ht : ℵ₁ < towerNumber) :
    ℵ₁ < pseudoIntersectionNumber :=
  aleph_one_le_pseudoIntersectionNumber.lt_of_ne fun he ↦
    ht.ne' (pseudoIntersectionNumber_eq_aleph_one_iff_towerNumber_eq.mp he.symm)

/-- If `ℵ₁ < 𝔱` then every countably compact perfectly normal space is compact. -/
theorem compactSpace_of_countablyCompact_perfectlyNormal_of_lt_towerNumber
    {X : Type*} [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X]
    (ht : ℵ₁ < towerNumber) : CompactSpace X :=
  compactSpace_of_countablyCompact_regular_perfect (fun _ hs ↦ hs.isGδ)
    (aleph_one_lt_pseudoIntersectionNumber_of_lt_towerNumber ht)

end TopologyByExample

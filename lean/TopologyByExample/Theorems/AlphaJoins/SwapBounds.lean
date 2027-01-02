/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaJoins.SwapModel
public import TopologyByExample.Theorems.AlphaBranch.Universal
public import TopologyByExample.Theorems.AlphaBranch.Sizes
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The bounding number as a sharp bound on orthogonal tests

Fewer than 𝔟 tests always give α₁. At 𝔟 arbitrary memberships can
destroy even α₄. Requiring almost disjointness still permits a
third-gap example of this size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

namespace Orthogonal

open scoped MeasureTheory

/-- Any family of fewer than 𝔟 tests gives the first α-property. -/
theorem one_of_small {A : Set (Set ℕ)} (hs : #A < boundingNumber) :
    @Space .one ℕ (topology A) := by
  let : MeasurableSpace A := ⊤
  have h := one_of_measurable_bounds (X := A)
    (fun _ _ ↦ isEventuallyBounded_of_cardinal_lt (mk_range_le.trans_lt hs))
    Subtype.val (fun _ ↦ MeasurableSpace.measurableSet_top)
  rwa [Subtype.range_coe] at h

/-- A family of 𝔟 tests can already destroy the fourth α-property. -/
theorem not_four_at_bounding :
    ∃ A : Set (Set ℕ), #A = boundingNumber ∧ ¬@Space .four ℕ (topology A) := by
  obtain ⟨F, hu, hc⟩ := exists_unbounded_cardinal_eq
  let : MeasurableSpace F := ⊤
  have hn : ¬OnFamilies .four (fun U : Set F ↦ MeasurableSet U) := by
    intro h
    have hh := bounds_of_four_measurable h Subtype.val measurable_from_top
    rw [Subtype.range_coe] at hh
    exact hu hh
  unfold OnFamilies at hn
  push Not at hn
  obtain ⟨f, -, hf⟩ := hn
  let := topology (range f)
  exact ⟨range f, le_antisymm (mk_range_le.trans_eq hc) (le_of_not_gt fun h ↦
    hf (three_four (two_three (one_two (one_of_small h))))), hf⟩

open PsiPartitions

/-- Even for almost disjoint tests the threshold for failure of α₂
is exactly 𝔟. The family may be chosen in the third gap. -/
theorem third_at_bounding :
    ∃ A : Set (Set ℕ), TopologyByExample.IsAlmostDisjointFamily A ∧
      #A = boundingNumber ∧ @Space .three ℕ (topology A) ∧ ¬@Space .two ℕ (topology A) := by
  obtain ⟨X, hx, -, -, h₃, h₂⟩ := Branch.pseudonormal_third
  let D := branches X
  exact ⟨range D.trace, D.almostDisjoint, (mk_range_eq _ D.injective).trans hx,
    (Psi.space_iff D.almostDisjoint).mp h₃, mt (Psi.space_iff D.almostDisjoint).mpr h₂⟩

end Orthogonal

end TopologyByExample.Alpha

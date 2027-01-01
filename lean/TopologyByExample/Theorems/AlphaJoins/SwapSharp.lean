/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaJoins.SwapBounds
public import TopologyByExample.Theorems.AlphaQuotients.MADSharp
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The exact number of swaps for a failure

For arbitrary swaps the upper and lower bounds already agree
across the hierarchy. For almost disjoint swaps the α₂ and α₄
thresholds are respectively 𝔟 and 𝔞.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

namespace Swaps

open _root_.OnePoint Orthogonal

/-- Fewer than 𝔟 arbitrary swaps preserve α₁, and 𝔟 swaps
can destroy α₄. -/
theorem arbitrary_threshold :
    (∀ A : Set (Set ℕ), #A < boundingNumber → @Space .one Carrier (refinement A)) ∧
      ∃ A : Set (Set ℕ), #A = boundingNumber ∧ ¬@Space .four Carrier (refinement A) := by
  obtain ⟨A, ha, hn⟩ := not_four_at_bounding
  exact ⟨fun _ h ↦ (profile _).mpr (one_of_small h), A, ha, mt (profile _).mp hn⟩

/-- The minimum number of almost disjoint swaps destroying
α₂ equals 𝔟. At that size one can retain α₃. -/
theorem two_threshold :
    IsLeast {κ | ∃ A : Set (Set ℕ), TopologyByExample.IsAlmostDisjointFamily A ∧
      #A = κ ∧ ¬@Space .two Carrier (refinement A)} boundingNumber ∧
      ∃ A : Set (Set ℕ), TopologyByExample.IsAlmostDisjointFamily A ∧
        #A = boundingNumber ∧ @Space .three Carrier (refinement A) ∧
        ¬@Space .two Carrier (refinement A) := by
  obtain ⟨A, ha, he, h₃, h₂⟩ := third_at_bounding
  have hn := mt (profile A).mp h₂
  refine ⟨⟨⟨A, ha, he, hn⟩, ?_⟩, A, ha, he, (profile _).mpr h₃, hn⟩
  rintro _ ⟨B, -, rfl, hb⟩
  let := refinement B
  exact le_of_not_gt fun h ↦ hb (one_two (arbitrary_threshold.1 _ h))

/-- The minimum number of almost disjoint swaps destroying
α₄ equals the almost disjointness number 𝔞. -/
theorem four_threshold :
    IsLeast {κ | ∃ A : Set (Set ℕ), TopologyByExample.IsAlmostDisjointFamily A ∧
      #A = κ ∧ ¬@Space .four Carrier (refinement A)} almostDisjointNumber := by
  obtain ⟨_, A, -, -, ha, -, he, -, -, -, hn, -⟩ := Psi.sharp_deletion
  refine ⟨⟨A, ha, he, mt (of_almostDisjoint ha _).mp hn⟩, ?_⟩
  rintro _ ⟨B, hb, rfl, h⟩
  exact le_of_not_gt fun hs ↦ h ((of_almostDisjoint hb _).mpr
    (Psi.strong_of_lt_almostDisjoint hb hs).alphaFour)

/-- On almost disjoint swaps the deletion and subfamily tests
are equivalent to strong Fréchet selection in the corresponding
compactified Ψ-space. -/
theorem all_subfamilies_iff {A : Set (Set ℕ)}
    (ha : TopologyByExample.IsAlmostDisjointFamily A) :
    (∀ B ⊆ A, @Space .four Carrier (refinement B)) ↔
      StronglyFrechetUrysohn (OnePoint (PsiSpace A)) := by
  have hb (B) (h : B ⊆ A) : TopologyByExample.IsAlmostDisjointFamily B :=
    ⟨fun b h' ↦ ha.infinite_members b (h h'), ha.finite_inter.mono h⟩
  refine ⟨fun h ↦ Psi.strong_subfamily ha ((Psi.frechet_iff_subfamily ha).mpr ?_) Subset.rfl,
    fun h B hs ↦ (of_almostDisjoint (hb B hs) _).mpr
      ((Psi.frechet_iff_subfamily ha).mp h.frechet B hs)⟩
  exact fun B hs ↦ (of_almostDisjoint (hb B hs) _).mp (h B hs)

end Swaps

end TopologyByExample.Alpha

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsCovers
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A dimension bound from finite supports

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type} {k n : ℕ}

theorem below_bound (x : Point D k n) :
    {y : Point D k n | y.val ⊆ x.val}.ncard ≤ 2 ^ n := by
  have hi : Injective (val (D := D) (k := k) (n := n)) := fun _ _ h ↦ Point.ext h
  rw [← ncard_image_of_injective _ hi]
  have hs : val '' {y : Point D k n | y.val ⊆ x.val} ⊆ (↑x.val.powerset : Set (Finset D)) := by
    rintro _ ⟨y, hy, rfl⟩
    exact Finset.mem_powerset.mpr hy
  refine (ncard_le_ncard hs x.val.powerset.finite_toSet).trans ?_
  rw [ncard_coe_finset, Finset.card_powerset]
  exact Nat.pow_le_pow_right (by decide) x.upper

/-- Grouping the stars according to the original cover bounds the
number of sets needed at any point by the size of its power set. -/
theorem dimension : CoveringDimLe (Point D k n) (2 ^ n - 1) := by
  intro m U ho hc
  choose i hi using fun x : Point D k n ↦ mem_iUnion.mp
    (show x ∈ ⋃ j, U j by rw [hc]; trivial)
  let V (j : Fin m) := U j ∩ ⋃ x : {x // i x = j}, star x.val.val
  refine ⟨V, fun j ↦ (ho j).inter (isOpen_iUnion fun x ↦ (clopen _).isOpen),
    fun _ ↦ inter_subset_left, eq_univ_of_forall ?_, fun x ↦ ?_⟩
  · intro x
    exact mem_iUnion.mpr ⟨i x, hi x, mem_iUnion.mpr ⟨⟨x, rfl⟩, Finset.Subset.refl _⟩⟩
  have hs : {j | x ∈ V j} ⊆ i '' {y | y.val ⊆ x.val} := by
    intro j hj
    obtain ⟨y, hy⟩ := mem_iUnion.mp hj.2
    exact ⟨y.val, hy, y.property⟩
  rw [Nat.sub_add_cancel (by exact Nat.one_le_pow _ _ (by decide))]
  exact (ncard_le_ncard hs).trans ((ncard_image_le (finite_below x)).trans (below_bound x))

theorem finite_dim : FiniteDimensionalSpace (Point D k n) := ⟨_, dimension⟩

end Point

end TopologyByExample.FiniteLevels

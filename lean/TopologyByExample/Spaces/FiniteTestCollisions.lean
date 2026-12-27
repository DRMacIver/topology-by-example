/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestBasic

/-!
# Fresh equal labels away from a countable set

In a universal test matrix that fails simultaneous separation, every
column has a collision outside each prescribed countable set of tips.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set

variable (D : Data)

open Space

theorem separates_of_injOn (h : D.Universal) (i : D.I) (A : Set D.Y) (ha : A.Countable)
    (hi : InjOn (D.label i) Aᶜ) : D.Separates := by
  classical
  obtain ⟨j, hj⟩ := h A
  obtain ⟨m, hm⟩ := @Countable.exists_injective_nat A ha.to_subtype
  choose g hg using D.distinguish
  let index (y : D.Y) := if hy : y ∈ A then m ⟨y, hy⟩ else 0
  have hf (y : D.Y) : {z : A | m z ≤ index y}.Finite :=
    (finite_Iic (index y)).preimage hm.injOn
  let L (y) := (hf y).toFinset.biUnion fun z ↦ g z.val
  let P (y) := insert i (insert j (L y))
  have mi (y) : i ∈ P y := Finset.mem_insert_self _ _
  have mj (y) : j ∈ P y := Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)
  have early {y z} (hy : y ∈ A) (h : index y ≤ index z) : g y ⊆ P z := by
    intro k hk
    apply Finset.mem_insert_of_mem
    apply Finset.mem_insert_of_mem
    refine Finset.mem_biUnion.mpr ⟨⟨y, hy⟩, (hf z).mem_toFinset.mpr ?_, hk⟩
    simpa only [mem_ofPred_eq, index, dite_eq_left hy] using h
  refine ⟨P, fun y z hn ↦ ?_⟩
  by_cases hy : y ∈ A
  · by_cases hz : z ∈ A
    · rcases le_total (index y) (index z) with e | e
      · obtain ⟨k, hk, he⟩ := hg y z hn
        exact ⟨k, early hy le_rfl hk, early hy e hk, he⟩
      obtain ⟨k, hk, he⟩ := hg z y hn.symm
      exact ⟨k, early hz e hk, early hz le_rfl hk, he.symm⟩
    exact ⟨j, mj y, mj z, hj y hy z hz⟩
  by_cases hz : z ∈ A
  · exact ⟨j, mj y, mj z, (hj z hz y hy).symm⟩
  exact ⟨i, mi y, mi z, fun he ↦ hn (hi hy hz he)⟩

theorem fresh (hu : D.Universal) (hn : ¬ D.Separates) (i : D.I)
    {A : Set D.Y} (ha : A.Countable) :
    ∃ y ∉ A, ∃ z ∉ A, y ≠ z ∧ D.label i y = D.label i z := by
  by_contra! h
  exact hn (D.separates_of_injOn hu i A ha fun y hy z hz he ↦
    Classical.byContradiction fun hn ↦ h y hy z hz hn he)

end TopologyByExample.FiniteTests.Data

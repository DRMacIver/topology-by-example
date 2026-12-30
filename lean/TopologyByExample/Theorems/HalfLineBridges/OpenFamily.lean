/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Partition

/-!
# A countable open family and a closed remainder

Partition the union by assigning points to the first open set
containing them. This permits the pieces of an open Fσ family
to overlap.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Partition

variable {Y : Type*} [TopologicalSpace Y]

/-- Peel off a sequence of open Fσ subspaces in order. The closed
remainder can be arbitrary provided it also has a small diagonal. -/
theorem open_sets (U : ℕ → Set Y) (ho : ∀ n, IsOpen (U n))
    (hg : ∀ n, IsGδ (U n)ᶜ) (hs : ∀ n, SmallDiagonal (U n))
    (hf : SmallDiagonal ↥((⋃ n, U n)ᶜ : Set Y)) : SmallDiagonal Y := by
  classical
  let D : Option ℕ → Set Y
    | none => (⋃ n, U n)ᶜ
    | some n => U n ∩ (⋃ i < n, U i)ᶜ
  have hc (y : Y) : ∃ i, y ∈ D i := by
    by_cases h : ∃ n, y ∈ U n
    · refine ⟨some (Nat.find h), Nat.find_spec h, fun hm ↦ ?_⟩
      obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp hm
      exact (Nat.find_min h hi) hy
    exact ⟨none, fun hm ↦ h (mem_iUnion.mp hm)⟩
  have hd (i j : Option ℕ) (y : Y) (hi : y ∈ D i) (hj : y ∈ D j) : i = j := by
    cases i with
    | none =>
      cases j with
      | none => rfl
      | some n => exact (hi (mem_iUnion.mpr ⟨n, hj.1⟩)).elim
    | some n =>
      cases j with
      | none => exact (hj (mem_iUnion.mpr ⟨n, hi.1⟩)).elim
      | some m =>
        rcases lt_trichotomy n m with h | rfl | h
        · exact (hj.2 (mem_iUnion₂.mpr ⟨n, h, hi.1⟩)).elim
        · rfl
        · exact (hi.2 (mem_iUnion₂.mpr ⟨m, h, hj.1⟩)).elim
  refine small D hc (fun i j h ↦ disjoint_left.mpr fun y hi hj ↦ h (hd i j y hi hj)) ?_ ?_
  · rintro (_ | n)
    · simpa [D] using (isOpen_iUnion ho).isGδ
    change IsGδ (U n ∩ (⋃ i < n, U i)ᶜ)ᶜ
    rw [compl_inter, compl_compl]
    exact (hg n).union (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i).isGδ
  rintro (_ | n)
  · exact hf
  have h : D (some n) ⊆ U n := inter_subset_left
  exact SmallDiagonal.of_injective (continuous_inclusion h) (inclusion_injective _) (hs n)

end Partition

end TopologyByExample.HalfLineBridges

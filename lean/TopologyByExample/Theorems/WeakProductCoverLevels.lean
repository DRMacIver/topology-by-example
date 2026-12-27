/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductLiftCovers

/-!
# Levels of an open refinement

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Covers

/-- A family of sets together with its indexing type. -/
structure Family (Y : Type) where
  /-- The indices. -/
  J : Type
  /-- The sets in the family. -/
  sets : J → Set Y

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
variable {U : Set (Set (Space b))} {F : Finset I}
variable (s : ∀ F, Step b U F)

/-- At level zero use the immediate cover elements. At successor levels
pass through the open guard and consider the previous level at the next face. -/
def level : ℕ → Finset I → Family (Space b)
  | 0, F => ⟨(s F).J, fun j ↦ (s F).part j ∩ (s F).target j⟩
  | n + 1, F =>
    ⟨Σ j : (s F).J, (level n ((s F).next j)).J, fun p ↦
      (s F).part p.1 ∩ (s F).guard p.1 ∩ (level n ((s F).next p.1)).sets p.2⟩

theorem level_open (ho : ∀ u ∈ U, IsOpen u) (n : ℕ) (F : Finset I) :
    ∀ i, IsOpen ((level s n F).sets i) := by
  induction n generalizing F with
  | zero =>
    intro i
    exact ((s F).part_open i).inter (ho _ ((s F).member i))
  | succ n ih =>
    rintro ⟨j, k⟩
    exact (((s F).part_open j).inter ((s F).guard_open j)).inter (ih _ k)

theorem level_refines (n : ℕ) (F : Finset I) :
    ∀ i, ∃ u ∈ U, (level s n F).sets i ⊆ u := by
  induction n generalizing F with
  | zero => exact fun i ↦ ⟨_, (s F).member i, inter_subset_right⟩
  | succ n ih =>
    rintro ⟨j, k⟩
    obtain ⟨u, hu, he⟩ := ih ((s F).next j) k
    exact ⟨u, hu, inter_subset_right.trans he⟩

theorem level_bound (n : ℕ) (F : Finset I) (x : Space b) :
    ∀ i, x ∈ (level s n F).sets i → n ≤ remaining F x := by
  induction n generalizing F with
  | zero => exact fun _ _ ↦ Nat.zero_le _
  | succ n ih =>
    rintro ⟨j, k⟩ ⟨⟨_, hg⟩, hx⟩
    exact Nat.succ_le_of_lt ((ih _ k hx).trans_lt ((s F).drop j x hg))

theorem level_covers (x : Space b) (F : Finset I) :
    ∃ n i, x ∈ (level s n F).sets i := by
  obtain ⟨j, hj⟩ := (s F).covers x
  by_cases ht : x ∈ (s F).target j
  · exact ⟨0, j, hj, ht⟩
  have hg := (s F).misses j x hj ht
  obtain ⟨n, k, hk⟩ := level_covers x ((s F).next j)
  exact ⟨n + 1, ⟨j, k⟩, ⟨hj, hg⟩, hk⟩
termination_by remaining F x
decreasing_by exact (s F).drop j x hg

end Covers

end TopologyByExample.WeakProduct

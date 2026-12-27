/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinBasic

/-!
# Closing a countable set under finite requests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

variable {L D I J : Type}

/-- Countably many rules, each returning countably many new labels
on finite input, preserve a common countable set of labels. -/
theorem close [Countable D] (f : D → Set L → Set L) (hf : ∀ d t, (f d t).Countable) :
    ∃ A : Set L, A.Countable ∧ ∀ d t, t.Finite → t ⊆ A → f d t ⊆ A := by
  let step (s : Set L) := s ∪ ⋃ d, ⋃ t ∈ {t | Set.Finite t ∧ t ⊆ s}, f d t
  let B : ℕ → Set L := Nat.rec ∅ (fun _ ↦ step)
  have hc (n : ℕ) : (B n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih =>
      exact ih.union (countable_iUnion fun d ↦
        (countable_ofPred_finite_subset ih).biUnion (fun t _ ↦ hf d t))
  have hm : Monotone B := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  refine ⟨⋃ n, B n, countable_iUnion hc, fun d t ht hs ↦ ?_⟩
  obtain ⟨n, hn⟩ := hm.directed_le.exists_mem_subset_of_finset_subset_biUnion
    (s := ht.toFinset) (by rwa [ht.coe_toFinset])
  rw [ht.coe_toFinset] at hn
  refine Subset.trans ?_ (subset_iUnion B (n + 1))
  exact fun a ha ↦ Or.inr (mem_iUnion.mpr ⟨d, mem_iUnion₂.mpr ⟨t, ⟨ht, hn⟩, ha⟩⟩)

/-- The occupied cells in the whole array. -/
def cells (x : Power I J) : Set (J × I) := {p | p.2 ∈ (x p.1).val}

/-- Record all occupied cells in a finite set of rows. -/
def pattern (x : Power I J) (R : Finset J) : Set (J × I) :=
  {p | p.1 ∈ R ∧ p ∈ cells x}

theorem pattern_finite (x : Power I J) (R : Finset J) : (pattern x R).Finite := by
  have h := R.finite_toSet.biUnion fun j _ ↦ (finite (x j)).image (Prod.mk j)
  exact h.subset fun p hp ↦ mem_iUnion₂.mpr ⟨p.1, hp.1, p.2, hp.2, rfl⟩

/-- Restrict individual cells, without requiring a common test set
across different rows. -/
def mask (S : Set (J × I)) (x : Power I J) : Power I J :=
  fun j ↦ trim {i | (j, i) ∈ S} (x j)

theorem cells_mask (S : Set (J × I)) (x : Power I J) : cells (mask S x) = cells x ∩ S :=
  rfl

end TopologyByExample.Leptin

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable

/-!
# Countable subsets closed under finitary operations

Each finite family supplies countably many outputs. Adjoin all of them
at the next stage. Every finite subset of the union lies in one stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- A countable set can be enlarged to contain all outputs on its finite subsets. -/
theorem countable_hull {X : Type*} {S : Set X} (hs : S.Countable)
    (R : Finset X → Set X) (hr : ∀ F, (R F).Countable) :
    ∃ T : Set X, S ⊆ T ∧ T.Countable ∧ ∀ F : Finset X, (F : Set X) ⊆ T → R F ⊆ T := by
  classical
  let step (s : Set X) := s ∪ ⋃ F : Finset X, ⋃ (_ : (F : Set X) ⊆ s), R F
  let A : ℕ → Set X := Nat.rec S fun _ s ↦ step s
  have hm : Monotone A := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hc (n : ℕ) : (A n).Countable := by
    induction n with
    | zero => exact hs
    | succ n ih =>
      have h : {F : Finset X | (F : Set X) ⊆ A n}.Countable := by
        refine ((countable_ofPred_finite_subset ih).preimage
          (Finset.coe_injective (α := X))).mono fun F hF ↦ ?_
        exact ⟨F.finite_toSet, hF⟩
      exact ih.union (h.biUnion fun F _ ↦ hr F)
  refine ⟨⋃ n, A n, subset_iUnion A 0, countable_iUnion hc, fun F hF ↦ ?_⟩
  have h : ∃ n, (F : Set X) ⊆ A n := by
    induction F using Finset.induction_on with
    | empty => exact ⟨0, by simp⟩
    | @insert x F _ ih =>
      simp only [Finset.coe_insert, insert_subset_iff] at hF ⊢
      obtain ⟨n, hn⟩ := mem_iUnion.mp hF.1
      obtain ⟨m, hF'⟩ := ih hF.2
      exact ⟨max n m, hm (le_max_left _ _) hn, hF'.trans (hm (le_max_right _ _))⟩
  obtain ⟨n, hn⟩ := h
  refine Subset.trans ?_ (subset_iUnion A (n + 1))
  exact fun _ hx ↦ Or.inr (mem_iUnion₂.mpr ⟨F, hn, hx⟩)

end TopologyByExample

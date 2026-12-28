/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Triple
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Dimension at most one from the punctured plane extension property

Successively shrinking a finite cover to remove each triple overlap
gives an open shrinking of order at most two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] [NormalSpace X]

private theorem eliminate (he : AvoidsZero X) {m : ℕ} (U : Fin m → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) (T : Finset (Fin m × Fin m × Fin m)) :
    ∃ V : Fin m → Set X, (∀ l, IsOpen (V l)) ∧ (∀ l, V l ⊆ U l) ∧ (⋃ l, V l = univ) ∧
      ∀ i j k, (i, j, k) ∈ T → i ≠ j → i ≠ k → j ≠ k → V i ∩ V j ∩ V k = ∅ := by
  induction T using Finset.induction_on with
  | empty => exact ⟨U, ho, fun _ ↦ Subset.rfl, hc, fun _ _ _ h ↦ (Finset.notMem_empty _ h).elim⟩
  | @insert e T _ ih =>
    obtain ⟨V, hv, hs, hvc, ht⟩ := ih
    obtain ⟨i, j, k⟩ := e
    by_cases h : i ≠ j ∧ i ≠ k ∧ j ≠ k
    · obtain ⟨W, hw, hs', hwc, hw'⟩ := he.triple V hv hvc h.1 h.2.1 h.2.2
      refine ⟨W, hw, fun a ↦ (hs' a).trans (hs a), hwc, ?_⟩
      intro a b c hm hab hac hbc
      rcases Finset.mem_insert.mp hm with heq | hm
      · cases heq
        exact hw'
      · apply subset_empty_iff.mp
        rw [← ht a b c hm hab hac hbc]
        exact inter_subset_inter (inter_subset_inter (hs' _) (hs' _)) (hs' _)
    · refine ⟨V, hv, hs, hvc, ?_⟩
      intro a b c hm hab hac hbc
      rcases Finset.mem_insert.mp hm with heq | hm
      · cases heq
        exact (h ⟨hab, hac, hbc⟩).elim
      · exact ht a b c hm hab hac hbc

/-- If the punctured plane is an absolute extensor for a normal space,
its covering dimension is at most one. -/
theorem AvoidsZero.dimension (he : AvoidsZero X) : CoveringDimLe X 1 := by
  intro m U ho hc
  obtain ⟨V, hv, hs, hvc, ht⟩ := eliminate he U ho hc Finset.univ
  refine ⟨V, hv, hs, hvc, fun x ↦ ?_⟩
  by_contra! hn
  obtain ⟨S, hS, he⟩ := exists_subset_card_eq (show 3 ≤ _ from hn)
  obtain ⟨i, j, k, hij, hik, hjk, rfl⟩ := ncard_eq_three.mp he
  have h : x ∈ V i ∩ V j ∩ V k :=
    ⟨⟨hS (by simp), hS (by simp)⟩, hS (by simp)⟩
  rw [ht i j k (Finset.mem_univ _) hij hik hjk] at h
  exact h.elim

end TopologyByExample.HyperspaceDimension

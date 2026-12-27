/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Subqueries

/-!
# A countable collection of tests for one formula

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

/-- A countable list of formulas closed under strict subformulas,
including all primitive relations. -/
structure Tests (D : ℕ → Query) : Prop where
  contains : ∀ i, Query.relation i ∈ range D
  closed : ∀ j, (D j).parts ⊆ range D

namespace Query

theorem enclosed (q : Query) : ∀ r ∈ insert q q.parts, r.parts ⊆ q.parts := by
  induction q with
  | relation | less | equal | name => simp [parts]
  | subst _ q ih | ex q ih | neg q ih =>
    exact forall_mem_insert.mpr ⟨Subset.rfl, fun r hr ↦
      (ih r hr).trans (subset_insert _ _)⟩
  | conj q r ih jh =>
    refine forall_mem_insert.mpr ⟨Subset.rfl, fun s hs ↦ ?_⟩
    rcases (mem_union _ _ _).mp hs with h | h
    · exact (ih s h).trans ((subset_insert _ _).trans subset_union_left)
    · exact (jh s h).trans ((subset_insert _ _).trans subset_union_right)
  | any q ih =>
    refine forall_mem_insert.mpr ⟨Subset.rfl, fun s hs ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hs
    exact (ih i s hi).trans (fun _ hx ↦ mem_iUnion.mpr ⟨i, Or.inr hx⟩)

theorem tests_for (q : Query) {D : ℕ → Query} (h : range D = range relation ∪ q.parts) :
    Tests D := by
  refine ⟨fun i ↦ by rw [h]; exact Or.inl (mem_range_self i), fun j ↦ ?_⟩
  have hm : D j ∈ range relation ∪ q.parts := h ▸ mem_range_self j
  rcases hm with ⟨i, hi⟩ | ht
  · rw [← hi]; simp [parts]
  · rw [h]; exact (q.enclosed _ (Or.inr ht)).trans subset_union_right

end Query

end TopologyByExample.Approachability

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Search

/-!
# Choosing a first failing formula and listing its subformulas

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

namespace Query

/-- Strict syntactic descendants, including those reached through a
countable disjunction. -/
def parts : Query → Set Query
  | .subst _ q | .neg q | .ex q => insert q q.parts
  | .conj q r => insert q q.parts ∪ insert r r.parts
  | .any q => ⋃ i, insert (q i) (q i).parts
  | _ => ∅

theorem countable_parts (q : Query) : q.parts.Countable := by
  induction q with
  | relation | less | equal | name => exact countable_empty
  | subst _ _ h | neg _ h | ex _ h => exact h.insert _
  | conj _ _ h g => exact (h.insert _).union (g.insert _)
  | any _ h => exact countable_iUnion (fun i ↦ (h i).insert _)

theorem induction_parts (P : Query → Prop)
    (step : ∀ q, (∀ r ∈ q.parts, P r) → P q) (q : Query) : P q := by
  suffices ∀ r ∈ insert q q.parts, P r from this _ (mem_insert _ _)
  induction q with
  | relation | less | equal | name =>
    simp only [parts, insert_empty_eq, forall_mem_singleton]
    apply step
    simp [parts]
  | subst _ q ih | neg q ih | ex q ih =>
    rw [forall_mem_insert]
    exact ⟨step _ ih, ih⟩
  | conj q r ih jh =>
    have h : ∀ t ∈ (q.conj r).parts, P t :=
      fun _ ht ↦ (mem_union _ _ _ |>.mp ht).elim (ih _) (jh _)
    exact forall_mem_insert.mpr ⟨step _ h, h⟩
  | any q ih =>
    have h : ∀ t ∈ (any q).parts, P t := by
      intro t ht
      obtain ⟨i, hi⟩ := mem_iUnion.mp ht
      exact ih i t hi
    exact forall_mem_insert.mpr ⟨step _ h, h⟩

theorem first_failure {P : Query → Prop} (h : ∃ q, ¬P q) :
    ∃ q, ¬P q ∧ ∀ r ∈ q.parts, P r := by
  by_contra hn
  obtain ⟨q, hq⟩ := h
  exact hq (induction_parts P (fun r hr ↦ by
    by_contra h'
    exact hn ⟨r, h', hr⟩) q)

theorem tests (q : Query) :
    ∃ D : ℕ → Query, range D = range relation ∪ q.parts := by
  let s := range relation ∪ q.parts
  have hc : s.Countable := (countable_range _).union (countable_parts q)
  have hn : s.Nonempty := ⟨_, Or.inl (mem_range_self 0)⟩
  exact hc.exists_eq_range hn |>.imp fun _ h ↦ h.symm

end Query

end TopologyByExample.Approachability

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Sparse
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Card

/-!
# Lower bounds for descriptions by clauses

A clause false on two assignments is false on every assignment between them.
Pairs of forbidden assignments with an admissible assignment between them
therefore require distinct clauses. Admissible neighbours of each forbidden
assignment give a further lower bound on the total number of literals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Slices.Sparse

variable {n k m : ℕ} {S : Set (Row n)} {bad : Fin k → Row n}
  {clauses : Fin m → List (Literal n)}

/-- If there is an admissible assignment between every pair of forbidden assignments,
any choice of a clause excluding each forbidden assignment is injective. -/
theorem injective_of_separating_clauses
    (hpair : ∀ i j, i ≠ j → ∃ r ∈ S, ∀ a, r a = bad i a ∨ r a = bad j a)
    (hvalid : ∀ r ∈ S, ∀ j, Satisfies (clauses j) r)
    (f : Fin k → Fin m) (hf : ∀ i, ¬ Satisfies (clauses (f i)) (bad i)) :
    Function.Injective f := by
  intro i j heq
  by_contra hne
  obtain ⟨r, hr, h⟩ := hpair i j hne
  obtain ⟨l, hl, hv⟩ := hvalid r hr (f i)
  rcases h l.1 with hi | hj
  · exact hf i ⟨l, hl, hi.symm.trans hv⟩
  · rw [heq] at hl
    exact hf j ⟨l, hl, hj.symm.trans hv⟩

private theorem clause_length {r : Row n} {c : List (Literal n)} {s : Finset (Fin n)}
    (htop : (fun _ ↦ true) ∈ S)
    (hs : ∀ a ∈ s, r a = true ∧ ∃ t ∈ S, ∀ b, b ≠ a → t b = r b)
    (hvalid : ∀ t ∈ S, Satisfies c t) (hr : ¬ Satisfies c r) :
    s.card + 1 ≤ c.length := by
  have hneg (a : Fin n) (ha : a ∈ s) : (a, false) ∈ c := by
    obtain ⟨hp, t, ht, he⟩ := hs a ha
    obtain ⟨⟨b, v⟩, hl, hv⟩ := hvalid t ht
    have hba : b = a := by
      by_contra hne
      exact hr ⟨(b, v), hl, (he b hne).symm.trans hv⟩
    subst b
    cases v
    · exact hl
    · exact (hr ⟨(a, true), hl, hp⟩).elim
  obtain ⟨⟨a, v⟩, ha, hv⟩ := hvalid _ htop
  change true = v at hv
  subst v
  let e : Fin n ↪ Literal n := ⟨fun b ↦ (b, false), fun _ _ h ↦ congrArg Prod.fst h⟩
  have hn : (a, true) ∉ s.map e := by
    intro h
    obtain ⟨b, _, hb⟩ := Finset.mem_map.mp h
    exact Bool.false_ne_true (congrArg Prod.snd hb)
  have hsub : insert (a, true) (s.map e) ⊆ c.toFinset := by
    refine Finset.insert_subset (List.mem_toFinset.mpr ha) ?_
    intro l hl
    obtain ⟨b, hb, rfl⟩ := Finset.mem_map.mp hl
    exact List.mem_toFinset.mpr (hneg b hb)
  simpa only [Finset.card_insert_of_notMem hn, Finset.card_map] using
    (Finset.card_le_card hsub).trans (List.toFinset_card_le _)

/-- Lower bounds on the number of clauses and their total length. Each designated
true coordinate of a forbidden assignment can be changed alone to reach the set.
The all-true assignment forces an additional positive literal in every clause. -/
theorem clause_bounds_of_separated
    (htop : (fun _ ↦ true) ∈ S) (hbad : ∀ i, bad i ∉ S)
    (hpair : ∀ i j, i ≠ j → ∃ r ∈ S, ∀ a, r a = bad i a ∨ r a = bad j a)
    (s : Fin k → Finset (Fin n))
    (hs : ∀ i, ∀ a ∈ s i, bad i a = true ∧ ∃ t ∈ S, ∀ b, b ≠ a → t b = bad i b)
    (h : ∀ r, r ∈ S ↔ ∀ j, Satisfies (clauses j) r) :
    k ≤ m ∧ (∑ i, ((s i).card + 1)) ≤ ∑ j, (clauses j).length := by
  have hex (i) : ∃ j, ¬ Satisfies (clauses j) (bad i) :=
    not_forall.mp (fun hall ↦ hbad i ((h _).mpr hall))
  choose f hf using hex
  have hinj := injective_of_separating_clauses hpair (fun r ↦ (h r).mp) f hf
  refine ⟨by simpa using Fintype.card_le_of_injective f hinj, ?_⟩
  refine Finset.sum_le_sum_of_injOn f hinj.injOn (Finset.subset_univ _) ?_
    (fun _ _ _ ↦ Nat.zero_le _)
  exact fun i _ ↦ clause_length htop (hs i) (fun t ht ↦ (h t).mp ht (f i)) (hf i)

end TopologyByExample.Slices.Sparse

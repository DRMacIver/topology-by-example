/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Data.Finset.Basic

/-!
# Four colours for contact topologies

The common rules apply both to group actions and to the regular action of a
group on itself. The colour set matching two points consists of colour one and the
singleton selected for each point. It is legal provided this does not join colours
zero and two.

The definitions and lemmas are adapted from the private copies in Evgenii Pavlov's
`HomeomorphismProfiles`, `HomeomorphismProfilesPart02`, `HomeomorphismProfilesPart03` and
`HomeomorphismProfilesPart04`, written by Antigravity (Google's Gemini 4 Neon) working under
their direction. The matching set is now stated as a union of selections, and its two
containment lemmas replace separate membership tests in those files. The membership test for
colour three is adapted from the private copies in their `HomeomorphismProfilesPart06Engine`,
`HomeomorphismProfilesPart08` and `HomeomorphismProfilesPart09`, also written by Antigravity.

This file was factored out and revised by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.ContactColors

/-- The allowed nonempty sets of colours. Colours zero and two must stay apart. -/
def Legal (A : Finset (Fin 4)) : Prop :=
  A.Nonempty ∧ ¬({0, 2} ⊆ A) ∧ ((1 : Fin 4) ∈ A ∨ A = {0} ∨ A = {2} ∨ A = {3})

/-- The two singleton tests which detect contact. -/
def isContactSing (A : Finset (Fin 4)) : Prop :=
  A = {0} ∨ A = {2}

/-- Keep the singletons of colours zero, two and three, and otherwise select colour one. -/
def pick1 (A : Finset (Fin 4)) : Finset (Fin 4) :=
  if A = {0} then {0}
  else if A = {2} then {2}
  else if A = {3} then {3}
  else {1}

/-- To match two points, retain the selected colours and include colour one. -/
def meet2 (A B : Finset (Fin 4)) : Finset (Fin 4) :=
  insert 1 (pick1 A ∪ pick1 B)

theorem legal_sing0 : Legal {0} :=
  ⟨⟨0, by decide⟩, by decide, Or.inr (Or.inl rfl)⟩

theorem legal_sing1 : Legal {1} :=
  ⟨⟨1, by decide⟩, by decide, Or.inl (by decide)⟩

theorem legal_sing2 : Legal {2} :=
  ⟨⟨2, by decide⟩, by decide, Or.inr (Or.inr (Or.inl rfl))⟩

theorem legal_sing3 : Legal {3} :=
  ⟨⟨3, by decide⟩, by decide, Or.inr (Or.inr (Or.inr rfl))⟩

theorem pick1_legal (A : Finset (Fin 4)) : Legal (pick1 A) := by
  unfold pick1; split_ifs
  · exact legal_sing0
  · exact legal_sing2
  · exact legal_sing3
  · exact legal_sing1

/-- The selection rule works with either the graph or the hypergraph restriction
on simultaneous colours. It needs only the alternatives for colour one. -/
theorem pick1_subset_of_choice {A : Finset (Fin 4)}
    (hA : 1 ∈ A ∨ A = {0} ∨ A = {2} ∨ A = {3}) : pick1 A ⊆ A := by
  unfold pick1; split_ifs with h0 h2 h3
  · rw [h0]
  · rw [h2]
  · rw [h3]
  · rcases hA with h1 | rfl | rfl | rfl
    · exact Finset.singleton_subset_iff.mpr h1
    · exact (h0 rfl).elim
    · exact (h2 rfl).elim
    · exact (h3 rfl).elim

theorem pick1_subset {A : Finset (Fin 4)} (hA : Legal A) : pick1 A ⊆ A :=
  pick1_subset_of_choice hA.2.2

theorem pick1_sing1 : pick1 {1} = {1} := by decide

theorem zero_mem_pick1_iff (A : Finset (Fin 4)) : (0 : Fin 4) ∈ pick1 A ↔ A = {0} := by
  unfold pick1; split_ifs <;> simp_all

theorem two_mem_pick1_iff (A : Finset (Fin 4)) : (2 : Fin 4) ∈ pick1 A ↔ A = {2} := by
  unfold pick1; split_ifs <;> simp_all

theorem three_mem_pick1_iff (A : Finset (Fin 4)) : (3 : Fin 4) ∈ pick1 A ↔ A = {3} := by
  unfold pick1; split_ifs <;> simp_all

theorem one_mem_meet2 (A B : Finset (Fin 4)) : (1 : Fin 4) ∈ meet2 A B :=
  Finset.mem_insert_self _ _

theorem pick1_subset_meet2_left (A B : Finset (Fin 4)) : pick1 A ⊆ meet2 A B :=
  Finset.subset_union_left.trans (Finset.subset_insert _ _)

theorem pick1_subset_meet2_right (A B : Finset (Fin 4)) : pick1 B ⊆ meet2 A B :=
  Finset.subset_union_right.trans (Finset.subset_insert _ _)

theorem not_isContactSing_meet2 (A B : Finset (Fin 4)) : ¬isContactSing (meet2 A B) := by
  have h1 := one_mem_meet2 A B
  rintro (h | h) <;> rw [h] at h1 <;> simp at h1

theorem zero_mem_meet2_iff (A B : Finset (Fin 4)) :
    (0 : Fin 4) ∈ meet2 A B ↔ A = {0} ∨ B = {0} := by
  simp [meet2, zero_mem_pick1_iff]

theorem two_mem_meet2_iff (A B : Finset (Fin 4)) :
    (2 : Fin 4) ∈ meet2 A B ↔ A = {2} ∨ B = {2} := by
  simp [meet2, two_mem_pick1_iff]

theorem meet2_legal {A B : Finset (Fin 4)}
    (hno : ¬((A = {0} ∨ B = {0}) ∧ (A = {2} ∨ B = {2}))) : Legal (meet2 A B) := by
  refine ⟨⟨1, one_mem_meet2 A B⟩, fun hsub ↦ hno ?_, Or.inl (one_mem_meet2 A B)⟩
  exact ⟨(zero_mem_meet2_iff A B).mp (hsub (by decide)),
    (two_mem_meet2_iff A B).mp (hsub (by decide))⟩

end TopologyByExample.OpenProblems.Solutions.ContactColors

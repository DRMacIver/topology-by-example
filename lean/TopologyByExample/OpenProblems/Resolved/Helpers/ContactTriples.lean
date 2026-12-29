/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Helpers.ContactColors

/-!
# Matching three colours in a contact topology

A hyperedge restricts the simultaneous presence of colours zero, two and three.
Each of these colours is retained when it occurs as a singleton. The matching
set also contains colour one, which is the default choice at all other points.

The definitions and lemmas are adapted from the copies in Evgenii Pavlov's
`HomeomorphismProfilesPart06Engine`, `HomeomorphismProfilesPart08` and
`HomeomorphismProfilesPart09`, written by Antigravity (Google's Gemini 4 Neon) working under
their direction. The relation `Matches` names the condition at each point in their definitions
of `MatchDominates`, and its lemmas replace repeated steps in the proofs of those files.

This file was factored out and revised by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.ContactTriples

open ContactColors (pick1)

/-- Allowed colour sets for a three-point contact relation. -/
def Legal (A : Finset (Fin 4)) : Prop :=
  A.Nonempty ∧ ¬({0, 2, 3} ⊆ A) ∧ ((1 : Fin 4) ∈ A ∨ A = {0} ∨ A = {2} ∨ A = {3})

/-- A singleton carrying one of the three separating colours. -/
def isSepSing (A : Finset (Fin 4)) : Prop :=
  A = {0} ∨ A = {2} ∨ A = {3}

private theorem of_graph {A : Finset (Fin 4)} (h : ContactColors.Legal A) : Legal A :=
  ⟨h.1, fun hsub ↦ h.2.1 ((by decide : ({0, 2} : Finset (Fin 4)) ⊆ {0, 2, 3}).trans hsub),
    h.2.2⟩

theorem legal_sing0 : Legal {0} := of_graph ContactColors.legal_sing0

theorem legal_sing1 : Legal {1} := of_graph ContactColors.legal_sing1

theorem legal_sing2 : Legal {2} := of_graph ContactColors.legal_sing2

theorem legal_sing3 : Legal {3} := of_graph ContactColors.legal_sing3

theorem pick1_legal (A : Finset (Fin 4)) : Legal (pick1 A) :=
  of_graph (ContactColors.pick1_legal A)

theorem pick1_subset {A : Finset (Fin 4)} (hA : Legal A) : pick1 A ⊆ A :=
  ContactColors.pick1_subset_of_choice hA.2.2

/-- A colour set that matches three inputs at once. -/
def meet3 (A B C : Finset (Fin 4)) : Finset (Fin 4) :=
  {1} ∪ (if A = {0} ∨ B = {0} ∨ C = {0} then {0} else ∅) ∪
        (if A = {2} ∨ B = {2} ∨ C = {2} then {2} else ∅) ∪
        (if A = {3} ∨ B = {3} ∨ C = {3} then {3} else ∅)

private theorem mem_optional {p : Prop} [Decidable p] {i j : Fin 4} :
    i ∈ (if p then {j} else (∅ : Finset (Fin 4))) ↔ p ∧ i = j := by
  split <;> simp_all

theorem one_mem_meet3 (A B C : Finset (Fin 4)) : (1 : Fin 4) ∈ meet3 A B C := by
  simp [meet3, mem_optional]

theorem not_isSepSing_meet3 (A B C : Finset (Fin 4)) : ¬isSepSing (meet3 A B C) := by
  have h1 := one_mem_meet3 A B C
  rintro (h | h | h) <;> rw [h] at h1 <;> simp at h1

theorem zero_mem_meet3_iff (A B C : Finset (Fin 4)) :
    (0 : Fin 4) ∈ meet3 A B C ↔ A = {0} ∨ B = {0} ∨ C = {0} := by
  simp [meet3, mem_optional]

theorem two_mem_meet3_iff (A B C : Finset (Fin 4)) :
    (2 : Fin 4) ∈ meet3 A B C ↔ A = {2} ∨ B = {2} ∨ C = {2} := by
  simp [meet3, mem_optional]

theorem three_mem_meet3_iff (A B C : Finset (Fin 4)) :
    (3 : Fin 4) ∈ meet3 A B C ↔ A = {3} ∨ B = {3} ∨ C = {3} := by
  simp [meet3, mem_optional]

theorem meet3_legal {A B C : Finset (Fin 4)}
    (hno : ¬((A = {0} ∨ B = {0} ∨ C = {0}) ∧ (A = {2} ∨ B = {2} ∨ C = {2}) ∧
      (A = {3} ∨ B = {3} ∨ C = {3}))) : Legal (meet3 A B C) := by
  refine ⟨⟨1, one_mem_meet3 A B C⟩, fun hsub ↦ hno ?_, Or.inl (one_mem_meet3 A B C)⟩
  exact ⟨(zero_mem_meet3_iff A B C).mp (hsub (by decide)),
    (two_mem_meet3_iff A B C).mp (hsub (by decide)),
    (three_mem_meet3_iff A B C).mp (hsub (by decide))⟩

/-- The target contains colour one, and contains the colour of the source whenever the source
is one of the three separating singletons. -/
def Matches (source target : Finset (Fin 4)) : Prop :=
  1 ∈ target ∧ (source = {0} → 0 ∈ target) ∧ (source = {2} → 2 ∈ target) ∧
    (source = {3} → 3 ∈ target)

theorem Matches.subset {A B : Finset (Fin 4)} (h : Matches A B) : pick1 A ⊆ B := by
  unfold pick1
  split_ifs with h0 h2 h3
  · exact Finset.singleton_subset_iff.mpr (h.2.1 h0)
  · exact Finset.singleton_subset_iff.mpr (h.2.2.1 h2)
  · exact Finset.singleton_subset_iff.mpr (h.2.2.2 h3)
  · exact Finset.singleton_subset_iff.mpr h.1

theorem matches_first (A B C : Finset (Fin 4)) : Matches A (meet3 A B C) :=
  ⟨one_mem_meet3 _ _ _, fun h ↦ (zero_mem_meet3_iff _ _ _).mpr (Or.inl h),
    fun h ↦ (two_mem_meet3_iff _ _ _).mpr (Or.inl h),
    fun h ↦ (three_mem_meet3_iff _ _ _).mpr (Or.inl h)⟩

theorem matches_second (A B C : Finset (Fin 4)) : Matches B (meet3 A B C) :=
  ⟨one_mem_meet3 _ _ _, fun h ↦ (zero_mem_meet3_iff _ _ _).mpr (Or.inr (Or.inl h)),
    fun h ↦ (two_mem_meet3_iff _ _ _).mpr (Or.inr (Or.inl h)),
    fun h ↦ (three_mem_meet3_iff _ _ _).mpr (Or.inr (Or.inl h))⟩

theorem matches_third (A B C : Finset (Fin 4)) : Matches C (meet3 A B C) :=
  ⟨one_mem_meet3 _ _ _, fun h ↦ (zero_mem_meet3_iff _ _ _).mpr (Or.inr (Or.inr h)),
    fun h ↦ (two_mem_meet3_iff _ _ _).mpr (Or.inr (Or.inr h)),
    fun h ↦ (three_mem_meet3_iff _ _ _).mpr (Or.inr (Or.inr h))⟩

end TopologyByExample.OpenProblems.Solutions.ContactTriples

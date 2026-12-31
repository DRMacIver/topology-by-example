/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDichotomy.Generic

/-!
# A dichotomy for hereditary families with the α₂ property

Assume the Proper Forcing Axiom. Let I be a hereditary family for
which each sequence of infinite members admits a single member
meeting them all infinitely often. Either the space has a countable
cover by sets orthogonal to I, or the double orthogonal of I has
an uncountable member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.AlphaDichotomy

open SetTheory

universe u

variable {X : Type u}

/-- Simultaneous infinite intersections for a sequence of infinite members. -/
def AlphaTwo (I : Set (Set X)) : Prop :=
  ∀ D : ℕ → Set X, (∀ n, D n ∈ I ∧ (D n).Infinite) →
    ∃ B ∈ I, ∀ n, (D n ∩ B).Infinite

/-- Either the double orthogonal has an uncountable member or
countably many members of the orthogonal family cover the space. -/
theorem partition (hp : PFAFor.{u}) (I : Set (Set X))
    (hs : ∀ A B : Set X, A ⊆ B → B ∈ I → A ∈ I)
    (hj : AlphaTwo I) :
    (∃ Y : Set X, ¬ Y.Countable ∧ ∀ K : Set X, (∀ A ∈ I, (A ∩ K).Finite) →
      (Y ∩ K).Finite) ∨
    (∃ C : ℕ → Set X, (⋃ n, C n) = univ ∧ ∀ n, ∀ A ∈ I, (C n ∩ A).Finite) := by
  refine or_iff_not_imp_right.mpr fun hn ↦ ?_
  have hu : ¬Small I univ := fun h ↦ hn ⟨fun _ ↦ univ, iUnion_const _, fun _ ↦ h⟩
  unfold Small at hu
  push Not at hu
  obtain ⟨B, hb, hi⟩ := hu
  have hi' : B.Infinite := by simpa using hi
  have hit (F : Set (Set X)) (hf : F.Countable) : ∃ C ∈ I,
      ∀ A ∈ F, A ∈ I → A.Infinite → (A ∩ C).Infinite := by
    let H := insert B {A ∈ F | A ∈ I ∧ A.Infinite}
    have hc : H.Countable := by
      apply Set.Countable.insert
      exact hf.mono fun _ h ↦ h.1
    obtain ⟨D, hd⟩ := hc.exists_eq_range (insert_nonempty _ _)
    have hh (n) : D n ∈ I ∧ (D n).Infinite := by
      have hm : D n ∈ H := hd.symm ▸ mem_range_self n
      rcases hm with (rfl : D n = B) | hm
      · exact ⟨hb, hi'⟩
      exact hm.2
    obtain ⟨C, hC, hD⟩ := hj D hh
    refine ⟨C, hC, fun A ha ha' ha'' ↦ ?_⟩
    obtain ⟨n, rfl⟩ := hd.subset (mem_insert_of_mem B ⟨ha, ha', ha''⟩)
    exact hD n
  have away (F : Set (Set X)) (hf : F.Countable) : ∃ x, ∀ A ∈ F, Small I A → x ∉ A := by
    let H := insert (∅ : Set X) {A ∈ F | Small I A}
    have hc : H.Countable := by
      apply Set.Countable.insert
      exact hf.mono fun _ h ↦ h.1
    obtain ⟨D, hd⟩ := hc.exists_eq_range (insert_nonempty _ _)
    by_contra! h
    apply hn
    refine ⟨D, eq_univ_iff_forall.mpr fun x ↦ ?_, fun n ↦ ?_⟩
    · obtain ⟨A, ha, ha', hx⟩ := h x
      obtain ⟨n, rfl⟩ := hd.subset (mem_insert_of_mem ∅ ⟨ha, ha'⟩)
      exact mem_iUnion.mpr ⟨n, hx⟩
    · have hm : D n ∈ H := hd.symm ▸ mem_range_self n
      rcases hm with he | hm
      · rw [show D n = ∅ from he]
        exact fun _ _ ↦ finite_empty.subset inter_subset_left
      exact hm.2
  let D : Setup X := ⟨I, hs, away, hit⟩
  obtain ⟨Y, hy, hY⟩ := D.uncountable hp
  refine ⟨Y, hy, fun K hk ↦ hY K fun A ha ↦ ?_⟩
  rw [inter_comm]
  exact hk A ha

end TopologyByExample.AlphaDichotomy

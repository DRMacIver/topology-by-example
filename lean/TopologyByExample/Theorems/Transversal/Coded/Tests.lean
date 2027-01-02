/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Coded.Simultaneous
public import TopologyByExample.Theorems.Transversal.DominatingMad.Thin

/-!
# The small family of tests for a splitting code

A generator that fails to match either has a shorter code, or is
almost contained in the opposite side at its first disagreement.
Each group of rows therefore needs fewer than 𝔡 tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Coded

open CardinalCharacteristics
open Cardinal hiding univ

variable {ι : Type} [LinearOrder ι] {S : ι → Set ℕ} {M : Set (Set ℕ)} {a : ι} {d : ι → Bool}

/-- A generator already split before the end of this string. -/
def prefixes (S : ι → Set ℕ) (M : Set (Set ℕ)) (a : ι) (d : ι → Bool) : Set (Set ℕ) :=
  {A ∈ M | ∃ j < a, Mark S A j d}

/-- A set follows every decision made before position a. -/
def Matches (S : ι → Set ℕ) (a : ι) (d : ι → Bool) (A : Set ℕ) : Prop :=
  ∀ j < a, (A \ side (S j) (d j)).Finite

/-- All shorter prefixes, wrong sides, and finite initial segments. -/
def tests (S : ι → Set ℕ) (M : Set (Set ℕ)) (a : ι) (d : ι → Bool) : Set (Set ℕ) :=
  prefixes S M a d ∪ range (fun j : Iio a ↦ (side (S j) (d j))ᶜ) ∪ range (Iic : ℕ → Set ℕ)

/-- There is at most one shorter generator per position. -/
theorem Different.prefixes_le (h : Different S M) (a : ι) (d : ι → Bool) :
    #(prefixes S M a d) ≤ #(Iio a) := by
  have he (A : prefixes S M a d) : ∃ j : Iio a, Mark S A.val j d := by
    obtain ⟨j, hj, hm⟩ := A.property.2
    exact ⟨⟨j, hj⟩, hm⟩
  choose f hf using he
  refine mk_le_of_injective (f := f) fun A B hab ↦ Subtype.ext ?_
  exact h _ A.property.1 _ B.property.1 (f B) d (hab ▸ hf A) (hf B)

/-- Each initial segment below 𝔡 gives a small family of tests,
including all the initial segments of the naturals. -/
theorem Different.tests_lt (h : Different S M) (ha : #(Iio a) < dominatingNumber)
    (d : ι → Bool) : #(tests S M a d) < dominatingNumber := by
  have ho := aleph0_lt_dominatingNumber
  apply (mk_union_le _ _).trans_lt
  exact add_lt_of_lt ho.le ((mk_union_le _ _).trans_lt (add_lt_of_lt ho.le
    ((h.prefixes_le _ _).trans_lt ha) (mk_range_le.trans_lt ha)))
      (mk_range_le.trans_lt (mk_nat.trans_lt ho))

/-- A mismatched generator is covered by at most two tests. -/
theorem covered [WellFoundedLT ι] {A : Set ℕ} (hA : A ∈ M) (h : ¬ Matches S a d A) :
    ∃ C ⊆ tests S M a d, C.Finite ∧ A ⊆ ⋃₀ C := by
  let E := {j | j < a ∧ ¬(A \ side (S j) (d j)).Finite}
  have he : E.Nonempty := by
    by_contra hn
    exact h fun j hj ↦ by_contra fun hj' ↦ hn ⟨j, hj, hj'⟩
  let j := wellFounded_lt.min E he
  obtain ⟨hj, hj'⟩ := (show j ∈ E from wellFounded_lt.min_mem E he)
  by_cases hf : (A ∩ side (S j) (d j)).Finite
  · obtain ⟨n, hn⟩ := hf.bddAbove
    refine ⟨{(side (S j) (d j))ᶜ, Iic n}, insert_subset ?_ (singleton_subset_iff.mpr ?_),
      (finite_singleton _).insert _, fun x hx ↦ ?_⟩
    · exact Or.inl (Or.inr ⟨⟨j, hj⟩, rfl⟩)
    · exact Or.inr (mem_range_self _)
    rw [sUnion_insert, sUnion_singleton]
    exact or_iff_not_imp_right.mpr fun hlt hmem ↦ hlt (hn ⟨hx, hmem⟩)
  have hc : Cuts (S j) A := by
    intro b
    by_cases hb : b = d j
    · exact hb.symm ▸ hf
    have hh : side (S j) b = (side (S j) (d j))ᶜ := by
      cases b <;> cases hd : d j <;> simp_all only [side, Bool.false_eq_true, ↓reduceIte,
        compl_compl, not_true_eq_false]
    rw [hh]
    exact hj'
  have hp : A ∈ prefixes S M a d := by
    refine ⟨hA, j, hj, hc, fun i hi ↦ ?_⟩
    by_contra hh
    exact wellFounded_lt.not_lt_min E (x := i) ⟨hi.trans hj, hh⟩ hi
  exact ⟨{A}, singleton_subset_iff.mpr (Or.inl (Or.inl hp)), finite_singleton _,
    by rw [sUnion_singleton]⟩

end TopologyByExample.Alpha.Transversal.Coded

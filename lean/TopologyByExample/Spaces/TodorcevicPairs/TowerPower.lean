/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.TowerNumber

/-!
# Cardinal exponentiation below the tower number

At height below the tower number, every branch of the binary tree of almost decreasing
subsets of the naturals has an infinite pseudointersection. Two branches separating at
one level have disjoint children there, so these pseudointersections are distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.TodorcevicPairs

namespace Branch

noncomputable section

private def lower {I : Type} (u : I → Set ℕ) : Set ℕ := by
  classical
  exact if h : ∃ A : Set ℕ, A.Infinite ∧ ∀ i, A ⊆* u i then h.choose else univ

private theorem lower_spec {I : Type} [LinearOrder I] [WellFoundedLT I] (hI : #I < 𝔱)
    {u : I → Set ℕ}
    (hu : ∀ i, (u i).Infinite ∧ ∀ j < i, u i ⊆* u j ∧ (u j \ u i).Infinite) :
    (lower u).Infinite ∧ ∀ i, lower u ⊆* u i := by
  have h : ∃ A : Set ℕ, A.Infinite ∧ ∀ i, A ⊆* u i := by
    by_contra hn
    have ht : IsTower u := by
      refine ⟨fun i ↦ (hu i).1, fun i j hij ↦ ?_, fun i j h ↦ ((hu j).2 i h).2,
        fun A hA ↦ ?_⟩
      · rcases hij.eq_or_lt with rfl | h
        · exact .rfl
        · exact ((hu j).2 i h).1
      · exact not_forall.mp fun ha ↦ hn ⟨A, hA, ha⟩
    exact hI.not_ge (towerNumber_le_mk ht)
  rw [lower, dite_eq_left h]
  exact h.choose_spec

private def half (A : Set ℕ) : Set ℕ := by
  classical
  exact if h : A.Infinite then (exists_infinite_subset_infinite_sdiff h).choose else ∅

private def child (A : Set ℕ) (b : Bool) : Set ℕ := if b then half A else A \ half A

private theorem child_spec {A : Set ℕ} (h : A.Infinite) (b : Bool) :
    child A b ⊆ A ∧ (child A b).Infinite ∧ (A \ child A b).Infinite := by
  have h' : half A ⊆ A ∧ (half A).Infinite ∧ (A \ half A).Infinite := by
    rw [half, dite_eq_left h]
    exact (exists_infinite_subset_infinite_sdiff h).choose_spec
  cases b
  · exact ⟨sdiff_subset, h'.2.2, h'.2.1.mono fun _ hx ↦ ⟨h'.1 hx, fun hh ↦ hh.2 hx⟩⟩
  · exact h'

private theorem same_bit {A P : Set ℕ} (hP : P.Infinite) {b c : Bool}
    (hb : P ⊆* child A b) (hc : P ⊆* child A c) : b = c := by
  by_contra h
  have hd : Disjoint (child A b) (child A c) := by
    cases b <;> cases c
    · exact absurd rfl h
    · exact disjoint_left.mpr fun _ hm ↦ hm.2
    · exact disjoint_left.mpr fun _ hm hn ↦ hn.2 hm
    · exact absurd rfl h
  apply hP
  refine (hb.union hc).subset fun m hm ↦ ?_
  by_cases hmb : m ∈ child A b
  · exact .inr ⟨hm, disjoint_left.mp hd hmb⟩
  · exact .inl ⟨hm, hmb⟩

variable {I : Type} [LinearOrder I] [WellFoundedLT I]

private def branch (x : I → Bool) : I → Set ℕ :=
  wellFounded_lt.fix fun i prev ↦ child (lower fun j : Iio i ↦ prev j j.property) (x i)

private theorem branch_eq (x : I → Bool) (i : I) :
    branch x i = child (lower fun j : Iio i ↦ branch x j) (x i) := by
  rw [branch, WellFounded.fix_eq]

private theorem branch_spec (hI : #I < 𝔱) (x : I → Bool) (i : I) :
    (branch x i).Infinite ∧
      ∀ j < i, branch x i ⊆* branch x j ∧ (branch x j \ branch x i).Infinite := by
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    let u (j : Iio i) := branch x j
    have hu (j : Iio i) : (u j).Infinite ∧ ∀ k < j, u j ⊆* u k ∧ (u k \ u j).Infinite :=
      ⟨(ih _ j.property).1, fun k hk ↦ (ih _ j.property).2 _ hk⟩
    obtain ⟨h, h'⟩ := lower_spec ((mk_set_le (Iio i)).trans_lt hI) hu
    rw [branch_eq x i]
    obtain ⟨hs, hi, hd⟩ := child_spec h (x i)
    exact ⟨hi, fun j hj ↦ ⟨AlmostSubset.subset_trans hs (h' ⟨j, hj⟩),
      (h' ⟨j, hj⟩).infinite_sdiff hd⟩⟩

private theorem injective (hI : #I < 𝔱) :
    Function.Injective fun x : I → Bool ↦ lower (branch x) := by
  intro x y e
  obtain ⟨hp, hx⟩ := lower_spec hI (branch_spec hI x)
  have hy : ∀ i, lower (branch x) ⊆* branch y i := by
    rw [show lower (branch x) = lower (branch y) from e]
    exact (lower_spec hI (branch_spec hI y)).2
  have he (i : I) : x i = y i ∧ branch x i = branch y i := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have h : (fun j : Iio i ↦ branch x j) = fun j : Iio i ↦ branch y j :=
        funext fun j ↦ (ih j j.property).2
      have h₁ := hx i
      have h₂ := hy i
      rw [branch_eq x i, h] at h₁
      rw [branch_eq y i] at h₂
      have hb := same_bit hp h₁ h₂
      exact ⟨hb, by rw [branch_eq x i, branch_eq y i, h, hb]⟩
  exact funext fun i ↦ (he i).1

/-- Below the tower number the binary functions on a well order inject into the reals. -/
theorem card_le_continuum (hI : #I < 𝔱) : #(I → Bool) ≤ 𝔠 := by
  have h := mk_le_of_injective (injective hI)
  rwa [mk_set, mk_nat, two_power_aleph0] at h

end

end Branch

/-- Below the tower number the power set has size at most continuum. -/
theorem two_pow_le_continuum_of_lt_towerNumber {κ : Cardinal.{0}} (hκ : κ < 𝔱) : 2 ^ κ ≤ 𝔠 := by
  have h := Branch.card_le_continuum ((mk_ord_toType _).trans_lt hκ)
  rwa [mk_arrow, mk_bool, mk_ord_toType, lift_uzero, lift_uzero] at h

end TopologyByExample.TodorcevicPairs

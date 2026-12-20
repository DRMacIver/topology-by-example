/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeBase
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Data.Set.Card

/-!
# Euler characteristic of the order of disjoint face pairs

Weights whose sum on every principal lower set is one compute the Euler
number on summing over the entire order. Use the usual simplex signs for
the face order and the product of the signs for face pairs. Summing first
over all negative supports disjoint from a face, then removing those with
a face for complement, gives twice the Euler number of the face order when
the ambient vertex count is odd.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Set

namespace TopologyByExample.CWTube

open FiniteT0

/-- Equip the upper space with the original enumeration. -/
local instance upperFinite {X : Type} [Fintype X] : Fintype (WithUpperSet X) := ‹Fintype X›

/-- Retain the original order on the upper space. -/
local instance upperOrder {X : Type} [PartialOrder X] : PartialOrder (WithUpperSet X) :=
  ‹PartialOrder X›

private theorem on_subtype {X : Type} [Fintype X] {p : X → Prop} [Fintype (Subtype p)]
    (f : Subtype p → ℤ) (g : X → ℤ) (h : ∀ x : Subtype p, f x = g x.val)
    (hz : ∀ x, ¬p x → g x = 0) : ∑ x, f x = ∑ x, g x := by
  classical
  calc
    _ = ∑ x : Subtype p, g x.val := Finset.sum_congr rfl (fun x _ ↦ h x)
    _ = ∑ x ∈ Finset.univ.filter p, g x :=
      (Finset.sum_subtype _ (fun _ ↦ by simp) g).symm
    _ = _ := Finset.sum_subset (Finset.filter_subset _ _) fun x hx h' ↦
      hz x (fun hp ↦ h' (Finset.mem_filter.mpr ⟨hx, hp⟩))

open Classical in
private theorem by_weights {X : Type} [Fintype X] [PartialOrder X] (w : X → ℤ)
    (h : ∀ y, (∑ x, if x ≤ y then w x else 0) = 1) :
    FiniteT0.eulerNumber (WithUpperSet X) = ∑ x, w x := by
  rw [FiniteT0.eulerNumber_eq_chainSum_le]
  change 1 - chainSum (· ≤ ·) (Finset.univ : Finset X) = _
  rw [one_sub_chainSum_univ_eq_sum_upHeight]
  have hu (x : X) : (∑ y, if x ≤ y then upHeight y else 0) = 1 := by
    have hs : Finset.univ.filter (x ≤ ·) = insert x (Finset.univ.filter (x < ·)) := by
      ext y
      simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_univ, true_and]
      exact le_iff_eq_or_lt.trans (or_congr eq_comm Iff.rfl)
    rw [← Finset.sum_filter, hs, Finset.sum_insert (by simp)]
    exact eq_sub_iff_add_eq.mp (upHeight_eq x)
  calc
    _ = ∑ y, ∑ x, if x ≤ y then w x * upHeight y else 0 := by
      refine Finset.sum_congr rfl fun y _ ↦ ?_
      simpa only [Finset.sum_mul, ite_mul, zero_mul, one_mul] using
        congrArg (· * upHeight y) (h y).symm
    _ = _ := by
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun x _ ↦ ?_
      simpa only [Finset.mul_sum, mul_ite, mul_zero, mul_one] using
        congrArg (w x * ·) (hu x)

variable {V : Type}

private def sign (A : Set V) : ℤ := -(-1 : ℤ) ^ A.ncard

open Classical in
private def part (C A : Set V) : ℤ :=
  if A.Nonempty ∧ A ⊆ C then sign A else 0

variable [Fintype V]

open Classical in
private theorem part_sum (C : Set V) (hC : C.Nonempty) : ∑ A, part C A = 1 := by
  have h : (∑ A : Set V, if A ⊆ C then sign A else 0) = 0 := by
    rw [← Fintype.finsetEquivSet.sum_comp (fun A ↦ if A ⊆ C then sign A else 0)]
    have he (t : Finset V) : (t : Set V) ⊆ C ↔ t ∈ C.toFinset.powerset := by
      rw [Finset.mem_powerset]
      exact ⟨fun h _ hx ↦ Set.mem_toFinset.mpr (h hx), fun h _ hx ↦ Set.mem_toFinset.mp (h hx)⟩
    simp only [Fintype.finsetEquivSet_apply, he, sign, Set.ncard_coe_finset]
    rw [← Finset.sum_filter]
    have hf : Finset.univ.filter (· ∈ C.toFinset.powerset) = C.toFinset.powerset := by
      ext
      simp
    rw [hf, Finset.sum_neg_distrib,
      Finset.sum_powerset_neg_one_pow_card_of_nonempty (Set.toFinset_nonempty.mpr hC), neg_zero]
  have he (A : Set V) : part C A = (if A ⊆ C then sign A else 0) +
      (if A = ∅ then 1 else 0) := by
    rcases A.eq_empty_or_nonempty with rfl | ha
    · simp [part, sign]
    · simp [part, ha, ha.ne_empty]
  simp_rw [he]
  rw [Finset.sum_add_distrib, h]
  simp

variable (K : Complex V)

open Classical in
private def faceTerm (A : Set V) : ℤ :=
  if A.Nonempty ∧ K.face A then sign A else 0

open Classical in
private theorem faces_sum : FiniteT0.eulerNumber (WithUpperSet (Faces K)) = ∑ A, faceTerm K A := by
  rw [by_weights (fun p : Faces K ↦ sign p.val)]
  · refine on_subtype _ _ (fun p ↦ ?_) (fun a ha ↦ ?_)
    · exact (ite_eq_left p.property).symm
    · exact ite_eq_right ha
  intro y
  rw [← part_sum y.val y.property.1]
  refine on_subtype _ _ (fun p ↦ ?_) (fun a ha ↦ ?_)
  · change (if p.val ⊆ y.val then sign p.val else 0) = _
    simp [part, p.property.1]
  · exact ite_eq_right (fun h ↦ ha ⟨h.1, K.lower h.2 y.property.2⟩)

open Classical in
private def pairTerm (p : Set V × Set V) : ℤ :=
  if p.1.Nonempty ∧ p.2.Nonempty ∧ Disjoint p.1 p.2 ∧ K.face p.1 ∧ K.dual.face p.2 then
    sign p.1 * sign p.2 else 0

open Classical in
private theorem pairs_sum : FiniteT0.eulerNumber (WithUpperSet (Pairs K)) = ∑ p, pairTerm K p := by
  rw [by_weights (fun p : Pairs K ↦ sign p.val.1 * sign p.val.2)]
  · refine on_subtype _ _ (fun p ↦ ?_) (fun a ha ↦ ?_)
    · exact (ite_eq_left p.property).symm
    · exact ite_eq_right ha
  intro y
  have h : (∑ p : Set V × Set V, part y.val.1 p.1 * part y.val.2 p.2) = 1 := by
    rw [Fintype.sum_prod_type]
    simp only [← Finset.mul_sum, part_sum _ y.property.2.1, mul_one, part_sum _ y.property.1]
  rw [← h]
  refine on_subtype _ _ (fun p ↦ ?_) (fun p hp ↦ ?_)
  · have he : p ≤ y ↔ p.val.1 ⊆ y.val.1 ∧ p.val.2 ⊆ y.val.2 := Iff.rfl
    by_cases ha : p.val.1 ⊆ y.val.1 <;> by_cases hb : p.val.2 ⊆ y.val.2 <;>
      simp [part, he, p.property.1, p.property.2.1, ha, hb]
  · by_cases ha : p.1.Nonempty ∧ p.1 ⊆ y.val.1
    · have hb : ¬(p.2.Nonempty ∧ p.2 ⊆ y.val.2) := fun hb ↦ hp
        ⟨ha.1, hb.1, y.property.2.2.1.mono ha.2 hb.2,
          K.lower ha.2 y.property.2.2.2.1, K.dual.lower hb.2 y.property.2.2.2.2⟩
      simp only [part, ite_eq_right hb, mul_zero]
    · simp only [part, ite_eq_right ha, zero_mul]

private theorem sign_compl (h : Odd (Fintype.card V)) (B : Set V) :
    sign Bᶜ = -sign B := by
  apply mul_right_cancel₀ (pow_ne_zero B.ncard (show (-1 : ℤ) ≠ 0 by decide))
  rw [sign, sign, neg_neg, neg_mul, ← pow_add, ncard_compl_add_ncard,
    Nat.card_eq_fintype_card, h.neg_one_pow, ← mul_pow, neg_mul_neg, one_mul, one_pow, neg_neg]

open Classical in
private theorem split (h : Odd (Fintype.card V)) (A B : Set V) :
    pairTerm K (A, B) = faceTerm K A * part Aᶜ B + faceTerm K Bᶜ * part Bᶜ A := by
  rcases A.eq_empty_or_nonempty with rfl | ha
  · simp [pairTerm, faceTerm, part]
  rcases B.eq_empty_or_nonempty with rfl | hb
  · simp [pairTerm, faceTerm, part, K.proper]
  by_cases hd : Disjoint A B
  · have hA := Set.subset_compl_iff_disjoint_right.mpr hd
    have hB := Set.subset_compl_iff_disjoint_left.mpr hd
    by_cases hf : K.face Bᶜ
    · have hC := ha.mono hA
      simp [pairTerm, part, faceTerm, Complex.dual, ha, hb, hC, hA, hB, hd, hf,
        K.lower hA hf, sign_compl h]
      ring
    · simp [pairTerm, part, faceTerm, Complex.dual, ha, hb, hA, hB, hd, hf, ite_mul]
  · have hA := mt Set.subset_compl_iff_disjoint_right.mp hd
    have hB := mt Set.subset_compl_iff_disjoint_left.mp hd
    simp [pairTerm, part, hd, hA, hB]

open Classical in
private theorem sum_other (A : Set V) :
    ∑ B, faceTerm K A * part Aᶜ B = faceTerm K A := by
  rw [← Finset.mul_sum]
  by_cases hf : K.face A
  · have hc : Aᶜ.Nonempty := Set.nonempty_compl.mpr (fun he ↦ K.proper (he ▸ hf))
    rw [part_sum _ hc, mul_one]
  · simp [faceTerm, hf]

open Classical in
private theorem sum_below (A : Set V) :
    ∑ B, faceTerm K A * part A B = faceTerm K A := by
  rw [← Finset.mul_sum]
  rcases A.eq_empty_or_nonempty with rfl | ha
  · simp [faceTerm]
  · rw [part_sum _ ha, mul_one]

/-- The order of disjoint face pairs doubles the Euler number in odd ambient size. -/
theorem eulerNumber (h : Odd (Fintype.card V)) :
    FiniteT0.eulerNumber (WithUpperSet (Pairs K)) =
      2 * FiniteT0.eulerNumber (WithUpperSet (Faces K)) := by
  classical
  rw [faces_sum, pairs_sum, Fintype.sum_prod_type]
  simp only [split K h, Finset.sum_add_distrib, sum_other]
  rw [Finset.sum_comm (f := fun A B ↦ faceTerm K Bᶜ * part Bᶜ A), two_mul]
  simp only [sum_below]
  exact congrArg ((∑ A, faceTerm K A) + ·) (Equiv.sum_comp (compl_involutive.toPerm _) (faceTerm K))

theorem euler (h : Odd (Fintype.card V))
    (hne : ¬EulerCharacteristicZeroSpace (WithUpperSet (Faces K))) :
    ¬EulerCharacteristicZeroSpace (Space K) := by
  rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero] at hne
  change ¬EulerCharacteristicZeroSpace (McCord.Realization (Pairs K))
  rw [McCord.Realization.weakComparison.eulerCharacteristicZeroSpace_iff,
    eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, eulerNumber K h]
  exact mul_ne_zero (by decide) hne

theorem euler_realization (h : Odd (Fintype.card V))
    (hne : ¬EulerCharacteristicZeroSpace (McCord.Realization (Faces K))) :
    ¬EulerCharacteristicZeroSpace (Space K) :=
  euler K h (mt McCord.Realization.weakComparison.eulerCharacteristicZeroSpace_iff.mpr hne)

end TopologyByExample.CWTube

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericIsometry.Cycles
public import Mathlib.InformationTheory.Hamming

/-!
# Estimates on the cyclic approximation

A single step incurs an error at the end of each row only. Two powers giving the same
phase on a row have identical entries throughout that row. The latter observation allows
us to control the resulting distances by normalised Hamming distances between words.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Finset
open scoped BigOperators

namespace TopologyByExample.GenericIsometry

variable {U G : Type} [MetricSpace U] [Group G] [TopologicalSpace G]

private theorem val_next {m : ℕ} [NeZero m] (j : ZMod m) (hj : j ≠ -1) :
    (j + 1).val = j.val + 1 := by
  have h : j.val + 1 < m := by
    by_contra! h
    have he := h.antisymm (Nat.succ_le_of_lt j.val_lt)
    apply hj
    apply eq_neg_of_add_eq_zero_left
    rw [← ZMod.natCast_zmod_val j, ← Nat.cast_add_one, ← he, ZMod.natCast_self]
  simpa only [Nat.cast_add_one, ZMod.natCast_zmod_val] using ZMod.val_natCast_of_lt h

private theorem row_bound (P : Model U G) (g : G) (x : U) {D : ℝ} (hD : 0 < D)
    (m : ℕ) [NeZero m] :
    (𝔼 j : ZMod m, min D (dist (P.act (g ^ (j + 1).val) x)
      (P.act (g ^ j.val) (P.act g x)))) ≤ D / m := by
  rw [Fintype.expect_eq_sum_div_card, ZMod.card]
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
  refine le_trans (b := ∑ j : ZMod m, if j = -1 then D else 0) (sum_le_sum fun j _ ↦ ?_) ?_
  · by_cases hj : j = -1
    · rw [ite_eq_left hj]
      exact min_le_left _ _
    rw [ite_eq_right hj, val_next j hj, pow_succ, P.mul, dist_self, min_eq_right hD.le]
  · simp

namespace Model.CycleDistances

variable {P : Model U G} {g h : G} {B : Finset U} {D : ℝ} {n : ℕ} {m : Fin n → ℕ}
  [∀ i, NeZero (m i)] (H : P.CycleDistances g h B D m)

include H

/-- Uniform control on the approximation at each point whose image is in the chosen set. -/
theorem approx (hn : 0 < n) (hD : 0 < D) {η : ℝ} (hη : ∀ i, D / (m i : ℝ) < η)
    (x : B) (hx : P.act g x ∈ B) :
    dist (P.act h x) (P.act g x) < η := by
  have he := H 1 0 x ⟨P.act g x, hx⟩
  simp only [pow_one, pow_zero, P.one, Nat.cast_one, Nat.cast_zero, add_zero] at he
  rw [he]
  exact expect_lt (fun i _ ↦ (row_bound P g x hD (m i)).trans (hη i).le)
    ⟨⟨0, hn⟩, mem_univ _, (row_bound P g x hD _).trans_lt (hη _)⟩

/-- Powers prescribed by the diagonal entries of two words agree in every row where
the letters coincide. -/
theorem dist_le_hamming (hD : 0 < D) [DecidableEq (∀ i, ZMod (m i))]
    (v w : Fin n → (∀ i, ZMod (m i))) {k l : ℕ}
    (hv : ∀ i, (k : ZMod (m i)) = v i i) (hw : ∀ i, (l : ZMod (m i)) = w i i) (x : B) :
    dist (P.act (h ^ k) x) (P.act (h ^ l) x) ≤ (hammingDist v w : ℝ) * D / n := by
  rw [H, Fintype.expect_eq_sum_div_card, Fintype.card_fin, hammingDist, natCast_card_filter,
    sum_mul]
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
  apply sum_le_sum
  intro i _
  by_cases hi : v i = w i
  · rw [ite_eq_right (not_not.mpr hi), zero_mul]
    exact expect_le univ_nonempty fun j _ ↦ by
      rw [hv, hw, hi, dist_self, min_eq_right hD.le]
  rw [ite_eq_left hi, one_mul]
  exact expect_le univ_nonempty fun j _ ↦ min_le_left _ _

end Model.CycleDistances

end TopologyByExample.GenericIsometry

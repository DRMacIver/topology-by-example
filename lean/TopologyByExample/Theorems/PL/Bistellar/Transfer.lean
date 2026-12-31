/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.Lattice

/-!
# Transferring barycentric mass across a bistellar move

Subtract the smallest weight of P from every vertex of P and distribute
the removed mass equally among the vertices of Q. The resulting point
has a zero weight in P. If some weight in Q was initially zero, the
smallest weight there recovers the exact increment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

namespace Bistellar

variable {V : Type*} [DecidableEq V] {P Q : Finset V} {x : V → ℝ} {i : V}

/-- Transfer the common mass on P evenly to Q. -/
def transfer (hp : P.Nonempty) (Q : Finset V) (x : V → ℝ) (i : V) : ℝ :=
  x i - (if i ∈ P then P.inf' hp x else 0) +
    if i ∈ Q then (#P : ℝ) * P.inf' hp x / (#Q : ℝ) else 0

/-- The ambient coordinate transformation is continuous. -/
theorem continuous_transfer (hp : P.Nonempty) (Q : Finset V) :
    Continuous (transfer hp Q) := by
  have hm : Continuous fun x : V → ℝ ↦ P.inf' hp x :=
    Continuous.finset_inf'_apply (f := fun i (x : V → ℝ) ↦ x i) hp
      fun i _ ↦ continuous_apply i
  refine continuous_pi fun i ↦ ?_
  unfold transfer
  apply Continuous.add
  · apply (continuous_apply i).sub
    by_cases hi : i ∈ P
    · simp only [ite_eq_left hi]
      exact hm
    · simp only [ite_eq_right hi]
      exact continuous_const
  · by_cases hi : i ∈ Q
    · simp only [ite_eq_left hi]
      exact (continuous_const.mul hm).div_const _
    · simp only [ite_eq_right hi]
      exact continuous_const

/-- On the first set transfer subtracts the smallest weight. -/
theorem transfer_left (hp : P.Nonempty) (hd : Disjoint P Q) (x : V → ℝ) (hi : i ∈ P) :
    transfer hp Q x i = x i - P.inf' hp x := by
  rw [transfer, ite_eq_left hi, ite_eq_right (disjoint_left.mp hd hi), add_zero]

/-- On the second set transfer adds a common amount. -/
theorem transfer_right (hp : P.Nonempty) (hd : Disjoint P Q) (x : V → ℝ) (hi : i ∈ Q) :
    transfer hp Q x i = x i + (#P : ℝ) * P.inf' hp x / (#Q : ℝ) := by
  rw [transfer, ite_eq_left hi, ite_eq_right (disjoint_right.mp hd hi), sub_zero]

/-- Away from the two sets the weights are unchanged. -/
theorem transfer_outside (hp : P.Nonempty) (x : V → ℝ) (hi : i ∉ P ∪ Q) :
    transfer hp Q x i = x i := by
  rw [mem_union, not_or] at hi
  rw [transfer, ite_eq_right hi.1, ite_eq_right hi.2, add_zero, sub_zero]

/-- Nonnegative weights remain nonnegative. -/
theorem transfer_nonneg (hp : P.Nonempty) (Q : Finset V) (hx : ∀ i, 0 ≤ x i) (i : V) :
    0 ≤ transfer hp Q x i := by
  have hm : 0 ≤ P.inf' hp x := Finset.le_inf' _ _ fun j _ ↦ hx j
  unfold transfer
  apply add_nonneg
  · apply sub_nonneg.mpr
    split
    · exact Finset.inf'_le _ (by assumption)
    · exact hx i
  · split
    · exact div_nonneg (mul_nonneg (Nat.cast_nonneg _) hm) (Nat.cast_nonneg _)
    · exact le_rfl


/-- If a weight in P is already zero nothing changes. -/
theorem transfer_fixed (hp : P.Nonempty) (Q : Finset V) (hx : ∀ i, 0 ≤ x i)
    (hz : ∃ i ∈ P, x i = 0) : transfer hp Q x = x := by
  obtain ⟨i, hi, hi'⟩ := hz
  have hm : P.inf' hp x = 0 :=
    le_antisymm ((Finset.inf'_le x hi).trans_eq hi') (Finset.le_inf' _ _ fun j _ ↦ hx j)
  funext j
  simp only [transfer, hm, mul_zero, zero_div, ite_self, sub_zero, add_zero]

/-- After transfer at least one weight in P is zero. -/
theorem transfer_zero (hp : P.Nonempty) (hd : Disjoint P Q) (x : V → ℝ) :
    ∃ i ∈ P, transfer hp Q x i = 0 := by
  obtain ⟨i, hi, hm⟩ := Finset.exists_mem_eq_inf' hp x
  exact ⟨i, hi, by rw [transfer_left hp hd x hi, hm, sub_self]⟩

omit [DecidableEq V] in
private theorem card_real_ne_zero (hp : P.Nonempty) : (#P : ℝ) ≠ 0 :=
  Nat.cast_ne_zero.mpr (card_pos.mpr hp).ne'

private theorem sum_mass [Fintype V] (P : Finset V) (m : ℝ) :
    (∑ i, if i ∈ P then m else 0) = (#P : ℝ) * m := by
  have heq : univ.filter (· ∈ P) = P := by
    ext i
    rw [mem_filter, and_iff_right (mem_univ _)]
  rw [← sum_filter, heq, sum_const, nsmul_eq_mul]

/-- Transfer preserves the total mass. -/
theorem sum_transfer [Fintype V] (hp : P.Nonempty) (hq : Q.Nonempty) (x : V → ℝ) :
    ∑ i, transfer hp Q x i = ∑ i, x i := by
  unfold transfer
  rw [sum_add_distrib, sum_sub_distrib, sum_mass, sum_mass,
    mul_div_cancel₀ _ (card_real_ne_zero hq), sub_add_cancel]

/-- When a vertex of Q had weight zero its new weight is the minimum on Q. -/
theorem inf'_transfer (hp : P.Nonempty) (hq : Q.Nonempty) (hd : Disjoint P Q)
    (hx : ∀ i, 0 ≤ x i) (hz : ∃ i ∈ Q, x i = 0) :
    Q.inf' hq (transfer hp Q x) = (#P : ℝ) * P.inf' hp x / (#Q : ℝ) := by
  obtain ⟨i, hi, hzero⟩ := hz
  refine le_antisymm ((Finset.inf'_le _ hi).trans_eq ?_) (Finset.le_inf' _ _ ?_)
  · rw [transfer_right hp hd x hi, hzero, zero_add]
  · intro j hj
    rw [transfer_right hp hd x hj]
    exact le_add_of_nonneg_left (hx _)

/-- Transferring in the opposite direction recovers the original weights
whenever Q was missing at least one positive coordinate. -/
theorem transfer_transfer (hp : P.Nonempty) (hq : Q.Nonempty) (hd : Disjoint P Q)
    (hx : ∀ i, 0 ≤ x i) (hz : ∃ i ∈ Q, x i = 0) :
    transfer hq P (transfer hp Q x) = x := by
  funext i
  rw [transfer, inf'_transfer hp hq hd hx hz, mul_div_cancel₀ _ (card_real_ne_zero hq),
    mul_div_cancel_left₀ _ (card_real_ne_zero hp), transfer, add_sub_cancel_right, sub_add_cancel]

end Bistellar

end TopologyByExample.PL

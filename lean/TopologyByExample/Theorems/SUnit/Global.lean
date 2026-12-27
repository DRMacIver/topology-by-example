/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SUnit.Heights
import TopologyByExample.Theorems.SUnit.Partition
import TopologyByExample.Theorems.SUnit.Comparison

/-!
# Finiteness from the local auxiliary-polynomial estimate

If there were infinitely many solutions, the finite partition by tags and
normalized weights would provide a pair of large, widely separated heights.
At every place the local estimate for their auxiliary value then has a
saving controlled by the first point's weight. Adding these savings gives
a strictly negative bound for the logarithmic sum, contradicting the
product formula for the nonzero auxiliary value.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.UnitEquation.Places

variable {K : Type*} [Field K] {S : Set K} {N : ℕ} (p : Places S N)

private theorem total_estimate (h : Estimate K) {x y : K} (hx : x ∈ S) (hy : y ∈ S)
    {n : ℕ} (hn : 0 < n) (ht : ∀ i, tag (p.val i) x = tag (p.val i) y) :
    0 ≤ (N : ℝ) * (10 * (n : ℝ)) + 3 * (n : ℝ) * p.height x + p.height y -
      ∑ i, min (2 * (n : ℝ) * weight (p.val i) x) (weight (p.val i) y) := by
  obtain ⟨P, Q, hne, hb⟩ := h n hn x y (p.nonzero x hx).1 (p.nonzero x hx).2
    (p.nonzero y hy).1 (p.nonzero y hy).2
  have hs := (p.lower x hx y hy P Q hne).trans
    (Finset.sum_le_sum fun i _ ↦ hb (p.val i) (ht i))
  rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_add_distrib,
    Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, ← Finset.mul_sum] at hs
  exact hs

private theorem total_saving {x y : K} (hx : x ∈ S) (hX : 0 < p.height x)
    (hY : 0 < p.height y) {n : ℕ} (hn : 2 * (n : ℝ) * p.height x ≤ p.height y)
    (hw : ∀ i, weight (p.val i) x / p.height x ≤
      weight (p.val i) y / p.height y + 1 / (10 * ((N : ℝ) + 1))) :
    2 * (n : ℝ) * (3 * p.height x - 2 * (N : ℝ)) - p.height y / 10 ≤
      ∑ i, min (2 * (n : ℝ) * weight (p.val i) x) (weight (p.val i) y) := by
  have hs := Finset.sum_le_sum (s := Finset.univ) fun i _ ↦
    Comparison.min_bound hX hY (weight_nonneg (p.val i) x) hn (hw i)
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul] at hs
  exact (sub_le_sub (mul_le_mul_of_nonneg_left (p.sum_weight_bounds hx).1
    (mul_nonneg zero_le_two (Nat.cast_nonneg _))) (Comparison.error_bound N hY)).trans hs

/-- The product formulas, Northcott finiteness and the local estimate suffice
to prove finiteness of the entire set of unit solutions. -/
public theorem finite_of_estimate {S : Set K} {N : ℕ}
    (p : Places S N) (h : Estimate K) : S.Finite := by
  by_contra hi
  obtain ⟨x, hx, y, hy, hX, hY, ht, hw⟩ := exists_separated_pair hi p.height
    (fun x i ↦ tag (p.val i) x) (fun x i ↦ weight (p.val i) x) p.finite_height_le
    (fun _ h ↦ p.weight_div_height h)
  have hx' : 0 < p.height x :=
    (mul_nonneg (by norm_num) (add_nonneg (Nat.cast_nonneg _) zero_le_one)).trans_lt hX
  have hy' : 0 < p.height y := (mul_pos (by norm_num) hx').trans hY
  obtain ⟨n, hn, hlo, hhi⟩ := Comparison.exists_order hx' hY
  have hl := p.total_estimate h hx hy hn ht
  have hs := p.total_saving hx hx' hy' hlo hw
  exact (Comparison.negative hX hY hn hhi).not_ge (hl.trans (sub_le_sub_left hs _))

end TopologyByExample.UnitEquation.Places

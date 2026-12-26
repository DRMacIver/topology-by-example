/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SUnit.Local
import Mathlib.Tactic.Linarith

/-!
# Global height and the total proximity of a unit solution

The three positive coordinates 1, |x| and |1−x| satisfy the triangle
inequalities. Thus the two larger coordinates are both at least half
the maximum. After taking logarithms, the difference between the sum
of the three proximities and the largest one lies in [0,2]. Summing
over the chosen places and using the product formulas for both units
compares the sum of the local weights with three times the height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Real

namespace TopologyByExample.UnitEquation

private theorem log_of_le_twice {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (h : a ≤ 2 * b) :
    log a - 1 ≤ log b := by
  have he := log_le_log ha h
  rw [log_mul two_ne_zero hb.ne'] at he
  linarith only [he, log_le_sub_one_of_pos (show (0 : ℝ) < 2 from zero_lt_two)]

private theorem log_scale_bounds {a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hab : 1 ≤ a + b) (ha' : a ≤ 1 + b) (hb' : b ≤ 1 + a) :
    let M := max 1 (max a b)
    let m := min 1 (min a b)
    3 * log M - log a - log b - 2 ≤ log M - log m ∧
      log M - log m ≤ 3 * log M - log a - log b := by
  intro M m
  have hM : 1 ≤ M := le_max_left _ _
  have hMP := zero_lt_one.trans_le hM
  have hL := log_nonneg hM
  have hA := log_le_log ha (show a ≤ M from (le_max_left _ _).trans (le_max_right _ _))
  have hB := log_le_log hb (show b ≤ M from (le_max_right _ _).trans (le_max_right _ _))
  by_cases h : 1 ≤ min a b
  · have hm : m = 1 := min_eq_left h
    obtain ⟨ha1, hb1⟩ := le_min_iff.mp h
    have hMa : M ≤ 2 * a := max_le (by linarith) (max_le (by linarith) (by linarith))
    have hMb : M ≤ 2 * b := max_le (by linarith) (max_le (by linarith) (by linarith))
    rw [hm, log_one]
    constructor
    · linarith only [log_of_le_twice hMP ha hMa, log_of_le_twice hMP hb hMb]
    linarith only [hA, hB]
  have hm : m = min a b := min_eq_right (le_of_not_ge h)
  rw [hm]
  rcases le_total a b with ha₀ | hb₀
  · rw [min_eq_left ha₀]
    rw [min_eq_left ha₀] at h
    have hM1 : M ≤ 2 * 1 := max_le (by linarith) (max_le (by linarith) (by linarith))
    have hMb : M ≤ 2 * b := max_le (by linarith) (max_le (by linarith) (by linarith))
    constructor
    · linarith only [log_of_le_twice hMP zero_lt_one hM1, log_one, log_of_le_twice hMP hb hMb]
    linarith only [hL, hB]
  rw [min_eq_right hb₀]
  rw [min_eq_right hb₀] at h
  have hM1 : M ≤ 2 * 1 := max_le (by linarith) (max_le (by linarith) (by linarith))
  have hMa : M ≤ 2 * a := max_le (by linarith) (max_le (by linarith) (by linarith))
  constructor
  · linarith only [log_of_le_twice hMP zero_lt_one hM1, log_one, log_of_le_twice hMP ha hMa]
  linarith only [hL, hA]

variable {K : Type*} [Field K] {S : Set K} {N : ℕ}

/-- Local comparison of the largest proximity with the sum of all three. -/
public theorem weight_bounds (v : AbsoluteValue K ℝ) {x : K} (hx : x ≠ 0) (hy : 1 - x ≠ 0) :
    3 * log (scale v x) - log (v x) - log (v (1 - x)) - 2 ≤ weight v x ∧
      weight v x ≤ 3 * log (scale v x) - log (v x) - log (v (1 - x)) := by
  refine log_scale_bounds (v.pos hx) (v.pos hy) ?_ ?_ ?_
  · simpa only [add_sub_cancel, add_sub_cancel_left, v.map_one, add_comm] using
      v.add_le (1 - x) x
  · simpa only [sub_zero, v.map_sub x 1, v.map_one, add_comm] using v.sub_le x 1 0
  simpa only [sub_zero, zero_sub, v.map_neg, v.map_one] using v.sub_le 1 0 x

/-- The local weights are nonnegative. -/
public theorem weight_nonneg (v : AbsoluteValue K ℝ) (x : K) : 0 ≤ weight v x :=
  sub_nonneg.mpr ((log_nonpos (le_min zero_le_one
    (le_min (v.nonneg _) (v.nonneg _))) (min_le_left _ _)).trans
      (log_nonneg (le_max_left _ _)))

namespace Places

variable (p : Places S N)

/-- Sum of the logarithmic heights of the triples (1, x, 1−x). -/
@[expose] public noncomputable def height (x : K) : ℝ := ∑ i, log (scale (p.val i) x)

/-- The chosen height is nonnegative. -/
public theorem height_nonneg (x : K) : 0 ≤ p.height x :=
  Finset.sum_nonneg fun _ _ ↦ log_nonneg (le_max_left _ _)

/-- Northcott finiteness also holds for the height of the triples. -/
public theorem finite_height_le (B : ℝ) : {x ∈ S | p.height x ≤ B}.Finite := by
  refine (p.northcott B).subset fun x hx ↦ ⟨hx.1, le_trans ?_ hx.2⟩
  refine Finset.sum_le_sum fun i _ ↦ log_le_log (zero_lt_one.trans_le (le_max_left _ _)) ?_
  exact max_le_max le_rfl (le_max_left _ _)

/-- The product formulas remove the two unit terms in the local comparison. -/
public theorem sum_weight_bounds {x : K} (hx : x ∈ S) :
    3 * p.height x - 2 * (N : ℝ) ≤ ∑ i, weight (p.val i) x ∧
      (∑ i, weight (p.val i) x) ≤ 3 * p.height x := by
  let d (i : Fin N) := 3 * log (scale (p.val i) x) - log (p.val i x) - log (p.val i (1 - x))
  have hd : (∑ i, d i) = 3 * p.height x := by
    simp only [d, height, Finset.sum_sub_distrib, ← Finset.mul_sum,
      (p.balance x hx).1, (p.balance x hx).2, sub_zero]
  have he (i : Fin N) : d i - 2 ≤ weight (p.val i) x ∧ weight (p.val i) x ≤ d i :=
    weight_bounds _ (p.nonzero x hx).1 (p.nonzero x hx).2
  constructor
  · have h := Finset.sum_le_sum (s := Finset.univ) fun i _ ↦ (he i).1
    rw [Finset.sum_sub_distrib, hd, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul, mul_comm (N : ℝ)] at h
    exact h
  exact (Finset.sum_le_sum fun i _ ↦ (he i).2).trans_eq hd

/-- Each normalized local weight belongs to the fixed interval [0,3]. -/
public theorem weight_div_height {x : K} (hx : x ∈ S) (i : Fin N) :
    0 ≤ weight (p.val i) x / p.height x ∧ weight (p.val i) x / p.height x ≤ 3 := by
  refine ⟨div_nonneg (weight_nonneg _ _) (p.height_nonneg _), ?_⟩
  rcases (p.height_nonneg x).eq_or_lt with h | h
  · simp [← h]
  apply (div_le_iff₀ h).mpr
  refine le_trans ?_ (p.sum_weight_bounds hx).2
  exact Finset.single_le_sum (fun j _ ↦ weight_nonneg (p.val j) x) (Finset.mem_univ i)

end Places

end TopologyByExample.UnitEquation

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Contraction
public import TopologyByExample.Theorems.AnnularExtension.Depth
import Mathlib.Tactic.Linarith

/-!
# Separation and agreement of successive annuli

The two changes of coordinates agree just across each common boundary.
An image under a positive iterate cannot meet the original outer collar
except along the shared boundary, which belongs to only one half-open shell.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {h : OpenPartialHomeomorph E E} {k : E ≃ₜ E} {x y : E}

theorem Shrink.iterate_pow (hk : Shrink h k) (n : ℕ) (hx : ‖x‖ ≤ 91 / 10) :
    ‖k^[n] x‖ ≤ (9 / 10) ^ n * ‖x‖ := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    have hc := hk.contract x hx
    rw [iterate_succ_apply, pow_succ, mul_assoc]
    exact (ih (by linarith)).trans (mul_le_mul_of_nonneg_left hc (by positivity))

theorem Shrink.iterate_le (hk : Shrink h k) (n : ℕ) (hx : ‖x‖ ≤ 91 / 10) :
    ‖k^[n] x‖ ≤ ‖x‖ :=
  (hk.iterate_pow n hx).trans (mul_le_of_le_one_left (norm_nonneg x)
    (pow_le_one₀ (by norm_num) (by norm_num)))

/-- The overlap identity on a neighbourhood just inside the radius-six sphere. -/
theorem Shrink.overlap (hk : Shrink h k) (hh : Small h)
    (hx : 59 / 10 < ‖x‖) (hx' : ‖x‖ < 6) : k (h (dilate x)) = h x := by
  rw [hk.collar _ (by rw [norm_dilate]; linarith) (by rw [norm_dilate]; linarith)]
  have he : (2 / 3 : ℝ) • dilate x = x := by
    change (2 / 3 : ℝ) • (3 / 2 : ℝ) • x = x
    rw [smul_smul]
    norm_num
  rw [he, core_fixed (by linarith [(hh.bounds (x := x) (by linarith) (by linarith)).1])]

private theorem scaled (hx : 6 ≤ ‖x‖) (hx' : ‖x‖ < 9) :
    1 < ‖(2 / 3 : ℝ) • x‖ ∧ ‖(2 / 3 : ℝ) • x‖ < 6 := by
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos (by norm_num)]
  constructor <;> linarith

theorem Shrink.first_bound (hk : Shrink h k) (hh : Small h)
    (hx : 6 ≤ ‖x‖) (hx' : ‖x‖ < 9) : ‖k (h x)‖ < 61 / 10 := by
  obtain ⟨ha, hb⟩ := scaled hx hx'
  rw [hk.collar _ hx hx']
  exact (core_le _).trans_lt (by linarith [(hh.bounds ha (by linarith)).2])

private theorem separate_first (hk : Shrink h k) (hh : Small h)
    (hx : 6 ≤ ‖x‖) (hx' : ‖x‖ < 9) (hy : 6 ≤ ‖y‖) (hy' : ‖y‖ < 10) :
    h y ≠ k (h x) := by
  obtain ⟨ha, hb⟩ := scaled hx hx'
  have hy₀ : 1 < ‖y‖ := by linarith
  rw [hk.collar _ hx hx']
  by_cases hg : 5 ≤ ‖h ((2 / 3 : ℝ) • x)‖
  · rw [core_fixed hg]
    intro he
    have he' := h.injOn (hh.mem hy₀ hy') (hh.mem ha (by linarith)) he
    exact (hy.trans_lt (he' ▸ hb)).false
  · intro he
    have hm := (hh.bounds hy₀ hy').1
    rw [he] at hm
    linarith [core_le (h ((2 / 3 : ℝ) • x))]

/-- Positive iterates of the half-open fundamental shell miss the outer collar. -/
theorem Shrink.separate (hk : Shrink h k) (hh : Small h) {n : ℕ} (hn : 0 < n)
    (hx : 6 ≤ ‖x‖) (hx' : ‖x‖ < 9) (hy : 6 ≤ ‖y‖) (hy' : ‖y‖ < 10) :
    h y ≠ k^[n] (h x) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  cases m with
  | zero => exact separate_first hk hh hx hx' hy hy'
  | succ m =>
    rw [iterate_succ_apply, iterate_succ_apply']
    have hb := hk.first_bound hh hx hx'
    have hc := hk.iterate_le (x := k (h x)) m (by linarith)
    have hd := hk.contract (k^[m] (k (h x))) (by linarith)
    have he := (hh.bounds (by linarith) hy').1
    intro heq
    rw [heq] at he
    linarith

end TopologyByExample.FixedPointIndex.CollarFill

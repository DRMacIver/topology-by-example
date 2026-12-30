/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Refining
public import Mathlib.Topology.MetricSpace.Holder
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Scales adapted to a power modulus

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

open Real
open scoped NNReal

variable {K : Set ℂ} {f : ℂ → ℂ} {C p : ℝ≥0} {R A q δ : ℝ}

private theorem exp_step {w b : ℝ} (hw : 0 < w) (hq : 2 ≤ q) (hb : b ≤ exp w) :
    b * exp (-(w * q)) ≤ exp (-w) := by
  refine (mul_le_mul_of_nonneg_right hb (exp_pos _).le).trans ?_
  rw [← exp_add, exp_le_exp]
  linarith [mul_le_mul_of_nonneg_left hq hw.le]

/-- At scales exponential in a geometric progression, the loss under
a Hölder map fits within one step. -/
theorem power_scales (hk : IsCompact K) (hm : MapsTo f K K) (hf : HolderOnWith C p f K)
    (hA : 1 ≤ A) (hR : exp (-A) ≤ R) (hC : C * (4 : ℝ) ^ (p : ℝ) ≤ exp A)
    (hq : 2 ≤ q) (hp : 2 ≤ q * p) (i : ℕ) :
    Admissible K f R (i + 1) (exp (-(A * q ^ i))) := by
  have hq' : 1 ≤ q := by linarith
  induction i with
  | zero =>
    rw [pow_zero, mul_one]
    exact admissible_one hk hm (exp_pos _) hR
  | succ i ih =>
    let w := A * q ^ i
    have hw : A ≤ w := le_mul_of_one_le_right (by linarith) (one_le_pow₀ hq')
    have hw' : 0 < w := by linarith
    have hd := exp_step hw' hq (show 2 ≤ exp w by linarith [add_one_le_exp w])
    rw [pow_succ, ← mul_assoc]
    refine ih.prepend (exp_pos _) ?_ hd ?_
    · refine le_trans (exp_le_exp.mpr ?_) hR
      linarith [mul_le_mul_of_nonneg_left hq' hw'.le]
    intro x hx y hy h
    refine (hf.dist_le_of_le hx hy h.le).trans ?_
    rw [Real.mul_rpow (by norm_num : (0 : ℝ) ≤ 4) (exp_pos _).le, ← Real.exp_mul,
      ← mul_assoc, neg_mul, mul_assoc w]
    exact exp_step hw' hp (hC.trans (exp_le_exp.mpr hw))

/-- Count the available scales by taking the first term below the initial
radius. The double logarithm is bounded by a constant times this count. -/
theorem power_count (hA : 1 ≤ A) (hq : 1 < q) (hδ : 0 < δ) (h : δ ≤ exp (-A)) :
    ∃ i : ℕ, δ ≤ exp (-(A * q ^ i)) ∧
      log (log (1 / δ)) ≤ (log A + log q) * ↑(i + 1) := by
  have ha : 0 < A := by linarith
  have hl : A ≤ log (1 / δ) := by
    rw [log_div one_ne_zero hδ.ne', log_one]
    linarith [(log_le_iff_le_exp hδ).mpr h]
  have he := pow_unbounded_of_one_lt (log (1 / δ) / A) hq
  have hs := (div_lt_iff₀ ha).mp (Nat.find_spec he)
  have hne : Nat.find he ≠ 0 := fun h₀ ↦ by rw [h₀, pow_zero, one_mul] at hs; linarith
  obtain ⟨i, hi⟩ := Nat.exists_eq_succ_of_ne_zero hne
  have hm := (le_div_iff₀ ha).mp
    (not_lt.mp (Nat.find_min he (show i < Nat.find he by rw [hi]; exact Nat.lt_succ_self i)))
  refine ⟨i, (log_le_iff_le_exp hδ).mp ?_, ?_⟩
  · rw [log_div one_ne_zero hδ.ne', log_one] at hm
    linarith
  rw [hi] at hs
  have h₁ := log_le_log (ha.trans_le hl) hs.le
  rw [log_mul (pow_pos (zero_lt_one.trans hq) _).ne' ha.ne', log_pow] at h₁
  push_cast at h₁ ⊢
  linarith [mul_nonneg (log_nonneg hA) (Nat.cast_nonneg (α := ℝ) i)]

end TopologyByExample.PlanarLipschitz

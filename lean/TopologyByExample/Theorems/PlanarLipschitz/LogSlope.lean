/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Condensation
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.PSeries
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# An Osgood modulus with a logarithmic factor

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory

variable {M : ℝ}

/-- A logarithmic enlargement of the linear modulus on the unit interval. -/
def logSlope (M t : ℝ) := M * (t * (1 + Real.log t⁻¹))

theorem logSlope_pos (hM : 0 < M) (t : ℝ) (ht : t ∈ Ioc 0 1) :
    0 < logSlope M t := by
  refine mul_pos hM (mul_pos ht.1 ?_)
  exact add_pos_of_pos_of_nonneg one_pos (Real.log_nonneg (one_le_inv_iff₀.mpr ht))

theorem monotone_logSlope (hM : 0 < M) : MonotoneOn (logSlope M) (Icc 0 1) := by
  intro x hx y hy hxy
  rcases eq_or_lt_of_le hx.1 with h | h
  · subst x
    rcases eq_or_lt_of_le hy.1 with h' | h'
    · exact le_of_eq (congrArg _ h')
    · simpa [logSlope] using (logSlope_pos hM y ⟨h', hy.2⟩).le
  have hp := h.trans_le hxy
  have hl := Real.log_le_sub_one_of_pos (div_pos hp h)
  rw [Real.log_div hp.ne' h.ne'] at hl
  have hl' := mul_le_mul_of_nonneg_left hl h.le
  rw [mul_sub, mul_sub, mul_div_cancel₀ _ h.ne'] at hl'
  refine mul_le_mul_of_nonneg_left ?_ hM.le
  rw [Real.log_inv, Real.log_inv]
  linarith [mul_le_mul_of_nonpos_right hxy (Real.log_nonpos hp.le hy.2)]

theorem not_integrable_logSlope (hM : 0 < M) :
    ¬IntegrableOn (fun t ↦ (logSlope M t)⁻¹) (Ioc 0 1) := by
  intro hi
  let E t := logSlope M t * t
  have hm : MonotoneOn E (Ioc 0 1) := by
    intro x hx y hy hxy
    exact mul_le_mul (monotone_logSlope hM ⟨hx.1.le, hx.2⟩ ⟨hy.1.le, hy.2⟩ hxy) hxy
      hx.1.le (logSlope_pos hM _ hy).le
  have he (t) (ht : t ∈ Ioc 0 1) : 0 < E t := mul_pos (logSlope_pos hM t ht) ht.1
  have hs := (integral_iff_sum hm he).mp (hi.congr_fun (by
    intro t ht
    change (logSlope M t)⁻¹ = t / (logSlope M t * t)
    field_simp [(logSlope_pos hM t ht).ne', ht.1.ne']) measurableSet_Ioc)
  refine Real.not_summable_one_div_natCast ((summable_nat_add_iff 1).mp ?_)
  refine (hs.mul_left (M * (1 + Real.log 3))).of_nonneg_of_le
    (fun _ ↦ div_nonneg one_pos.le (Nat.cast_nonneg _)) fun i ↦ ?_
  have hl : Real.log (third i)⁻¹ = i * Real.log 3 := by
    simp [third, ← inv_pow, Real.log_pow]
  have hp := Real.log_pos (show (1 : ℝ) < 3 by norm_num)
  have hi' : 0 < 1 + (i : ℝ) * Real.log 3 :=
    add_pos_of_pos_of_nonneg one_pos (mul_nonneg (Nat.cast_nonneg _) hp.le)
  unfold E logSlope
  rw [hl, Nat.cast_add, Nat.cast_one]
  have ht := third_pos i
  field_simp
  linarith [Nat.cast_nonneg (α := ℝ) i]

/-- The logarithmic modulus is monotone and positive, and its reciprocal
is not integrable at zero. -/
theorem logSlope_osgood (hM : 0 < M) :
    MonotoneOn (logSlope M) (Icc 0 1) ∧ (∀ t ∈ Ioc 0 1, 0 < logSlope M t) ∧
      ¬IntegrableOn (fun t ↦ (logSlope M t)⁻¹) (Ioc 0 1) :=
  ⟨monotone_logSlope hM, logSlope_pos hM, not_integrable_logSlope hM⟩

end TopologyByExample.PlanarLipschitz

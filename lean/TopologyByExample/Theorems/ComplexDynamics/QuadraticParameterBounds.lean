/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Theorems.ExpandingMultipliers

/-!
# Uniform bounds on parameters and multipliers

The escape estimate can also be read in the other direction. A
bounded starting point cannot stay bounded for a very large
parameter. Consequently every positive iterate has large derivative
everywhere on the filled set for sufficiently large parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Metric

namespace TopologyByExample

variable {c z : ℂ} {R : ℝ}

/-- Passing the escape test at time two already bounds the parameter. -/
theorem norm_parameter_le_of_second_iterate
    (hh : ‖(quadraticMap c)^[2] z‖ ≤ max 2 ‖c‖) :
    ‖c‖ ≤ max 8 (2 * ‖z‖ ^ 2) := by
  by_contra! hn
  obtain ⟨h₀, h₁⟩ := max_lt_iff.mp hn
  have hle (w : ℂ) : ‖w ^ 2‖ ≤ ‖quadraticMap c w‖ + ‖c‖ := by
    have h := norm_sub_le (w ^ 2 + c) c
    rw [show w ^ 2 + c - c = w ^ 2 by ring] at h
    exact h
  have he := hle (quadraticMap c z)
  change ‖quadraticMap c (quadraticMap c z)‖ ≤ _ at hh
  rw [max_eq_right (by linarith : 2 ≤ ‖c‖)] at hh
  rw [norm_pow] at he
  have ht := norm_sub_le (z ^ 2 + c) (z ^ 2)
  rw [add_sub_cancel_left, norm_pow] at ht
  change ‖c‖ ≤ ‖quadraticMap c z‖ + ‖z‖ ^ 2 at ht
  have hlow : ‖c‖ / 2 < ‖quadraticMap c z‖ := by linarith
  nlinarith [sq_lt_sq₀ (by positivity : 0 ≤ ‖c‖ / 2) (norm_nonneg (quadraticMap c z)) |>.mpr hlow]

/-- A starting point with bounded orbit bounds the parameter itself. -/
theorem norm_parameter_le_of_mem_filledJuliaSet (hz : z ∈ filledJuliaSet c) :
    ‖c‖ ≤ max 8 (2 * ‖z‖ ^ 2) :=
  norm_parameter_le_of_second_iterate (mem_filledJuliaSet_iff.mp hz 2)

/-- A sufficiently large parameter forces the entire filled set
outside an arbitrary disc. -/
theorem lt_norm_of_mem_filledJuliaSet (hc : max 8 (2 * R ^ 2) < ‖c‖)
    (hz : z ∈ filledJuliaSet c) : R < ‖z‖ := by
  by_contra! hn
  apply hc.not_ge
  refine (norm_parameter_le_of_mem_filledJuliaSet hz).trans (max_le_max le_rfl ?_)
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg z) hn _) two_pos.le

/-- The multipliers tend uniformly to infinity as the parameter
escapes to infinity, simultaneously for all periods. -/
theorem lt_norm_deriv_of_large_parameter (hr : 1 ≤ R) (hc : max 8 (2 * R ^ 2) < ‖c‖)
    (hz : z ∈ filledJuliaSet c) {p : ℕ} (hp : 0 < p) :
    R < ‖deriv ((quadraticMap c)^[p]) z‖ := by
  have he (w : ℂ) (hw : w ∈ filledJuliaSet c) : R < ‖deriv (quadraticMap c) w‖ := by
    rw [norm_deriv_quadraticMap]
    linarith [lt_norm_of_mem_filledJuliaSet hc hw]
  have hm : MapsTo (quadraticMap c) (filledJuliaSet c) (filledJuliaSet c) :=
    fun _ h ↦ quadraticMap_mem_filledJuliaSet_iff.mpr h
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hp.ne'
  rcases n.eq_zero_or_pos with rfl | hn
  · exact he z hz
  have hd := differentiable_quadraticMap c
  have h₁ := one_lt_norm_deriv_iterate hd hm (fun w hw ↦ hr.trans_lt (he w hw)) hz hn
  rw [iterate_succ', deriv_comp z (hd _) (hd.iterate n _), norm_mul]
  exact (he _ (hm.iterate n hz)).trans_le (le_mul_of_one_le_right (norm_nonneg _) h₁.le)

end TopologyByExample

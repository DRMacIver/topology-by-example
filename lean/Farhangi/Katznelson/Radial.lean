/-
Copyright (c) 2026 Sohail Farhangi, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Sohail Farhangi, Evgenii Pavlov

Adapted from Sohail Farhangi's Lean-Certificates, produced by OpenAI Codex.
Modified for Topology by Example by OpenAI Codex (GPT-6) under the direction
of Evgenii Pavlov. See README.md for the source revision and port details.
-/
module
public import Katznelson.Rotation

/-! Quantitative radial projection, in the sup norm. -/
@[expose] public section
noncomputable section
namespace Katznelson
variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℂ E]

def radial (x : E) (hx : x ≠ 0) : Metric.sphere (0:E) 1 :=
  ⟨((‖x‖⁻¹ : ℝ) : ℂ) • x,by
    rw [Metric.mem_sphere,dist_zero_right,norm_smul,Complex.norm_real,
      Real.norm_of_nonneg (by positivity),inv_mul_cancel₀ (norm_ne_zero_iff.mpr hx)]⟩

theorem radial_back (x : E) (hx : x ≠ 0) :
    (‖x‖:ℂ) • (radial x hx).val = x := by
  simp [radial,smul_smul,hx]

theorem radial_dist (x y : E) (hx : x ≠ 0) (hy : y ≠ 0) :
    ‖x‖ * dist (radial y hy) (radial x hx) ≤ 2 * ‖y-x‖ := by
  let a := (radial y hy).val
  let b := (radial x hx).val
  have ha : ‖a‖ = 1 := by simp [a]
  change ‖x‖ * dist a b ≤ _
  rw [dist_eq_norm]
  have he : ‖x‖ * ‖a-b‖ = ‖(‖x‖:ℂ) • (a-b)‖ := by
    rw [norm_smul,Complex.norm_real,Real.norm_of_nonneg (norm_nonneg _)]
  rw [he,smul_sub,show (‖x‖:ℂ) • b = x from radial_back x hx]
  have he' : (‖x‖:ℂ) • a - x = (↑(‖x‖-‖y‖) : ℂ) • a + (y-x) := by
    rw [Complex.ofReal_sub,sub_smul,show (‖y‖:ℂ) • a = y from radial_back y hy,sub_add_sub_cancel]
  rw [he']
  apply (norm_add_le _ _).trans
  rw [norm_smul,ha,mul_one,Complex.norm_real,Real.norm_eq_abs,abs_sub_comm]
  linarith [abs_norm_sub_norm_le y x]

end Katznelson
end

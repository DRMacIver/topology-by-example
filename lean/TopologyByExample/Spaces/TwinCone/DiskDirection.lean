/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.DiskMotion

/-!
# Continuity of the transformed displacement

Subtract the derivative applied to the recorded direction. The remainder
depends only on the projection and tends to zero at the split point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.TwinCone.Motion

open FilippovDiskConstructions

private noncomputable def error (m : Motion) (p q : ℂ) : ℂ :=
  ‖q - p‖⁻¹ • (m.f q - m.f p - fderiv ℝ m.f p (q - p))

private theorem continuous_error (m : Motion) (p : ℂ) : Continuous (m.error p) := by
  rw [continuous_iff_continuousAt]
  intro q
  by_cases h : q = p
  · subst q
    rw [ContinuousAt, show m.error p p = 0 by simp [error], tendsto_zero_iff_norm_tendsto_zero]
    simp only [error, norm_smul, norm_inv, Real.norm_of_nonneg (norm_nonneg _)]
    exact hasFDerivAt_iff_tendsto.mp (m.diff p).hasFDerivAt
  have hn : ‖q - p‖ ≠ 0 := norm_ne_zero_iff.mpr (sub_ne_zero.mpr h)
  exact ((continuousAt_id.sub continuousAt_const).norm.inv₀ hn).smul
    (((m.f.continuous.continuousAt).sub continuousAt_const).sub
      ((fderiv ℝ m.f p).continuous.continuousAt.comp (continuousAt_id.sub continuousAt_const)))

private theorem vector_eq (m : Motion) (p : centres) (x : Disk) :
    m.vector p x = m.error p.val (proj x).val + fderiv ℝ m.f p.val (x.val.2 p).val := by
  by_cases h : (proj x).val = p.val
  · simp [vector, h, error]
  have hu : (x.val.2 p).val = ‖(proj x).val - p.val‖⁻¹ • ((proj x).val - p.val) := by
    rw [coord_eq_unitDir x p h, Complex.real_smul, Complex.ofReal_inv, ← div_eq_inv_mul]
    rfl
  rw [vector, ite_eq_right h, hu, map_smul, error, ← smul_add, sub_add_cancel]

/-- The displacement per unit distance extends continuously over the entire
circle of directions above a split point. -/
theorem continuous_vector (m : Motion) (p : centres) : Continuous (m.vector p) := by
  have hu : Continuous (fun x : Disk ↦ x.val.2 p) :=
    (continuous_apply p).comp (continuous_snd.comp continuous_subtypeVal)
  rw [funext (m.vector_eq p)]
  exact ((m.continuous_error p.val).comp (continuous_subtypeVal.comp continuous_proj)).add
    ((fderiv ℝ m.f p.val).continuous.comp (continuous_subtypeVal.comp hu))

end TopologyByExample.TwinCone.Motion

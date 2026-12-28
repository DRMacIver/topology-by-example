/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.CirclePhase

/-!
# A radial projection constant on the far side of a tangent

Before taking the phase, clip the imaginary part to the interval of radius
`sqrt (2 * (1 - re z))`. This leaves the unit circle fixed, sends the closed half-plane
to the right of the tangent at one to the point one, and keeps the straight homotopy
away from the origin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open scoped unitInterval

namespace TopologyByExample

namespace PinchedCircle

/-- Vertical clipping, prior to radial projection. -/
def clip (z : ℂ) : ℂ :=
  let r := Real.sqrt (2 * (1 - z.re))
  ⟨z.re, max (-r) (min r z.im)⟩

/-- The clipping is continuous across the tangent. -/
theorem continuous_clip : Continuous clip := by
  unfold clip
  simp only [Complex.mk_eq_add_mul_I]
  fun_prop

/-- The segment joining a nonzero input to its clipped value stays on
the positive side of the perpendicular through the origin. -/
theorem dot_pos {z : ℂ} (hz : z ≠ 0) :
    0 < z.re * (clip z).re + z.im * (clip z).im := by
  let r := Real.sqrt (2 * (1 - z.re))
  change 0 < z.re * z.re + z.im * max (-r) (min r z.im)
  by_cases h : z.re = 0
  · have hi : z.im ≠ 0 := fun he ↦ hz (Complex.ext h he)
    have hr : 0 < r := by unfold r; rw [h]; positivity
    rw [h, zero_mul, zero_add]
    rcases hi.lt_or_gt with hi | hi
    · exact mul_pos_of_neg_of_neg hi (max_lt (neg_lt_zero.mpr hr) (min_lt_of_right_lt hi))
    exact mul_pos hi (lt_max_of_lt_right (lt_min hr hi))
  apply add_pos_of_pos_of_nonneg (mul_self_pos.mpr h)
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  rcases le_total 0 z.im with h | h
  · exact mul_nonneg h (le_max_of_le_right (le_min hr h))
  exact mul_nonneg_of_nonpos_of_nonpos h (max_le (neg_nonpos.mpr hr) (min_le_of_right_le h))

/-- The clipping never kills a nonzero point. -/
theorem clip_ne_zero {z : ℂ} (hz : z ≠ 0) : clip z ≠ 0 := by
  intro h
  simpa [h] using dot_pos hz

/-- Projection onto the circle with the far half-plane pinched to one. -/
def project (z : ℂ) (hz : z ≠ 0) : Circle := circlePhase (clip z) (clip_ne_zero hz)

/-- Continuity in any family avoiding zero. -/
theorem continuous_project {X : Type*} [TopologicalSpace X] {z : X → ℂ}
    (hc : Continuous z) (hn : ∀ x, z x ≠ 0) : Continuous fun x ↦ project (z x) (hn x) :=
  continuous_circlePhase (continuous_clip.comp hc) _

/-- No point on the circle gets clipped, by the chord length formula. -/
theorem clip_coe (z : Circle) : clip z = z := by
  have hi := Complex.abs_im_le_norm ((z : ℂ) - 1)
  rw [Complex.sub_im, Complex.one_im, sub_zero] at hi
  have hr := Complex.norm_sub_one_sq_eq_of_norm_eq_one z.norm_coe
  unfold clip
  dsimp only
  rw [← hr, Real.sqrt_sq (norm_nonneg _), min_eq_right (abs_le.mp hi).2,
    max_eq_right (abs_le.mp hi).1]

/-- The projection fixes the circle pointwise. -/
theorem project_coe (z : Circle) : project z z.coe_ne_zero = z := by
  apply Circle.ext
  change NormedSpace.normalize (clip z) = (z : ℂ)
  rw [clip_coe, NormedSpace.normalize_eq_self_of_norm_eq_one z.norm_coe]

/-- Beyond the tangent the whole half-plane goes to one. -/
theorem project_eq_one {z : ℂ} (hz : z ≠ 0) (h : 1 ≤ z.re) : project z hz = 1 := by
  have he : clip z = z.re • (1 : ℂ) := by
    have hr : Real.sqrt (2 * (1 - z.re)) = 0 :=
      Real.sqrt_eq_zero_of_nonpos (mul_nonpos_of_nonneg_of_nonpos two_pos.le (sub_nonpos.mpr h))
    apply Complex.ext <;> simp [clip, hr]
  apply Circle.ext
  change NormedSpace.normalize (clip z) = (1 : ℂ)
  rw [he, NormedSpace.normalize_smul_of_pos (zero_lt_one.trans_le h)]
  exact NormedSpace.normalize_eq_self_of_norm_eq_one norm_one

/-- Straight segments to the projection avoid the origin. -/
theorem segment_ne_zero {z : ℂ} (hz : z ≠ 0) (t : I) :
    (1 - t.val) • z + t.val • (project z hz : ℂ) ≠ 0 := by
  let d (w : ℂ) := z.re * w.re + z.im * w.im
  have h₀ : 0 < d z := by
    change 0 < Complex.normSq z
    exact Complex.normSq_pos.mpr hz
  have h₁ : 0 < d (project z hz) := by
    have he : d (project z hz) = ‖clip z‖⁻¹ * d (clip z) := by
      simp only [d, project, circlePhase, NormedSpace.normalize, Complex.smul_re,
        Complex.smul_im, smul_eq_mul]
      ring
    rw [he]
    exact mul_pos (inv_pos.mpr (norm_pos_iff.mpr (clip_ne_zero hz))) (dot_pos hz)
  intro h
  have h₂ := congrArg d h
  have hh : (1 - t.val) * d z + t.val * d (project z hz) = 0 := by
    simp only [d, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im, smul_eq_mul,
      Complex.zero_re, Complex.zero_im] at h₂ ⊢
    linarith
  rcases t.property.1.eq_or_lt with hu | hu
  · rw [← hu, sub_zero, one_mul, zero_mul, add_zero] at hh
    exact h₀.ne' hh
  exact (add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr t.property.2) h₀.le)
    (mul_pos hu h₁)).ne' hh

end PinchedCircle

end TopologyByExample

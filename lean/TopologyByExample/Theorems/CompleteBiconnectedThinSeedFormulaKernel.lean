/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
/-!
# Analytic kernels for a strip with dense completed jumps

The signed square root provides a continuous increasing function with a
vertical tangent. A bounded radial kernel for the L1 norm turns such a
tangent into an oriented jump while remaining monotone in the height variable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.Conj5ThinSeed

/-- The continuous odd square root on the real line. -/
def signedRoot (x : ℝ) : ℝ := Real.sqrt x - Real.sqrt (-x)

/-- The signed square root is continuous at zero as well as elsewhere. -/
theorem continuous_signedRoot : Continuous signedRoot :=
  Real.continuous_sqrt.sub (Real.continuous_sqrt.comp continuous_neg)

/-- The signed square root is odd. -/
theorem signedRoot_neg (x : ℝ) : signedRoot (-x) = -signedRoot x := by
  simp only [signedRoot, neg_neg]
  ring

/-- The signed square root vanishes at zero. -/
@[simp] theorem signedRoot_zero : signedRoot 0 = 0 := by simp [signedRoot]

/-- On the nonnegative ray the signed square root is the usual square root. -/
theorem signedRoot_of_nonneg {x : ℝ} (hx : 0 ≤ x) : signedRoot x = Real.sqrt x := by
  rw [signedRoot, Real.sqrt_eq_zero_of_nonpos (neg_nonpos.mpr hx), sub_zero]

/-- On the nonpositive ray the signed square root is the negative reflected square root. -/
theorem signedRoot_of_nonpos {x : ℝ} (hx : x ≤ 0) : signedRoot x = -Real.sqrt (-x) := by
  rw [signedRoot, Real.sqrt_eq_zero_of_nonpos hx, zero_sub]

/-- The signed square root is strictly increasing. -/
theorem strictMono_signedRoot : StrictMono signedRoot := by
  intro x y hxy
  by_cases hx : 0 ≤ x
  · rw [signedRoot_of_nonneg hx, signedRoot_of_nonneg (hx.trans hxy.le)]
    exact Real.sqrt_lt_sqrt hx hxy
  · by_cases hy : y ≤ 0
    · rw [signedRoot_of_nonpos (le_of_not_ge hx), signedRoot_of_nonpos hy]
      exact neg_lt_neg (Real.sqrt_lt_sqrt (neg_nonneg.mpr hy) (neg_lt_neg hxy))
    · rw [signedRoot_of_nonpos (le_of_not_ge hx), signedRoot_of_nonneg (le_of_not_ge hy)]
      have hxp : 0 < Real.sqrt (-x) := Real.sqrt_pos.mpr (by linarith)
      have hyp : 0 < Real.sqrt y := Real.sqrt_pos.mpr (by linarith)
      linarith

/-- The magnitude of the signed square root is the square root of the magnitude. -/
theorem abs_signedRoot (x : ℝ) : |signedRoot x| = Real.sqrt |x| := by
  rcases le_total 0 x with hx | hx
  · rw [signedRoot_of_nonneg hx, abs_of_nonneg (Real.sqrt_nonneg _), abs_of_nonneg hx]
  · rw [signedRoot_of_nonpos hx, abs_neg, abs_of_nonneg (Real.sqrt_nonneg _), abs_of_nonpos hx]

/-- Signed square roots of numbers of magnitude at most one are bounded by one. -/
theorem abs_signedRoot_le_one {x : ℝ} (hx : |x| ≤ 1) : |signedRoot x| ≤ 1 := by
  rw [abs_signedRoot]
  simpa using Real.sqrt_le_sqrt hx

/-- A bounded radial height kernel, defined as zero at its singular center. -/
def radialKernel (x t : ℝ) : ℝ := t / (|x| + |t|)

/-- The radial kernel has magnitude at most one everywhere. -/
theorem abs_radialKernel_le_one (x t : ℝ) : |radialKernel x t| ≤ 1 := by
  rw [radialKernel, abs_div,
    abs_of_nonneg (add_nonneg (abs_nonneg x) (abs_nonneg t))]
  exact div_le_one_of_le₀ (by linarith [abs_nonneg x])
    (add_nonneg (abs_nonneg _) (abs_nonneg _))

/-- Reversing height reverses the radial kernel. -/
theorem radialKernel_neg (x t : ℝ) : radialKernel x (-t) = -radialKernel x t := by
  simp only [radialKernel, abs_neg, neg_div]

/-- The kernel is zero at zero height. -/
@[simp] theorem radialKernel_zero_right (x : ℝ) : radialKernel x 0 = 0 := by
  simp [radialKernel]

/-- At a positive height over the singular longitude, the kernel is one. -/
theorem radialKernel_zero_left_pos {t : ℝ} (ht : 0 < t) : radialKernel 0 t = 1 := by
  simp [radialKernel, abs_of_pos ht, ne_of_gt ht]

/-- At a negative height over the singular longitude, the kernel is minus one. -/
theorem radialKernel_zero_left_neg {t : ℝ} (ht : t < 0) : radialKernel 0 t = -1 := by
  have h := radialKernel_zero_left_pos (neg_pos.mpr ht)
  rw [radialKernel_neg] at h
  linarith

/-- The radial kernel is monotone in height, including at its singular longitude. -/
theorem monotone_radialKernel (x : ℝ) : Monotone (radialKernel x) := by
  intro t u htu
  have ha : 0 ≤ |x| := abs_nonneg x
  have ht : 0 ≤ |x| + |t| := add_nonneg ha (abs_nonneg t)
  have hu : 0 ≤ |x| + |u| := add_nonneg ha (abs_nonneg u)
  by_cases htz : |x| + |t| = 0
  · have hta : |t| = 0 := by linarith [abs_nonneg t]
    have hte : t = 0 := abs_eq_zero.mp hta
    subst t
    rw [radialKernel_zero_right]
    exact div_nonneg htu hu
  · by_cases huz : |x| + |u| = 0
    · have hua : |u| = 0 := by linarith [abs_nonneg u]
      have hue : u = 0 := abs_eq_zero.mp hua
      subst u
      rw [radialKernel_zero_right]
      exact div_nonpos_of_nonpos_of_nonneg htu ht
    · apply (div_le_div_iff₀ (lt_of_le_of_ne ht (Ne.symm htz))
        (lt_of_le_of_ne hu (Ne.symm huz))).mpr
      by_cases ht0 : 0 ≤ t
      · rw [abs_of_nonneg ht0, abs_of_nonneg (ht0.trans htu)]
        nlinarith
      · by_cases hu0 : u ≤ 0
        · rw [abs_of_nonpos (le_of_not_ge ht0), abs_of_nonpos hu0]
          nlinarith
        · rw [abs_of_nonpos (le_of_not_ge ht0), abs_of_nonneg (le_of_not_ge hu0)]
          nlinarith

/-- The radial kernel is continuous away from its unique singular center. -/
theorem continuousAt_radialKernel {p : ℝ × ℝ} (hp : p ≠ (0, 0)) :
    ContinuousAt (fun q : ℝ × ℝ ↦ radialKernel q.1 q.2) p := by
  apply continuous_snd.continuousAt.div
    ((continuous_fst.abs).add continuous_snd.abs).continuousAt
  intro h
  change |p.1| + |p.2| = 0 at h
  have hx : |p.1| = 0 := by linarith [abs_nonneg p.1, abs_nonneg p.2]
  have ht : |p.2| = 0 := by linarith [abs_nonneg p.1, abs_nonneg p.2]
  exact hp (Prod.ext (abs_eq_zero.mp hx) (abs_eq_zero.mp ht))

end TopologyByExample.Conj5ThinSeed

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedFormulaTilt

/-!
# Uniformly bounded radial series

Summable nonnegative radial perturbations have a uniform displacement bound.
Adding the original height makes every vertical section strictly increasing.
The series is continuous at every point away from its nonzero-weight centers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter

namespace TopologyByExample.Conj5ThinSeed

variable {ι : Type*}

/-- A translated radial kernel. -/
def centeredKernel (z p : ℝ × ℝ) : ℝ := radialKernel (p.1 - z.1) (p.2 - z.2)

/-- A summable series of bounded translated radial kernels. -/
def radialSeries (z : ι → ℝ × ℝ) (a : ι → ℝ) (p : ℝ × ℝ) : ℝ :=
  ∑' j, a j * centeredKernel (z j) p

/-- The vertical coordinate plus a bounded radial perturbation. -/
def heightTransform (z : ι → ℝ × ℝ) (a : ι → ℝ) (p : ℝ × ℝ) : ℝ :=
  p.2 + radialSeries z a p

/-- Each radial summand is bounded by its nonnegative weight. -/
theorem norm_radial_term_le (z p : ℝ × ℝ) {a : ℝ} (ha : 0 ≤ a) :
    ‖a * centeredKernel z p‖ ≤ a := by
  rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg ha]
  exact (mul_le_mul_of_nonneg_left (abs_radialKernel_le_one _ _) ha).trans_eq (mul_one _)

/-- Summability of the weights implies pointwise absolute convergence. -/
theorem summable_radial_terms (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    Summable (fun j ↦ a j * centeredKernel (z j) p) :=
  hs.of_norm_bounded fun j ↦ norm_radial_term_le (z j) p (ha j)

/-- The radial series has a uniform bound independent of the point and of the centers. -/
theorem abs_radialSeries_le (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    |radialSeries z a p| ≤ ∑' j, a j := by
  rw [← Real.norm_eq_abs, radialSeries]
  exact tsum_of_norm_bounded hs.hasSum fun j ↦ norm_radial_term_le (z j) p (ha j)

/-- The full height transformation has a uniformly bounded displacement. -/
theorem heightTransform_displacement (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (p : ℝ × ℝ) :
    |heightTransform z a p - p.2| ≤ ∑' j, a j := by
  simpa only [heightTransform, add_sub_cancel_left] using abs_radialSeries_le z ha hs p

/-- Radial perturbations preserve monotonicity in height. -/
theorem monotone_radialSeries (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (x : ℝ) :
    Monotone (fun t ↦ radialSeries z a (x, t)) := by
  intro t u htu
  exact Summable.tsum_le_tsum
    (fun j ↦ mul_le_mul_of_nonneg_left
      (monotone_radialKernel (x - (z j).1) (sub_le_sub_right htu _)) (ha j))
    (summable_radial_terms z ha hs (x, t)) (summable_radial_terms z ha hs (x, u))

/-- The leading height term makes every vertical section strictly increasing. -/
theorem strictMono_heightTransform (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (x : ℝ) :
    StrictMono (fun t ↦ heightTransform z a (x, t)) := by
  intro t u htu
  exact add_lt_add_of_lt_of_le htu (monotone_radialSeries z ha hs x htu.le)

/-- A translated kernel is continuous away from its center. -/
theorem continuousAt_centeredKernel {z p : ℝ × ℝ} (hp : p ≠ z) :
    ContinuousAt (centeredKernel z) p := by
  have hne : (p.1 - z.1, p.2 - z.2) ≠ (0, 0) := by
    intro he
    exact hp (Prod.ext (sub_eq_zero.mp (congrArg Prod.fst he))
      (sub_eq_zero.mp (congrArg Prod.snd he)))
  have hc : Continuous (fun q : ℝ × ℝ ↦ (q.1 - z.1, q.2 - z.2)) :=
    (continuous_fst.sub continuous_const).prodMk (continuous_snd.sub continuous_const)
  exact ContinuousAt.comp (f := fun q : ℝ × ℝ ↦ (q.1 - z.1, q.2 - z.2))
    (g := fun q : ℝ × ℝ ↦ radialKernel q.1 q.2) (continuousAt_radialKernel hne) hc.continuousAt

/-- Uniform convergence preserves continuity at points avoiding all nonzero-weight centers. -/
theorem continuousAt_radialSeries (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) {p : ℝ × ℝ}
    (hp : ∀ j, a j = 0 ∨ p ≠ z j) : ContinuousAt (radialSeries z a) p := by
  classical
  have hterm (j : ι) : ContinuousAt (fun q ↦ a j * centeredKernel (z j) q) p := by
    rcases hp j with hj | hj
    · simp only [hj, zero_mul]
      exact continuousAt_const
    · exact continuousAt_const.mul (continuousAt_centeredKernel hj)
  have hu := tendstoUniformly_tsum hs (fun j q ↦ norm_radial_term_le (z j) q (ha j))
  apply hu.tendsto_of_eventually_tendsto
    (L := fun s : Finset ι ↦ ∑ j ∈ s, a j * centeredKernel (z j) p)
  · filter_upwards with s
    have hc : ContinuousAt (fun q ↦ ∑ j ∈ s, a j * centeredKernel (z j) q) p := by
      fun_prop
    exact hc
  · exact (summable_radial_terms z ha hs p).hasSum

/-- The complete height transformation is continuous away from nonzero-weight centers. -/
theorem continuousAt_heightTransform (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) {p : ℝ × ℝ}
    (hp : ∀ j, a j = 0 ∨ p ≠ z j) : ContinuousAt (heightTransform z a) p :=
  continuous_snd.continuousAt.add (continuousAt_radialSeries z ha hs hp)

end TopologyByExample.Conj5ThinSeed

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.Linarith

/-!
# A coercive convex function assembled from distances

Weight distances to a sequence by a geometric factor divided by one plus
the norm of the centre. The series converges locally uniformly without any
boundedness assumption on the sequence. Including zero first makes the
function dominate the norm.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] (d : ℕ → E)

/-- Summable, strictly positive weights with finite first moment. -/
def distanceWeight (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n / (1 + ‖d n‖)

/-- The weighted sum of the distances to the members of a sequence. -/
def distancePotential (x : E) : ℝ := ∑' n, distanceWeight d n * dist x (d n)

theorem distanceWeight_pos (n : ℕ) : 0 < distanceWeight d n := by
  unfold distanceWeight
  positivity

private theorem bound (n : ℕ) (x : E) {r : ℝ} (hr : ‖x‖ ≤ r) :
    ‖distanceWeight d n * dist x (d n)‖ ≤ (1 / 2 : ℝ) ^ n * (1 + r) := by
  rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (distanceWeight_pos d n).le dist_nonneg),
    distanceWeight, div_mul_eq_mul_div, div_le_iff₀ (by positivity), mul_assoc]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  nlinarith [dist_le_norm_add_norm x (d n), norm_nonneg x, norm_nonneg (d n)]

theorem summable_distancePotential (x : E) :
    Summable (fun n ↦ distanceWeight d n * dist x (d n)) := by
  refine Summable.of_norm_bounded
    ((summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_right (1 + ‖x‖))
    (fun n ↦ bound d n x le_rfl)

theorem continuous_distancePotential : Continuous (distancePotential d) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  have h : ContinuousOn (distancePotential d) (ball 0 (‖x‖ + 1)) := by
    exact continuousOn_tsum (f := fun n y ↦ distanceWeight d n * dist y (d n))
      (fun n ↦ (continuous_const.mul (continuous_id.dist continuous_const)).continuousOn)
      ((summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_right (1 + (‖x‖ + 1)))
      fun n y hy ↦ bound d n y (mem_ball_zero_iff.mp hy).le
  exact h.continuousAt (isOpen_ball.mem_nhds (mem_ball_zero_iff.mpr (lt_add_one _)))

theorem norm_le_distancePotential (h : d 0 = 0) (x : E) : ‖x‖ ≤ distancePotential d x := by
  have hb := (summable_distancePotential d x).le_tsum 0
    (fun n _ ↦ mul_nonneg (distanceWeight_pos d n).le dist_nonneg)
  unfold distancePotential
  convert hb using 1
  simp [distanceWeight, h]

theorem convexOn_distancePotential [NormedSpace ℝ E] :
    ConvexOn ℝ univ (distancePotential d) := by
  refine ⟨convex_univ, fun x hx y hy a b ha hb hab ↦ ?_⟩
  unfold distancePotential
  rw [smul_eq_mul, smul_eq_mul, ← tsum_mul_left, ← tsum_mul_left,
    ← (summable_distancePotential d x |>.mul_left a).tsum_add
      (summable_distancePotential d y |>.mul_left b)]
  refine (summable_distancePotential d _).tsum_le_tsum (fun n ↦ ?_)
    (((summable_distancePotential d x).mul_left a).add
      ((summable_distancePotential d y).mul_left b))
  have h := (convexOn_dist (d n) convex_univ).2 hx hy ha hb hab
  rw [smul_eq_mul, smul_eq_mul] at h
  exact (mul_le_mul_of_nonneg_left h (distanceWeight_pos d n).le).trans_eq (by ring)

end TopologyByExample.Banach

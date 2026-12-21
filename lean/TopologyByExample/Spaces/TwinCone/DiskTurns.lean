/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.DiskMotion
import TopologyByExample.Spaces.TwinCone.DiskTwist
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Congr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Rotations and local turns of the split disk

Rotations carry nonzero points to the positive real axis. A local half
turn then takes a split point on that axis to the midpoint of the radius.
Another local turn can change the direction over a fixed split point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.TwinCone.Motion

open FilippovDiskConstructions

private def rotation (u : ℂ) (hu : ‖u‖ = 1) : Motion := by
  have h : u ≠ 0 := norm_ne_zero_iff.mp (hu.trans_ne one_ne_zero)
  refine
    { f := { toFun := fun w ↦ u * w
             invFun := fun w ↦ u⁻¹ * w
             left_inv := inv_mul_cancel_left₀ h
             right_inv := mul_inv_cancel_left₀ h
             continuous_toFun := continuous_const.mul continuous_id
             continuous_invFun := continuous_const.mul continuous_id }
      diff := differentiable_id.const_mul u
      invDiff := differentiable_id.const_mul u⁻¹
      zero := mul_zero _
      disk := ?_
      split := ?_ }
  · intro z
    change u * z ∈ Metric.closedBall (0 : ℂ) 1 ↔ _
    simp [Metric.mem_closedBall, hu]
  · intro z
    change u * z ∈ centres ↔ _
    simp [centres, Metric.mem_ball, hu, h]

/-- A rotation carries a nonzero complex number to its positive real modulus. -/
theorem rotate (z : ℂ) (hz : z ≠ 0) : ∃ m : Motion, m.f z = (‖z‖ : ℂ) := by
  have hu : ‖(‖z‖ : ℂ) / z‖ = 1 := by
    rw [norm_div, Complex.norm_real, Real.norm_of_nonneg (norm_nonneg _),
      div_self (norm_ne_zero_iff.mpr hz)]
  exact ⟨rotation _ hu, div_mul_cancel₀ _ hz⟩

/-- A half turn about the midpoint sends a real split point to the half-radius. -/
theorem move_real (r : ℝ) (hr : 0 < r) (hr' : r < 1) :
    ∃ m : Motion, m.f (r : ℂ) = 1 / 2 := by
  let c : ℝ := (r + 1 / 2) / 2
  let R := min c (1 - c)
  have hc : 0 < c := by dsimp [c]; linarith
  have hd : dist (r : ℂ) c < R := by
    rw [dist_eq_norm, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs]
    dsimp [R, c]
    exact lt_min (abs_lt.mpr (by constructor <;> linarith))
      (abs_lt.mpr (by constructor <;> linarith))
  have hb : Metric.ball (c : ℂ) R ⊆ centres := by
    intro z hz
    have hzc : dist z (c : ℂ) < min c (1 - c) := Metric.mem_ball.mp hz
    have h0 : dist (c : ℂ) 0 = c := by
      rw [dist_zero_right, Complex.norm_real, Real.norm_of_nonneg hc.le]
    constructor
    · apply Metric.mem_ball.mpr
      exact (dist_triangle z (c : ℂ) 0).trans_lt (by rw [h0]; linarith [(lt_min_iff.mp hzc).2])
    · rintro (rfl : z = 0)
      rw [dist_comm, h0] at hzc
      exact lt_irrefl _ (lt_min_iff.mp hzc).1
  obtain ⟨s, hs, hs'⟩ := exists_between hd
  obtain ⟨m, hm⟩ := twist c s R (dist_nonneg.trans_lt hs) hs' hb (-1) (by simp)
  refine ⟨m, ?_⟩
  rw [hm _ (Metric.mem_ball.mpr hs)]
  dsimp [c]
  push_cast
  ring

/-- A local rotation fixes a split point and sends a prescribed tangent direction to one. -/
theorem turn (p : centres) (u : S1) :
    ∃ m : Motion, m.f p.val = p.val ∧ fderiv ℝ m.f p.val u.val = 1 := by
  have ho : IsOpen centres := Metric.isOpen_ball.sdiff isClosed_singleton
  obtain ⟨R, hR, hb⟩ := Metric.isOpen_iff.mp ho p.val p.property
  have hu : ‖u.val‖ = 1 := norm_eq_of_mem_sphere u
  have hn : u.val ≠ 0 := norm_ne_zero_iff.mp (hu.trans_ne one_ne_zero)
  obtain ⟨m, hm⟩ := twist p.val (R / 2) R (half_pos hR) (half_lt_self hR) hb u.val⁻¹
    (by rw [norm_inv, hu, inv_one])
  refine ⟨m, by simpa using hm _ (Metric.mem_ball_self (half_pos hR)), ?_⟩
  have hd := (((hasFDerivAt_id (𝕜 := ℝ) p.val).sub_const p.val).const_mul u.val⁻¹).const_add p.val
  have he : m.f =ᶠ[𝓝 p.val] (fun z ↦ p.val + u.val⁻¹ * (z - p.val)) :=
    Filter.eventuallyEq_of_mem (Metric.ball_mem_nhds _ (half_pos hR)) hm
  rw [(hd.congr_of_eventuallyEq he).fderiv]
  exact inv_mul_cancel₀ hn

end TopologyByExample.TwinCone.Motion

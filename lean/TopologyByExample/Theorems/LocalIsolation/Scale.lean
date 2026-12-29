/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalIsolation.Region
import Mathlib.Tactic.Abel
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Rescaling an isolated region

An affine change of chart by positive dilation and translation preserves
the linear parts of the germs at the fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation

variable {m : ℕ} {X : Type} [MetricSpace X] {e : E m → X} {U : Set X}
  {h : X ≃ₜ X} {s : ℝ}

/-- Send zero to c, scaling distances by s. -/
def scale (c : E m) (hs : 0 < s) : E m ≃ₜ E m :=
  (Homeomorph.smulOfNeZero s hs.ne').trans (Homeomorph.addRight c)

theorem scale_apply (c : E m) (hs : 0 < s) (x : E m) : scale c hs x = s • x + c := rfl

theorem scale_dist (c : E m) (hs : 0 < s) (x : E m) :
    dist (scale c hs x) c = s * ‖x‖ := by
  rw [scale_apply, dist_eq_norm, add_sub_cancel_right, norm_smul,
    Real.norm_of_nonneg hs.le]

theorem scale_image (c : E m) (hs : 0 < s) (r : ℝ) :
    scale c hs '' ball 0 (r / s) = ball c r := by
  ext y
  obtain ⟨x, rfl⟩ := (scale c hs).surjective y
  rw [(scale c hs).injective.mem_set_image, mem_ball_zero_iff, mem_ball, scale_dist,
    lt_div_iff₀ hs, mul_comm]

theorem Regular.scale_back {c : E m} {hs : 0 < s}
    (hr : Regular h (e ∘ scale c hs) U) : Regular h e U := by
  refine ⟨hr.1, fun x hx hf ↦ ?_⟩
  obtain ⟨z, hz, A, ha⟩ := hr.2 x hx hf
  let T := scale c hs
  refine ⟨T z, hz, A, ?_⟩
  have ht : Tendsto T.symm (𝓝 (T z)) (𝓝 z) := by
    simpa only [T.symm_apply_apply] using T.symm.continuous.tendsto (T z)
  filter_upwards [ht.eventually ha] with y hy
  obtain ⟨w, rfl⟩ := T.surjective y
  rw [T.symm_apply_apply] at hy
  change h (e (T w)) = e (T (z + A (w - z))) at hy
  rw [hy]
  apply congrArg e
  simp only [T, scale_apply, smul_add, smul_sub, map_sub, map_add, map_smul]
  abel

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation

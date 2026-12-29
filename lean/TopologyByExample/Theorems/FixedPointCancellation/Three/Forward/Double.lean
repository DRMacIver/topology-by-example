/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Three.Taper
import TopologyByExample.Theorems.FixedPointCancellation.Strip.Radial
import Mathlib.Tactic.Linarith

/-!
# Doubling the transverse directions at one point of an axis

Use a radial doubling truncated inside the transverse ball, then
taper its Alexander isotopy along the axis, fixing the axis pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

variable {R : ℝ}

private theorem double_gauge : Gauge (fun u ↦ max u (2 * u)) :=
  ⟨by fun_prop, fun _ _ h ↦ max_lt_max h (by linarith),
    fun u hu ↦ max_eq_left (by linarith), fun _ ↦ le_max_left _ _⟩

/-- An axis-fixing isotopy realizing transverse doubling near the origin. -/
theorem transverse_double (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
    (hr : 0 < R) :
    ∃ H ∈ Isotopy.supportedIn (closedBall (0 : ℝ × E) R),
      (∀ t s, H.map t (s, 0) = (s, 0)) ∧
      ∀ᶠ p in 𝓝 0, H.map 1 p = (p.1, (2 : ℝ) • p.2) := by
  let k : E ≃ₜ E := double_gauge.expand R
  have ho : ∀ y ∉ ball (0 : E) R, k y = y := fun y hy ↦
    double_gauge.expand_off (le_of_not_gt fun h ↦ hy (mem_ball_zero_iff.mpr h))
  obtain ⟨H, hh, ha, -, he⟩ :=
    transverse_taper hr ho (double_gauge.expand_zero R)
  refine ⟨H, hh, ha, ?_⟩
  have ht := (continuous_fst (X := ℝ) (Y := E)).tendsto 0
  have hu := (continuous_snd (X := ℝ) (Y := E)).tendsto 0
  filter_upwards [ht.eventually he,
    hu.eventually (ball_mem_nhds (0 : E) (show 0 < R / 3 by linarith))] with p hp hy
  refine (hp _).trans (Prod.ext rfl ?_)
  change k p.2 = (2 : ℝ) • p.2
  by_cases h : p.2 = 0
  · rw [h, smul_zero]
    exact double_gauge.expand_zero _
  have h₁ : max ‖p.2‖ (2 * ‖p.2‖) = 2 * ‖p.2‖ :=
    max_eq_right (by linarith [norm_nonneg p.2])
  have h₂ : max ‖p.2‖ (2 * ‖p.2‖) ≤ (‖p.2‖ + R) / 2 := by
    rw [h₁]
    linarith [mem_ball_zero_iff.mp hy]
  change (double_gauge.order R ‖p.2‖ / ‖p.2‖) • p.2 = _
  rw [Gauge.order_apply, double_gauge.radius_full h₂, h₁,
    mul_div_cancel_right₀ _ (norm_ne_zero_iff.mpr h)]

end TopologyByExample.FixedPointIndex.Cancellation.Three

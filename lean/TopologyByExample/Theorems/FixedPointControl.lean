/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointChart
import Mathlib.Topology.MetricSpace.Thickening
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Uniform estimates on a coordinate ball

On the closed unit ball, small ambient displacements have small chart
coordinates, and conversely. The extra room provided by the radius-two
ball allows the estimates to include points on the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Metric Set Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] {e : (Fin m → ℝ) → X}

/-- A sufficiently small self-map near the identity is represented on the
unit ball by a coordinate map uniformly close to the identity. -/
theorem chart_control [CompactSpace X] (he : IsOpenEmbedding e) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ f : C(X, X), (∀ y, dist (f y) y < δ) →
      ∃ F : C((Fin m → ℝ), (Fin m → ℝ)), ∀ x, ‖x‖ ≤ 1 →
        f (e x) = e (F x) ∧ ‖F x - x‖ < ε := by
  obtain ⟨w, hw⟩ := inverse_on_compact he (isCompact_closedBall 0 2)
  have hk := (isCompact_closedBall 0 1).image he.continuous
  obtain ⟨a, ha, ha'⟩ := hk.exists_cthickening_subset_open
    (he.isOpenMap (ball 0 2) isOpen_ball) (image_mono (closedBall_subset_ball one_lt_two))
  obtain ⟨b, hb, hb'⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous w.continuous) ε hε
  refine ⟨min a b, lt_min ha hb, fun f hf ↦
    ⟨w.comp (f.comp ⟨e, he.continuous⟩), fun x hx ↦ ?_⟩⟩
  have hx' := mem_closedBall_zero_iff.mpr hx
  obtain ⟨hfa, hfb⟩ := lt_min_iff.mp (hf (e x))
  obtain ⟨y, hy, heq⟩ := ha' (mem_cthickening_of_dist_le _ _ _ _
    (mem_image_of_mem e hx') hfa.le)
  change f (e x) = e (w (f (e x))) ∧ ‖w (f (e x)) - x‖ < ε
  constructor
  · rw [← heq, hw y (ball_subset_closedBall hy)]
  have h := hb' hfb
  rwa [hw x (closedBall_subset_closedBall one_lt_two.le hx'), dist_eq_norm] at h

/-- A uniformly small coordinate change on the unit ball is small in the
ambient metric, even if the new coordinates leave the unit ball. -/
theorem ambient_control (he : IsOpenEmbedding e) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x y, ‖x‖ ≤ 1 → ‖y - x‖ < δ → dist (e y) (e x) < ε := by
  obtain ⟨a, ha, ha'⟩ := uniformContinuousOn_iff.mp
    ((isCompact_closedBall 0 2).uniformContinuousOn_of_continuous he.continuous.continuousOn)
    ε hε
  refine ⟨min 1 a, lt_min one_pos ha, fun x y hx hy ↦ ?_⟩
  obtain ⟨hy₁, hya⟩ := lt_min_iff.mp hy
  have hy₂ : ‖y‖ ≤ 2 := by linarith [norm_le_norm_sub_add y x]
  exact ha' y (mem_closedBall_zero_iff.mpr hy₂) x
    (mem_closedBall_zero_iff.mpr (hx.trans one_lt_two.le)) (dist_eq_norm y x ▸ hya)

assert_standard_axioms chart_control
assert_standard_axioms ambient_control

end TopologyByExample.FixedPointIndex

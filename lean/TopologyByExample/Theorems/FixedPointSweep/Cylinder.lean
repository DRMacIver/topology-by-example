/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Grid

/-!
# The closed unit cylinder

The angular coordinates have the maximum norm. The last coordinate
is the height, ranging from zero to one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

/-- Closed unit cylinder with base at height zero. -/
def cylinder (m : ℕ) := {x : E m | ‖x.1‖ ≤ 1 ∧ 0 ≤ x.2 ∧ x.2 ≤ 1}

theorem compact_cylinder (m : ℕ) : IsCompact (cylinder m) := by
  have he : cylinder m = Metric.closedBall (0 : V m) 1 ×ˢ Icc (0 : ℝ) 1 := by
    ext
    simp [cylinder, Metric.mem_closedBall]
  rw [he]
  exact (isCompact_closedBall _ _).prod isCompact_Icc

theorem cylinder_mem {m : ℕ} {x : E m}
    (hu : ‖x.1‖ < 1) (hl : 0 < x.2) (hv : x.2 < 1) : x ∈ interior (cylinder m) := by
  rw [mem_interior_iff_mem_nhds]
  filter_upwards [continuousAt_fst.norm.eventually
    (gt_mem_nhds hu), continuousAt_snd.eventually (lt_mem_nhds hl),
    continuousAt_snd.eventually (gt_mem_nhds hv)] with y hy h₁ h₂
  exact ⟨hy.le, h₁.le, h₂.le⟩

end TopologyByExample.FixedPointIndex.Sweep

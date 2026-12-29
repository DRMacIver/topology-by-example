/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Model
public import Mathlib.Analysis.Normed.Module.RCLike.Real
import Mathlib.Topology.Order.Compact

/-!
# A smaller cube containing all the fixed points

The fixed set in the model is a compact subset of the open unit cube,
so a concentric cube of radius strictly less than one still contains
it in its interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X E : Type} [MetricSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [ProperSpace E] {h : X ≃ₜ X} {e : E → X} {H : E ≃ₜ E}

/-- A strict smaller radius for the whole fixed set. -/
theorem Model.shrink (a : Model (closedBall 0 1) h e H) :
    ∃ r ∈ Ioo (0 : ℝ) 1, ∀ x ∈ closedBall 0 1, H x = x → ‖x‖ < r := by
  let F := closedBall (0 : E) 1 ∩ {x | H x = x}
  have hf : IsCompact F :=
    (isCompact_closedBall _ _).inter_right (isClosed_eq H.continuous continuous_id)
  have hc (x) (hx : x ∈ insert 0 F) : ‖x‖ < 1 := by
    rcases mem_insert_iff.mp hx with rfl | hx
    · simp
    have hy := a.interior_of_fixed hx.1 hx.2
    rwa [interior_closedBall _ one_ne_zero, mem_ball_zero_iff] at hy
  obtain ⟨x, hx, hmax⟩ := (hf.insert (0 : E)).exists_isMaxOn
    (insert_nonempty _ F) continuous_norm.continuousOn
  obtain ⟨r, hr, h₁⟩ := exists_between (hc x hx)
  exact ⟨r, ⟨(norm_nonneg _).trans_lt hr, h₁⟩, fun y hy hz ↦
    (hmax (show y ∈ insert 0 F from mem_insert_of_mem _ ⟨hy, hz⟩)).trans_lt hr⟩

end TopologyByExample.FixedPointIndex.Cancellation

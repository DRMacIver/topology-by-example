/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DirectionalCancellation.Tube
import Mathlib.Tactic.Linarith

/-!
# The end conditions for a saddle and a sink

Both maps halve the transverse coordinate. On the axis the linear
formulas point backwards beyond the corresponding endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open DirectionalCancellation

variable {E X : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [MetricSpace X]
  {f : X → X} {e : ℝ × E → X}

private theorem transverse_lt {y : E} (hy : y ≠ 0) :
    ‖(1 / 2 : ℝ) • y‖ < ‖y‖ := by
  rw [norm_smul, Real.norm_of_nonneg (by norm_num)]
  exact mul_lt_of_lt_one_left (norm_pos_iff.mpr hy) (by norm_num)

/-- The directional cancellation criterion for an advancing axis
with a saddle at the initial point and a sink at the terminal point. -/
theorem forward_of_saddle (he : IsOpenEmbedding e)
    (hmove : ∀ s ∈ Icc (0 : ℝ) 1, ∃ u ∈ Icc (0 : ℝ) 1,
      f (e (s, 0)) = e (u, 0) ∧ (s ∈ Ioo (0 : ℝ) 1 → s < u))
    (h₀ : ∀ᶠ p in 𝓝 (0 : ℝ × E), f (e p) = e (2 * p.1, (1 / 2 : ℝ) • p.2))
    (h₁ : ∀ᶠ p in 𝓝 ((1, 0) : ℝ × E),
      f (e p) = e ((1, 0) + (1 / 2 : ℝ) • (p - (1, 0)))) :
    Forward f e := by
  refine ⟨hmove, ?_⟩
  rintro s (rfl | rfl)
  · have h : ∀ᶠ p in 𝓝 (0 : ℝ × E), p.1 < 1 :=
      (isOpen_lt continuous_fst continuous_const).mem_nhds zero_lt_one
    filter_upwards [h₀, h] with p hp hp'
    intro q hq
    obtain rfl := he.injective (hq.symm.trans hp)
    refine ⟨transverse_lt, fun _ hs ↦ ?_⟩
    have hl : p.1 < 0 := lt_of_not_ge fun hl ↦ hs ⟨hl, hp'.le⟩
    change 2 * p.1 < p.1
    linarith
  have h : ∀ᶠ p in 𝓝 ((1, 0) : ℝ × E), 0 < p.1 :=
    (isOpen_lt continuous_const continuous_fst).mem_nhds zero_lt_one
  filter_upwards [h₁, h] with p hp hp'
  intro q hq
  obtain rfl := he.injective (hq.symm.trans hp)
  refine ⟨fun hy ↦ ?_, fun _ hs ↦ ?_⟩
  · change ‖0 + (1 / 2 : ℝ) • (p.2 - 0)‖ < ‖p.2‖
    rw [sub_zero, zero_add]
    exact transverse_lt hy
  have hl : 1 < p.1 := lt_of_not_ge fun hl ↦ hs ⟨hp'.le, hl⟩
  change 1 + 1 / 2 * (p.1 - 1) < p.1
  linarith

end TopologyByExample.FixedPointIndex.Cancellation.Three

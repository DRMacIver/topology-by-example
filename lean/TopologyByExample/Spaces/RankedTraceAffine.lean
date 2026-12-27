/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceMotion

/-!
# Affine placements of the analytic pattern

Nonzero slopes give distinct copies through the prescribed centre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

namespace Motion

/-- The affine transformation carrying a given point to another one. -/
noncomputable def affine (a b t : ℝ) (ht : t ≠ 0) : Motion := by
  let f (x : ℝ) := b + t * (x - a)
  let g (y : ℝ) := a + t⁻¹ * (y - b)
  refine ⟨⟨⟨f, g, ?_, ?_⟩, ?_, ?_⟩, ?_, ?_⟩
  · intro x
    simp [g, f, ht]
  · intro y
    simp [g, f, ht]
  · exact continuous_const.add (continuous_const.mul (continuous_id.sub continuous_const))
  · exact continuous_const.add (continuous_const.mul (continuous_id.sub continuous_const))
  · exact analyticOnNhd_const.add (analyticOnNhd_const.mul
      (analyticOnNhd_id.sub analyticOnNhd_const))
  · exact analyticOnNhd_const.add (analyticOnNhd_const.mul
      (analyticOnNhd_id.sub analyticOnNhd_const))

theorem affine_apply (a b t : ℝ) (ht : t ≠ 0) (x : ℝ) :
    (affine a b t ht).val x = b + t * (x - a) := rfl

theorem affine_center (a b t : ℝ) (ht : t ≠ 0) :
    (affine a b t ht).val a = b := by simp [affine_apply]

theorem affine_eq {a b t u : ℝ} {ht : t ≠ 0} {hu : u ≠ 0}
    (h : affine a b t ht = affine a b u hu) : t = u := by
  have := congrArg (fun f : Motion ↦ f.val (1 + a)) h
  simpa [affine_apply] using this

end Motion

end TopologyByExample.RankedTrace

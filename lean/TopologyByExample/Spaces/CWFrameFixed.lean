/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameNumbers
public import TopologyByExample.Spaces.CWFrameAlgebra
public import TopologyByExample.Spaces.CWFrameLattice

/-!
# Every self-map of the four-square complex has a fixed point

The relation between the four directions has three coefficients one
and one coefficient two. The integral lattice rules out a derangement
with multiplier one. All other possible actions have nonzero alternating
trace by the quadratic evaluations on the four products.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame

/-- No continuous self-map can have zero Lefschetz number. -/
theorem positive_trace (f : C(Positive, Positive)) : Lefschetz.number f ≠ 0 := by
  obtain ⟨w, hw⟩ := lift_eval z f
  rw [positive_number]
  refine algebra ((homologyP ℚ 2).trans e) rank_fourth
    (singularHomologyMap ℚ f 2).hom (singularHomologyMap ℚ f 4).hom (liftV z) w ?_ ?_ hw
  · intro i
    rw [LinearEquiv.trans_apply, liftV, LinearEquiv.apply_symm_apply]
    exact ev i
  · exact integral (action ℚ f) (action ℤ f) (preserve f)

/-- The four-square complex has the fixed-point property. -/
theorem positive_fixed : FixedPointProperty Positive := by
  have := positive_cw
  have := positive_compact
  exact ⟨fun f hf ↦ Lefschetz.lefschetz ⟨f, hf⟩ (positive_trace _)⟩

end TopologyByExample.CWFrame

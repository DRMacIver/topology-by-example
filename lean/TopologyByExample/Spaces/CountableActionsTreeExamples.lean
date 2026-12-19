/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableActionsTreeMotions
public import TopologyByExample.Spaces.CountableActionsTreeGroup
public import TopologyByExample.Spaces.CountableActionsTreeLong

/-!
# Two homogeneous history trees

The two orders of heights support the same local motions, while only
one admits an upward translation without fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.BranchingRay

theorem rational_slh : StronglyLocallyHomogeneousSpace (Space ℚ) :=
  slh fun _ _ ↦ Set.to_countable _

theorem long_slh : StronglyLocallyHomogeneousSpace (Space Long) :=
  slh long_countable

theorem free : ¬HomeomorphismFixedPointProperty (Space ℚ) := by
  intro h
  obtain ⟨x, hx⟩ := h.out (act (rescale (OrderIso.addRight (1 : ℚ))))
  have hht : x.ht + 1 = x.ht := congrArg Space.ht hx
  exact one_ne_zero (add_eq_left.mp hht)

end TopologyByExample.BranchingRay

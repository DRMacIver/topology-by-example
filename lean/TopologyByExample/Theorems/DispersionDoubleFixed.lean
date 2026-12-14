/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Theorems.ErdosInfinityFixed

/-!
# Fixed-point property of the two-point double of the complete Erdős dispersion space

The two-point double `DispersionDouble.Space` is covered by two closed copies
`upper` and `lower` of the complete Erdős dispersion space `CompleteErdosInfinity`,
both sending its dispersion point `apex` to the common dispersion point `point`.
Since any continuous map from `CompleteErdosInfinity` into a `T₁` dispersion-point
space that moves the dispersion point must be constant, every continuous self-map
of `DispersionDouble.Space` has a fixed point.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.DispersionDouble

/-- Every continuous self-map of the two-point double of the complete Erdős dispersion
space has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty Space :=
  CompleteErdosInfinity.fixed_of_branches isTotallyDisconnected_compl_point
    (fun b : Bool ↦ if b then upper else lower)
    (fun b ↦ by cases b <;> [exact continuous_lower; exact continuous_upper])
    (fun b ↦ by cases b <;> [exact lower_apex; rfl])
    (fun z ↦ by
      rcases eq_upper_or_lower z with h | h
      · exact ⟨true, projection z, h.symm⟩
      · exact ⟨false, projection z, h.symm⟩)

end TopologyByExample.DispersionDouble

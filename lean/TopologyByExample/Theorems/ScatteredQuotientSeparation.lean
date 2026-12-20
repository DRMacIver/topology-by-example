/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterQuotients
public import TopologyByExample.Theorems.CompleteProperties

/-!
# Strong zero-dimensionality fails before taking quotients

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set

namespace TopologyByExample.Scatter

/-- Each label fibre is a zero set. -/
public theorem isZeroSet_fibre (t : ℝ) : ZeroSets.IsZeroSet (fibre t) := by
  refine ⟨fun x ↦ h x - t, continuous_h.sub continuous_const, ?_⟩
  ext x
  simp [fibre, sub_eq_zero]

/-- The rank space has a clopen basis but fails strong zero-dimensionality. -/
public theorem not_stronglyZeroDimensionalSpace : ¬ StronglyZeroDimensionalSpace Space := by
  intro hs
  obtain ⟨U, hu, ha, hb⟩ := hs.out _ _ (isZeroSet_fibre _) (isZeroSet_fibre _) disjoint_fibres
  exact no_clopen ⟨U, hu, ha, disjoint_right.mpr fun _ h ↦ hb h⟩

end TopologyByExample.Scatter

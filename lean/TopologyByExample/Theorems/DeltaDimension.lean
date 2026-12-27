/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaRothberger
public import TopologyByExample.Theorems.DimensionPairs
import all TopologyByExample.Theorems.CoverGames

/-!
# Clopen separation from the Gerlits–Nagy δ property

No separation axiom is needed on the domain. Real images are metrizable
δ-spaces, hence Rothberger, so they omit a point in each interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

/-- Gerlits–Nagy δ-spaces are strongly zero-dimensional. -/
theorem GerlitsNagyDelta.stronglyZeroDimensional {X : Type*} [TopologicalSpace X]
    (h : GerlitsNagyDelta X) : StronglyZeroDimensionalSpace X := by
  apply StronglyZeroDimensionalSpace.of_interval_omission
  intro f hf hr
  have hd := h.image hf.rangeFactorization rangeFactorization_surjective
  have hR := hd.rothberger inferInstance
  apply CoverGames.not_rothberger_of_interval (f := (Subtype.val : range f → ℝ))
    continuous_subtypeVal _ hR
  rwa [Subtype.range_val]

end TopologyByExample.SelectionPrinciples

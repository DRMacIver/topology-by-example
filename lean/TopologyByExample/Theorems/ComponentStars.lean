/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PSpaceStars
public import TopologyByExample.Theorems.ComponentCozero

/-!
# Star selections on open components

A real continuous function on a strongly zero-dimensional space is
constant on connected sets. Open components make the function locally
constant, so a star selection among its fibres bounds its range.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Star-Lindelöfness gives countable real images under strong zero-dimensionality
when connected components are open. -/
theorem FunctionallyCountable.of_openComponents_starLindelof
    [StronglyZeroDimensionalSpace X] (ho : LocalHomotopy.OpenComponents X)
    (h : StarCover.StarLindelof X) : FunctionallyCountable X := by
  intro f hf
  apply h.countable_range
  rw [IsLocallyConstant.iff_eventually_eq]
  intro x
  filter_upwards [(LocalHomotopy.components_iff.mp ho x).mem_nhds mem_connectedComponent] with y hy
  exact eq_on_preconnected_of_stronglyZeroDimensional hf
    isPreconnected_connectedComponent hy mem_connectedComponent

end TopologyByExample

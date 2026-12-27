/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBoundedImages
public import TopologyByExample.Theorems.OrdinalCovering
public import TopologyByExample.Theorems.Compactness
import Mathlib.Tactic.TypeStar

/-!
# Real images of ordinal spaces

The Lindelöf case reduces to countably many compact initial segments.
In every other case even one compact set suffices for each continuous real image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Every continuous real-valued function on a well order has countable range. -/
theorem OrdinalTopologySpace.functionallyCountable {X : Type*} [TopologicalSpace X]
    [h : OrdinalTopologySpace X] : FunctionallyCountable X := by
  have : ScatteredSpace X := scattered_of_ordinal
  by_cases hl : LindelofSpace X
  · obtain ⟨_, _, _⟩ := h.out
    have : WeaklyLocallyCompactSpace X :=
      ⟨fun x ↦ ⟨Iic x, WellOrderTopology.compact_initial x,
        (WellOrderTopology.open_initial x).mem_nhds le_rfl⟩⟩
    have : SigmaCompactSpace X := sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace
    exact FunctionallyCountable.of_sigmaCompact_scattered
  exact (CompactBoundedSpace.of_omegaBounded (omegaBounded_of_not_lindelof hl)).of_scattered

end TopologyByExample

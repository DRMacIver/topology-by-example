/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.BingRefinements

/-!
# Subparacompactness from a countable closed discrete cover

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

/-- Apply the order-one refinements to the successive closed discrete layers. -/
theorem SigmaClosedDiscreteSpace.subparacompact {X : Type*} [TopologicalSpace X]
    [h : SigmaClosedDiscreteSpace X] : SubparacompactSpace X := by
  obtain ⟨D, hu, hd⟩ := h.out
  exact subparacompact_of_closed_discrete_cover D (fun n ↦ (hd n).1) (fun n ↦ (hd n).2) hu

end TopologyByExample

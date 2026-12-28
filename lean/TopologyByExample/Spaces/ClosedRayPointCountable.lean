/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.BasisMultiplicity

/-!
# A point-countable base of closed rays on ω₁

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ClosedRayTopologies

/-- A point belongs just to the rays starting at or below it. -/
theorem pointCountable_omegaOne : HasPointCountableBase (WithUpperSet OmegaOne) := by
  refine ⟨_, Topology.IsUpperSet.isTopologicalBasis_Ici, fun x ↦ ?_⟩
  have hc : (Iic x).Countable := OmegaOne.countable_Iic x
  refine (hc.image Ici).mono ?_
  rintro _ ⟨⟨a, rfl⟩, hx⟩
  exact ⟨a, hx, rfl⟩

end TopologyByExample.ClosedRayTopologies

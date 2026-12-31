/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Delta
public import TopologyByExample.Theorems.BoundaryGerms.Sigma
public import TopologyByExample.Spaces.UltrafilterRows.Cantor

/-!
# Two covering obstructions for the ultrafilter refinement

The ultrafilter row topology satisfies the same common
closure condition with respect to the Cantor coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace RowApplications

open UltrafilterRows

theorem not_sigma_discrete : ¬ SigmaDiscreteSpace Refinement := by
  have : PolishSpace Points := {}
  have := uncountable
  exact Coordinates.not_sigma_discrete common projection.injective projection_continuous

theorem not_delta : ¬ DeltaSetSpace Refinement := by
  have : PolishSpace Points := {}
  have := uncountable
  exact Coordinates.not_delta common projection.injective projection_continuous

end RowApplications

end TopologyByExample.BoundaryGerms

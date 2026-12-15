/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.Presentation.Results
public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes

/-!
# The two catalogue statements for the acyclic presentation complex

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Presentation

open OpenProblems.FrontierMined Five

/-- TBE-OP-4973. An acyclic compact connected CW complex need not be contractible. -/
theorem tbe_op_4973 : CompactConnectedCwComplexesRowMUA2x012NotContractibleAndAcyclic := by
  have := acyclic.pathConnected
  exact ⟨Space, inferInstance, acyclic, compact, inferInstance, not_contractible, cw⟩

/-- TBE-OP-4988. An acyclic compact connected CW complex need not be aspherical. -/
theorem tbe_op_4988 : CompactConnectedCwComplexesRowMUA2x027NotAsphericalAndAcyclic := by
  have := acyclic.pathConnected
  exact ⟨Space, inferInstance, acyclic, not_aspherical, compact, inferInstance, cw⟩

end TopologyByExample.Presentation

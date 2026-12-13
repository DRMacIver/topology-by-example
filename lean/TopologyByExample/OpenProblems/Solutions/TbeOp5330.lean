/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties

/-!
# TBE-OP-5330: no locally path connected, zero-dimensional, Lindelöf space fails second countability

We disprove the existence of a Lindelöf, locally path connected, zero-dimensional space that is not
second countable. Every locally path connected space is locally connected, and in a locally
connected, zero-dimensional space the connected components form an open partition that is a basis
for the topology. By the Lindelöf property, this open cover has a countable subcover, so there are
at most countably many components and the space is second countable. A short argument; not claimed
as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5330

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5330 is false: every Lindelöf, locally path connected, zero-dimensional space is second
countable. -/
theorem disproved :
    ¬OtherPropertiesRowMUA4x216LocallyPathConnectedAndZeroDimensionalAndNotSecH4AA794 := by
  rintro ⟨X, _, hLin, hLPC, hNotSC, hZD⟩
  have : LocallyConnectedSpace X := inferInstance
  exact hNotSC secondCountableTopology_of_locallyConnected_zeroDimensional_lindelof

end TopologyByExample.OpenProblems.Solutions.TbeOp5330

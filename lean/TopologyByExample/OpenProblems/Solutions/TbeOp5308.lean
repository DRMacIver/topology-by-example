/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties

/-!
# TBE-OP-5308: no locally connected, zero-dimensional, separable space fails second countability

We disprove the existence of a locally connected, zero-dimensional, separable space that is not
second countable. In a locally connected, zero-dimensional space, every connected component is open
and contained in every open set meeting it, so the connected components form a partition into open
sets that is a basis for the topology. A countable dense subset meets every component, so there are
at most countably many components and the space is second countable. A short argument; not claimed
as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5308

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5308 is false: every locally connected, zero-dimensional, separable space is second
countable. -/
theorem disproved :
    ¬OtherPropertiesRowMUA4x194LocallyConnectedAndZeroDimensionalAndNotSecondCHF2381B := by
  rintro ⟨X, _, hLC, hNotSC, hSep, hZD⟩
  exact hNotSC secondCountableTopology_of_locallyConnected_zeroDimensional_separable

end TopologyByExample.OpenProblems.Solutions.TbeOp5308

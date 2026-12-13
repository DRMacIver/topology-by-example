/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

/-!
# TBE-OP-5267: Not completely normal, first countable, Lindelöf, regular, totally disconnected

Proves
`FrontierMined.OtherPropertiesRowMUA5x145RegularAndNotCompletelyNormalAndTotallyDisconneHE79DA9`
using the product `DoubleArrow × DoubleArrow`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5267

/-- `DoubleArrow × DoubleArrow` realizes TBE-OP-5267. -/
theorem proved :
    OtherPropertiesRowMUA5x145RegularAndNotCompletelyNormalAndTotallyDisconneHE79DA9 := by
  refine ⟨DoubleArrow × DoubleArrow, inferInstance, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · exact doubleArrow_prod_not_completelyNormalSpace
  · exact inferInstance
  · exact inferInstance
  · exact inferInstance
  · exact inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5267

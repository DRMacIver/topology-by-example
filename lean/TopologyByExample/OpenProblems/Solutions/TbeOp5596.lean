/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness
public import TopologyByExample.OpenProblems.Solutions.TbeOp5753
public import TopologyByExample.Spaces.SolomonVariantDouble

/-!
# TBE-OP-5596: Double of the Solomon space with repeated isolated levels is not countably compact

`SolomonVariant.Space` embeds as a closed subspace of `SolomonVariantDouble.Space` via
`DoubleGraph.isClosedEmbedding_lower`. Since `SolomonVariant.Space` is not countably compact
(TBE-OP-5753), neither is `SolomonVariantDouble.Space`. This is a short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5596

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5596: `SolomonVariantDouble.Space` is not countably compact. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchDoubleSolomonRepeatedIsolatedLevelsHasCountablyCompact := by
  intro h
  have : CountablyCompactSpace SolomonVariantDouble.Space := h
  exact TbeOp5753.disproved (countablyCompactSpace_of_isClosedEmbedding
    (DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement))

end TopologyByExample.OpenProblems.Solutions.TbeOp5596

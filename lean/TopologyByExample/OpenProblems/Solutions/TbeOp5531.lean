/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness
public import TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces

/-!
# TBE-OP-5531: Attached Knaster–Kuratowski bouquet over `ω₁` is not countably compact

`AttachedKnasterOmegaOneBouquet` contains `KnasterOmegaOneBouquet` as a closed subspace via
`PointAttachment.isClosedEmbedding_base`, which in turn is not countably compact because it
contains a closed copy of `KnasterKuratowskiFan`. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5531

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5531: `AttachedKnasterOmegaOneBouquet` is not countably compact. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchAttachedKnasterOmegaOneBouquetHasCountablyCompact := by
  intro h
  have : CountablyCompactSpace AttachedKnasterOmegaOneBouquet := h
  have : CountablyCompactSpace KnasterOmegaOneBouquet :=
    countablyCompactSpace_of_isClosedEmbedding
      (PointAttachment.isClosedEmbedding_base (KnasterDowkerBouquet.apex : KnasterOmegaOneBouquet))
  exact knasterDowkerBouquet_not_countablyCompactSpace this

end TopologyByExample.OpenProblems.Solutions.TbeOp5531

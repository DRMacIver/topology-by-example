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
# TBE-OP-5532: Attached Knaster–Kuratowski bouquet over `ω₁` is not weakly locally compact

`AttachedKnasterOmegaOneBouquet` contains `KnasterOmegaOneBouquet` as a closed subspace via
`PointAttachment.isClosedEmbedding_base`, which in turn is not weakly locally compact because it
contains a closed copy of `KnasterKuratowskiFan`. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5532

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5532: `AttachedKnasterOmegaOneBouquet` is not weakly locally compact. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchAttachedKnasterOmegaOneBouquetHasWeaklyLocallyCompact := by
  intro h
  have : WeaklyLocallyCompactSpace AttachedKnasterOmegaOneBouquet := h
  have : WeaklyLocallyCompactSpace KnasterOmegaOneBouquet :=
    (PointAttachment.isClosedEmbedding_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneBouquet)).weaklyLocallyCompactSpace
  exact knasterDowkerBouquet_not_weaklyLocallyCompactSpace this

end TopologyByExample.OpenProblems.Solutions.TbeOp5532

/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness
public import TopologyByExample.Spaces.KnasterOmegaOneBouquet

/-!
# TBE-OP-5649: Knaster–Kuratowski bouquet over `ω₁` is not sequentially compact

`KnasterOmegaOneBouquet` is `KnasterDowkerBouquet OmegaOne`. Since `OmegaOne` is nonempty and
$T_1$, `KnasterKuratowskiFan` embeds as a closed subspace, so `KnasterOmegaOneBouquet` is not
countably compact and hence not sequentially compact. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5649

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5649: `KnasterOmegaOneBouquet` is not sequentially compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchKnasterOmegaOneBouquetHasSequentiallyCompact := by
  intro h
  have : SeqCompactSpace KnasterOmegaOneBouquet := h
  exact knasterDowkerBouquet_not_countablyCompactSpace (D := OmegaOne) inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5649

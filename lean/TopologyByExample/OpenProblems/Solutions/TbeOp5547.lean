/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles

/-!
# TBE-OP-5547: Ultrafilter bridge tree over the countable ordinals is not sequentially compact

`BridgeProfiles.OrdinalSeed` is `BiconnectedBridgeTree OmegaOne`, which is not countably compact
(TBE-OP-5546) and therefore not sequentially compact. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5547

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5547: `BridgeProfiles.OrdinalSeed` is not sequentially compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchBridgeTreeOrdinalHasSequentiallyCompact := by
  intro h
  have : SeqCompactSpace BridgeProfiles.OrdinalSeed := h
  exact biconnectedBridgeTree_not_countablyCompactSpace (B := OmegaOne) inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5547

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
# TBE-OP-5546: Ultrafilter bridge tree over the countable ordinals is not countably compact

`BridgeProfiles.OrdinalSeed` is `BiconnectedBridgeTree OmegaOne`. Every subset of the infinite
set of global apexes is closed, so the space is not countably compact. This is a short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5546

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5546: `BridgeProfiles.OrdinalSeed` is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchBridgeTreeOrdinalHasCountablyCompact :=
  biconnectedBridgeTree_not_countablyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5546

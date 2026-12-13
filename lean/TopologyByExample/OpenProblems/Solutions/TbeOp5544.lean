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
# TBE-OP-5544: Ultrafilter bridge tree over the Tychonoff corkscrew is not countably compact

`BridgeProfiles.Corkscrew` is `BiconnectedBridgeTree TychonoffCorkscrew.Space`. In every
`BiconnectedBridgeTree B`, every subset of the global apexes is closed, so the infinite set of
apexes obstructs countable compactness. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5544

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5544: `BridgeProfiles.Corkscrew` is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchBridgeTreeCorkscrewHasCountablyCompact :=
  biconnectedBridgeTree_not_countablyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5544

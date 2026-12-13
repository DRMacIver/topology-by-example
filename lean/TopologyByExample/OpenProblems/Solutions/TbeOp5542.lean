/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles

/-!
# TBE-OP-5542: Ultrafilter bridge tree over Bing's Example H is not first countable

`BridgeProfiles.BingH` is `BiconnectedBridgeTree BingExampleH.Space`. Since `BingExampleH.Space`
is nonempty and $T_1$, `BiconnectedBridgeTree.not_firstCountableTopology` directly shows that
`BridgeProfiles.BingH` is not first countable. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5542

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5542: `BridgeProfiles.BingH` is not first countable. -/
theorem disproved : ¬ FrontierMined.PartialMatchBridgeTreeBingHHasFirstCountable :=
  BiconnectedBridgeTree.not_firstCountableTopology

end TopologyByExample.OpenProblems.Solutions.TbeOp5542

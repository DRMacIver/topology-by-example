/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Spaces.FlipUltrafilterSequences

/-!
# An extremally disconnected homogeneous space that is not locally connected (TBE-OP-8304)

The witness and its properties are in `TopologyByExample.Spaces.FlipUltrafilterSequences`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.FlipUltrafilterSequences

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8304

/-- Resolution of `TBE-OP-8304`: the ultrafilter topology on boolean sequences is extremally
disconnected and homogeneous and not locally connected. -/
theorem curated100Frontier8304 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8304 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_locallyConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8304

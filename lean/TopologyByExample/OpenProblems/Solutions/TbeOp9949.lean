/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.UltrafilterCantorSum

/-!
# An extremally disconnected, totally disconnected space with a convergent sequence (TBE-OP-9949)

The witness and its properties are in `TopologyByExample.Spaces.UltrafilterCantorSum`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.UltrafilterCantorSum

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9949

/-- Resolution of `TBE-OP-9949`: the disjoint union of `ℕ` and the Cantor space glued along a
free ultrafilter is extremally disconnected and totally disconnected and not sequentially
discrete. -/
theorem curated100Frontier9949 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9949 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_sequentiallyDiscreteSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9949

/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.CountablyClosedCantor

/-!
# TBE-OP-9800

The Cantor space with countable sets made closed is
homogeneous and totally separated but not semiregular.

The witness and lemmas are in `TopologyByExample.CountablyClosedCantor`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CountablyClosedCantor

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9800

/-- `Curated100Frontier9800` holds: the Cantor space with countable sets made closed is
homogeneous and totally separated but not semiregular. -/
theorem curated100Frontier9800 : OpenProblems.FrontierMined.Curated100Frontier9800 :=
  ⟨CR, inferInstance, inferInstance, inferInstance, not_semiregularSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9800

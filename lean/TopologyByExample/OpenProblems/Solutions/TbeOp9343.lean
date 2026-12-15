/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.TwistedCantorLevels

/-!
# A countably compact, totally disconnected space that is not a Baire space (TBE-OP-9343)

The Cantor space times `ω + 1` with a twisted topology (`TopologyByExample.TwistedCantorLevels`)
is countably compact and totally disconnected but not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9343

/-- `Curated100Frontier9343` holds: the twisted product of the Cantor space with `ω + 1` is
countably compact and totally disconnected but not a Baire space. -/
theorem curated100Frontier9343 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9343 :=
  ⟨TwistedCantorLevels, inferInstance, inferInstance, inferInstance,
    TwistedCantorLevels.not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9343

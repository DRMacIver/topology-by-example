/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CantorWithFiniteSets

/-!
# A compact totally disconnected space that is not Baire (TBE-OP-10877)

The Cantor space with an open upper copy of the countable set of finite-set indicators
(`TopologyByExample.CantorWithFiniteSets`) is compact and totally disconnected, and not a Baire
space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10877

/-- `TBE-OP-10877` has a positive answer. -/
theorem curated100Frontier10877 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10877 :=
  ⟨CantorWithFiniteSets, inferInstance, inferInstance, inferInstance,
    CantorWithFiniteSets.not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10877

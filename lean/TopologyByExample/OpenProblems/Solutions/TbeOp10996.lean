/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.ShrinkingBouquet

/-!
# TBE-OP-10996

TBE-OP-10996 has a positive answer: `Bouquet` has a countable dispersion set, is locally arc
connected, and is not well-filtered. The proof uses `TopologyByExample.Spaces.ShrinkingBouquet`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10996

open TopologyByExample.ShrinkingBouquet

/-- TBE-OP-10996 has a positive answer: `Bouquet` has a countable dispersion set, is locally arc
connected, and is not well-filtered. -/
theorem curated100Frontier10996 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10996 :=
  ⟨Bouquet, inferInstance, inferInstance, inferInstance, Bouquet.notWellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10996

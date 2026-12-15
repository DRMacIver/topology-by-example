/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.ArmTailBooleanGroup

/-!
# TBE-OP-9518

TBE-OP-9518 has a positive answer: the finite subsets of `ℕ × ℕ` with the topology above form a
compact homogeneous space that is not core-compact. The proof uses
`TopologyByExample.Spaces.ArmTailBooleanGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped symmDiff

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9518

open TopologyByExample.ArmTailBooleanGroup

/-- TBE-OP-9518 has a positive answer: the finite subsets of `ℕ × ℕ` with the topology above form
a compact homogeneous space that is not core-compact. -/
theorem curated100Frontier9518 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9518 :=
  ⟨Pt, topology, compactSpace, homogeneousSpace, not_coreCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9518

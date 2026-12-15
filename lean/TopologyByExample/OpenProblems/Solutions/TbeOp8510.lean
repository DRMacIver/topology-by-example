/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.RigidT0
public import TopologyByExample.Theorems.DSpaceNoConvergentSequence

/-!
# TBE-OP-8510

A rigid space without nontrivial convergent sequences is a
$d$-space.

The lemmas are in `TopologyByExample.RigidT0`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology
open TopologyByExample.RigidT0

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8510

/-- `Curated100Frontier8510` is false: a rigid space without nontrivial convergent sequences is a
$d$-space. -/
theorem not_curated100Frontier8510 :
    ¬OpenProblems.FrontierMined.Curated100Frontier8510 := by
  rintro ⟨X, _, hR, hD, hN⟩
  have := t0Space_of_rigidSpace (X := X)
  exact hD (dSpace_of_not_hasNontrivialConvergentSequence hN)

end TopologyByExample.OpenProblems.Solutions.TbeOp8510

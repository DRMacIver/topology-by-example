/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Spaces.RigidRationalSequence
import TopologyByExample.Theorems.FullNormality

/-!
# A rigid zero-dimensional space failing full normality

The rational sequence space embeds as a closed subspace, so normality already fails.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6671

open FrontierMined RigidRationalSequence

/-- TBE-OP-6671. A rigid zero-dimensional space need not be fully normal. -/
theorem op6671 : Curated100Frontier6671 :=
  ⟨Space, inferInstance, rigid, zeroDimensional,
    fun h ↦ not_normal (normalSpace_of_fullyNormalSpace h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6671

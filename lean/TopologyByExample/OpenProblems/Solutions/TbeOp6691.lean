/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Spaces.RigidTreeExtensions
public import TopologyByExample.Spaces.RigidTreeWithApex

/-!
# A rigid space with a dispersion point and an infinite compact subset

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6691

open FrontierMined RigidTreeExtensions

/-- The open extension of the rigid tree layer is itself infinite and compact. -/
theorem op6691 : Curated100Frontier6691 :=
  ⟨OpenTree, inferInstance, OpenTree.dispersion, OpenTree.rigid, OpenTree.not_anticompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6691

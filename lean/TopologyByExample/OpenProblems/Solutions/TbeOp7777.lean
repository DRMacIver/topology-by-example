/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.Theorems.CountableDeletionTransfer

/-!
# A rigid sequentially discrete space without a countable dispersion set (TBE-OP-7777)

The countable-deletion refinement of the rigid square, a rigid compact metrizable continuum without
a countable dispersion set, is rigid and sequentially discrete and has no countable dispersion set
(`TopologyByExample.CountableDeletionTransfer`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologyByExample.CountableDeletion
open TopologyByExample.CountableDeletionTransfer

namespace TopologyByExample.OpenProblems.Solutions.TbeOp7777

/-- TBE-OP-7777 has a positive answer: the countable-deletion refinement of the rigid square. -/
theorem curated100Frontier7777 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7777 := by
  have := RigidSquare.metrizableSpace
  have := RigidSquare.rigidSpace
  have := RigidSquare.preconnectedSpace
  obtain ⟨a, b, hab⟩ := RigidSquare.nontrivial.exists_pair_ne
  have hunc : ∀ U : Set RigidSquare, IsOpen U → U.Nonempty → ¬ U.Countable :=
    fun _ hU hne ↦ notCountableOfPreconnected hab hU hne
  exact ⟨CountableDeletion RigidSquare, inferInstance, rigidSpace hunc, sequentiallyDiscreteSpace,
    fun h ↦ RigidSquare.not_hasCountableDispersionSet (hasCountableDispersionSetOfRefinement h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp7777

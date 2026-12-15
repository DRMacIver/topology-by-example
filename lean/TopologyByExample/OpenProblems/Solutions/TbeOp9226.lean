/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Theorems.SierpinskiProductDispersion

/-!
# An anticompact rigid space without a countable dispersion set (TBE-OP-9226)

For a rigid, anticompact, uncountable `T₁` space `R`, the product `R × Prop` with the Sierpiński
space is rigid (`TopologyByExample.SierpinskiProduct.rigidSpace`) and anticompact, and it has no
countable dispersion set. The library's rigid labelled tree serves as `R`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9226

/-- TBE-OP-9226: the product of the rigid labelled tree with the Sierpiński space is anticompact
and rigid, but has no countable dispersion set. -/
theorem curated100Frontier9226 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9226 := by
  have : T1Space Spaces.RigidTree.Tree :=
    ⟨fun x ↦ Spaces.RigidTree.closed_countable {x} (countable_singleton x)⟩
  exact ⟨Spaces.RigidTree.Tree × Prop, inferInstance, SierpinskiProduct.anticompactSpace_prod_prop,
    SierpinskiProduct.rigidSpace, SierpinskiProduct.not_hasCountableDispersionSet_prod_prop⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9226

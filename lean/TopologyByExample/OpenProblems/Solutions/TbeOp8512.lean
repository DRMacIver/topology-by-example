/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.UpperNatRigidSum

/-!
# TBE-OP-8512

The sum of the library's rigid space containing `βℕ` with `ℕ`
under its topology of upper sets is rigid and contains `βℕ`, but is not a `d`-space.

The witness and lemmas are in `TopologyByExample.UpperNatRigidSum`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.UpperNatRigidSum Sum

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8512

/-- `Curated100Frontier8512` holds: the sum of the library's rigid space containing `βℕ` with `ℕ`
under its topology of upper sets is rigid and contains `βℕ`, but is not a `d`-space. -/
theorem curated100Frontier8512 : OpenProblems.FrontierMined.Curated100Frontier8512 :=
  ⟨S, inferInstance,
    ⟨⟨inl ∘ RigidBetaNat.emb, IsEmbedding.inl.comp RigidBetaNat.isEmbedding_emb⟩⟩,
    rigidSpace_S, not_dSpace_S⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8512

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchImages
public import TopologyByExample.Theorems.SeparableCompressionSum
public import TopologyByExample.Theorems.SparseTwin013

/-!
# Submetrizability obstruction from paired limits

Countable extent rules out a large closed discrete subspace. Thus a
coarser metric topology would also yield a separable metrizable
compression, forbidden by coincidence of twins.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches.System

open Set Filter Topology TopologicalSpace Cardinal

variable {M : System}

theorem second_countable {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y]
    [SeparableSpace Y] : SecondCountableTopology Y := by
  let := pseudoMetrizableSpaceUniformity Y
  have := pseudoMetrizableSpaceUniformity_countably_generated Y
  exact UniformSpace.secondCountable_of_separable Y

theorem Rich.not_compression (h : M.Rich) : ¬SeparableCompression M.Space := by
  intro hs
  obtain ⟨t, ht, hm, he⟩ := hs.exists_topology
  have hc := @second_countable M.Space t hm he
  have h₂ : @T2Space M.Space t := by
    let _ := t
    infer_instance
  obtain ⟨_, ha⟩ := @image_eq M h M.Space t hc h₂ id (continuous_id_of_le ht)
  exact Bool.false_ne_true (congrArg Prod.snd (M.point.injective ha))

theorem Rich.not_submetrizable (h : M.Rich) : ¬SubmetrizableSpace M.Space := by
  intro hs
  refine h.not_compression (SeparableCompression.of_no_closed_discrete_continuum ?_)
  rintro ⟨D, hc, hd, he⟩
  exact aleph0_lt_continuum.not_ge (he.trans ((countableExtent_iff.mp h.extent D hc hd).le_aleph0))

end TopologyByExample.TwinPatches.System

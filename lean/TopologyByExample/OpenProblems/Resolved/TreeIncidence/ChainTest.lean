/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Compatible
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Reduction

/-!
# The chain condition in the merging tree extension

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0

open CoherentTree

/-- In any generic extension by a merging binary Souslin tree, the lifted
finite-colour poset passes the compatibility test. Coherence gives a finite
set of deviations from the generic branch at each node. -/
theorem chainTest : ChainTest := by
  intro N S hS hT G hg hm σ r f R d _ A ha hs hf hu
  let P := b3SouslinTreePoset S hS hT
  let K := (N.extend P hg).carrier
  let B := ZFSet.sUnion (genericSet P G)
  have hB : B ∈ K := sUnion_mem (genericSet_mem_genericExtension _ hg.toIsFilter)
  have hb (z) : z ∈ B ↔ ∃ t ∈ G, z ∈ t := by
    unfold B
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨t, ht, hz⟩
      exact ⟨t, (mem_genericSet hg.subset).mp ht, hz⟩
    · rintro ⟨t, ht, hz⟩
      exact ⟨t, (mem_genericSet hg.subset).mpr ht, hz⟩
  have hnk : N.carrier ⊆ K := subset_genericExtension _ hg.one_mem
  have hX := sites_mem hS aleph1In_mem d.levels_mem (trans hS d.root)
  have hd (s) (hss : s ∈ S) : {z | z ∈ s ∧ z ∉ B}.Finite := by
    obtain ⟨t, ht, he⟩ := (isBranch_of_isGeneric hS hT hg).node_at hT (hT.isOrdinal_dom hss)
    exact (hm.coherent hS hT s hss t (hg.subset ht) he.symm).subset fun z hz ↦
      ⟨hz.1, fun h ↦ hz.2 ((hb z).mpr ⟨t, ht, h⟩)⟩
  obtain ⟨C, hca, u, v, k, g, c⟩ := packet_of_uncountable (hnk hS) (hnk hX) hB hd ha hs hf hu
  obtain ⟨p, hp, q, hq, h⟩ := compatible N hS hT hg hm d hB hb c hd
  exact ⟨p, hca hp, q, hca hq, h⟩

/-- Finite-incidence colouring in the tree extension of a model of the
restricted Martin's axiom. -/
theorem in_extension (N : CTM.{0}) {S : Z} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) {G : Set Z}
    (hg : IsGeneric (b3SouslinTreePoset S hS hT) G) (hm : Merging S)
    (hma : MartinAxiomFor N.carrier (b3SouslinTreePoset S hS hT)) :
    In (N.extend _ hg).carrier :=
  in_of_chainTest N hS hT chainTest hg hm hma

/-- Joint certificate for the arithmetic, splitting and incidence principles
in a single tree extension. -/
def consistent : ConsistentWithZFC Principle := ofChainTest chainTest

end TopologyByExample.Forcing.Incidence

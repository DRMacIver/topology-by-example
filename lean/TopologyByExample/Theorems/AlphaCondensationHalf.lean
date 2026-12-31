/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCondensationTests
public import TopologyByExample.Theorems.AlphaWeakClusterTests
public import TopologyByExample.Theorems.Subspaces.LocallyClosed
import TopologyByExample.Theorems.FrechetAlpha
import TopologyByExample.Theorems.IsolatedRefinements

/-!
# First countability at the nonisolated points

In a hereditarily paracompact space the cluster points of each
neighbourhood filter form a compact set. Under T½ the nonisolated
points in that set form a closed T₁ subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X] [Weak X] [HereditarilyParacompactSpace X]

private theorem first_of_closed_test (ht : THalfSpace X) (hf : StrictlyFrechetUrysohn X)
    (hs : ∀ S : Set X, Weak S → T1Space S → HereditarilyParacompactSpace S →
      CompactSetsCountable S) : FirstCountableTopology X := by
  have : ParacompactSpace X := (Homeomorph.paracompactSpace_iff (Homeomorph.Set.univ X)).mp
    (HereditarilyParacompactSpace.out _)
  have := hf.strong.alphaFour
  refine (Alpha.weak_cluster_test ?_).2 hf.strong.frechet
  intro K hk hc
  have := HereditarilyParacompactSpace.out K
  have := isCountablyCompact_iff_countablyCompactSpace.mp hc
  have hc' : IsCompact K := isCompact_iff_compactSpace.mpr
    compactSpace_of_paracompactSpace_of_countablyCompactSpace
  let D := {x : X | ¬IsOpen ({x} : Set X)}
  have hd : IsClosed D := by
    apply isOpen_compl_iff.mp
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ⟨{x}, singleton_subset_iff.mpr hx, ?_, rfl⟩
    exact not_not.mp hx
  let S := K ∩ D
  have hclosed : IsClosed S := hk.inter hd
  have : CompactSpace S := isCompact_iff_compactSpace.mp (hc'.inter_right hd)
  have : T1Space S := by
    constructor
    intro x
    have he : ({x} : Set S) = Subtype.val ⁻¹' {x.val} := by
      ext y
      exact Subtype.ext_iff
    rw [he]
    exact ((ht x.val).resolve_left x.property.2).preimage continuous_subtypeVal
  have hw : Weak S := Subspaces.weaklyFirstCountable IsEmbedding.subtypeVal
    hclosed.isClosedEmbedding_subtypeVal.isClosed_range.isLocallyClosed
  have hh : HereditarilyParacompactSpace S :=
    HereditarilyParacompactSpace.of_embedding IsEmbedding.subtypeVal inferInstance
  exact countable_coe_iff.mp (countable_univ_iff.mp (hs S hw this hh _ isCompact_univ))

/-- With σ-discreteness, countable fan tightness suffices for first countability. -/
theorem first_of_para_layers [SigmaDiscreteSpace X] (ht : THalfSpace X)
    [hf : FanTightness .fin X] : FirstCountableTopology X := by
  refine first_of_closed_test ht (of_paracompact_layers.1 hf) fun S _ _ _ ↦ ?_
  have : SigmaDiscreteSpace S :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  exact compact_of_para_layers

end TopologyByExample.RadialMore.Weak

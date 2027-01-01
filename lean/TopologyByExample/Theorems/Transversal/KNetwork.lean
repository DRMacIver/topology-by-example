/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Character
public import TopologyByExample.Theorems.AlphaScatteredNearby
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.Networks
import all TopologyByExample.Theorems.Networks
import all TopologyByExample.Theorems.AlphaCsNetwork
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Two network criteria for the transversal dichotomies

A countable k-network gives countable cs*-character. This argument
works locally. With a σ-locally finite k-network we work instead on
countable subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample

open Alpha

variable {X : Type*} [TopologicalSpace X]

/-- A countable k-network can serve as a cs*-network at each point. -/
theorem CountableKNetwork.csStar [h : CountableKNetwork X] : CountableCsStar X := by
  obtain ⟨L, hl, hw⟩ := h.out
  intro x
  refine ⟨L, hl, fun U hu hx S hi hc ↦ ?_⟩
  let A := S ∩ U
  have hai : A.Infinite := hi.inter_of_finite_sdiff (hc U (hu.mem_nhds hx))
  have ht : Tendsto (Subtype.val : A → X) cofinite (𝓝 x) := by
    intro W hW
    exact mem_cofinite.mpr (((hc W hW).preimage Subtype.val_injective.injOn).subset
      fun z hz ↦ ⟨z.property.1, hz⟩)
  have hsub : range (Subtype.val : A → X) ⊆ U := range_subset_iff.mpr fun a ↦ a.property.2
  obtain ⟨F, hf, hfin, hcov, hU⟩ := hw _ ht.isCompact_insert_range_of_cofinite U hu
    (insert_subset hx hsub)
  by_contra! hn
  refine hai ((hfin.biUnion fun W hw ↦ hn W (hf hw)
    ((subset_sUnion_of_mem hw).trans hU)).subset ?_)
  intro z hz
  obtain ⟨W, hw, hm⟩ := hcov (.inr ⟨⟨z, hz⟩, rfl⟩)
  exact mem_iUnion₂.mpr ⟨W, hw, hm, hz.1⟩

/-- Each locally countable k-network neighbourhood suffices at its interior points. -/
theorem LocallyCountableKNetwork.csStar [l : LocallyCountableKNetwork X] :
    CountableCsStar X := by
  apply CountableCsStar.of_neighbourhoods
  intro x
  obtain ⟨S, hs, hk⟩ := l.out x
  have : CountableKNetwork (interior S) := CountableKNetwork.of_isInducing
    (IsEmbedding.inclusion interior_subset).isInducing
  exact ⟨_, isOpen_interior, mem_interior_iff_mem_nhds.mpr hs, CountableKNetwork.csStar⟩

/-- Restricting a σ-locally finite k-network to countable supports
gives countable cs*-character there. -/
theorem SigmaLocallyFiniteKNetwork.transversal [SigmaLocallyFiniteKNetwork X] :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X := by
  apply transversal_of_countable_subspaces
  intro D hd
  have : Countable D := hd.to_subtype
  have : SigmaLocallyFiniteKNetwork D :=
    SigmaLocallyFiniteKNetwork.of_isInducing IsEmbedding.subtypeVal.isInducing
  have : CountableKNetwork D := SigmaLocallyFiniteKNetwork.countable_of_lindelof
  exact CountableKNetwork.csStar

/-- Locally having countable k-networks suffices for both dichotomies. -/
theorem LocallyCountableKNetwork.transversal [LocallyCountableKNetwork X] :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X :=
  CountableCsStar.transversal LocallyCountableKNetwork.csStar

end TopologyByExample

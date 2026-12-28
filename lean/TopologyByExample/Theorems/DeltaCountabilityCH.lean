/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.CompactLayerCount
public import TopologyByExample.Theorems.DeltaSetSpaceLocal
import all TopologyByExample.Theorems.CompactLayerCount
import TopologyByExample.Theorems.SmallQSpaces
import TopologyByExample.Theorems.SizeThreeGapResolutions

/-!
# Compact subsets of Δ-spaces with locally countable levels

A compact subspace is second countable and has cardinality strictly
below the continuum. Under CH it is therefore countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Under CH, a countable network near each point of a Δ-space gives
a countable neighbourhood there. -/
theorem LocallyCountableNetwork.countable_of_ch_delta {X : Type*} [TopologicalSpace X]
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    [h : LocallyCountableNetwork X] (hd : DeltaSetSpace X) :
    LocallyCountableSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨N, hn, hN⟩ := h.out x
  exact ⟨N, hn, countable_coe_iff.mp
    (SizeThreeGapResolutions.countable_of_ch_cardinalityLessThanContinuum hCH
      (hd.subtype N).cardinality_lt_continuum)⟩

/-- Under CH a σ-locally countable base in a Δ-space forces every compact
subspace to be countable. -/
theorem HasSigmaLocallyCountableBase.compactSets_of_ch_delta {X : Type*} [TopologicalSpace X]
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (h : HasSigmaLocallyCountableBase X) (hd : DeltaSetSpace X) :
    CompactSetsCountable X := by
  intro K hk
  have := h.compact_second hk
  have : CountableKNetwork K := CountableKNetwork.of_secondCountable
  have : CountableNetwork K := CountableKNetwork.network
  exact countable_coe_iff.mp
    (SizeThreeGapResolutions.countable_of_ch_cardinalityLessThanContinuum hCH
      (hd.subtype K).cardinality_lt_continuum)

end TopologyByExample

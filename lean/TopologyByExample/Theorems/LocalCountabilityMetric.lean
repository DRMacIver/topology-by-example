/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountabilityMaps
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.TinyBundle003
public import TopologyByExample.Theorems.TinyBundle009
public import TopologyByExample.Cardinals.KNetworkWeight
public import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic.TypeStar

/-!
# Countability near a point and local metrizability

Restrict to an open neighbourhood with the countable chain condition.
A σ-locally finite base there becomes countable. On a locally compact
space, a countable k-network near each point also suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open Cardinals

variable {X : Type*} [TopologicalSpace X]

/-- Apply the pseudometric form of the Urysohn metrization theorem to each neighbourhood. -/
theorem LocallySecondCountableSpace.locallyPseudoMetrizable [h : LocallySecondCountableSpace X]
    [RegularSpace X] : LocallyPseudoMetrizableSpace X := by
  constructor
  intro x
  obtain ⟨S, hs, hb⟩ := h.out x
  exact ⟨S, hs, inferInstance⟩

/-- If each point has a neighbourhood with a σ-locally finite base, the local countable
chain condition suffices for local second countability. -/
theorem LocallyCCCSpace.of_local_base [h : LocallyCCCSpace X]
    (b : ∀ x : X, ∃ T ∈ 𝓝 x, SigmaLocallyFiniteBase T) : LocallySecondCountableSpace X := by
  constructor
  intro x
  obtain ⟨S, hs, hc⟩ := h.out x
  obtain ⟨T, ht, hb⟩ := b x
  let V := interior S ∩ interior T
  have ho : IsOpen V := isOpen_interior.inter isOpen_interior
  have hvs : V ⊆ S := inter_subset_left.trans interior_subset
  have hvt : V ⊆ T := inter_subset_right.trans interior_subset
  have := sigmaLocallyFiniteBase_of_isInducing (IsEmbedding.inclusion hvt).isInducing
  refine ⟨V, ho.mem_nhds ⟨mem_interior_iff_mem_nhds.mpr hs,
    mem_interior_iff_mem_nhds.mpr ht⟩, ?_⟩
  exact secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc (ccc_of_isOpenEmbedding
    (IsOpenEmbedding.inclusion hvs (ho.preimage continuous_subtypeVal)) hc)

/-- The local countable chain condition makes a σ-locally finite base locally countable
in the sense of second countable neighbourhoods. -/
theorem LocallyCCCSpace.of_sigmaLocallyFiniteBase [LocallyCCCSpace X]
    [SigmaLocallyFiniteBase X] : LocallySecondCountableSpace X :=
  of_local_base fun _ ↦ ⟨univ, Filter.univ_mem,
    sigmaLocallyFiniteBase_of_isInducing IsInducing.subtypeVal⟩

/-- Locally pseudometrizable spaces with the local countable chain condition are
locally second countable. -/
theorem LocallyCCCSpace.of_locallyPseudoMetrizable [LocallyCCCSpace X]
    [h : LocallyPseudoMetrizableSpace X] : LocallySecondCountableSpace X := by
  apply of_local_base
  intro x
  obtain ⟨S, hs, hp⟩ := h.out x
  exact ⟨S, hs, sigmaLocallyFiniteBase_of_pseudoMetrizableSpace⟩

/-- In locally compact spaces local countable k-networks give local second countability. -/
theorem LocallyCountableKNetwork.of_locallyCompact [h : LocallyCountableKNetwork X]
    [LocallyCompactSpace X] : LocallySecondCountableSpace X := by
  constructor
  intro x
  obtain ⟨S, hs, hk⟩ := h.out x
  have := (isOpen_interior (s := S)).locallyCompactSpace
  have hn := CountableKNetwork.of_isInducing
    (IsEmbedding.inclusion (interior_subset (s := S))).isInducing
  exact ⟨interior S, interior_mem_nhds.mpr hs, weight_eq_aleph0_iff.mp
    (le_antisymm ((weight_le_kNetworkWeight _).trans_eq
      (kNetworkWeight_eq_aleph0_iff.mpr hn)) (aleph0_le_weight _))⟩

end TopologyByExample

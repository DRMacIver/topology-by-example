/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.CountableChainCondition
import Mathlib.Tactic.TypeStar

/-!
# Implications between local countability conditions

A neighbourhood of a point suffices to compute the character at that
point. Other consequences follow by passing from bases to networks,
and from countable unions of compact sets to Lindelöf neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open Cardinals

variable {X : Type*} [TopologicalSpace X]

/-- A second countable space is locally second countable. -/
theorem LocallySecondCountableSpace.of_global [SecondCountableTopology X] :
    LocallySecondCountableSpace X :=
  HasNeighbourhoods.of_univ inferInstance

/-- A countable k-network on the whole space works locally. -/
theorem LocallyCountableKNetwork.of_global [CountableKNetwork X] :
    LocallyCountableKNetwork X :=
  HasNeighbourhoods.of_univ (CountableKNetwork.of_isInducing IsInducing.subtypeVal)

/-- A countable network on the whole space works locally. -/
theorem LocallyCountableNetwork.of_global [CountableNetwork X] :
    LocallyCountableNetwork X :=
  HasNeighbourhoods.of_univ (CountableNetwork.of_isInducing IsInducing.subtypeVal)

/-- A separable space is locally separable. -/
theorem LocallySeparableSpace.of_global [SeparableSpace X] : LocallySeparableSpace X :=
  HasNeighbourhoods.of_univ
    ((Homeomorph.separableSpace_iff (Homeomorph.Set.univ X)).mpr inferInstance)

/-- The countable chain condition implies its local version. -/
theorem LocallyCCCSpace.of_global (h : HasCountableChainCondition X) : LocallyCCCSpace X :=
  HasNeighbourhoods.of_univ
    ((Homeomorph.countableChainCondition_iff (Homeomorph.Set.univ X)).mpr h)

/-- A Lindelöf space is locally Lindelöf. -/
theorem LocallyLindelofSpace.of_global [LindelofSpace X] : LocallyLindelofSpace X :=
  HasNeighbourhoods.of_univ isLindelof_univ

/-- A σ-compact space is locally σ-compact. -/
theorem LocallySigmaCompactSpace.of_global [SigmaCompactSpace X] :
    LocallySigmaCompactSpace X :=
  HasNeighbourhoods.of_univ isSigmaCompact_univ

/-- A countable base is a countable k-network. -/
theorem LocallySecondCountableSpace.kNetwork [h : LocallySecondCountableSpace X] :
    LocallyCountableKNetwork X :=
  h.mono fun _ _ ↦ CountableKNetwork.of_secondCountable

/-- A k-network is a network, by considering one-point compact sets. -/
theorem LocallyCountableKNetwork.network [h : LocallyCountableKNetwork X] :
    LocallyCountableNetwork X :=
  h.mono fun _ _ ↦ CountableKNetwork.network

/-- A countable network suffices for separability of the neighbourhood. -/
theorem LocallyCountableNetwork.separable [h : LocallyCountableNetwork X] :
    LocallySeparableSpace X :=
  h.mono fun S _ ↦ density_eq_aleph0_iff.mp
    (le_antisymm ((density_le_networkWeight S).trans CountableNetwork.weight)
      (aleph0_le_density _))

/-- A countable network suffices for a Lindelöf neighbourhood. -/
theorem LocallyCountableNetwork.lindelof [h : LocallyCountableNetwork X] :
    LocallyLindelofSpace X :=
  h.mono fun S _ ↦ isLindelof_iff_lindelofSpace.mpr (lindelofDegree_eq_aleph0_iff.mp
    (le_antisymm ((lindelofDegree_le_networkWeight S).trans CountableNetwork.weight)
      (aleph0_le_lindelofDegree _)))

/-- Every separable neighbourhood satisfies the countable chain condition. -/
theorem LocallySeparableSpace.ccc [h : LocallySeparableSpace X] : LocallyCCCSpace X :=
  h.mono fun _ _ ↦ countableChainCondition_of_separableSpace

/-- Every σ-compact neighbourhood is Lindelöf. -/
theorem LocallySigmaCompactSpace.lindelof [h : LocallySigmaCompactSpace X] :
    LocallyLindelofSpace X :=
  h.mono fun _ hs ↦ hs.isLindelof

/-- Compact neighbourhoods suffice for local σ-compactness. -/
theorem LocallySigmaCompactSpace.of_weaklyLocallyCompact [WeaklyLocallyCompactSpace X] :
    LocallySigmaCompactSpace X := by
  constructor
  intro x
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds x
  exact ⟨_, hn, hk.isSigmaCompact⟩

/-- The singletons in a countable neighbourhood form a network. -/
theorem LocallyCountableSpace.network [h : LocallyCountableSpace X] :
    LocallyCountableNetwork X := by
  constructor
  intro x
  obtain ⟨S, hs, hc⟩ := h.out x
  have := hc.to_subtype
  exact ⟨_, hs, CountableNetwork.of_countable⟩

/-- A countable neighbourhood is σ-compact. -/
theorem LocallyCountableSpace.sigmaCompact [h : LocallyCountableSpace X] :
    LocallySigmaCompactSpace X := by
  constructor
  intro x
  obtain ⟨S, hs, hc⟩ := h.out x
  refine ⟨S, hs, ?_⟩
  simpa using isSigmaCompact_biUnion (S := fun x : X ↦ {x}) hc
    (fun _ _ ↦ isCompact_singleton.isSigmaCompact)

/-- A second countable neighbourhood gives a countable neighbourhood basis in the space. -/
theorem LocallySecondCountableSpace.firstCountable [h : LocallySecondCountableSpace X] :
    FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨S, hs, hS⟩ := h.out x
  let y : S := ⟨x, mem_of_mem_nhds hs⟩
  have e : Filter.map ((↑) : S → X) (𝓝 y) = 𝓝 x :=
    (map_nhds_subtypeVal y).trans (nhdsWithin_eq_nhds.mpr hs)
  rw [← e]
  infer_instance

end TopologyByExample

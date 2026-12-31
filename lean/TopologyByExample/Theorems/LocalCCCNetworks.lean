/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BaireNetwork
public import TopologyByExample.Theorems.BasisMultiplicityBaire
public import TopologyByExample.Theorems.LocalPiBaseCriteria
public import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SmallNetworkBases

/-!
# Networks on neighbourhoods with the countable chain condition

Shrinking to open neighbourhoods preserves the Baire property and
semiregularity. Counting network and basis members on those subspaces
gives local separability or local second countability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [LocallyCCCSpace X]

/-- A σ-locally finite network in a locally ccc Baire space gives local separability. -/
theorem SigmaLocallyFiniteNetwork.locallySeparable [BaireSpace X]
    [SigmaLocallyFiniteNetwork X] : LocallySeparableSpace X := by
  constructor
  intro x
  obtain ⟨U, ho, hx, hc⟩ := LocallyCCCSpace.exists_open x
  have : BaireSpace U := ho.baireSpace
  have : WeaklyLindelofSpace U := WeaklyLindelofSpace.of_ccc hc
  have : SigmaLocallyFiniteNetwork U := SigmaLocallyFiniteNetwork.of_isInducing
    IsInducing.subtypeVal
  exact ⟨U, ho.mem_nhds hx, separable_of_weaklyLindelof_baire_network⟩

open BasisMultiplicity in
/-- Count each point-finite layer on an open ccc neighbourhood. -/
theorem HasSigmaPointFiniteBase.locallySecondCountable [BaireSpace X]
    (h : HasSigmaPointFiniteBase X) : LocallySecondCountableSpace X := by
  constructor
  intro x
  obtain ⟨U, ho, hx, hc⟩ := LocallyCCCSpace.exists_open x
  have : BaireSpace U := ho.baireSpace
  have hu : HasSigmaPointFiniteBase U :=
    sigmaPointFinite.mpr ((sigmaPointFinite.mp h).of_isInducing IsInducing.subtypeVal)
  exact ⟨U, ho.mem_nhds hx, hu.secondCountable hc⟩

/-- In semiregular first countable spaces a σ-locally finite k-network
gives countable bases on open ccc neighbourhoods. -/
theorem SigmaLocallyFiniteKNetwork.locallySecondCountable [SemiregularSpace X]
    [FirstCountableTopology X] [SigmaLocallyFiniteKNetwork X] :
    LocallySecondCountableSpace X := by
  constructor
  intro x
  obtain ⟨U, ho, hx, hc⟩ := LocallyCCCSpace.exists_open x
  have : WeaklyLindelofSpace U := WeaklyLindelofSpace.of_ccc hc
  have : SemiregularSpace U := SemiregularSpace.of_isOpenEmbedding
    ho.isOpenEmbedding_subtypeVal
  have : SigmaLocallyFiniteKNetwork U := SigmaLocallyFiniteKNetwork.of_isInducing
    IsInducing.subtypeVal
  exact ⟨U, ho.mem_nhds hx, SigmaLocallyFiniteKNetwork.secondCountable_of_semiregular⟩

end TopologyByExample

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.OpenProblems.Solutions.StronglyLocallyHomogeneousCdh
import TopologyByExample.OpenProblems.Solutions.Sweep29BSober
import TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges
import TopologyByExample.OpenProblems.Solutions.TbeOp5139
import TopologyByExample.OpenProblems.Solutions.TbeOp5145
import TopologyByExample.OpenProblems.Solutions.TbeOp5147
import TopologyByExample.OpenProblems.Solutions.TbeOp5591
import TopologyByExample.OpenProblems.Solutions.TbeOp5661

/-!
# Property implications from cardinal inequalities and open-problem solutions

The cardinal bounds are specialised to countability hypotheses. The remaining theorems
expose the general implications proved in the indicated solution modules, retaining the
original proofs and their authorship there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace Cardinal

namespace TopologyByExample.HarvestedImplications

open Cardinals OpenProblems.Solutions

variable {X : Type*} [TopologicalSpace X]

/-- A countable space has a base of cardinality at most the continuum. -/
theorem weightAtMostContinuum_of_countable [Countable X] : WeightAtMostContinuum X :=
  weight_le_continuum_iff.mp
    (weight_le_continuum_of_card_le_aleph0 (card_eq_aleph0_iff.mpr inferInstance).le)

/-- The Hajnal–Juhász inequality for first-countable ccc Hausdorff spaces. -/
theorem cardinal_le_continuum_of_ccc_firstCountable [T2Space X] [FirstCountableTopology X]
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : #X ≤ 𝔠 :=
  card_le_continuum_iff.mp
    (card_le_continuum_of_cellularity_le_aleph0_of_character_le_aleph0
      (cellularity_eq_aleph0_iff.mpr h).le (character_eq_aleph0_iff.mpr inferInstance).le)

/-- Strong local homogeneity suffices for countable dense homogeneity in complete metrics. -/
theorem cdh_of_completelyMetrizable_stronglyLocallyHomogeneous
    [IsCompletelyMetrizableSpace X] [StronglyLocallyHomogeneousSpace X] :
    CountableDenseHomogeneousSpace X :=
  StronglyLocallyHomogeneousCdh.countableDenseHomogeneous_of_stronglyLocallyHomogeneous

/-- A scattered T₁ space is sober. -/
theorem sober_of_t1_scattered [T1Space X] [ScatteredSpace X] : SoberSpace X :=
  Sweep29BSober.soberSpace_of_scatteredSpace

/-- Open homeomorphism orbits in a scattered space imply discreteness. -/
theorem discrete_of_scattered_openOrbits [ScatteredSpace X] [OpenOrbitsSpace X] :
    DiscreteTopology X :=
  TbeOp5591.discrete_of_scattered_open_orbits

/-- Components give a countable base under separability. -/
theorem secondCountable_of_locallyConnected_zeroDimensional_separable
    [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [SeparableSpace X] :
    SecondCountableTopology X :=
  Sweep30E2Wedges.secondCountableTopology_of_locallyConnected_zeroDimensional_separable

/-- Components give a countable base under the Lindelöf hypothesis. -/
theorem secondCountable_of_locallyConnected_zeroDimensional_lindelof
    [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] :
    SecondCountableTopology X :=
  Sweep30E2Wedges.secondCountableTopology_of_locallyConnected_zeroDimensional_lindelof

/-- A countable core-compact space carrying the Scott topology is second countable. -/
theorem secondCountable_of_countable_coreCompact_scott [Countable X] [CoreCompactSpace X]
    [ScottTopologySpace X] : SecondCountableTopology X :=
  TbeOp5139.secondCountableTopology_of_countable_of_coreCompact_of_scott

/-- Every first-countable Noetherian d-space is countable. -/
theorem countable_of_noetherian_dSpace_firstCountable [NoetherianSpace X] [DSpace X]
    [FirstCountableTopology X] : Countable X :=
  TbeOp5147.countable_of_noetherian_of_dSpace_of_firstCountable

/-- On a scattered T₁ P-space, the compact-open homeomorphism group is topological. -/
theorem compactOpenHomeoGroup_of_t1_pSpace_scattered [T1Space X] [PSpace X] [ScatteredSpace X] :
    CompactOpenHomeoGroup X :=
  TbeOp5661.compact_open

/-- Compact subsets of first-countable well-filtered coherent T₁ spaces are closed. -/
theorem kc_of_t1_wellFiltered_coherent_firstCountable [T1Space X] [WellFilteredSpace X]
    [CoherentSpace X] [FirstCountableTopology X] : KCSpace X :=
  TbeOp5145.kcSpace_of_t1_wellFiltered_coherent_firstCountable

end TopologyByExample.HarvestedImplications

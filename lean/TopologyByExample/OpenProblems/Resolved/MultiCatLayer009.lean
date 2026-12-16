/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

public import TopologyByExample.Theorems.FullyT4Pseudocompact

import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Topology.ContinuousMap.T0Sierpinski
import Mathlib.Topology.WithTopology
public import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.ForbiddenTriples.LocalChains
import TopologyByExample.ForbiddenTriples.Separation
import TopologyByExample.ForbiddenTriples.SeparationRadial
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard01
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ1
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.BiconnectedGroups.Submetrizable
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CountableUltrafilterGroup
import TopologyByExample.Spaces.OpenLongRayUpper
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.ClopenTransversalSeedPorts
import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.CuratedPruningPass2
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.NagataSmirnov
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.ParaDirected
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin014
public import TopologyByExample.Theorems.SparseTwin015
public import TopologyByExample.Theorems.SparseTwin016
public import TopologyByExample.Theorems.SparseTwin021
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin045
public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Theorems.SparseTwin048
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.SparseTwin061
public import TopologyByExample.Theorems.SparseTwin064
public import TopologyByExample.Theorems.SparseTwin070
public import TopologyByExample.Theorems.SparseTwin076
public import TopologyByExample.Theorems.SparseTwin077
public import TopologyByExample.Theorems.SparseTwin078
public import TopologyByExample.Theorems.SparseTwin083
public import TopologyByExample.Theorems.SparseTwin085
import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.ZeroSetCompactness

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer009`

DAG-level domain-clustered bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ExploitAudit/CuratedWitnessUltrafilterGroup.lean
section _Consolidated_001

/-!
# Curated frontier rows witnessed by a countable ultrafilter group

Each row below asks for a space with listed properties. The countable Boolean group of finitely
supported functions on the natural numbers, with the subgroups of elements supported in a member of
a free ultrafilter as a neighbourhood basis of the identity, has them: it is a countable Hausdorff
topological group, not discrete, with no injective convergent sequence; the remaining properties
follow by the library's implication theorems.

Found by the leaderboard-exploit audit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup

open TopologyByExample.OpenProblems.FrontierMined

@[nolint unusedArguments]
theorem derive10000Rule0 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
theorem derive10000Rule1 (X : Type u) [TopologicalSpace X] [SequentialSpace X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence
        h2
theorem derive10000Rule2 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance
theorem derive10000Rule3 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive10000 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Cardinal.mk X < Cardinal.continuum) ∧
    (¬(SequentialSpace X)) := by
  have h5 : Cardinal.mk X < Cardinal.continuum := (@derive10000Rule0 X t h1)
  have h6 : T1Space X := (@derive10000Rule3 X t h2)
  have h7 : ¬(AlexandrovDiscrete X) := (fun hx ↦ h4 (@derive10000Rule2 X t hx h6))
  have h8 : ¬(SequentialSpace X) := (fun hx ↦ h7 (@derive10000Rule1 X t hx h3))
  exact ⟨h0, h5, h8⟩

/-- TBE-OP-10000: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op10000 : Curated100Frontier10000 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive10000 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

theorem derive10419Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X]
    [TopologyByExample.CountablyTightSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn
theorem derive10419Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight
theorem derive10419Rule2 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.countable_hereditarilySeparable
theorem derive10419Rule3 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
theorem derive10419Rule4 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
        h2
theorem derive10419Rule5 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive10419 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (¬(TopologyByExample.HasNontrivialConvergentSequence X)) ∧
    (¬(TopologyByExample.RadialSpace X)) := by
  have h5 : TopologyByExample.HereditarilySeparableSpace X := (@derive10419Rule2 X t h1)
  have h6 : TopologyByExample.CountablyTightSpace X := (@derive10419Rule1 X t h5)
  have h7 : T1Space X := (@derive10419Rule5 X t h2)
  have h8 : TopologyByExample.SequentiallyDiscreteSpace X := (@derive10419Rule4 X t h7 h3)
  have h9 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h4 (@derive10419Rule3 X t h8 hx))
  have h10 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h9 (@derive10419Rule0 X t hx h6))
  exact ⟨h0, h3, h10⟩

/-- TBE-OP-10419: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op10419 : Curated100Frontier10419 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive10419 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

theorem derive10814Rule0 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
        h2
theorem derive10814Rule1 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive10814Rule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X]
    [TopologyByExample.CountablyTightSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn
theorem derive10814Rule3 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight
theorem derive10814Rule4 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.countable_hereditarilySeparable
theorem derive10814Rule5 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
theorem derive10814 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (TopologyByExample.SequentiallyDiscreteSpace X) ∧
    (¬(TopologyByExample.RadialSpace X)) := by
  have h5 : T1Space X := (@derive10814Rule1 X t h2)
  have h6 : TopologyByExample.SequentiallyDiscreteSpace X := (@derive10814Rule0 X t h5 h3)
  have h7 : TopologyByExample.HereditarilySeparableSpace X := (@derive10814Rule4 X t h1)
  have h8 : TopologyByExample.CountablyTightSpace X := (@derive10814Rule3 X t h7)
  have h9 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h4 (@derive10814Rule5 X t h6 hx))
  have h10 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h9 (@derive10814Rule2 X t hx h8))
  exact ⟨h0, h6, h10⟩

/-- TBE-OP-10814: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op10814 : Curated100Frontier10814 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive10814 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

theorem derive11086Rule0 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
        h2
theorem derive11086Rule1 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive11086Rule2 (X : Type u) [TopologicalSpace X] [Countable X] (h2 : ¬(DiscreteTopology
    X)) :
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) :=
    TopologyByExample.HomeoGroups.countable_not_discrete_not_cdh h2
theorem derive11086 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (TopologyByExample.SequentiallyDiscreteSpace X) ∧
    (¬(TopologyByExample.CountableDenseHomogeneousSpace X)) := by
  have h5 : T1Space X := (@derive11086Rule1 X t h2)
  have h6 : TopologyByExample.SequentiallyDiscreteSpace X := (@derive11086Rule0 X t h5 h3)
  have h7 : ¬(TopologyByExample.CountableDenseHomogeneousSpace X) := (@derive11086Rule2 X t h1 h4)
  exact ⟨h0, h6, h7⟩

/-- TBE-OP-11086: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op11086 : Curated100Frontier11086 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive11086 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

@[nolint unusedArguments]
theorem derive8338Rule0 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
theorem derive8338Rule1 (X : Type u) [TopologicalSpace X] [RegularSpace X]
    [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.pseudoMetrizableSpace_of_sigmaLocallyFiniteBase
theorem derive8338Rule2 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8338Rule3 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegularSpace_of_admitsGroup
theorem derive8338Rule4 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace
    X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.of_pseudoMetrizable
theorem derive8338Rule5 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.firstCountable
theorem derive8338Rule6 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov h2
theorem derive8338Rule7 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance
theorem derive8338Rule8 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8338 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Cardinal.mk X < Cardinal.continuum) ∧
    (¬(TopologyByExample.SigmaLocallyFiniteBase X)) := by
  have h5 : Cardinal.mk X < Cardinal.continuum := (@derive8338Rule0 X t h1)
  have h6 : CompletelyRegularSpace X := (@derive8338Rule3 X t h0)
  have h7 : RegularSpace X := (@derive8338Rule2 X t h6)
  have h8 : T1Space X := (@derive8338Rule8 X t h2)
  have h9 : ¬(AlexandrovDiscrete X) := (fun hx ↦ h4 (@derive8338Rule7 X t hx h8))
  have h10 : ¬(FirstCountableTopology X) := (fun hx ↦ h9 (@derive8338Rule6 X t hx h3))
  have h11 : ¬(TopologyByExample.LocallyPseudoMetrizableSpace X) := (fun hx ↦ h10 (@derive8338Rule5
      X t hx))
  have h12 : ¬(TopologicalSpace.PseudoMetrizableSpace X) := (fun hx ↦ h11 (@derive8338Rule4 X t hx))
  have h13 : ¬(TopologyByExample.SigmaLocallyFiniteBase X) := (fun hx ↦ h12 (@derive8338Rule1 X t
      h7 hx))
  exact ⟨h0, h5, h13⟩

/-- TBE-OP-8338: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op8338 : Curated100Frontier8338 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive8338 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

@[nolint unusedArguments]
theorem derive8511Rule0 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
theorem derive8511Rule1 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X]
    [SecondCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
theorem derive8511Rule2 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8511Rule3 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegularSpace_of_admitsGroup
theorem derive8511Rule4 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    FirstCountableTopology X :=
    inferInstance
theorem derive8511Rule5 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov h2
theorem derive8511Rule6 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance
theorem derive8511Rule7 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8511 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Cardinal.mk X < Cardinal.continuum) ∧
    (¬(SecondCountableTopology X)) := by
  have h5 : Cardinal.mk X < Cardinal.continuum := (@derive8511Rule0 X t h1)
  have h6 : CompletelyRegularSpace X := (@derive8511Rule3 X t h0)
  have h7 : RegularSpace X := (@derive8511Rule2 X t h6)
  have h8 : T1Space X := (@derive8511Rule7 X t h2)
  have h9 : ¬(AlexandrovDiscrete X) := (fun hx ↦ h4 (@derive8511Rule6 X t hx h8))
  have h10 : ¬(FirstCountableTopology X) := (fun hx ↦ h9 (@derive8511Rule5 X t hx h3))
  have h11 : ¬(TopologicalSpace.MetrizableSpace X) := (fun hx ↦ h10 (@derive8511Rule4 X t hx))
  have h12 : ¬(SecondCountableTopology X) := (fun hx ↦ h11 (@derive8511Rule1 X t h7 h2 hx))
  exact ⟨h0, h5, h12⟩

/-- TBE-OP-8511: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op8511 : Curated100Frontier8511 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive8511 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

@[nolint unusedArguments]
theorem derive9048Rule0 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
theorem derive9048Rule1 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov h2
theorem derive9048Rule2 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance
theorem derive9048Rule3 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9048 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Cardinal.mk X < Cardinal.continuum) ∧
    (¬(FirstCountableTopology X)) := by
  have h5 : Cardinal.mk X < Cardinal.continuum := (@derive9048Rule0 X t h1)
  have h6 : T1Space X := (@derive9048Rule3 X t h2)
  have h7 : ¬(AlexandrovDiscrete X) := (fun hx ↦ h4 (@derive9048Rule2 X t hx h6))
  have h8 : ¬(FirstCountableTopology X) := (fun hx ↦ h7 (@derive9048Rule1 X t hx h3))
  exact ⟨h0, h5, h8⟩

/-- TBE-OP-9048: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op9048 : Curated100Frontier9048 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive9048 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

theorem derive9051Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
theorem derive9051Rule1 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
        h2
theorem derive9051Rule2 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9051 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Countable X) ∧
    (¬(FrechetUrysohnSpace X)) := by
  have h5 : T1Space X := (@derive9051Rule2 X t h2)
  have h6 : TopologyByExample.SequentiallyDiscreteSpace X := (@derive9051Rule1 X t h5 h3)
  have h7 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h4 (@derive9051Rule0 X t h6 hx))
  exact ⟨h0, h1, h7⟩

/-- TBE-OP-9051: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op9051 : Curated100Frontier9051 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive9051 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

theorem derive9219Rule0 (X : Type u) [TopologicalSpace X] [SequentialSpace X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence
        h2
theorem derive9219Rule1 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance
theorem derive9219Rule2 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9219 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Countable X) ∧
    (¬(SequentialSpace X)) := by
  have h5 : T1Space X := (@derive9219Rule2 X t h2)
  have h6 : ¬(AlexandrovDiscrete X) := (fun hx ↦ h4 (@derive9219Rule1 X t hx h5))
  have h7 : ¬(SequentialSpace X) := (fun hx ↦ h6 (@derive9219Rule0 X t hx h3))
  exact ⟨h0, h1, h7⟩

/-- TBE-OP-9219: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op9219 : Curated100Frontier9219 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive9219 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

@[nolint unusedArguments]
theorem derive9361Rule0 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
theorem derive9361Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
theorem derive9361Rule2 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
        h2
theorem derive9361Rule3 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9361 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Cardinal.mk X < Cardinal.continuum) ∧
    (¬(FrechetUrysohnSpace X)) := by
  have h5 : Cardinal.mk X < Cardinal.continuum := (@derive9361Rule0 X t h1)
  have h6 : T1Space X := (@derive9361Rule3 X t h2)
  have h7 : TopologyByExample.SequentiallyDiscreteSpace X := (@derive9361Rule2 X t h6 h3)
  have h8 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h4 (@derive9361Rule1 X t h7 hx))
  exact ⟨h0, h5, h8⟩

/-- TBE-OP-9361: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op9361 : Curated100Frontier9361 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive9361 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

theorem derive9364Rule0 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov h2
theorem derive9364Rule1 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance
theorem derive9364Rule2 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9364 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Countable X) ∧
    (¬(FirstCountableTopology X)) := by
  have h5 : T1Space X := (@derive9364Rule2 X t h2)
  have h6 : ¬(AlexandrovDiscrete X) := (fun hx ↦ h4 (@derive9364Rule1 X t hx h5))
  have h7 : ¬(FirstCountableTopology X) := (fun hx ↦ h6 (@derive9364Rule0 X t hx h3))
  exact ⟨h0, h1, h7⟩

/-- TBE-OP-9364: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op9364 : Curated100Frontier9364 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive9364 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

@[nolint unusedArguments]
theorem derive9670Rule0 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
theorem derive9670Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X]
    [TopologyByExample.CountablyTightSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn
theorem derive9670Rule2 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight
theorem derive9670Rule3 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.countable_hereditarilySeparable
theorem derive9670Rule4 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
theorem derive9670Rule5 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
        h2
theorem derive9670Rule6 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9670 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Cardinal.mk X < Cardinal.continuum) ∧
    (¬(TopologyByExample.RadialSpace X)) := by
  have h5 : Cardinal.mk X < Cardinal.continuum := (@derive9670Rule0 X t h1)
  have h6 : TopologyByExample.HereditarilySeparableSpace X := (@derive9670Rule3 X t h1)
  have h7 : TopologyByExample.CountablyTightSpace X := (@derive9670Rule2 X t h6)
  have h8 : T1Space X := (@derive9670Rule6 X t h2)
  have h9 : TopologyByExample.SequentiallyDiscreteSpace X := (@derive9670Rule5 X t h8 h3)
  have h10 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h4 (@derive9670Rule4 X t h9 hx))
  have h11 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h10 (@derive9670Rule1 X t hx h7))
  exact ⟨h0, h5, h11⟩

/-- TBE-OP-9670: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op9670 : Curated100Frontier9670 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive9670 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup

end

end _Consolidated_001

-- Source: ForbiddenTriples.lean
section _Consolidated_002

/-!
# Catalogue consequences of the forbidden triples

A convergence test gives a radiality obstruction and a sequentiality theorem.
The contraction of a space with linearly ordered opens applies to the right order
topology on the integers. The open long ray with upper sets as opens gives
a nonseparable homogeneous example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TripleConsequences

open FrontierMined ForbiddenTriples TopologicalSpace

/-- The biconnected group cannot be radial since it is submetrizable and not sequential. -/
theorem op7343 : Curated100Frontier7343 := by
  refine ⟨BiconnectedGroups.Example, inferInstance, inferInstance, inferInstance, fun hr ↦ ?_⟩
  apply r5_1 BiconnectedGroups.Example RadialMore.pseudo_radial
    (gdeltaPoints_of_gdeltaDiagonal gdeltaDiagonal_of_submetrizable)
  intro hs
  exact BiconnectedGroups.not_countablyTight_example CompactHausdorff.sequential_countablyTight

/-- A linearly orderable submetrizable space is sequential. -/
theorem op8860 : ¬ Curated100Frontier8860 := by
  rintro ⟨X, t, ho, hsub, hn⟩
  have : RadialSpace X := CompactHausdorff.linearlyOrderable_radial ho
  exact r5_1 X RadialMore.pseudo_radial
    (gdeltaPoints_of_gdeltaDiagonal gdeltaDiagonal_of_submetrizable) hn

/-- The topology of an Alexandrov topological group comes from a partition. -/
theorem op9483 : ¬ Curated100Frontier9483 := by
  rintro ⟨X, t, hg, ha, hn⟩
  have : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  have : R0Space X := r0Space_of_regularSpace
  have : PartitionTopologySpace X := PartitionTopologySpace.of_alexandrov_r0
  exact f11_2 X PartitionTopologySpace.pseudoMetrizable hn

section Integers

local notation "Z" => RightOrderIntegers

attribute [local instance] RightOrderIntegers.preirreducibleSpace
  RightOrderIntegers.ultraconnectedSpace RightOrderIntegers.uniquelyHomogeneous
  MediumCluster1MainClosures.RightOrderIntegers.completelyNormalSpace
  MediumCluster1MainClosures.RightOrderIntegers.secondCountableTopology

private theorem homogeneous : HomogeneousSpace Z :=
  HomeoGroups.uniquelyHomogeneous_homogeneous

private theorem contract : ContractibleSpace Z := by
  by_contra hn
  exact a8_1 Z hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace
    (not_isEmpty_iff.mpr inferInstance) hn

private theorem simple : SimplyConnectedSpace Z := by
  have := contract
  exact CWComplexes.contractible_simplyConnected

private theorem notMeta : ¬ MetacompactSpace Z := by
  intro h
  exact RightOrderIntegers.not_compact compactSpace_of_ultraconnectedSpace_of_metacompactSpace

private theorem notCountMeta : ¬ CountablyMetacompactSpace Z := by
  intro h
  exact notMeta metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace

private theorem notPara : ¬ ParacompactSpace Z := by
  intro h
  exact RightOrderIntegers.not_compact compactSpace_of_paracompact_hyperconnected

private theorem notCountPara : ¬ CountablyParacompactSpace Z := by
  intro h
  exact notPara paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace

/-- The right order topology is contractible and homogeneous but not paracompact. -/
theorem op9519 : Curated100Frontier9519 :=
  ⟨Z, inferInstance, contract, homogeneous, notPara⟩

/-- Homogeneity and simple connectedness need not give countable paracompactness. -/
theorem op9817 : Curated100Frontier9817 :=
  ⟨Z, inferInstance, homogeneous, simple, notCountPara⟩

/-- Contractibility and homogeneity need not give countable metacompactness. -/
theorem op9847 : Curated100Frontier9847 :=
  ⟨Z, inferInstance, contract, homogeneous, notCountMeta⟩

/-- Contractibility and homogeneity need not give countable paracompactness. -/
theorem op10077 : Curated100Frontier10077 :=
  ⟨Z, inferInstance, contract, homogeneous, notCountPara⟩

/-- Contractibility and homogeneity need not give metacompactness. -/
theorem op10306 : Curated100Frontier10306 :=
  ⟨Z, inferInstance, contract, homogeneous, notMeta⟩

/-- Homogeneity and simple connectedness need not give countable metacompactness. -/
theorem op10382 : Curated100Frontier10382 :=
  ⟨Z, inferInstance, homogeneous, simple, notCountMeta⟩

end Integers

private theorem longUltra : UltraconnectedSpace OpenLongRayUpper := by
  have : HereditarilyConnectedSpace OpenLongRayUpper :=
    ClosedRayTopologies.hereditarilyConnectedSpace
  exact HereditarilyConnectedSpace.ultraconnectedSpace

private theorem longLarge : ¬ SeparableSpace OpenLongRayUpper :=
  ClosedRayTopologies.not_separableSpace (fun _ hs ↦ OpenLongRay.bddAbove_of_countable hs)

/-- The upper topology on the open long ray is not hereditarily separable. -/
theorem op10471 : Curated100Frontier10471 := by
  refine ⟨OpenLongRayUpper, inferInstance, OpenLongRayUpper.homogeneous, longUltra, fun h ↦ ?_⟩
  exact longLarge CompactHausdorff.hereditarilySeparable_separable

/-- The upper topology on the open long ray is homogeneous, ultraconnected and nonseparable. -/
theorem op10856 : Curated100Frontier10856 :=
  ⟨OpenLongRayUpper, inferInstance, OpenLongRayUpper.homogeneous, longUltra, longLarge⟩

end TopologyByExample.OpenProblems.Solutions.TripleConsequences

end

end _Consolidated_002

-- Source: Levels.lean
section _Consolidated_003

/-!
# Homogeneous spaces from integer levels

Take integer levels, each with countably many incomparable points, and
put each point below all points on higher levels. Translations act
transitively. A continuous map raises each point above both itself and a
fixed level, giving a contraction by specialization. The absence of a
lowest level obstructs point-finite refinements. Distinct points at level
zero have infinitely many minimal common upper bounds at level one.

Large powers remain homogeneous and ultraconnected and contain the
corresponding powers of Sierpiński space, hence also a copy of βℕ.
As a second construction, put the upper-set topology on integer sequences
ordered pointwise. Diagonalization excludes both a countable dense set
and a countable subcover of the cover by all principal opens.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Levels

open FrontierMined Topology.IsUpperSet

private structure Level where
  h : ℤ
  label : ℤ

private instance : PartialOrder Level where
  le x y := x.h < y.h ∨ x = y
  le_refl _ := Or.inr rfl
  le_trans x y z h k := by
    rcases h with h | rfl
    · rcases k with k | rfl
      · exact Or.inl (h.trans k)
      · exact Or.inl h
    · exact k
  le_antisymm x y h k := by
    rcases h with h | h
    · exact k.elim (fun k ↦ (h.asymm k).elim) Eq.symm
    · exact h

private instance : TopologicalSpace Level := Topology.upperSet _
private instance : Topology.IsUpperSet Level := ⟨rfl⟩

private theorem above {x y : Level} (h : x.h < y.h) : x ≤ y := Or.inl h

private theorem cont {f : Level → Level} (hf : Monotone f) : Continuous f :=
  continuous_def.mpr fun _ ho ↦ isOpen_iff_isUpperSet.mpr
    fun _ _ h hx ↦ isOpen_iff_isUpperSet.mp ho (hf h) hx

private def shift (m n : ℤ) (x : Level) : Level := ⟨x.h + m, x.label + n⟩

private theorem shift_cont (m n : ℤ) : Continuous (shift m n) := by
  apply cont
  intro x y h
  rcases h with h | rfl
  · exact above (add_lt_add_left h _)
  · exact le_rfl

private instance : HomogeneousSpace Level where
  out x y := by
    refine ⟨{
      toFun := shift (y.h - x.h) (y.label - x.label)
      invFun := shift (x.h - y.h) (x.label - y.label)
      left_inv := ?_
      right_inv := ?_
      continuous_toFun := shift_cont _ _
      continuous_invFun := shift_cont _ _ }, ?_⟩
    · rintro ⟨a, b⟩
      simp only [shift, Level.mk.injEq]
      omega
    · rintro ⟨a, b⟩
      simp only [shift, Level.mk.injEq]
      omega
    · change shift _ _ x = _
      cases y
      simp [shift]

private instance : ContractibleSpace Level := by
  let u (x : Level) : Level := ⟨max x.h 0 + 1, 0⟩
  have hu : Continuous u := by
    apply cont
    intro x y h
    rcases h with h | rfl
    · rcases (max_le_max_right 0 h.le).eq_or_lt with he | hl
      · right
        simp [u, he]
      · exact above (by dsimp [u]; omega)
    · exact le_rfl
  let f : C(Level, Level) := ⟨u, hu⟩
  refine (contractible_iff_id_nullhomotopic Level).mpr ⟨⟨0, 0⟩, ?_⟩
  apply ContinuousMap.Homotopic.trans (g := f)
  · symm
    exact SpecializationContractions.homotopic_of_specializes fun x ↦
      specializes_iff_le.mpr (above (show x.h < max x.h 0 + 1 by omega))
  · exact SpecializationContractions.homotopic_of_specializes fun x ↦
      specializes_iff_le.mpr (above (show 0 < max x.h 0 + 1 by omega))

private theorem cone_open (x : Level) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem cone_compact (x : Level) : IsCompact (Ici x) := by
  classical
  refine isCompact_iff_finite_subcover.2 fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc self_mem_Ici)
  exact ⟨{i}, fun _ h ↦ mem_iUnion₂.mpr
    ⟨i, Finset.mem_singleton_self _, isOpen_iff_isUpperSet.mp (ho i) h hi⟩⟩

private theorem incoherent : ¬CoherentSpace Level := by
  intro h
  have hk := h.isCompact_inter _ _ (cone_compact ⟨0, 0⟩) (IsOpen.isSaturated (cone_open _))
    (cone_compact ⟨0, 1⟩) (IsOpen.isSaturated (cone_open _))
  let U (i : ℤ) := Ici (⟨1, i⟩ : Level)
  have hc : Ici (⟨0, 0⟩ : Level) ∩ Ici ⟨0, 1⟩ ⊆ ⋃ i, U i := by
    rintro ⟨a, b⟩ ⟨h₀, h₁⟩
    refine mem_iUnion.mpr ⟨b, ?_⟩
    change (0 : ℤ) < a ∨ Level.mk 0 0 = Level.mk a b at h₀
    change (0 : ℤ) < a ∨ Level.mk 0 1 = Level.mk a b at h₁
    change (1 : ℤ) < a ∨ Level.mk 1 b = Level.mk a b
    simp [Level.mk.injEq] at h₀ h₁ ⊢
    omega
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U (fun _ ↦ cone_open _) hc
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset s
  obtain ⟨j, hj, hji⟩ := mem_iUnion₂.mp (hs (show Level.mk 1 i ∈ _ from
    ⟨above zero_lt_one, above zero_lt_one⟩))
  rcases hji with hji | hji
  · exact lt_irrefl 1 hji
  · exact hi ((show j = i from congrArg Level.label hji) ▸ hj)

private theorem not_countablyMeta : ¬CountablyMetacompactSpace Level := by
  intro h
  let U (i : ℤ) := Ici (⟨i, 0⟩ : Level)
  have ho : ∀ u ∈ range U, IsOpen u := by rintro _ ⟨i, rfl⟩; exact cone_open _
  have hc : ⋃₀ range U = Set.univ := by
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x.h - 1, above (sub_one_lt _)⟩
  obtain ⟨V, hv, he, hf, hr⟩ := h.pointFinite_refinement _ (countable_range _) ho hc
  have hchoose (v : V) : ∃ i : ℤ, v.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hs⟩ := hr _ v.property
    exact ⟨i, hs⟩
  choose g hg using hchoose
  obtain ⟨m, hm⟩ := ((hf ⟨0, 0⟩).image g).bddBelow
  let x := Level.mk (min m 0 - 1) 0
  obtain ⟨v, hv', hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ V by rw [he]; trivial)
  have h₀ : Level.mk 0 0 ∈ v := isOpen_iff_isUpperSet.mp (hv _ hv')
    (above (show min m 0 - 1 < 0 by omega)) hx
  have h₁ : m ≤ g ⟨v, hv'⟩ := hm (mem_image_of_mem g h₀)
  have h₂ : g ⟨v, hv'⟩ < min m 0 - 1 ∨ Level.mk (g ⟨v, hv'⟩) 0 = x := hg ⟨v, hv'⟩ hx
  simp only [x, Level.mk.injEq] at h₂
  omega

private theorem not_meta : ¬MetacompactSpace Level := fun _ ↦ not_countablyMeta inferInstance
private theorem not_countablyPara : ¬CountablyParacompactSpace Level :=
  fun _ ↦ not_countablyMeta inferInstance
private theorem not_para : ¬ParacompactSpace Level := fun _ ↦ not_meta inferInstance

private abbrev Index := Opens (Ultrafilter ℕ)
private abbrev Y := Index → Level

private instance : HomogeneousSpace Y where
  out x y := by
    choose e he using fun i ↦ HomogeneousSpace.out (x i) (y i)
    exact ⟨Homeomorph.piCongrRight e, funext he⟩

private instance : UltraconnectedSpace Y := by
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦
    ⟨fun i ↦ ⟨min (x i).h (y i).h - 1, 0⟩, ?_, ?_⟩
  · exact specializes_pi.mpr fun i ↦ specializes_iff_le.mpr
      (above (show min (x i).h (y i).h - 1 < (x i).h by omega))
  · exact specializes_pi.mpr fun i ↦ specializes_iff_le.mpr
      (above (show min (x i).h (y i).h - 1 < (y i).h by omega))

private instance : PreirreducibleSpace Y where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    let z : Y := fun i ↦ ⟨max (x i).h (y i).h + 1, 0⟩
    have hxz : z ⤳ x := specializes_pi.mpr fun i ↦ specializes_iff_le.mpr
      (above (show (x i).h < max (x i).h (y i).h + 1 by omega))
    have hyz : z ⤳ y := specializes_pi.mpr fun i ↦ specializes_iff_le.mpr
      (above (show (y i).h < max (x i).h (y i).h + 1 by omega))
    exact ⟨z, trivial, hxz.mem_open hu hx, hyz.mem_open hv hy⟩

private instance : ContainsBetaNat Y := by
  classical
  let f (p : Prop) : Level := if p then ⟨1, 0⟩ else ⟨0, 0⟩
  let g (x : Level) : Prop := Level.mk 1 0 ≤ x
  have hi : Function.LeftInverse g f := by
    intro p
    apply propext
    by_cases hp : p
    · simp [g, f, hp]
    · refine iff_of_false ?_ hp
      unfold g f
      rw [ite_eq_right hp]
      rintro (h | h)
      · exact (by decide : ¬ (1 : ℤ) < 0) h
      · exact one_ne_zero (congrArg Level.h h : (1 : ℤ) = 0)
  have hg : Continuous g := continuous_Prop.mpr (cone_open _)
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro U ho
    by_cases h : Level.mk 0 0 ∈ U
    · have he : f ⁻¹' U = univ := eq_univ_of_forall fun p ↦
        isOpen_iff_isUpperSet.mp ho (show Level.mk 0 0 ≤ f p by
          unfold f
          split
          · exact above zero_lt_one
          · exact le_rfl) h
      rw [he]
      exact isOpen_univ
    by_cases k : Level.mk 1 0 ∈ U
    · have he : f ⁻¹' U = {True} := by ext p; by_cases hp : p <;> simp [f, hp, h, k]
      rw [he]
      exact isOpen_singleton_true
    · have he : f ⁻¹' U = ∅ := by ext p; by_cases hp : p <;> simp [f, hp, h, k]
      rw [he]
      exact isOpen_empty
  exact ⟨⟨_, (IsEmbedding.piMap fun _ : Index ↦ hi.isEmbedding hg hf).comp
    (productOfMemOpens_isEmbedding (Ultrafilter ℕ))⟩⟩

private theorem not_tight : ¬CountablyTightSpace Y :=
  CompactHausdorff.containsBetaNat_not_countablyTight

private theorem not_radial : ¬RadialSpace Y := containsBetaNat_not_radialSpace

private theorem not_seq : ¬SequentialSpace Y :=
  fun _ ↦ not_tight CompactHausdorff.sequential_countablyTight

private theorem not_frechet : ¬FrechetUrysohnSpace Y := fun _ ↦ not_seq inferInstance
private theorem not_first : ¬FirstCountableTopology Y := fun _ ↦ not_seq inferInstance

private theorem not_weak : ¬WeaklyLocallyCompactSpace Y := by
  classical
  intro h
  let x : Y := fun _ ↦ ⟨0, 0⟩
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp hx
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp ho _ hx
  let j (n : ℕ) : Index := ⟨{pure n}ᶜ, isClosed_singleton.isOpen_compl⟩
  have hi : Function.Injective j := by
    intro a b e
    have h' : ({pure a}ᶜ : Set (Ultrafilter ℕ)) = {pure b}ᶜ := congrArg SetLike.coe e
    exact Ultrafilter.pure_injective (singleton_injective (compl_injective h'))
  have : Infinite Index := Infinite.of_injective j hi
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset s
  have he : (fun y : Y ↦ y i) '' K = univ := by
    refine eq_univ_of_forall fun a ↦ ⟨Function.update x i a, hU (hs ?_), Function.update_self ..⟩
    intro k hk
    rw [Function.update_of_ne (show k ≠ i from fun e ↦ hi (e ▸ hk))]
    exact (hu k hk).2
  have hk' := hk.image (continuous_apply i)
  rw [he] at hk'
  have : CompactSpace Level := ⟨hk'⟩
  exact not_para inferInstance

private theorem meagre : IsMeagre (univ : Set Y) := by
  let U (n : ℤ) := {x : Y | (x ⊥).h ≤ n}
  have hc (n : ℤ) : IsClosed (U n) := by
    have h : IsOpen {x : Level | n < x.h} := by
      refine isOpen_iff_isUpperSet.mpr ?_
      rintro x y (h | rfl) hx
      · exact lt_trans hx h
      · exact hx
    simpa [U, Set.preimage, Set.compl_ofPred] using
      (h.preimage (continuous_apply (A := fun _ : Index ↦ Level) ⊥)).isClosed_compl
  have hu (n : ℤ) : IsNowhereDense (U n) := by
    rw [IsNowhereDense, (hc n).closure_eq, eq_empty_iff_forall_notMem]
    intro x hx
    let y : Y := fun i ↦ ⟨max (x i).h n + 1, 0⟩
    have hy : y ⤳ x := specializes_pi.mpr fun i ↦ specializes_iff_le.mpr
      (above (show (x i).h < max (x i).h n + 1 by omega))
    have : max (x ⊥).h n + 1 ≤ n := (show y ∈ U n from
      interior_subset (hy.mem_open isOpen_interior hx))
    omega
  exact (isMeagre_iUnion fun n ↦ (hu n).isMeagre).mono
    fun x _ ↦ mem_iUnion.mpr ⟨(x ⊥).h, le_refl (x ⊥).h⟩

private structure Stair where
  seq : ℕ → ℤ

private instance : PartialOrder Stair :=
  PartialOrder.lift Stair.seq (by rintro ⟨a⟩ ⟨b⟩ h; exact congrArg Stair.mk h)

private instance : TopologicalSpace Stair := Topology.upperSet _
private instance : Topology.IsUpperSet Stair := ⟨rfl⟩

private instance : UltraconnectedSpace Stair :=
  ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦
    ⟨⟨x.seq ⊓ y.seq⟩, specializes_iff_le.mpr (show x.seq ⊓ y.seq ≤ x.seq from inf_le_left),
      specializes_iff_le.mpr (show x.seq ⊓ y.seq ≤ y.seq from inf_le_right)⟩

private def translate (s : ℕ → ℤ) (x : Stair) : Stair := ⟨x.seq + s⟩

private theorem translate_cont (s : ℕ → ℤ) : Continuous (translate s) :=
  continuous_def.mpr fun _ ho ↦ isOpen_iff_isUpperSet.mpr
    fun x y h hx ↦ isOpen_iff_isUpperSet.mp ho
      (show translate s x ≤ translate s y from add_le_add_left (show x.seq ≤ y.seq from h) s) hx

private instance : HomogeneousSpace Stair where
  out x y := by
    refine ⟨{
      toFun := translate (y.seq - x.seq)
      invFun := translate (x.seq - y.seq)
      left_inv := ?_
      right_inv := ?_
      continuous_toFun := translate_cont _
      continuous_invFun := translate_cont _ }, ?_⟩
    · rintro ⟨a⟩
      simp [translate, add_assoc]
    · rintro ⟨a⟩
      simp [translate, add_assoc]
    · change translate _ _ = _
      cases y
      simp [translate]

private theorem stair_open (x : Stair) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem not_lindelof : ¬LindelofSpace Stair := by
  intro h
  have hc : (univ : Set Stair) ⊆ ⋃ x, Ici x := fun x _ ↦ mem_iUnion.mpr ⟨x, self_mem_Ici⟩
  obtain ⟨s, hs, hcover⟩ := h.isLindelof_univ.elim_countable_subcover Ici stair_open hc
  obtain ⟨a, ha, _⟩ := mem_iUnion₂.mp (hcover (mem_univ ⟨0⟩))
  obtain ⟨f, rfl⟩ := hs.exists_eq_range ⟨a, ha⟩
  let y := Stair.mk fun n ↦ (f n).seq n - 1
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := mem_iUnion₂.mp (hcover (mem_univ y))
  exact (sub_one_lt ((f n).seq n)).not_ge (hn n)

private theorem not_separable : ¬SeparableSpace Stair := by
  rintro ⟨s, hs, hd⟩
  have : Nonempty Stair := ⟨⟨0⟩⟩
  obtain ⟨f, rfl⟩ := hs.exists_eq_range hd.nonempty
  let y := Stair.mk fun n ↦ (f n).seq n + 1
  obtain ⟨_, hn, n, rfl⟩ := hd.inter_open_nonempty _ (stair_open y) nonempty_Ici
  exact (lt_add_one ((f n).seq n)).not_ge (hn n)

public section

/-- TBE-OP-7311. Contains $βℕ$, ultraconnected, not weakly locally compact. -/
theorem op7311 : Curated100Frontier7311 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-8317. Contains $βℕ$, homogeneous, ultraconnected. -/
theorem op8317 : Curated100Frontier8317 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-8700. Contains $βℕ$, extremally disconnected and meagre. -/
theorem op8700 : Curated100Frontier8700 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, fun h ↦ h meagre⟩

/-- TBE-OP-9016. Contains $βℕ$, homogeneous, hyperconnected. -/
theorem op9016 : Curated100Frontier9016 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-9519. Contractible, homogeneous, not paracompact. -/
theorem op9519 : Curated100Frontier9519 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_para⟩

/-- TBE-OP-9817. Homogeneous, simply connected, not countably paracompact. -/
theorem op9817 : Curated100Frontier9817 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_countablyPara⟩

/-- TBE-OP-9847. Contractible, homogeneous, not countably metacompact. -/
theorem op9847 : Curated100Frontier9847 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_countablyMeta⟩

/-- TBE-OP-10043. Homogeneous, ultraconnected, not countably tight. -/
theorem op10043 : Curated100Frontier10043 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10047. Homogeneous, ultraconnected, not Fréchet–Urysohn. -/
theorem op10047 : Curated100Frontier10047 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_frechet⟩

/-- TBE-OP-10077. Contractible, homogeneous, not countably paracompact. -/
theorem op10077 : Curated100Frontier10077 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_countablyPara⟩

/-- TBE-OP-10256. Homogeneous, ultraconnected, not first countable. -/
theorem op10256 : Curated100Frontier10256 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_first⟩

/-- TBE-OP-10306. Contractible, homogeneous, not metacompact. -/
theorem op10306 : Curated100Frontier10306 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_meta⟩

/-- TBE-OP-10382. Homogeneous, simply connected, not countably metacompact. -/
theorem op10382 : Curated100Frontier10382 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_countablyMeta⟩

/-- TBE-OP-10390. Homogeneous, ultraconnected, not hereditarily Lindelöf. -/
theorem op10390 : Curated100Frontier10390 :=
  ⟨Stair, inferInstance, inferInstance, inferInstance, fun _ ↦ not_lindelof inferInstance⟩

/-- TBE-OP-10471. Homogeneous, ultraconnected, not hereditarily separable. -/
theorem op10471 : Curated100Frontier10471 :=
  ⟨Stair, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_separable CompactHausdorff.hereditarilySeparable_separable⟩

/-- TBE-OP-10485. Homogeneous, ultraconnected, not sequential. -/
theorem op10485 : Curated100Frontier10485 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-10600. Homogeneous, ultraconnected, not Lindelöf. -/
theorem op10600 : Curated100Frontier10600 :=
  ⟨Stair, inferInstance, inferInstance, inferInstance, not_lindelof⟩

/-- TBE-OP-10665. Contains $βℕ$, homogeneous, strongly connected. -/
theorem op10665 : Curated100Frontier10665 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10676. Homogeneous, ultraconnected, not radial. -/
theorem op10676 : Curated100Frontier10676 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10741. Contains $βℕ$, extremally disconnected, homogeneous. -/
theorem op10741 : Curated100Frontier10741 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10856. Homogeneous, ultraconnected, not separable. -/
theorem op10856 : Curated100Frontier10856 :=
  ⟨Stair, inferInstance, inferInstance, inferInstance, not_separable⟩

/-- TBE-OP-11031. Contractible, homogeneous, not coherent. -/
theorem op11031 : Curated100Frontier11031 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-11036. Homogeneous, simply connected, not coherent. -/
theorem op11036 : Curated100Frontier11036 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, incoherent⟩

end

end TopologyByExample.OpenProblems.Solutions.Levels

end _Consolidated_003

-- Source: PointStars.lean
section _Consolidated_004

/-!
# What point-star refinements imply without separation assumptions

A fully T₄ pseudocompact space is compact. If an open cover had no finite
subcover, a point-star refinement would separate the terms of a sequence.
Numbering those terms extends continuously to the closure of the sequence
and then, by normality, to the entire space.

Also, every singleton closure in a fully T₄ space contains a point to which
every other point in that closure specializes. This forces regularity for
homogeneous spaces and bounds the fibres of real evaluation for spaces
without injective convergent sequences.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PointStars

open FrontierMined

variable {X : Type} [TopologicalSpace X]

private theorem root [FullyT4Space X] (x : X) :
    ∃ y : X, x ⤳ y ∧ ∀ z : X, x ⤳ z → z ⤳ y := by
  classical
  let V := {U : Set X | IsOpen U ∧ ¬ closure ({x} : Set X) ⊆ U}
  by_contra hn
  have hcov : ⋃₀ V = univ := by
    apply eq_univ_of_forall
    intro y
    by_cases h : x ⤳ y
    · have hex : ∃ z, x ⤳ z ∧ ¬ z ⤳ y := by
        by_contra! hz
        exact hn ⟨y,h,hz⟩
      obtain ⟨z,hz,h⟩ := hex
      rw [specializes_iff_forall_open] at h
      push Not at h
      obtain ⟨U,ho,hy,hz'⟩ := h
      exact mem_sUnion.mpr ⟨U,⟨ho,fun h ↦ hz' (h hz.mem_closure)⟩,hy⟩
    exact mem_sUnion.mpr ⟨_,⟨isClosed_closure.isOpen_compl,
      fun h ↦ h (subset_closure (mem_singleton x)) (subset_closure (mem_singleton x))⟩,
      fun hy ↦ h (specializes_iff_mem_closure.mpr hy)⟩
  obtain ⟨W,ho,hw,hstar⟩ := FullyT4Space.pointStar_refinement V (fun _ h ↦ h.1) hcov
  obtain ⟨U,hu,hs⟩ := hstar x
  apply hu.2
  intro y hy
  obtain ⟨w,h,h'⟩ := mem_sUnion.mp (show y ∈ ⋃₀ W by rw [hw]; trivial)
  exact hs w h (specializes_iff_forall_open.mp (specializes_iff_mem_closure.mpr hy)
    _ (ho w h) h') h'

private theorem regular [FullyT4Space X] [HomogeneousSpace X] : RegularSpace X := by
  have : R0Space X := by
    refine ⟨⟨fun x y h ↦ ?_⟩⟩
    obtain ⟨p,hp,hr⟩ := root x
    obtain ⟨e,he⟩ := HomogeneousSpace.out x p
    have h' : e x ⤳ e y := h.map e.continuous
    have hu : e y ⤳ p := hr _ (hp.trans (he ▸ h'))
    simpa [← he] using hu.map e.symm.continuous
  infer_instance

private theorem finite_inter {Y ι : Type} [Nonempty ι] (S : ι → Set Y)
    (hd : Directed (· ⊇ ·) S) (hn : ∀ i, (S i).Nonempty) (hf : ∀ i, (S i).Finite) :
    (⋂ i, S i).Nonempty := by
  let : TopologicalSpace Y := ⊥
  have : DiscreteTopology Y := ⟨rfl⟩
  exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed S hd hn
    (fun i ↦ (hf i).isCompact) (fun _ ↦ isClosed_discrete _)

/-- First intersect the compact images in a Hausdorff space, then intersect within
a single finite fibre. -/
private theorem filtered {Y : Type} [TopologicalSpace Y] [T2Space Y]
    {f : X → Y} (hc : Continuous f) (hf : ∀ x, {z | f z = f x}.Finite) :
    WellFilteredSpace X := by
  refine ⟨fun K hn hd hk U ho hsub ↦ ?_⟩
  by_contra h
  push Not at h
  have : Nonempty K := hn.to_subtype
  let S (i : K) := i.val ∩ Uᶜ
  have hdir : Directed (· ⊇ ·) S := by
    intro i j
    obtain ⟨A,ha,h1,h2⟩ := hd _ i.property _ j.property
    exact ⟨⟨A,ha⟩,inter_subset_inter_left _ h1,inter_subset_inter_left _ h2⟩
  have hn' (i : K) : (S i).Nonempty := not_subset.mp (h i i.property) |>.imp fun _ h ↦ h
  let F (i : K) := f '' S i
  have hk' (i : K) : IsCompact (F i) :=
    ((hk i i.property).1.inter_right ho.isClosed_compl).image hc
  have hd' : Directed (· ⊇ ·) F := by
    intro i j
    obtain ⟨k,hk,hk'⟩ := hdir i j
    exact ⟨k,image_mono hk,image_mono hk'⟩
  obtain ⟨y,hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F
    hd' (fun i ↦ (hn' i).image _) hk' (fun i ↦ (hk' i).isClosed)
  obtain ⟨i⟩ := (inferInstance : Nonempty K)
  obtain ⟨x,_,rfl⟩ := mem_iInter.mp hy i
  let G (j : K) := S j ∩ {z | f z = f x}
  have hd'' : Directed (· ⊇ ·) G := by
    intro i j
    obtain ⟨k,hk,hk'⟩ := hdir i j
    exact ⟨k,inter_subset_inter_left _ hk,inter_subset_inter_left _ hk'⟩
  have hg (j : K) : (G j).Nonempty := by
    obtain ⟨z,hz,he⟩ := mem_iInter.mp hy j
    exact ⟨z,hz,he⟩
  obtain ⟨z,hz⟩ := finite_inter G hd'' hg (fun _ ↦ (hf x).subset inter_subset_right)
  exact (mem_iInter.mp hz i).1.2 (hsub (mem_sInter.mpr fun A ha ↦
    (mem_iInter.mp hz ⟨A,ha⟩).1.1))

private theorem fibres [FullyT4Space X] (h : ¬ HasNontrivialConvergentSequence X) (x : X) :
    {z | realEvaluation z = realEvaluation x}.Finite := by
  obtain ⟨y,hy,hr⟩ := root x
  have hf : {z | z ⤳ y}.Finite := by
    by_contra hn
    let e := Set.Infinite.natEmbedding _ hn
    refine h ⟨fun n ↦ (e n).val,y,Subtype.val_injective.comp e.injective,?_⟩
    exact tendsto_nhds.mpr fun U ho hu ↦ Eventually.of_forall fun n ↦
      specializes_iff_forall_open.mp (e n).property U ho hu
  apply hf.subset
  intro z hz
  by_contra hn
  have hd : Disjoint (closure ({x} : Set X)) (closure {z}) := by
    refine disjoint_left.mpr fun w hx hw ↦ hn ?_
    exact (specializes_iff_mem_closure.mpr hw).trans (hr w (specializes_iff_mem_closure.mpr hx))
  obtain ⟨f,hx,hz',_⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_closure isClosed_closure hd
  have he : f z = f x := congrFun hz f
  exact zero_ne_one (α := ℝ) ((hx (subset_closure rfl)).symm.trans
    (he.symm.trans (hz' (subset_closure rfl))))

private theorem hereditary [RegularSpace X] [HereditarilyParacompactSpace X] :
    CompletelyNormalSpace X := by
  apply CompletelyNormalSpace.of_forall_normalSpace
  intro S
  have : ParacompactSpace S := HereditarilyParacompactSpace.out S
  infer_instance

/-- TBE-OP-7893. Compactness gives both parts. -/
public theorem op7893 : ¬ Curated100Frontier7893 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : CompactSpace Y := compactSpace_of_fullyT4Space_of_pseudocompactSpace
  exact hn ⟨inferInstance,inferInstance⟩

/-- TBE-OP-8951. A fully T₄ pseudocompact space is compact. -/
public theorem op8951 : ¬ Curated100Frontier8951 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : CompactSpace Y := compactSpace_of_fullyT4Space_of_pseudocompactSpace
  exact hn inferInstance

/-- TBE-OP-9152. Compactness implies the Lindelöf property. -/
public theorem op9152 : ¬ Curated100Frontier9152 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : CompactSpace Y := compactSpace_of_fullyT4Space_of_pseudocompactSpace
  exact hn inferInstance

/-- TBE-OP-10025. Homogeneity makes specialization symmetric. -/
public theorem op10025 : ¬ Curated100Frontier10025 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn regular

/-- TBE-OP-10128. Every subspace is regular and paracompact. -/
public theorem op10128 : ¬ Curated100Frontier10128 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn hereditary

/-- TBE-OP-10537. Topological groups are regular without a Hausdorff hypothesis. -/
public theorem op10537 : ¬ Curated100Frontier10537 := by
  rintro ⟨Y, t, h, k, hn⟩
  obtain ⟨g,hg⟩ := h.out
  exact hn hereditary

/-- TBE-OP-10628. A clopen basis gives regularity. -/
public theorem op10628 : ¬ Curated100Frontier10628 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn hereditary

/-- TBE-OP-10753. Regularity implies semiregularity. -/
public theorem op10753 : ¬ Curated100Frontier10753 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : RegularSpace Y := regular
  exact hn inferInstance

/-- TBE-OP-10754. Regular spaces are well-filtered. -/
public theorem op10754 : ¬ Curated100Frontier10754 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : RegularSpace Y := regular
  exact hn regular_wellFilteredSpace

/-- TBE-OP-10755. Real evaluation has finite fibres. -/
public theorem op10755 : ¬ Curated100Frontier10755 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn (filtered continuous_realEvaluation (fibres k))

/-- TBE-OP-10781. Regular spaces are coherent. -/
public theorem op10781 : ¬ Curated100Frontier10781 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : RegularSpace Y := regular
  exact hn SizeTwoGapResolutions.coherentSpace_of_regular

end TopologyByExample.OpenProblems.Solutions.PointStars

end _Consolidated_004

-- Source: TbeOp5525.lean
section _Consolidated_005

/-!
# TBE-OP-5525: the iterated sine continuum is not homogeneous

An interior point outside the countable selected set in the initial interval has a unique
lift. Removing that lift disconnects the continuum. Moore's theorem, proved in the solution
of TBE-OP-4487, supplies a point whose removal leaves the continuum connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5525

open Set SineInsertionConstruction SequentialInverseLimit

private lemma unique_lift {x y : Space} (hx : x.val 0 ∉ (stage 0).selected)
    (h : x.val 0 = y.val 0) : x = y := by
  have aux (n : ℕ) : x.val n ∉ (stage n).selected ∧ x.val n = y.val n := by
    induction n with
    | zero => exact ⟨hx, h⟩
    | succ n ih =>
      constructor
      · intro hs
        obtain ⟨d, _, _, hd⟩ := mem_iUnion.mp hs
        apply ih.1
        rw [← x.property n, ← hd]
        exact d.property
      · have hf : (bonding n ⁻¹' {x.val n}).Subsingleton := by
          rw [show bonding n ⁻¹' {x.val n} = _ from
            SineInsertion.simultaneousFiber_eq_singleton (stage n).selected ih.1]
          exact subsingleton_singleton
        exact hf (show x.val (n + 1) ∈ bonding n ⁻¹' {x.val n} from x.property n)
          (show y.val (n + 1) ∈ bonding n ⁻¹' {x.val n} from (y.property n).trans ih.2.symm)
  exact Subtype.ext (funext fun n ↦ (aux n).2)

/-- The sine-insertion continuum has a cut point and a non-cut point. -/
theorem disproved :
    ¬FrontierMined.PartialMatchArclessHereditarilyDecomposableContinuumHasHomogeneous := by
  intro h
  change HomogeneousSpace Space at h
  let p : C(Space, unitInterval) :=
    projection (X := fun n ↦ (stage n).carrier) bonding 0
  have hs : Function.Surjective p :=
    surjective_projection (X := fun n ↦ (stage n).carrier) bonding surjective_bonding 0
  have hc : ((stage 0).selected : Set unitInterval).Countable := (stage 0).countable
  obtain ⟨r, hr, h0, h1⟩ := ((hc.image Subtype.val).dense_compl ℝ).exists_between zero_lt_one
  let t : unitInterval := ⟨r, h0.le, h1.le⟩
  obtain ⟨x, hx⟩ := hs t
  have hn : x.val 0 ∉ (stage 0).selected := by
    change p x ∉ ((stage 0).selected : Set unitInterval)
    rw [hx]
    exact fun ht ↦ hr ⟨t, ht, rfl⟩
  obtain ⟨a, _, _, ha, _⟩ := TbeOp4487.exists_two_nonCutPoints (X := Space)
  obtain ⟨e, he⟩ := h.out a x
  have hconn := ha.isPreconnected.image e e.continuous.continuousOn
  rw [image_compl_eq e.bijective, image_singleton, he] at hconn
  have hI := hconn.image p p.continuous.continuousOn
  obtain ⟨u, hu⟩ := hs 0
  obtain ⟨v, hv⟩ := hs 1
  have hu' : u ≠ x := fun heq ↦
    h0.ne (congrArg Subtype.val (hu.symm.trans ((congrArg p heq).trans hx)))
  have hv' : v ≠ x := fun heq ↦
    h1.ne' (congrArg Subtype.val (hv.symm.trans ((congrArg p heq).trans hx)))
  have hu'' : u ∈ ({x}ᶜ : Set Space) := hu'
  have hv'' : v ∈ ({x}ᶜ : Set Space) := hv'
  obtain ⟨y, hy, hpy⟩ := hI.Icc_subset (mem_image_of_mem p hu'') (mem_image_of_mem p hv'')
    (show t ∈ Icc (p u) (p v) by rw [hu, hv]; exact ⟨h0.le, h1.le⟩)
  exact hy (unique_lift hn (hx.trans hpy.symm)).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp5525

end

end _Consolidated_005

-- Source: TbeOp5563.lean
section _Consolidated_006

/-!
# Nonhomogeneity of the compact-transversal Cantor strip

The vertical fibres are intrinsic: clopen sets separate different Cantor coordinates, and
every continuous binary function is constant on each fibre. A boundary port is isolated in
its fibre, while above a generic Cantor coordinate the surviving heights are dense in an
open ray. These two kinds of points therefore belong to different homeomorphism orbits.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions
namespace CantorStripOrbits

open ClopenTransversalSeed Conj5ThinSeed Conj5CantorCenters

/-- Self-homeomorphisms of the strip send each horizontal-projection fibre into a fibre. -/
public theorem preserves_fibres (e : Space ≃ₜ Space) {x y : Space}
    (h : projection x = projection y) : projection (e x) = projection (e y) := by
  apply cantorSetHomeomorphNatToBool.injective
  funext n
  let f := fun z : Space ↦ cantorSetHomeomorphNatToBool (projection (e z)) n
  have hf : Continuous f := (continuous_apply n).comp
    (cantorSetHomeomorphNatToBool.continuous.comp (continuous_projection.comp e.continuous))
  exact (binary_factor f hf x).trans ((congrArg (f ∘ sectionMap) h).trans
    (binary_factor f hf y).symm)

/-- A point isolated in its own horizontal-projection fibre. -/
public def IsolatedInFibre (p : Space) : Prop :=
  ∃ U : Set Space, IsOpen U ∧ p ∈ U ∧ ∀ z ∈ U, projection z = projection p → z = p

/-- Being isolated in one's own fibre is a topological invariant. -/
public theorem IsolatedInFibre.map {p : Space} (hp : IsolatedInFibre p) (e : Space ≃ₜ Space) :
    IsolatedInFibre (e p) := by
  obtain ⟨U, hU, hpU, hi⟩ := hp
  refine ⟨e '' U, e.isOpenMap _ hU, mem_image_of_mem _ hpU, ?_⟩
  rintro _ ⟨z, hz, rfl⟩ he
  apply congrArg e
  exact hi z hz (by simpa using preserves_fibres e.symm he)

/-- The gap between a boundary port and the upper ray isolates the port in its own fibre. -/
public theorem childPort_isolated (k : ℕ) : IsolatedInFibre (childPort k) := by
  let c := data.coordinate (0, k)
  refine ⟨{z | z.val.2 < data.upper 0 c},
    isOpen_lt (continuous_snd.comp continuous_subtypeVal) continuous_const,
    data.midpoint_lt_upper (0, k), ?_⟩
  intro z hz hc
  change z.val.2 < data.upper 0 c at hz
  change z.val.1 = c at hc
  rcases z.property with ⟨j, hj⟩ | hu
  · have he : (0, j) = (0, k) := data.coordinate_injective
      ((congrArg Prod.fst hj).trans hc)
    have hjk : j = k := congrArg Prod.snd he
    exact Subtype.ext (hjk ▸ hj.symm)
  · have ht : data.upper 0 z.val.1 < z.val.2 := hu.2
    rw [hc] at ht
    exact (lt_asymm hz ht).elim

/-- The section above a generic Cantor coordinate is a limit of other points in its fibre. -/
public theorem section_not_isolated {c : Horizontal} (hc : c ∈ data.genericCoordinates ∅) :
    ¬IsolatedInFibre (sectionMap c) := by
  rintro ⟨U, hU, hqU, hi⟩
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hU
  let V : Set ℝ := (fun t : ℝ ↦ (c, t)) ⁻¹' O ∩ Ioi (data.upper 0 c)
  have hV : IsOpen V := (hO.preimage (continuous_const.prodMk continuous_id)).inter isOpen_Ioi
  have hqV : sectionHeight c ∈ V := ⟨hqU, (section_mem_upper c).2⟩
  obtain ⟨a, b, hab, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hV.mem_nhds hqV)
  obtain ⟨s, hs, hsid⟩ := (data.dense_generic_fiber hc).exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr hab.2)
  have hsV := hsub (show s ∈ Ioo a b from ⟨hab.1.trans hsid.1, hsid.2⟩)
  let z : Space := ⟨(c, s), Or.inr ⟨hs, hsV.2⟩⟩
  have he := hi z hsV.1 rfl
  exact hsid.1.ne (congrArg (fun p : Space ↦ p.val.2) he).symm

/-- Every compact subset of the strip has empty interior. Over a generic coordinate,
each open vertical interval meets both the surviving heights and the missing row heights. -/
public theorem nowhere_locally_compact : NowhereLocallyCompactSpace Space := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hne
  obtain ⟨p, hp, hpK⟩ := dense_generic.exists_mem_open isOpen_interior
    (ne_empty_iff_nonempty.mp hne)
  obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := K))
  let c := projection p
  let V : Set ℝ := (fun t : ℝ ↦ (c, t)) ⁻¹' O ∩ Ioi (data.upper 0 c)
  have hV : IsOpen V := (hO.preimage (continuous_const.prodMk continuous_id)).inter isOpen_Ioi
  have hpO : p ∈ Subtype.val ⁻¹' O := he.symm ▸ hpK
  have hpV : p.val.2 ∈ V := ⟨hpO, hp.2.1⟩
  obtain ⟨a, b, hab, hIV⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hV.mem_nhds hpV)
  obtain ⟨n, t, htI, htrow⟩ := data.vertical_dense c a b (hab.1.trans hab.2)
  let C : Set ℝ := (fun s : ℝ ↦ (c, s)) ⁻¹' (Subtype.val '' K)
  have hC : IsClosed C := ((hK.image continuous_subtypeVal).isClosed).preimage
    (continuous_const.prodMk continuous_id)
  have htC : t ∈ C := by
    by_contra hn
    obtain ⟨s, hs, hsV, hsC⟩ := (data.dense_generic_fiber hp.2.2).exists_mem_open
      (hV.inter hC.isOpen_compl) ⟨t, hIV htI, hn⟩
    let z : Space := ⟨(c, s), Or.inr ⟨hs, hsV.2⟩⟩
    have hzO : z ∈ Subtype.val ⁻¹' O := hsV.1
    have hz : z ∈ interior K := he ▸ hzO
    exact hsC ⟨z, interior_subset hz, rfl⟩
  obtain ⟨z, _, hz⟩ := htC
  have hstrip := hz ▸ carrier_subset_strip z.property
  obtain ⟨k, hk⟩ := data.mem_ports_of_mem_strip_row hstrip htrow
  exact hp.2.2 (Or.inl ⟨(n, k), congrArg Prod.fst hk⟩)

end CantorStripOrbits

open ClopenTransversalSeed CantorStripOrbits FrontierMined

/-- A boundary port and a point on a generic section fibre have different orbits. -/
public theorem TbeOp5564.disproved :
    ¬FrontierMined.PartialMatchCompactClopenTransversalHasHomogeneous := by
  intro h
  obtain ⟨c, hc⟩ := (data.dense_genericCoordinates (F := ∅) countable_empty).nonempty
  obtain ⟨e, he⟩ := h.out (childPort 0) (sectionMap c)
  exact section_not_isolated hc (he ▸ (childPort_isolated 0).map e)

/-- Consequently the strip is not bihomogeneous. -/
public theorem TbeOp5563.disproved :
    ¬FrontierMined.PartialMatchCompactClopenTransversalHasBihomogeneous := by
  intro h
  let : BihomogeneousSpace Space := h
  exact TbeOp5564.disproved PolishSpaces.bihomogeneous_homogeneous

/-- The Cantor strip is totally disconnected without being totally separated or homogeneous. -/
public theorem TbeOp5430.proved :
    PolishSpacesRowMUA3x078TotallyDisconnectedAndNotTotallySeparatedAndNotHomHE4BAD9 :=
  ⟨Space, inferInstance, inferInstance, TbeOp5564.disproved, inferInstance, inferInstance,
    not_totallySeparatedSpace⟩

/-- The same strip realizes the corresponding failure of bihomogeneity. -/
public theorem TbeOp5440.proved :
    PolishSpacesRowMUA3x088TotallyDisconnectedAndNotTotallySeparatedAndNotBihH2AB7AF :=
  ⟨Space, inferInstance, TbeOp5563.disproved, inferInstance, inferInstance, inferInstance,
    not_totallySeparatedSpace⟩

/-- The strip is a nowhere locally compact, totally disconnected, nonhomogeneous Polish space. -/
public theorem TbeOp5487.proved :
    PolishSpacesRowMUA3x136TotallyDisconnectedAndNowhereLocallyCompactAndNotHH6D7F01 :=
  ⟨Space, inferInstance, inferInstance, TbeOp5564.disproved, nowhere_locally_compact, inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions

end _Consolidated_006

-- Source: TbeOp6655/Paths.lean
section _Consolidated_007

/-!
# Ultraconnected spaces containing a real line

We may add a copy of the Stone–Čech compactification of the natural numbers or
a large discrete space before forming the extension. The two paths along and
across the interval still cannot be deformed into each other.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths

open FrontierMined FiniteSupportExtension

/-- TBE-OP-7217. The second summand embeds as an open subspace. -/
theorem op7217 : Curated100Frontier7217 :=
  ⟨FiniteSupportExtension (ℝ ⊕ Ultrafilter ℕ), inferInstance,
    ⟨base ∘ Sum.inr, (isOpenEmbedding_base.comp IsOpenEmbedding.inr).isEmbedding⟩,
    inferInstance, not_simplyConnected_of_real IsOpenEmbedding.inl⟩

private abbrev Space := FiniteSupportExtension ℝ

/-- TBE-OP-7323. The isolated empty vertex rules out meagreness. -/
theorem op7323 : Curated100Frontier7323 :=
  ⟨Space, inferInstance, not_meagre, inferInstance, not_simplyConnected_real⟩

/-- TBE-OP-7324. The vertices leave the infinite cardinality unchanged. -/
theorem op7324 : Curated100Frontier7324 :=
  ⟨Space, inferInstance, mk_eq.trans mk_real, inferInstance, not_simplyConnected_real⟩

/-- TBE-OP-7325. No nonconstant arc can start at an isolated point. -/
theorem op7325 : Curated100Frontier7325 :=
  ⟨Space, inferInstance, inferInstance, (fun h ↦ not_injectivelyPathConnected
      (@ArcConnectedSpace.injectivelyPathConnectedSpace _ _ h)),
      not_simplyConnected_real⟩

/-- TBE-OP-7326. Two countable dense sets have different specialization orders. -/
theorem op7326 : Curated100Frontier7326 :=
  ⟨Space, inferInstance, inferInstance, not_cdh_real, not_simplyConnected_real⟩

/-- TBE-OP-7327. The extension has both isolated and nonisolated points. -/
theorem op7327 : Curated100Frontier7327 :=
  ⟨Space, inferInstance, inferInstance, not_homogeneous, not_simplyConnected_real⟩

private abbrev Labels := WithDiscreteTopology (Set ℝ)

private theorem large_weight : ¬ WeightAtMostContinuum (FiniteSupportExtension (ℝ ⊕ Labels)) := by
  intro hw
  obtain ⟨B, hB, hcard⟩ := hw.out
  let i : Labels → FiniteSupportExtension (ℝ ⊕ Labels) := base ∘ Sum.inr
  have he : IsOpenEmbedding i := isOpenEmbedding_base.comp IsOpenEmbedding.inr
  have hs (y : Labels) : {i y} ∈ B := by
    have ho : IsOpen {i y} := by simpa using he.isOpenMap {y} (isOpen_discrete _)
    obtain ⟨V, hv, hy, h⟩ := hB.exists_subset_of_mem_open (Set.mem_singleton _) ho
    exact Set.Subset.antisymm h (Set.singleton_subset_iff.mpr hy) ▸ hv
  let f : Labels → B := fun y ↦ ⟨{i y}, hs y⟩
  have hi : Function.Injective f := fun _ _ h ↦
    he.injective (Set.singleton_injective (congrArg Subtype.val h))
  have h := (mk_le_of_injective hi).trans hcard
  rw [mk_congr (WithTopology.equiv (Set ℝ) ⊥), mk_set, mk_real] at h
  exact (cantor _).not_ge h

/-- TBE-OP-7328. The isolated singletons in the second summand bound the weight below. -/
theorem op7328 : Curated100Frontier7328 :=
  ⟨FiniteSupportExtension (ℝ ⊕ Labels), inferInstance, inferInstance,
    not_simplyConnected_of_real IsOpenEmbedding.inl, large_weight⟩

/-- TBE-OP-11041. A contractible space would be simply connected. -/
theorem op11041 : Curated100Frontier11041 :=
  ⟨Space, inferInstance, not_meagre, inferInstance, fun _ ↦ not_simplyConnected_real inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.Paths

end

end _Consolidated_007

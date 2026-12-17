/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Deklan Webster,
  Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster, Lucas Wiman
-/
module

import Mathlib.Topology.Algebra.IsUniformGroup.Defs
import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.IntegerGroup
public import TopologyByExample.Spaces.KInterval
import TopologyByExample.Spaces.MADPsiSpace
import TopologyByExample.Spaces.MillerCorkscrewAttachments
import TopologyByExample.Spaces.RigidTreeExamples
import TopologyByExample.Spaces.SparseTwin008
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
import TopologyByExample.Theorems.SparseTwin016
import TopologyByExample.Theorems.SparseTwin021
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin045
public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Theorems.SparseTwin048
public import TopologyByExample.Theorems.SparseTwin053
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
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer047`

DAG-level domain-clustered bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ExploitAudit/CuratedWitnessKInterval.lean
section _Consolidated_001

/-!
# Curated frontier rows witnessed by the K-topology on an interval

Each row below asks for a space with listed properties. The closed interval [-2, 2] with the
K-topology is pseudocompact, submetrizable, Hausdorff and second countable, has the fixed-point
property, and is not regular; the remaining properties follow by the library's implication theorems.

Found by the leaderboard-exploit audit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval

open TopologyByExample.OpenProblems.FrontierMined

theorem derive10592Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem derive10592Rule1 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive10592 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologyByExample.RealcompactSpace X)) := by
  have h3 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h1 (@derive10592Rule1 X t hx))
  have h4 : ¬(TopologyByExample.RealcompactSpace X) := (fun hx ↦ h3 (@derive10592Rule0 X t hx))
  exact ⟨h2, h0, h4⟩

/-- TBE-OP-10592: witnessed by the closed interval with the K-topology. -/
theorem op10592 : Curated100Frontier10592 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive10592 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive6999Rule0 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive6999Rule1 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive6999Rule2 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive6999Rule3 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive6999 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : T2Space X) (h3 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(CompletelyNormalSpace X)) := by
  have h4 : T1Space X := (@derive6999Rule3 X t h2)
  have h5 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h3 (@derive6999Rule2 X t h4 hx))
  have h6 : ¬(NormalSpace X) := (fun hx ↦ h5 (@derive6999Rule1 X t hx))
  have h7 : ¬(CompletelyNormalSpace X) := (fun hx ↦ h6 (@derive6999Rule0 X t hx))
  exact ⟨h0, h1, h7⟩

/-- TBE-OP-6999: witnessed by the closed interval with the K-topology. -/
theorem op6999 : Curated100Frontier6999 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive6999 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace⟩

theorem derive7385Rule0 (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧
    WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_sigmaLocallyCompact h1
theorem derive7385Rule1 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]
    :
    RegularSpace X :=
    inferInstance
theorem derive7385 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : T2Space X) (h3 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) := by
  have h4 : ¬(WeaklyLocallyCompactSpace X) := (fun hx ↦ h3 (@derive7385Rule1 X t h2 hx))
  have h5 : ¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) := (fun hx ↦ h4 (@derive7385Rule0
      X t hx))
  exact ⟨h0, h1, h5⟩

/-- TBE-OP-7385: witnessed by the closed interval with the K-topology. -/
theorem op7385 : Curated100Frontier7385 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive7385 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace⟩

theorem derive7908Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_compact
theorem derive7908Rule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.RealcompactSpace.of_compactSpace
theorem derive7908Rule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem derive7908Rule3 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive7908 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : T2Space X) (h3 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologyByExample.CorsonCompactSpace X)) := by
  have h4 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h3 (@derive7908Rule3 X t hx))
  have h5 : ¬(TopologyByExample.RealcompactSpace X) := (fun hx ↦ h4 (@derive7908Rule2 X t hx))
  have h6 : ¬(CompactSpace X) := (fun hx ↦ h5 (@derive7908Rule1 X t hx h2))
  have h7 : ¬(TopologyByExample.CorsonCompactSpace X) := (fun hx ↦ h6 (@derive7908Rule0 X t hx))
  exact ⟨h0, h1, h7⟩

/-- TBE-OP-7908: witnessed by the closed interval with the K-topology. -/
theorem op7908 : Curated100Frontier7908 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive7908 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace⟩

theorem derive7910Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X]
    [FirstCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_firstCountable_metrizable
theorem derive7910Rule1 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    FirstCountableTopology X :=
    inferInstance
theorem derive7910Rule2 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive7910 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : ¬(RegularSpace X)) (h3 :
    SecondCountableTopology X) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologyByExample.DyadicSpace X)) := by
  have h4 : FirstCountableTopology X := (@derive7910Rule1 X t h3)
  have h5 : ¬(TopologicalSpace.MetrizableSpace X) := (fun hx ↦ h2 (@derive7910Rule2 X t hx))
  have h6 : ¬(TopologyByExample.DyadicSpace X) := (fun hx ↦ h5 (@derive7910Rule0 X t hx h4))
  exact ⟨h0, h1, h6⟩

/-- TBE-OP-7910: witnessed by the closed interval with the K-topology. -/
theorem op7910 : Curated100Frontier7910 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive7910 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.secondCountableTopology⟩

theorem derive7981Rule0 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive7981 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(CompletelyRegularSpace X)) := by
  have h3 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h2 (@derive7981Rule0 X t hx))
  exact ⟨h0, h1, h3⟩

/-- TBE-OP-7981: witnessed by the closed interval with the K-topology. -/
theorem op7981 : Curated100Frontier7981 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive7981 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace⟩

theorem derive8101Rule0 (X : Type u) [TopologicalSpace X]
    [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologyByExample.CechCompleteSpace X :=
    TopologyByExample.CechCompleteSpace.of_completelyMetrizable
theorem derive8101Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    TopologyByExample.tychonoff_of_cech
theorem derive8101Rule2 (X : Type u) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space
    X) :
    CompletelyRegularSpace X :=
    TopologyByExample.PropertyCombinations.Tychonoff.toCompletelyRegular h1
theorem derive8101Rule3 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8101 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologicalSpace.IsCompletelyMetrizableSpace X)) := by
  have h3 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h2 (@derive8101Rule3 X t hx))
  have h4 : ¬(CompletelyRegularSpace X ∧ T2Space X) := (fun hx ↦ h3 (@derive8101Rule2 X t hx))
  have h5 : ¬(TopologyByExample.CechCompleteSpace X) := (fun hx ↦ h4 (@derive8101Rule1 X t hx))
  have h6 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) := (fun hx ↦ h5 (@derive8101Rule0 X t
      hx))
  exact ⟨h0, h1, h6⟩

/-- TBE-OP-8101: witnessed by the closed interval with the K-topology. -/
theorem op8101 : Curated100Frontier8101 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8101 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace⟩

theorem derive8107Rule0 (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
theorem derive8107Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X]
    [CountablyCompactSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace
theorem derive8107Rule2 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8107 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(SeqCompactSpace X)) := by
  have h3 : ¬(TopologicalSpace.MetrizableSpace X) := (fun hx ↦ h2 (@derive8107Rule2 X t hx))
  have h4 : ¬(CountablyCompactSpace X) := (fun hx ↦ h3 (@derive8107Rule1 X t h1 hx))
  have h5 : ¬(SeqCompactSpace X) := (fun hx ↦ h4 (@derive8107Rule0 X t hx))
  exact ⟨h0, h1, h5⟩

/-- TBE-OP-8107: witnessed by the closed interval with the K-topology. -/
theorem op8107 : Curated100Frontier8107 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8107 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace⟩


theorem derive8139 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(RegularSpace X)) := by
  exact ⟨h0, h1, h2⟩

/-- TBE-OP-8139: witnessed by the closed interval with the K-topology. -/
theorem op8139 : Curated100Frontier8139 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8139 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace⟩

theorem derive8240Rule0 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]
    :
    RegularSpace X :=
    inferInstance
theorem derive8240 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : T2Space X) (h3 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(WeaklyLocallyCompactSpace X)) := by
  have h4 : ¬(WeaklyLocallyCompactSpace X) := (fun hx ↦ h3 (@derive8240Rule0 X t h2 hx))
  exact ⟨h0, h1, h4⟩

/-- TBE-OP-8240: witnessed by the closed interval with the K-topology. -/
theorem op8240 : Curated100Frontier8240 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8240 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace⟩

theorem derive8319Rule0 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive8319Rule1 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive8319Rule2 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8319 (X : Type) [t : TopologicalSpace X] (h0 : T2Space X) (h1 : ¬(RegularSpace X))
    (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T2Space X) ∧
    (¬(NormalSpace X)) := by
  have h3 : T1Space X := (@derive8319Rule2 X t h0)
  have h4 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h1 (@derive8319Rule1 X t h3 hx))
  have h5 : ¬(NormalSpace X) := (fun hx ↦ h4 (@derive8319Rule0 X t hx))
  exact ⟨h2, h0, h5⟩

/-- TBE-OP-8319: witnessed by the closed interval with the K-topology. -/
theorem op8319 : Curated100Frontier8319 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8319 TopologyByExample.KInterval
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩


theorem derive8341 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(RegularSpace X)) := by
  exact ⟨h2, h0, h1⟩

/-- TBE-OP-8341: witnessed by the closed interval with the K-topology. -/
theorem op8341 : Curated100Frontier8341 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8341 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8358Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive8358Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive8358Rule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive8358Rule3 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive8358Rule4 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8358 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T25Space X) ∧
    (¬(NormalSpace X)) := by
  have h4 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive8358Rule1 X t h0)
  have h5 : T25Space X := (@derive8358Rule0 X t h4)
  have h6 : T1Space X := (@derive8358Rule4 X t h1)
  have h7 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive8358Rule3 X t h6 hx))
  have h8 : ¬(NormalSpace X) := (fun hx ↦ h7 (@derive8358Rule2 X t hx))
  exact ⟨h3, h5, h8⟩

/-- TBE-OP-8358: witnessed by the closed interval with the K-topology. -/
theorem op8358 : Curated100Frontier8358 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8358 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8367Rule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X]
    [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
theorem derive8367Rule1 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
    inferInstance
theorem derive8367Rule2 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
theorem derive8367Rule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive8367Rule4 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive8367Rule5 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8367 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : T2Space X) (h3 : ¬(RegularSpace X)) (h4
    : SecondCountableTopology X) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologyByExample.CountablyParacompactSpace X)) := by
  have h5 : LindelofSpace X := (@derive8367Rule1 X t h4)
  have h6 : T1Space X := (@derive8367Rule5 X t h2)
  have h7 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h3 (@derive8367Rule4 X t h6 hx))
  have h8 : ¬(NormalSpace X) := (fun hx ↦ h7 (@derive8367Rule3 X t hx))
  have h9 : ¬(ParacompactSpace X) := (fun hx ↦ h8 (@derive8367Rule2 X t hx h2))
  have h10 : ¬(TopologyByExample.CountablyParacompactSpace X) := (fun hx ↦ h9 (@derive8367Rule0 X t
      h5 hx))
  exact ⟨h0, h1, h10⟩

/-- TBE-OP-8367: witnessed by the closed interval with the K-topology. -/
theorem op8367 : Curated100Frontier8367 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8367 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.secondCountableTopology⟩

theorem derive8384Rule0 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8384 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(CompletelyRegularSpace X)) := by
  have h3 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h1 (@derive8384Rule0 X t hx))
  exact ⟨h2, h0, h3⟩

/-- TBE-OP-8384: witnessed by the closed interval with the K-topology. -/
theorem op8384 : Curated100Frontier8384 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8384 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8532Rule0 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8532 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologicalSpace.MetrizableSpace X)) := by
  have h3 : ¬(TopologicalSpace.MetrizableSpace X) := (fun hx ↦ h1 (@derive8532Rule0 X t hx))
  exact ⟨h2, h0, h3⟩

/-- TBE-OP-8532: witnessed by the closed interval with the K-topology. -/
theorem op8532 : Curated100Frontier8532 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8532 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8546Rule0 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8546 (X : Type) [t : TopologicalSpace X] (h0 : T2Space X) (h1 : ¬(RegularSpace X))
    (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T2Space X) ∧
    (¬(CompletelyRegularSpace X)) := by
  have h3 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h1 (@derive8546Rule0 X t hx))
  exact ⟨h2, h0, h3⟩

/-- TBE-OP-8546: witnessed by the closed interval with the K-topology. -/
theorem op8546 : Curated100Frontier8546 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8546 TopologyByExample.KInterval
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8593Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive8593Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive8593Rule2 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8593 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T25Space X) ∧
    (¬(CompletelyRegularSpace X)) := by
  have h3 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive8593Rule1 X t h0)
  have h4 : T25Space X := (@derive8593Rule0 X t h3)
  have h5 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h1 (@derive8593Rule2 X t hx))
  exact ⟨h2, h4, h5⟩

/-- TBE-OP-8593: witnessed by the closed interval with the K-topology. -/
theorem op8593 : Curated100Frontier8593 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8593 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8602Rule0 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive8602Rule1 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive8602Rule2 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8602 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(NormalSpace X)) := by
  have h4 : T1Space X := (@derive8602Rule2 X t h1)
  have h5 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive8602Rule1 X t h4 hx))
  have h6 : ¬(NormalSpace X) := (fun hx ↦ h5 (@derive8602Rule0 X t hx))
  exact ⟨h3, h0, h6⟩

/-- TBE-OP-8602: witnessed by the closed interval with the K-topology. -/
theorem op8602 : Curated100Frontier8602 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8602 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8625Rule0 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧
    T1Space X) :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_fullyNormalSpace h1
theorem derive8625Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    NormalSpace X :=
    inferInstance
theorem derive8625Rule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive8625Rule3 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive8625Rule4 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8625 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X)) := by
  have h4 : T1Space X := (@derive8625Rule4 X t h1)
  have h5 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive8625Rule3 X t h4 hx))
  have h6 : ¬(NormalSpace X) := (fun hx ↦ h5 (@derive8625Rule2 X t hx))
  have h7 : ¬(TopologyByExample.FullyT4Space X) := (fun hx ↦ h6 (@derive8625Rule1 X t hx))
  have h8 : ¬(TopologyByExample.FullyT4Space X ∧ T1Space X) := (fun hx ↦ h7 (@derive8625Rule0 X t
      hx))
  exact ⟨h3, h0, h8⟩

/-- TBE-OP-8625: witnessed by the closed interval with the K-topology. -/
theorem op8625 : Curated100Frontier8625 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8625 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8802Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.HereditarilyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact
theorem derive8802Rule1 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
theorem derive8802Rule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive8802Rule3 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive8802Rule4 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8802 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologyByExample.HereditarilyParacompactSpace X)) := by
  have h4 : T1Space X := (@derive8802Rule4 X t h1)
  have h5 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive8802Rule3 X t h4 hx))
  have h6 : ¬(NormalSpace X) := (fun hx ↦ h5 (@derive8802Rule2 X t hx))
  have h7 : ¬(ParacompactSpace X) := (fun hx ↦ h6 (@derive8802Rule1 X t hx h1))
  have h8 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h7 (@derive8802Rule0 X
      t hx))
  exact ⟨h3, h0, h8⟩

/-- TBE-OP-8802: witnessed by the closed interval with the K-topology. -/
theorem op8802 : Curated100Frontier8802 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8802 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8830Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive8830Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive8830Rule2 (X : Type u) [TopologicalSpace X] [LindelofSpace X]
    [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
theorem derive8830Rule3 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
    inferInstance
theorem derive8830Rule4 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
theorem derive8830Rule5 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive8830Rule6 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive8830Rule7 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8830 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : SecondCountableTopology X) (h4 :
    TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T25Space X) ∧
    (¬(TopologyByExample.CountablyParacompactSpace X)) := by
  have h5 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive8830Rule1 X t h0)
  have h6 : T25Space X := (@derive8830Rule0 X t h5)
  have h7 : LindelofSpace X := (@derive8830Rule3 X t h3)
  have h8 : T1Space X := (@derive8830Rule7 X t h1)
  have h9 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive8830Rule6 X t h8 hx))
  have h10 : ¬(NormalSpace X) := (fun hx ↦ h9 (@derive8830Rule5 X t hx))
  have h11 : ¬(ParacompactSpace X) := (fun hx ↦ h10 (@derive8830Rule4 X t hx h1))
  have h12 : ¬(TopologyByExample.CountablyParacompactSpace X) := (fun hx ↦ h11 (@derive8830Rule2 X
      t h7 hx))
  exact ⟨h4, h6, h12⟩

/-- TBE-OP-8830: witnessed by the closed interval with the K-topology. -/
theorem op8830 : Curated100Frontier8830 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8830 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.secondCountableTopology
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8878Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive8878 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.FunctionallyHausdorffSpace X) ∧
    (¬(RegularSpace X)) := by
  have h3 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive8878Rule0 X t h0)
  exact ⟨h2, h3, h1⟩

/-- TBE-OP-8878: witnessed by the closed interval with the K-topology. -/
theorem op8878 : Curated100Frontier8878 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8878 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9026Rule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X]
    [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
theorem derive9026Rule1 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
    inferInstance
theorem derive9026Rule2 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
theorem derive9026Rule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9026Rule4 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9026Rule5 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9026 (X : Type) [t : TopologicalSpace X] (h0 : T2Space X) (h1 : ¬(RegularSpace X))
    (h2 : SecondCountableTopology X) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T2Space X) ∧
    (¬(TopologyByExample.CountablyParacompactSpace X)) := by
  have h4 : LindelofSpace X := (@derive9026Rule1 X t h2)
  have h5 : T1Space X := (@derive9026Rule5 X t h0)
  have h6 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h1 (@derive9026Rule4 X t h5 hx))
  have h7 : ¬(NormalSpace X) := (fun hx ↦ h6 (@derive9026Rule3 X t hx))
  have h8 : ¬(ParacompactSpace X) := (fun hx ↦ h7 (@derive9026Rule2 X t hx h0))
  have h9 : ¬(TopologyByExample.CountablyParacompactSpace X) := (fun hx ↦ h8 (@derive9026Rule0 X t
      h4 hx))
  exact ⟨h3, h0, h9⟩

/-- TBE-OP-9026: witnessed by the closed interval with the K-topology. -/
theorem op9026 : Curated100Frontier9026 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9026 TopologyByExample.KInterval
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.secondCountableTopology
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9063Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive9063Rule1 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9063Rule2 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9063Rule3 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9063 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.FunctionallyHausdorffSpace X) ∧
    (¬(NormalSpace X)) := by
  have h4 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive9063Rule0 X t h0)
  have h5 : T1Space X := (@derive9063Rule3 X t h1)
  have h6 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive9063Rule2 X t h5 hx))
  have h7 : ¬(NormalSpace X) := (fun hx ↦ h6 (@derive9063Rule1 X t hx))
  exact ⟨h3, h4, h7⟩

/-- TBE-OP-9063: witnessed by the closed interval with the K-topology. -/
theorem op9063 : Curated100Frontier9063 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9063 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9088Rule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X]
    [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
theorem derive9088Rule1 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
    inferInstance
theorem derive9088Rule2 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
theorem derive9088Rule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9088Rule4 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9088Rule5 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9088 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : SecondCountableTopology X) (h4 :
    TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologyByExample.CountablyParacompactSpace X)) := by
  have h5 : LindelofSpace X := (@derive9088Rule1 X t h3)
  have h6 : T1Space X := (@derive9088Rule5 X t h1)
  have h7 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive9088Rule4 X t h6 hx))
  have h8 : ¬(NormalSpace X) := (fun hx ↦ h7 (@derive9088Rule3 X t hx))
  have h9 : ¬(ParacompactSpace X) := (fun hx ↦ h8 (@derive9088Rule2 X t hx h1))
  have h10 : ¬(TopologyByExample.CountablyParacompactSpace X) := (fun hx ↦ h9 (@derive9088Rule0 X t
      h5 hx))
  exact ⟨h4, h0, h10⟩

/-- TBE-OP-9088: witnessed by the closed interval with the K-topology. -/
theorem op9088 : Curated100Frontier9088 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9088 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.secondCountableTopology
      TopologyByExample.KInterval.fixedPointProperty⟩


theorem derive9101 (X : Type) [t : TopologicalSpace X] (h0 : T2Space X) (h1 : ¬(RegularSpace X))
    (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T2Space X) ∧
    (¬(RegularSpace X)) := by
  exact ⟨h2, h0, h1⟩

/-- TBE-OP-9101: witnessed by the closed interval with the K-topology. -/
theorem op9101 : Curated100Frontier9101 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9101 TopologyByExample.KInterval
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9312Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive9312Rule1 (X : Type u) [TopologicalSpace X] [LindelofSpace X]
    [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
theorem derive9312Rule2 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
    inferInstance
theorem derive9312Rule3 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
theorem derive9312Rule4 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9312Rule5 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9312Rule6 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9312 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : SecondCountableTopology X) (h4 :
    TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.FunctionallyHausdorffSpace X) ∧
    (¬(TopologyByExample.CountablyParacompactSpace X)) := by
  have h5 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive9312Rule0 X t h0)
  have h6 : LindelofSpace X := (@derive9312Rule2 X t h3)
  have h7 : T1Space X := (@derive9312Rule6 X t h1)
  have h8 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive9312Rule5 X t h7 hx))
  have h9 : ¬(NormalSpace X) := (fun hx ↦ h8 (@derive9312Rule4 X t hx))
  have h10 : ¬(ParacompactSpace X) := (fun hx ↦ h9 (@derive9312Rule3 X t hx h1))
  have h11 : ¬(TopologyByExample.CountablyParacompactSpace X) := (fun hx ↦ h10 (@derive9312Rule1 X
      t h6 hx))
  exact ⟨h4, h5, h11⟩

/-- TBE-OP-9312: witnessed by the closed interval with the K-topology. -/
theorem op9312 : Curated100Frontier9312 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9312 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.secondCountableTopology
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9401Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive9401Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive9401 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T25Space X) ∧
    (¬(RegularSpace X)) := by
  have h3 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive9401Rule1 X t h0)
  have h4 : T25Space X := (@derive9401Rule0 X t h3)
  exact ⟨h2, h4, h1⟩

/-- TBE-OP-9401: witnessed by the closed interval with the K-topology. -/
theorem op9401 : Curated100Frontier9401 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9401 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9447Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive9447Rule1 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive9447 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.FunctionallyHausdorffSpace X) ∧
    (¬(CompletelyRegularSpace X)) := by
  have h3 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive9447Rule0 X t h0)
  have h4 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h1 (@derive9447Rule1 X t hx))
  exact ⟨h2, h3, h4⟩

/-- TBE-OP-9447: witnessed by the closed interval with the K-topology. -/
theorem op9447 : Curated100Frontier9447 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9447 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9559Rule0 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive9559Rule1 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9559Rule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9559Rule3 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9559Rule4 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9559 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) := by
  have h4 : T1Space X := (@derive9559Rule4 X t h1)
  have h5 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive9559Rule3 X t h4 hx))
  have h6 : ¬(NormalSpace X) := (fun hx ↦ h5 (@derive9559Rule2 X t hx))
  have h7 : ¬(CompletelyNormalSpace X) := (fun hx ↦ h6 (@derive9559Rule1 X t hx))
  have h8 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h7 (@derive9559Rule0 X t hx))
  exact ⟨h3, h0, h8⟩

/-- TBE-OP-9559: witnessed by the closed interval with the K-topology. -/
theorem op9559 : Curated100Frontier9559 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9559 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9717Rule0 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9717Rule1 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9717Rule2 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9717Rule3 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9717 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(CompletelyNormalSpace X)) := by
  have h4 : T1Space X := (@derive9717Rule3 X t h1)
  have h5 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive9717Rule2 X t h4 hx))
  have h6 : ¬(NormalSpace X) := (fun hx ↦ h5 (@derive9717Rule1 X t hx))
  have h7 : ¬(CompletelyNormalSpace X) := (fun hx ↦ h6 (@derive9717Rule0 X t hx))
  exact ⟨h3, h0, h7⟩

/-- TBE-OP-9717: witnessed by the closed interval with the K-topology. -/
theorem op9717 : Curated100Frontier9717 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9717 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval

end

end _Consolidated_001

-- Source: ProperSpecializations.lean
section _Consolidated_002

/-!
# Accumulation points from proper specializations

In a homogeneous space a single proper specialization supplies one at
every point. Thus every nonempty subset has an accumulation point.

For a rigid example take the disjoint union of the nonzero finite
multiples of ω in the lower-set topology. Each point specializes to its
successor. Every homeomorphism preserves ranks within the well-orders,
so the order types distinguish the components. Their indices give an
unbounded continuous real function.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ProperSpecializations

open FrontierMined Topology.IsLowerSet

private theorem acc {X : Type} [TopologicalSpace X] {s : Set X} {x y : X} (hx : x ∈ s)
    (h : x ⤳ y) (hne : x ≠ y) : AccPt y (𝓟 s) := by
  apply accPt_iff_nhds.mpr
  intro U hu
  obtain ⟨V, hv, ho, hy⟩ := mem_nhds_iff.mp hu
  exact ⟨x, ⟨hv (h.mem_open ho hy), hx⟩, hne⟩

private theorem t1_of_homogeneous {X : Type} [TopologicalSpace X] [HomogeneousSpace X]
    (h : ¬∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : T1Space X := by
  refine t1Space_iff_specializes_imp_eq.mpr ?_
  intro x y hxy
  by_contra hne
  apply h
  intro s hs
  obtain ⟨z, hz⟩ := hs.nonempty
  obtain ⟨e, he⟩ := HomogeneousSpace.out x z
  exact ⟨e y, acc (he.symm ▸ hz : e x ∈ s) (hxy.map e.continuous) (e.injective.ne hne)⟩

private abbrev Rank := ℕ ×ₗ ℕ

@[ext]
private structure X where
  row : ℕ
  rank : Rank
  bound : (ofLex rank).1 ≤ row

private instance : PartialOrder X where
  le x y := x.row = y.row ∧ x.rank ≤ y.rank
  le_refl x := ⟨rfl, le_rfl⟩
  le_trans x y z h k := ⟨h.1.trans k.1, h.2.trans k.2⟩
  le_antisymm x y h k := X.ext h.1 (le_antisymm h.2 k.2)

private instance : TopologicalSpace X := Topology.lowerSet _
private instance : Topology.IsLowerSet X := ⟨rfl⟩

private theorem rank_lt {x y : X} (h : x < y) : x.rank < y.rank :=
  lt_of_le_not_ge h.le.2 fun he ↦ h.not_ge ⟨h.le.1.symm, he⟩

private instance : WellFoundedLT X := (InvImage.wf X.rank wellFounded_lt).mono
  fun _ _ h ↦ rank_lt h

private instance : ScatteredSpace X := Topology.IsLowerSet.scatteredSpace

private theorem accumulating (s : Set X) (hs : s.Infinite) : ∃ x, AccPt x (𝓟 s) := by
  obtain ⟨x, hx⟩ := hs.nonempty
  let y : X := ⟨x.row, toLex ((ofLex x.rank).1, (ofLex x.rank).2 + 1), x.bound⟩
  have h : x.rank < y.rank := Prod.Lex.right _ (Nat.lt_succ_self _)
  exact ⟨y, acc hx (specializes_iff_le.mpr (show x ≤ y from ⟨rfl, h.le⟩))
    (fun he ↦ h.ne (congrArg X.rank he))⟩

private theorem mono (e : X ≃ₜ X) : StrictMono e :=
  (show Monotone e from fun _ _ h ↦ specializes_iff_le.mp
    ((specializes_iff_le.mpr h).map e.continuous)).strictMono_of_injective e.injective

private theorem rank_le (e : X ≃ₜ X) (x : X) : x.rank ≤ (e x).rank := by
  induction x using WellFoundedLT.induction with
  | ind x ih =>
    by_contra! h
    have hb : (ofLex (e x).rank).1 ≤ (ofLex x.rank).1 := by
      rcases Prod.Lex.lt_iff.mp h with h | h
      · exact h.le
      · exact h.1.le
    let y : X := ⟨x.row, (e x).rank, hb.trans x.bound⟩
    have hy : y < x := lt_of_le_not_ge ⟨rfl, h.le⟩ (fun a ↦ h.not_ge a.2)
    exact (rank_lt (mono e hy)).not_ge (ih y hy)

private theorem rank_eq (e : X ≃ₜ X) (x : X) : (e x).rank = x.rank := by
  exact le_antisymm (by simpa using rank_le e.symm (e x)) (rank_le e x)

private theorem row_le (e : X ≃ₜ X) (x : X) : x.row ≤ (e x).row := by
  let y : X := ⟨x.row, toLex (x.row, 0), le_rfl⟩
  have hr : (e y).row = (e x).row := by
    rcases le_total y.rank x.rank with h | h
    · exact ((mono e).monotone (show y ≤ x from ⟨rfl, h⟩)).1
    · exact ((mono e).monotone (show x ≤ y from ⟨rfl, h⟩)).1.symm
  have h := (e y).bound
  rw [rank_eq, hr] at h
  exact h

private instance : RigidSpace X where
  out e := by
    apply Homeomorph.ext
    intro x
    exact X.ext (le_antisymm (by simpa using row_le e.symm (e x)) (row_le e x)) (rank_eq e x)

private instance : SoberSpace X where
  toT0Space := inferInstance
  sober {F} hi hc := by
    obtain ⟨x, hx, hmin⟩ := exists_minimal_of_wellFoundedLT (· ∈ F) hi.nonempty
    have ho (y : X) : IsOpen (Iic y) := isOpen_iff_isLowerSet.mpr (IsLowerSet.Iic _)
    refine ⟨x, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc) ?_⟩
    intro y hy
    obtain ⟨z, hz, hzx, hzy⟩ := hi.isPreirreducible _ _ (ho x) (ho y)
      ⟨x, hx, self_mem_Iic⟩ ⟨y, hy, self_mem_Iic⟩
    exact specializes_iff_mem_closure.mp (specializes_iff_le.mpr (le_trans (hmin hz hzx) hzy))

private theorem not_pseudo : ¬PseudocompactSpace X := by
  intro h
  let f : C(X, ℝ) := ⟨fun x ↦ x.row, continuous_def.mpr fun U _ ↦
    isOpen_iff_isLowerSet.mpr fun y x h hy ↦ by
      change (x.row : ℝ) ∈ U
      rw [show x.row = y.row from h.1]
      exact hy⟩
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range f).1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  exact hn.not_ge (hb (mem_range_self (f := f) ⟨n, toLex (0, 0), Nat.zero_le _⟩))

public section

/-- TBE-OP-7588. A topological group failing limit point compactness is functionally Hausdorff. -/
theorem op7588 : ¬Curated100Frontier7588 := by
  rintro ⟨Y, t, h, hf, ha⟩
  have : BihomogeneousSpace Y := PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace Y := PolishSpaces.bihomogeneous_homogeneous
  have : T1Space Y := t1_of_homogeneous ha
  obtain ⟨g, hg⟩ := h.out
  let := IsTopologicalGroup.rightUniformSpace Y
  have : CompletelyRegularSpace Y := UniformSpace.toCompletelyRegularSpace
  exact hf inferInstance

/-- TBE-OP-8768. A homogeneous non-$T_1$ space is limit point compact. -/
theorem op8768 : ¬Curated100Frontier8768 := by
  rintro ⟨_, _, _, h, ht⟩
  exact ht (t1_of_homogeneous h)

/-- TBE-OP-8844. A homogeneous non-$T_0$ space is limit point compact. -/
theorem op8844 : ¬Curated100Frontier8844 := by
  rintro ⟨Y, _, _, h, ht⟩
  have : T1Space Y := t1_of_homogeneous h
  exact ht inferInstance

/-- TBE-OP-10171. Limit point compact and scattered, not pseudocompact. -/
theorem op10171 : Curated100Frontier10171 :=
  ⟨X, inferInstance, accumulating, inferInstance, not_pseudo⟩

/-- TBE-OP-10337. Limit point compact and sober, not pseudocompact. -/
theorem op10337 : Curated100Frontier10337 :=
  ⟨X, inferInstance, accumulating, inferInstance, not_pseudo⟩

/-- TBE-OP-10434. A limit point compact d-space that is not pseudocompact. -/
theorem op10434 : Curated100Frontier10434 := by
  have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  exact ⟨X, inferInstance, dSpace_of_wellFilteredSpace, accumulating, not_pseudo⟩

/-- TBE-OP-11120. Limit point compact and rigid, not pseudocompact. -/
theorem op11120 : Curated100Frontier11120 :=
  ⟨X, inferInstance, accumulating, inferInstance, not_pseudo⟩

end

end TopologyByExample.OpenProblems.Solutions.ProperSpecializations

end _Consolidated_002

-- Source: RigidReal.lean
section _Consolidated_003

/-!
# Realcompactness and separation for rigid tree attachments

Attaching the rigid tree to Z gives a closed subspace of the product of
Z with the same attachment to a singleton. Over the base point of the
second factor we keep the entire first factor. Over each tree point we
keep only its prescribed approximation in Z. This preserves regularity
and realcompactness. The closed copy of Z also detects failures of
realcompactness, separation and covering properties.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.RigidReal

open RigidTreeAttachment RigidTreeAttachment.Space S2MillerRefinements

attribute [local instance] NaturalsContinuumPower.separableSpace

noncomputable section

variable {Z : Type} [TopologicalSpace Z] [SeparableSpace Z] [Nonempty Z]

private def collapse : Space Z → Space Unit
  | base _ => base ()
  | tree t => tree t

private theorem collapse_continuous : Continuous (collapse : Space Z → Space Unit) := by
  refine continuous_def.mpr fun S h ↦ ⟨h.1, ?_⟩
  intro z hz
  obtain ⟨U, -, hu, n, hn⟩ := h.2 () hz
  refine ⟨univ, isOpen_univ, trivial, n, ?_⟩
  rintro (x | t) ⟨-, ht⟩
  · exact hz
  · exact hn ⟨show proj (tree t : Space Unit) ∈ U from
      (Subsingleton.elim () _ : () = proj (tree t : Space Unit)) ▸ hu, ht⟩

private def pair (x : Space Z) := (proj x, collapse x)

private theorem pair_inducing : IsInducing (pair (Z := Z)) := by
  apply isInducing_iff_nhds.mpr
  intro x
  refine le_antisymm (map_le_iff_le_comap.mp
    ((continuous_proj.prodMk collapse_continuous).tendsto x)) ?_
  intro S hS
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hS
  cases x with
  | base z =>
    obtain ⟨V, hv, hz, n, hn⟩ := ho.2 z hx
    exact ⟨V ×ˢ tailSet Unit n, (hv.prod (tail_clopen n).2).mem_nhds ⟨hz, trivial⟩,
      by rintro (y | t) ⟨h, ht⟩ <;> exact hu (hn ⟨h, ht⟩)⟩
  | tree t =>
    have hv := (tree_openEmbedding (Z := Unit)).isOpenMap _ ho.1
    refine ⟨univ ×ˢ (tree '' (tree ⁻¹' U)), (isOpen_univ.prod hv).mem_nhds
      ⟨trivial, t, hx, rfl⟩, ?_⟩
    rintro (z | s) ⟨-, r, hr, e⟩
    · cases e
    · obtain rfl := tree.inj e
      exact hu hr

private theorem pair_closed [T2Space Z] : IsClosedEmbedding (pair (Z := Z)) := by
  refine ⟨⟨pair_inducing, ?_⟩, ?_⟩
  · rintro (x | x) (y | y) h
    · exact congrArg base (congrArg Prod.fst h)
    · cases congrArg Prod.snd h
    · cases congrArg Prod.snd h
    · exact congrArg tree (tree.inj (congrArg Prod.snd h))
  · let A : Set (Z × Tree) := {p | p.1 ≠ proj (tree p.2 : Space Z)}
    have ho : IsOpen A := isOpen_ne_fun continuous_fst
      (continuous_proj.comp (tree_openEmbedding.continuous.comp continuous_snd))
    have he : (range (pair (Z := Z)))ᶜ = Prod.map id tree '' A := by
      ext ⟨z, x⟩
      constructor
      · intro h
        cases x with
        | base u => exact (h ⟨base z, rfl⟩).elim
        | tree t => exact ⟨(z, t), fun e ↦ h ⟨tree t, Prod.ext e.symm rfl⟩, rfl⟩
      · rintro ⟨⟨y, t⟩, ht, e⟩ ⟨s, hs⟩
        have h := hs.trans e.symm
        cases s with
        | base u => cases congrArg Prod.snd h
        | tree r =>
          obtain rfl := tree.inj (congrArg Prod.snd h)
          exact ht (congrArg Prod.fst h.symm)
    apply isOpen_compl_iff.mp
    rw [he]
    exact ((Homeomorph.refl Z).isOpenMap.prodMap tree_openEmbedding.isOpenMap) _ ho


private instance : RealcompactSpace Power := by
  let : Countable (Space Unit) :=
    Function.Surjective.countable (f := Sum.elim (base : Unit → Space Unit) tree)
      (by rintro (x | t)
          · exact ⟨.inl x, rfl⟩
          · exact ⟨.inr t, rfl⟩)
  have : RealcompactSpace (Space Unit) := realcompactSpace_of_lindelofSpace
  have : RealcompactSpace ℕ := realcompactSpace_of_lindelofSpace
  exact .of_closedEmbedding pair_closed

private instance : Nonempty MADPsiSpace := ⟨PsiSpace.nat 0⟩

private theorem mad_nonreal : ¬RealcompactSpace (Space MADPsiSpace) :=
  fun _ ↦ MADPsiSpace.not_realcompactSpace (.of_closedEmbedding base_closedEmbedding)

private instance : Nonempty RatNiemytzkiCorkscrew := ⟨.neg⟩

private abbrev Screw := Space RatNiemytzkiCorkscrew

private instance : RegularSpace Screw := pair_inducing.regularSpace

private theorem nonfunctional : ¬FunctionallyHausdorffSpace Screw :=
  fun _ ↦ RatNiemytzkiCorkscrew.not_functionallyHausdorffSpace
    (.of_injective_continuous base_closedEmbedding.injective continuous_base)

end

open FrontierMined

public section

/-- TBE-OP-6921. A rigid zero-dimensional space failing realcompactness. -/
theorem op6921 : Curated100Frontier6921 :=
  ⟨Space MADPsiSpace, inferInstance, inferInstance, inferInstance, mad_nonreal⟩

/-- TBE-OP-7259. A realcompact rigid space failing full normality. -/
theorem op7259 : Curated100Frontier7259 :=
  ⟨Power, inferInstance, inferInstance, inferInstance,
    fun h ↦ Power.not_normal (normalSpace_of_fullyNormalSpace h)⟩

/-- TBE-OP-7329. A realcompact rigid space failing countable metacompactness. -/
theorem op7329 : Curated100Frontier7329 :=
  ⟨Power, inferInstance, inferInstance, inferInstance, Power.not_countablyMetacompact⟩

/-- TBE-OP-7340. A regular rigid space failing complete regularity. -/
theorem op7340 : Curated100Frontier7340 :=
  ⟨Screw, inferInstance, inferInstance, inferInstance, fun _ ↦ nonfunctional inferInstance⟩

/-- TBE-OP-7465. A regular rigid space failing functional Hausdorff separation. -/
theorem op7465 : Curated100Frontier7465 :=
  ⟨Screw, inferInstance, inferInstance, inferInstance, nonfunctional⟩

/-- TBE-OP-7468. A realcompact rigid space failing normality. -/
theorem op7468 : Curated100Frontier7468 :=
  ⟨Power, inferInstance, inferInstance, inferInstance, Power.not_normal⟩

/-- TBE-OP-7473. A realcompact rigid space failing countable paracompactness. -/
theorem op7473 : Curated100Frontier7473 :=
  ⟨Power, inferInstance, inferInstance, inferInstance,
    fun _ ↦ Power.not_countablyMetacompact inferInstance⟩

/-- TBE-OP-7474. A realcompact rigid space failing metacompactness. -/
theorem op7474 : Curated100Frontier7474 :=
  ⟨Power, inferInstance, inferInstance, inferInstance,
    fun _ ↦ Power.not_countablyMetacompact inferInstance⟩

/-- TBE-OP-7481. A rigid Urysohn space failing functional Hausdorff separation. -/
theorem op7481 : Curated100Frontier7481 :=
  ⟨Screw, inferInstance, inferInstance, inferInstance, nonfunctional⟩

/-- TBE-OP-7492. A rigid Hausdorff space failing functional Hausdorff separation. -/
theorem op7492 : Curated100Frontier7492 :=
  ⟨Screw, inferInstance, inferInstance, inferInstance, nonfunctional⟩

/-- TBE-OP-7751. A rigid Hausdorff space failing Urysohn separation. -/
theorem op7751 : Curated100Frontier7751 :=
  ⟨Space IrrationalSlope, inferInstance, inferInstance, inferInstance,
    fun _ ↦ IrrationalSlope.not_t25Space base_closedEmbedding.isEmbedding.t25Space⟩

/-- TBE-OP-7988. A completely regular rigid space failing realcompactness. -/
theorem op7988 : Curated100Frontier7988 :=
  ⟨Space MADPsiSpace, inferInstance, inferInstance, inferInstance, mad_nonreal⟩

/-- TBE-OP-8941. A regular rigid space failing realcompactness. -/
theorem op8941 : Curated100Frontier8941 :=
  ⟨Space MADPsiSpace, inferInstance, inferInstance, inferInstance, mad_nonreal⟩

end

end TopologyByExample.OpenProblems.Solutions.RigidReal

end _Consolidated_003

-- Source: TbeOp6680/Integers.lean
section _Consolidated_004

/-!
# Further properties of the ordered group of finitely supported integer functions

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples

open FrontierMined IntegerGroup

private theorem not_second_category : ¬¬IsMeagre (Set.univ : Set Space) :=
  not_not.mpr isMeagre_univ

private theorem has_pSpace : PSpace Space := inferInstance

private theorem has_t2 : T2Space Space := inferInstance

private theorem has_lindelof : LindelofSpace Space := inferInstance

private theorem has_normal : NormalSpace Space :=
  PSpace.normalSpace_of_lindelofSpace

private theorem has_regular : RegularSpace Space :=
  PSpace.regularSpace_of_lindelofSpace

private theorem has_paracompact : ParacompactSpace Space := by
  have := has_regular
  exact paracompactSpace_of_regularSpace_of_lindelofSpace

private theorem has_fullyT4 : FullyT4Space Space := by
  have := has_normal
  have := has_paracompact
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

private theorem has_t1 : T1Space Space :=
  inferInstance

private theorem has_fullyNormal : FullyT4Space Space ∧ T1Space Space := by
  have := has_fullyT4
  have := has_t1
  exact fullyNormalSpace_of_fullyT4Space_of_t1Space

private theorem has_anticompact : AnticompactSpace Space := by
  have := has_t1
  exact anticompactSpace_of_pSpace_of_t1Space

private theorem has_sequentiallyDiscrete : SequentiallyDiscreteSpace Space := by
  have := has_t1
  exact PSpace.sequentiallyDiscreteSpace

private theorem has_admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure Space :=
  inferInstance

private theorem has_completelyRegular : CompletelyRegularSpace Space :=
  completelyRegularSpace_of_admitsGroup

private theorem has_t0 : T0Space Space := by
  have := has_t1
  exact inferInstance

private theorem has_realcompact : RealcompactSpace Space := by
  have := has_completelyRegular
  have := has_t0
  exact realcompactSpace_of_lindelofSpace

private theorem no_gdeltaPoints : ¬(∀ x : Space, IsGδ ({x} : Set Space)) := by
  intro h
  apply not_discreteTopology
  exact discreteTopology_of_pSpace_of_gdeltaPoints h

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Space) := by
  intro h
  have := has_t1
  apply no_gdeltaPoints
  exact gdeltaPoints_of_perfectlyNormal

private theorem no_metrizable : ¬(MetrizableSpace Space) := by
  intro h
  apply no_perfectlyNormal
  exact inferInstance

private theorem no_countableTightness : ¬(CountablyTightSpace Space) := by
  intro h
  have := has_t1
  apply not_discreteTopology
  exact PSpace.discrete_of_countablyTight

private theorem no_sequential : ¬(SequentialSpace Space) := by
  intro h
  apply no_countableTightness
  exact CompactHausdorff.sequential_countablyTight

private theorem has_bihomogeneous : BihomogeneousSpace Space :=
  PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

private theorem has_homogeneous : HomogeneousSpace Space := by
  have := has_bihomogeneous
  exact PolishSpaces.bihomogeneous_homogeneous

private theorem no_firstCountable : ¬(FirstCountableTopology Space) := by
  intro h
  have := has_t1
  apply no_gdeltaPoints
  exact gdeltaPoints_of_firstCountable

private theorem no_countableChainCondition : ¬(∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧
    s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro h
  apply no_firstCountable
  exact firstCountableTopology_of_linearlyOrderable_of_ccc linearlyOrderable h

private theorem has_radial : RadialSpace Space :=
  CompactHausdorff.linearlyOrderable_radial linearlyOrderable

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace Space := by
  have := has_completelyRegular
  have := has_t0
  exact inferInstance

private theorem no_hasNontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence Space) := by
  have := has_anticompact
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem has_urysohn : T25Space Space := by
  have := has_t0
  have := has_regular
  exact t25Space_of_t0Space_of_regularSpace

private theorem no_gdeltaDiagonal : ¬(IsGδ (Set.diagonal Space)) := by
  intro h
  apply no_gdeltaPoints
  exact gdeltaPoints_of_gdeltaDiagonal h

private theorem no_submetrizable : ¬(SubmetrizableSpace Space) := by
  intro h
  apply no_gdeltaDiagonal
  exact gdeltaDiagonal_of_submetrizable

/-- TBE-OP-8088 follows from the ordered group of finitely supported integer functions. -/
theorem op8088 : Curated100Frontier8088 :=
  ⟨Space, inferInstance, has_fullyNormal, has_pSpace, not_baireSpace⟩

/-- TBE-OP-8108 follows from the ordered group of finitely supported integer functions. -/
theorem op8108 : Curated100Frontier8108 :=
  ⟨Space, inferInstance, ⟨inferInstance, inferInstance⟩,
    has_pSpace, not_baireSpace⟩

/-- TBE-OP-8353 follows from the ordered group of finitely supported integer functions. -/
theorem op8353 : Curated100Frontier8353 :=
  ⟨Space, inferInstance, has_anticompact, ⟨inferInstance, inferInstance⟩,
    not_baireSpace⟩

/-- TBE-OP-8448 follows from the ordered group of finitely supported integer functions. -/
theorem op8448 : Curated100Frontier8448 :=
  ⟨Space, inferInstance, ⟨inferInstance, inferInstance⟩,
    has_sequentiallyDiscrete, not_baireSpace⟩

/-- TBE-OP-8507 follows from the ordered group of finitely supported integer functions. -/
theorem op8507 : Curated100Frontier8507 :=
  ⟨Space, inferInstance, has_pSpace, has_realcompact, not_baireSpace⟩

/-- TBE-OP-8769 follows from the ordered group of finitely supported integer functions. -/
theorem op8769 : Curated100Frontier8769 :=
  ⟨Space, inferInstance, ⟨inferInstance, inferInstance⟩,
    no_metrizable, not_second_category⟩

/-- TBE-OP-8859 follows from the ordered group of finitely supported integer functions. -/
theorem op8859 : Curated100Frontier8859 :=
  ⟨Space, inferInstance, ⟨inferInstance, inferInstance⟩,
    not_second_category, no_sequential⟩

/-- TBE-OP-9025 follows from the ordered group of finitely supported integer functions. -/
theorem op9025 : Curated100Frontier9025 :=
  ⟨Space, inferInstance, has_homogeneous, has_lindelof, no_countableChainCondition⟩

/-- TBE-OP-9304 follows from the ordered group of finitely supported integer functions. -/
theorem op9304 : Curated100Frontier9304 :=
  ⟨Space, inferInstance, has_completelyRegular, has_pSpace, not_baireSpace⟩

/-- TBE-OP-9339 follows from the ordered group of finitely supported integer functions. -/
theorem op9339 : Curated100Frontier9339 :=
  ⟨Space, inferInstance, has_radial, not_second_category, no_sequential⟩

/-- TBE-OP-9434 follows from the ordered group of finitely supported integer functions. -/
theorem op9434 : Curated100Frontier9434 :=
  ⟨Space, inferInstance, has_functionallyHausdorff, has_pSpace, not_baireSpace⟩

/-- TBE-OP-9602 follows from the ordered group of finitely supported integer functions. -/
theorem op9602 : Curated100Frontier9602 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, has_lindelof,
    no_countableChainCondition⟩

/-- TBE-OP-9638 follows from the ordered group of finitely supported integer functions. -/
theorem op9638 : Curated100Frontier9638 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, not_baireSpace,
    no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-9774 follows from the ordered group of finitely supported integer functions. -/
theorem op9774 : Curated100Frontier9774 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, has_anticompact,
    not_second_category⟩

/-- TBE-OP-9777 follows from the ordered group of finitely supported integer functions. -/
theorem op9777 : Curated100Frontier9777 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, has_sequentiallyDiscrete,
    not_second_category⟩

/-- TBE-OP-9808 follows from the ordered group of finitely supported integer functions. -/
theorem op9808 : Curated100Frontier9808 :=
  ⟨Space, inferInstance, has_radial, not_baireSpace, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-9819 follows from the ordered group of finitely supported integer functions. -/
theorem op9819 : Curated100Frontier9819 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, has_anticompact, not_baireSpace⟩

/-- TBE-OP-9821 follows from the ordered group of finitely supported integer functions. -/
theorem op9821 : Curated100Frontier9821 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, has_sequentiallyDiscrete,
    not_baireSpace⟩

/-- TBE-OP-9874 follows from the ordered group of finitely supported integer functions. -/
theorem op9874 : Curated100Frontier9874 :=
  ⟨Space, inferInstance, has_radial, has_sequentiallyDiscrete, not_baireSpace⟩

/-- TBE-OP-9909 follows from the ordered group of finitely supported integer functions. -/
theorem op9909 : Curated100Frontier9909 :=
  ⟨Space, inferInstance, ⟨inferInstance, inferInstance⟩,
    no_perfectlyNormal, not_second_category⟩

/-- TBE-OP-10053 follows from the ordered group of finitely supported integer functions. -/
theorem op10053 : Curated100Frontier10053 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure,
    no_hasNontrivialConvergentSequence, not_second_category⟩

/-- TBE-OP-10237 follows from the ordered group of finitely supported integer functions. -/
theorem op10237 : Curated100Frontier10237 :=
  ⟨Space, inferInstance, has_pSpace, has_urysohn, not_baireSpace⟩

/-- TBE-OP-10271 follows from the ordered group of finitely supported integer functions. -/
theorem op10271 : Curated100Frontier10271 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, has_pSpace, not_baireSpace⟩

/-- TBE-OP-10418 follows from the ordered group of finitely supported integer functions. -/
theorem op10418 : Curated100Frontier10418 :=
  ⟨Space, inferInstance, has_admitsTopologicalGroupStructure, has_pSpace, not_second_category⟩

/-- TBE-OP-10653 follows from the ordered group of finitely supported integer functions. -/
theorem op10653 : Curated100Frontier10653 :=
  ⟨Space, inferInstance, has_anticompact, has_radial, not_baireSpace⟩

/-- TBE-OP-10759 follows from the ordered group of finitely supported integer functions. -/
theorem op10759 : Curated100Frontier10759 :=
  ⟨Space, inferInstance, ⟨inferInstance, inferInstance⟩,
    not_second_category, no_submetrizable⟩

end TopologyByExample.OpenProblems.Solutions.IntegerGroupExamples

end

end _Consolidated_004

-- Source: UltrafilterCantorNotSober.lean
section _Consolidated_005

/-!
# Biconnected non-sober witnesses from `CompactUltrafilterCantor`

`TopologyByExample.CompactUltrafilterCantor` is a compact `T₁` biconnected space that is not
strongly connected. Its copy of `ℕ` carries the trace of a free ultrafilter: every open set meeting
it meets it in a member of the ultrafilter, so it is preirreducible and its closure is an
irreducible closed set. In a `T₁` space the closure of a point is the point, so this closed set,
which contains every point of `ℕ`, has no generic point, and the space is not sober. Its underlying
set is `{∞} ⊔ ℕ ⊔ C × C` with `C` the Cantor set, so it has cardinality `𝔠`.

This settles `TBE-OP-11096` (biconnected, cardinality `𝔠`, not sober) and `TBE-OP-10298`
(biconnected, not sober, not strongly connected).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Cardinal

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.UltrafilterCantorNotSober

open CompactUltrafilterCantor

/-- The copy of `ℕ` in `CompactUltrafilterCantor` is preirreducible. -/
theorem isPreirreducible_range_nat :
    IsPreirreducible (range nat : Set CompactUltrafilterCantor) := by
  rintro u v hu hv ⟨_, ⟨m, rfl⟩, hmu⟩ ⟨_, ⟨k, rfl⟩, hkv⟩
  have hU := (isOpen_iff.mp hu).1 ⟨m, hmu⟩
  have hV := (isOpen_iff.mp hv).1 ⟨k, hkv⟩
  obtain ⟨n, hnu, hnv⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
  exact ⟨nat n, ⟨n, rfl⟩, hnu, hnv⟩

/-- `CompactUltrafilterCantor` is not sober. -/
theorem not_soberSpace : ¬SoberSpace CompactUltrafilterCantor := by
  intro _
  have hirr : IsIrreducible (closure (range nat : Set CompactUltrafilterCantor)) :=
    ⟨⟨nat 0, subset_closure ⟨0, rfl⟩⟩, isPreirreducible_range_nat.closure⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr isClosed_closure
  rw [IsGenericPoint, closure_singleton] at hx
  have h0 : nat 0 ∈ ({x} : Set CompactUltrafilterCantor) := hx ▸ subset_closure ⟨0, rfl⟩
  have h1 : nat 1 ∈ ({x} : Set CompactUltrafilterCantor) := hx ▸ subset_closure ⟨1, rfl⟩
  have h01 : (nat 0 : CompactUltrafilterCantor) = nat 1 := h0.trans h1.symm
  cases h01

/-- `CompactUltrafilterCantor` is in bijection with `Option ℕ ⊕ C × C`. -/
def equivSum : CompactUltrafilterCantor ≃ Option ℕ ⊕ ((ℕ → Bool) × (ℕ → Bool)) where
  toFun
    | infty => .inl none
    | nat n => .inl (some n)
    | pt p => .inr (p.fst, p.snd)
  invFun
    | .inl none => infty
    | .inl (some n) => nat n
    | .inr p => pt ⟨p.1, p.2⟩
  left_inv x := by cases x <;> rfl
  right_inv x := by rcases x with (_ | _) | _ <;> rfl

/-- `CompactUltrafilterCantor` has cardinality `𝔠`. -/
theorem mk_eq_continuum : #CompactUltrafilterCantor = 𝔠 := by
  rw [Cardinal.mk_congr equivSum, Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.mk_option]
  simp only [Cardinal.lift_id, Cardinal.mk_pi, Cardinal.mk_bool, Cardinal.prod_const,
    Cardinal.mk_nat]
  rw [Cardinal.two_power_aleph0, Cardinal.continuum_mul_self,
    Cardinal.add_eq_right Cardinal.aleph0_le_continuum]
  rw [Cardinal.add_one_eq le_rfl]
  exact Cardinal.aleph0_le_continuum

/-- TBE-OP-11096: a biconnected space of cardinality `𝔠` that is not sober. -/
theorem op11096 : Curated100Frontier11096 :=
  ⟨CompactUltrafilterCantor, inferInstance, biconnectedSpace, mk_eq_continuum, not_soberSpace⟩

/-- TBE-OP-10298: a biconnected space that is neither sober nor strongly connected. -/
theorem op10298 : Curated100Frontier10298 :=
  ⟨CompactUltrafilterCantor, inferInstance, biconnectedSpace, not_soberSpace,
    not_stronglyConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.UltrafilterCantorNotSober

end

end _Consolidated_005

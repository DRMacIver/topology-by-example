/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard01
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
import TopologyByExample.Spaces.DoubleArrow
import TopologyByExample.Spaces.FranklinRajagopalan
import TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Spaces.RigidCWComponent
import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompleteArcSpace
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.Consolidated.Sweep29
public import TopologyByExample.Theorems.ContinuumSequentialFanWeight
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.ForcingBaseTwin092
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.Katetov
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.NewHelperBaseMainClosures
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderConnectedIntervals
import TopologyByExample.Theorems.OrdinalPerfectNormality
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.ParacompactScattered
public import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SequentiallyDiscretePSpace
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
public import TopologyByExample.Theorems.SparseTwin023
import TopologyByExample.Theorems.SparseTwin044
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
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TailCleanupMainClosures
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.TripleCW
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WeakConvergence
public import TopologyByExample.Theorems.ZeroSetCompactness

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer006`

DAG-level domain-clustered bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CuratedRefutations/LinearlyOrderable.lean
section _Consolidated_001

/-!
# Linearly ordered spaces: sequential discreteness and total separation

A sequentially discrete linearly ordered space is a P-space, hence zero-dimensional, totally
separated and (being `T₁`) anticompact. An extremally disconnected Hausdorff space and an
anticompact `T₁` space are sequentially discrete, so both hypotheses lead to the same
conclusions for linearly ordered spaces.

A totally disconnected linearly ordered space is totally separated, and so is a linearly ordered
space that is meagre in itself. A connected space that is totally disconnected has at most one
point, and a nonempty such space has an isolated point and is therefore not meagre in itself.
So a connected linearly ordered space (for instance a contractible or simply connected one, or one
with the fixed-point property) is of the second category.

This answers the following questions of the catalogue negatively, with no set-theoretic
hypothesis: TBE-OP-8116, 8330 (extremally disconnected linearly ordered spaces); 8315, 8327,
8375, 8588, 9372 (anticompact linearly ordered spaces); 8385 (sequentially discrete linearly
ordered spaces); 10469, 7611, 7626, 7917 (linearly ordered spaces of the first category); 10603,
10860 (scattered or totally disconnected linearly ordered spaces).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedRefutations.LinearlyOrderable

open FrontierMined

/-! ### Sequentially discrete linearly ordered spaces -/

/-- TBE-OP-8330. An extremally disconnected linearly ordered space is a P-space. -/
theorem disproved8330 : ¬ Curated100Frontier8330 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := X)
  exact h SequentiallyDiscreteSpace.pSpace_of_orderTopology

/-- TBE-OP-8116. An extremally disconnected linearly ordered space is anticompact. -/
theorem disproved8116 : ¬ Curated100Frontier8116 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := X)
  have := SequentiallyDiscreteSpace.pSpace_of_orderTopology (X := X)
  exact h anticompactSpace_of_pSpace_of_t1Space

/-- TBE-OP-9372. An anticompact linearly ordered space is a P-space. -/
theorem disproved9372 : ¬ Curated100Frontier9372 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := X)
  exact h SequentiallyDiscreteSpace.pSpace_of_orderTopology

/-- TBE-OP-8588. An anticompact linearly ordered space is zero-dimensional. -/
theorem disproved8588 : ¬ Curated100Frontier8588 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := X)
  exact h SequentiallyDiscreteSpace.zeroDimensionalSpace_of_orderTopology

/-- TBE-OP-8375. An anticompact linearly ordered space is totally separated. -/
theorem disproved8375 : ¬ Curated100Frontier8375 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := X)
  exact h SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology

/-- TBE-OP-8327. An anticompact linearly ordered space is totally disconnected. -/
theorem disproved8327 : ¬ Curated100Frontier8327 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := X)
  have := SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology (X := X)
  exact h inferInstance

/-- TBE-OP-8315. An anticompact linearly ordered space has a countable dispersion set. -/
theorem disproved8315 : ¬ Curated100Frontier8315 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := X)
  have := SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology (X := X)
  exact h inferInstance

/-- TBE-OP-8385. A sequentially discrete linearly ordered space has a countable dispersion set. -/
theorem disproved8385 : ¬ Curated100Frontier8385 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  have := SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology (X := X)
  exact h inferInstance

/-! ### Total separation and category -/

/-- TBE-OP-10860. A totally disconnected linearly ordered space is totally separated. -/
theorem disproved10860 : ¬ Curated100Frontier10860 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h totallySeparatedSpace_of_orderTopology

/-- TBE-OP-10603. A scattered linearly ordered space is totally separated. -/
theorem disproved10603 : ¬ Curated100Frontier10603 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h totallySeparatedSpace_of_orderTopology

/-- TBE-OP-10469. A linearly ordered space of the first category has a countable dispersion
set. -/
theorem disproved10469 : ¬ Curated100Frontier10469 := by
  rintro ⟨X, _, ⟨o, ho⟩, h, hm⟩
  have := totallySeparatedSpace_of_isMeagre_univ (not_not.1 hm)
  exact h inferInstance

/-- TBE-OP-7611. A contractible linearly ordered space is of the second category. -/
theorem disproved7611 : ¬ Curated100Frontier7611 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, hm⟩
  have := PolishSpaces.nonempty_of_contractible (X := X)
  have := PolishSpaces.contractible_pathPreconnected (X := X)
  exact hm not_isMeagre_univ_of_preconnectedSpace

/-- TBE-OP-7626. A simply connected linearly ordered space is of the second category. -/
theorem disproved7626 : ¬ Curated100Frontier7626 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, hm⟩
  have := CWComplexes.simplyConnected_connected (X := X)
  exact hm not_isMeagre_univ_of_preconnectedSpace

/-- TBE-OP-7917. A linearly ordered space with the fixed-point property is of the second
category. -/
theorem disproved7917 : ¬ Curated100Frontier7917 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, hm⟩
  have := PolishSpaces.nonempty_of_fixedPointProperty (X := X)
  have := PolishSpaces.fixedPointProperty_preconnected (X := X)
  exact hm not_isMeagre_univ_of_preconnectedSpace

end TopologyByExample.OpenProblems.Solutions.CuratedRefutations.LinearlyOrderable

end

end _Consolidated_001

-- Source: ExploitAudit/CuratedWitnessContinuumSequentialFan.lean
section _Consolidated_002

/-!
# Curated frontier rows witnessed by the continuum sequential fan

Each row below asks for a space with listed properties, one of which is weight greater than the
continuum. The continuum sequential fan has them: its weight exceeds the continuum by a diagonal
argument, and the remaining properties are its recorded properties and their consequences under the
library's implication theorems.

Found by the leaderboard-exploit audit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.CoreProductTransfers (continuumSequentialFan_not_weightAtMostContinuum)


theorem derive10009 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (PerfectlyNormalSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  exact ⟨h0, h1, h2⟩

/-- TBE-OP-10009: witnessed by the continuum sequential fan. -/
theorem op10009 : Curated100Frontier10009 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10009 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10010Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X]
    [T1Space X] :
    TotallyDisconnectedSpace X :=
    inferInstance
theorem derive10010Rule1 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance
theorem derive10010Rule2 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive10010Rule3 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive10010 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : TopologyByExample.ScatteredSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TotallyDisconnectedSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : R0Space X := (@derive10010Rule2 X t h1)
  have h5 : T0Space X := (@derive10010Rule3 X t h2)
  have h6 : T1Space X := (@derive10010Rule1 X t h4 h5)
  have h7 : TotallyDisconnectedSpace X := (@derive10010Rule0 X t h2 h6)
  exact ⟨h0, h7, h3⟩

/-- TBE-OP-10010: witnessed by the continuum sequential fan. -/
theorem op10010 : Curated100Frontier10010 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10010 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10560Rule0 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive10560 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (CompletelyNormalSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h3 : CompletelyNormalSpace X := (@derive10560Rule0 X t h1)
  exact ⟨h0, h3, h2⟩

/-- TBE-OP-10560: witnessed by the continuum sequential fan. -/
theorem op10560 : Curated100Frontier10560 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10560 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10561Rule0 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight
theorem derive10561Rule1 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance
theorem derive10561 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : FrechetUrysohnSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.CountablyTightSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h3 : SequentialSpace X := (@derive10561Rule1 X t h1)
  have h4 : TopologyByExample.CountablyTightSpace X := (@derive10561Rule0 X t h3)
  exact ⟨h0, h4, h2⟩

/-- TBE-OP-10561: witnessed by the continuum sequential fan. -/
theorem op10561 : Curated100Frontier10561 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10561 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      inferInstance
      continuumSequentialFan_not_weightAtMostContinuum⟩


theorem derive10562 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : FrechetUrysohnSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (FrechetUrysohnSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  exact ⟨h0, h1, h2⟩

/-- TBE-OP-10562: witnessed by the continuum sequential fan. -/
theorem op10562 : Curated100Frontier10562 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10562 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      inferInstance
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10563Rule0 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    inferInstance
theorem derive10563Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X]
    [T1Space X] :
    TotallyDisconnectedSpace X :=
    inferInstance
theorem derive10563Rule2 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance
theorem derive10563Rule3 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive10563Rule4 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive10563 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : TopologyByExample.ScatteredSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.HasCountableDispersionSet X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : R0Space X := (@derive10563Rule3 X t h1)
  have h5 : T0Space X := (@derive10563Rule4 X t h2)
  have h6 : T1Space X := (@derive10563Rule2 X t h4 h5)
  have h7 : TotallyDisconnectedSpace X := (@derive10563Rule1 X t h2 h6)
  have h8 : TopologyByExample.HasCountableDispersionSet X := (@derive10563Rule0 X t h7)
  exact ⟨h0, h8, h3⟩

/-- TBE-OP-10563: witnessed by the continuum sequential fan. -/
theorem op10563 : Curated100Frontier10563 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10563 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10564Rule0 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    inferInstance
theorem derive10564Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X]
    [T1Space X] :
    TotallyDisconnectedSpace X :=
    inferInstance
theorem derive10564Rule2 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance
theorem derive10564Rule3 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive10564Rule4 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive10564 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : TopologyByExample.ScatteredSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.TotallyPathDisconnectedSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : R0Space X := (@derive10564Rule3 X t h1)
  have h5 : T0Space X := (@derive10564Rule4 X t h2)
  have h6 : T1Space X := (@derive10564Rule2 X t h4 h5)
  have h7 : TotallyDisconnectedSpace X := (@derive10564Rule1 X t h2 h6)
  have h8 : TopologyByExample.TotallyPathDisconnectedSpace X := (@derive10564Rule0 X t h7)
  exact ⟨h0, h8, h3⟩

/-- TBE-OP-10564: witnessed by the continuum sequential fan. -/
theorem op10564 : Curated100Frontier10564 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10564 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10565Rule0 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]
    [TopologyByExample.ScatteredSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace
theorem derive10565Rule1 (X : Type u) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
    inferInstance
theorem derive10565Rule2 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive10565Rule3 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
theorem derive10565Rule4 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem derive10565Rule5 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive10565Rule6 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive10565Rule7 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive10565Rule8 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive10565 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : ParacompactSpace X) (h2 : PerfectlyNormalSpace X) (h3 : TopologyByExample.ScatteredSpace
    X) (h4 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (ZeroDimensionalSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h5 : CompletelyNormalSpace X := (@derive10565Rule6 X t h2)
  have h6 : NormalSpace X := (@derive10565Rule5 X t h5)
  have h7 : R0Space X := (@derive10565Rule7 X t h2)
  have h8 : CompletelyRegularSpace X := (@derive10565Rule4 X t h6 h7)
  have h9 : T0Space X := (@derive10565Rule8 X t h3)
  have h10 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive10565Rule3 X t h8 h9)
  have h11 : T25Space X := (@derive10565Rule2 X t h10)
  have h12 : T2Space X := (@derive10565Rule1 X t h11)
  have h13 : ZeroDimensionalSpace X := (@derive10565Rule0 X t h1 h12 h3)
  exact ⟨h0, h13, h4⟩

/-- TBE-OP-10565: witnessed by the continuum sequential fan. -/
theorem op10565 : Curated100Frontier10565 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10565 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_paracompact
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10660Rule0 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance
theorem derive10660 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : FrechetUrysohnSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (SequentialSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h3 : SequentialSpace X := (@derive10660Rule0 X t h1)
  exact ⟨h0, h3, h2⟩

/-- TBE-OP-10660: witnessed by the continuum sequential fan. -/
theorem op10660 : Curated100Frontier10660 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10660 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      inferInstance
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10730Rule0 (X : Type u) [TopologicalSpace X] [ParacompactSpace X]
    [PerfectlyNormalSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.hereditarilyParacompact_of_paracompact_perfectlyNormal
theorem derive10730 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : ParacompactSpace X) (h2 : PerfectlyNormalSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.HereditarilyParacompactSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : TopologyByExample.HereditarilyParacompactSpace X := (@derive10730Rule0 X t h1 h2)
  exact ⟨h0, h4, h3⟩

/-- TBE-OP-10730: witnessed by the continuum sequential fan. -/
theorem op10730 : Curated100Frontier10730 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10730 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_paracompact
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10731Rule0 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
theorem derive10731 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : FrechetUrysohnSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.RadialSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h3 : TopologyByExample.RadialSpace X := (@derive10731Rule0 X t h1)
  exact ⟨h0, h3, h2⟩

/-- TBE-OP-10731: witnessed by the continuum sequential fan. -/
theorem op10731 : Curated100Frontier10731 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10731 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      inferInstance
      continuumSequentialFan_not_weightAtMostContinuum⟩


theorem derive11099 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : TopologyByExample.ScatteredSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.ScatteredSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  exact ⟨h0, h1, h2⟩

/-- TBE-OP-11099: witnessed by the continuum sequential fan. -/
theorem op11099 : Curated100Frontier11099 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive11099 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive8793Rule0 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
theorem derive8793Rule1 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem derive8793Rule2 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive8793Rule3 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive8793Rule4 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive8793Rule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive8793 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : TopologyByExample.ScatteredSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.FunctionallyHausdorffSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : CompletelyNormalSpace X := (@derive8793Rule3 X t h1)
  have h5 : NormalSpace X := (@derive8793Rule2 X t h4)
  have h6 : R0Space X := (@derive8793Rule4 X t h1)
  have h7 : CompletelyRegularSpace X := (@derive8793Rule1 X t h5 h6)
  have h8 : T0Space X := (@derive8793Rule5 X t h2)
  have h9 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive8793Rule0 X t h7 h8)
  exact ⟨h0, h9, h3⟩

/-- TBE-OP-8793: witnessed by the continuum sequential fan. -/
theorem op8793 : Curated100Frontier8793 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive8793 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive9203Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive9203Rule1 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
theorem derive9203Rule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem derive9203Rule3 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9203Rule4 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive9203Rule5 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive9203Rule6 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive9203 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : TopologyByExample.ScatteredSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (T25Space X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : CompletelyNormalSpace X := (@derive9203Rule4 X t h1)
  have h5 : NormalSpace X := (@derive9203Rule3 X t h4)
  have h6 : R0Space X := (@derive9203Rule5 X t h1)
  have h7 : CompletelyRegularSpace X := (@derive9203Rule2 X t h5 h6)
  have h8 : T0Space X := (@derive9203Rule6 X t h2)
  have h9 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive9203Rule1 X t h7 h8)
  have h10 : T25Space X := (@derive9203Rule0 X t h9)
  exact ⟨h0, h10, h3⟩

/-- TBE-OP-9203: witnessed by the continuum sequential fan. -/
theorem op9203 : Curated100Frontier9203 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive9203 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive9273Rule0 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9273Rule1 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance
theorem derive9273Rule2 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive9273Rule3 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive9273Rule4 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9273Rule5 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9273Rule6 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive9273 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : TopologyByExample.ScatteredSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (RegularSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : R0Space X := (@derive9273Rule2 X t h1)
  have h5 : T0Space X := (@derive9273Rule3 X t h2)
  have h6 : T1Space X := (@derive9273Rule1 X t h4 h5)
  have h7 : CompletelyNormalSpace X := (@derive9273Rule6 X t h1)
  have h8 : NormalSpace X := (@derive9273Rule5 X t h7)
  have h9 : TopologyByExample.PseudonormalSpace X := (@derive9273Rule4 X t h8)
  have h10 : RegularSpace X := (@derive9273Rule0 X t h6 h9)
  exact ⟨h0, h10, h3⟩

/-- TBE-OP-9273: witnessed by the continuum sequential fan. -/
theorem op9273 : Curated100Frontier9273 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive9273 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive9297Rule0 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem derive9297Rule1 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9297Rule2 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive9297Rule3 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive9297 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (CompletelyRegularSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h3 : CompletelyNormalSpace X := (@derive9297Rule2 X t h1)
  have h4 : NormalSpace X := (@derive9297Rule1 X t h3)
  have h5 : R0Space X := (@derive9297Rule3 X t h1)
  have h6 : CompletelyRegularSpace X := (@derive9297Rule0 X t h4 h5)
  exact ⟨h0, h6, h2⟩

/-- TBE-OP-9297: witnessed by the continuum sequential fan. -/
theorem op9297 : Curated100Frontier9297 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive9297 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive9517Rule0 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.SemiregularSpace X :=
    inferInstance
theorem derive9517Rule1 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9517Rule2 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance
theorem derive9517Rule3 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive9517Rule4 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive9517Rule5 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9517Rule6 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9517Rule7 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive9517 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : TopologyByExample.ScatteredSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.SemiregularSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : R0Space X := (@derive9517Rule3 X t h1)
  have h5 : T0Space X := (@derive9517Rule4 X t h2)
  have h6 : T1Space X := (@derive9517Rule2 X t h4 h5)
  have h7 : CompletelyNormalSpace X := (@derive9517Rule7 X t h1)
  have h8 : NormalSpace X := (@derive9517Rule6 X t h7)
  have h9 : TopologyByExample.PseudonormalSpace X := (@derive9517Rule5 X t h8)
  have h10 : RegularSpace X := (@derive9517Rule1 X t h6 h9)
  have h11 : TopologyByExample.SemiregularSpace X := (@derive9517Rule0 X t h10)
  exact ⟨h0, h11, h3⟩

/-- TBE-OP-9517: witnessed by the continuum sequential fan. -/
theorem op9517 : Curated100Frontier9517 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive9517 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive9787Rule0 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
    inferInstance
theorem derive9787Rule1 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]
    [TopologyByExample.ScatteredSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace
theorem derive9787Rule2 (X : Type u) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
    inferInstance
theorem derive9787Rule3 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive9787Rule4 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
theorem derive9787Rule5 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem derive9787Rule6 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9787Rule7 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive9787Rule8 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive9787Rule9 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive9787 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : ParacompactSpace X) (h2 : PerfectlyNormalSpace X) (h3 : TopologyByExample.ScatteredSpace
    X) (h4 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TotallySeparatedSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h5 : CompletelyNormalSpace X := (@derive9787Rule7 X t h2)
  have h6 : NormalSpace X := (@derive9787Rule6 X t h5)
  have h7 : R0Space X := (@derive9787Rule8 X t h2)
  have h8 : CompletelyRegularSpace X := (@derive9787Rule5 X t h6 h7)
  have h9 : T0Space X := (@derive9787Rule9 X t h3)
  have h10 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive9787Rule4 X t h8 h9)
  have h11 : T25Space X := (@derive9787Rule3 X t h10)
  have h12 : T2Space X := (@derive9787Rule2 X t h11)
  have h13 : ZeroDimensionalSpace X := (@derive9787Rule1 X t h1 h12 h3)
  have h14 : TotallySeparatedSpace X := (@derive9787Rule0 X t h13 h9)
  exact ⟨h0, h14, h4⟩

/-- TBE-OP-9787: witnessed by the continuum sequential fan. -/
theorem op9787 : Curated100Frontier9787 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive9787 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_paracompact
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive9839Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X]
    [T1Space X] :
    TopologyByExample.FullyT4Space X ∧ T1Space X :=
    TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space
theorem derive9839Rule1 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
theorem derive9839Rule2 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9839Rule3 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive9839Rule4 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance
theorem derive9839Rule5 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive9839Rule6 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive9839 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : ParacompactSpace X) (h2 : PerfectlyNormalSpace X) (h3 : TopologyByExample.ScatteredSpace
    X) (h4 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h5 : CompletelyNormalSpace X := (@derive9839Rule3 X t h2)
  have h6 : NormalSpace X := (@derive9839Rule2 X t h5)
  have h7 : TopologyByExample.FullyT4Space X := (@derive9839Rule1 X t h6 h1)
  have h8 : R0Space X := (@derive9839Rule5 X t h2)
  have h9 : T0Space X := (@derive9839Rule6 X t h3)
  have h10 : T1Space X := (@derive9839Rule4 X t h8 h9)
  have h11 : TopologyByExample.FullyT4Space X ∧ T1Space X := (@derive9839Rule0 X t h7 h10)
  exact ⟨h0, h11, h4⟩

/-- TBE-OP-9839: witnessed by the continuum sequential fan. -/
theorem op9839 : Curated100Frontier9839 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive9839 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_paracompact
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan

end

end _Consolidated_002

-- Source: FrontierRemainder.lean
section _Consolidated_003

/-!
# Products of the double arrow and subspaces of complete arc spaces

The square of the double arrow cannot be perfectly normal, since a compact Hausdorff space
with a countable intersection of open sets as its diagonal is metrizable. Multiplication by
Cantor space then rules out complete normality by Katětov's theorem. Both operations preserve
first countability, separability and zero-dimensionality.

In the complete arc space over a separable vertex space, retain all vertices and only the edges
between points of a countable dense set. The resulting closed subspace is separable and locally
connected. Applied to the Franklin–Rajagopalan space, it retains a closed non-Lindelöf subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.FrontierRemainder

open TopologicalSpace FrontierMined

private theorem square_not_perfect : ¬ PerfectlyNormalSpace (DoubleArrow × DoubleArrow) :=
  CompactHausdorff.compact_t2_not_metrizable_prod_not_perfectlyNormal
    DoubleArrow.not_metrizableSpace

/-- TBE-OP-5008. The double arrow square is compact, separable, first countable and
zero-dimensional, but fails perfect normality. -/
theorem op5008 :
    CompactHausdorffRowMUA4x013SeparableAndFirstCountableAndNotPerfectlyNormaHE3E3D4 :=
  ⟨DoubleArrow × DoubleArrow, inferInstance, inferInstance, inferInstance, square_not_perfect,
    inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-5009. Multiplying the square by Cantor space obstructs hereditary paracompactness. -/
theorem op5009 :
    CompactHausdorffRowMUA4x014CountableChainConditionAndFirstCountableAndNotH8570DF := by
  refine ⟨(DoubleArrow × DoubleArrow) × (ℕ → Bool), inferInstance, inferInstance,
    countableChainCondition_of_separableSpace, inferInstance, fun _ ↦ ?_,
    inferInstance, inferInstance⟩
  exact not_completelyNormalSpace_prod square_not_perfect Sweep29E1.tendsto_indicator_singleton
    Sweep29E1.indicator_singleton_ne CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

section SparseGraph

open Set Topology CompleteArcSpace

variable {X : Type*} [TopologicalSpace X]

/-- The closed subspace of the complete arc space retaining all vertices and only those edges
whose two endpoints belong to the prescribed set. -/
def graph (D : Set X) : Set (CompleteArcSpace X) := { z |
  match z with
  | Sum.inl _ => True
  | Sum.inr (e, _) => e.val.1 ∈ D ∧ e.val.2 ∈ D }

/-- The selected vertices and edges form a closed subspace. -/
theorem closed_graph (D : Set X) : IsClosed (graph D) := by
  rw [← isOpen_compl_iff]
  apply isOpen_of_disjoint_range_vertex (W := (graph D)ᶜ) (fun _ h ↦ h trivial)
  intro e
  exact isOpen_const (p := ¬ (e.val.1 ∈ D ∧ e.val.2 ∈ D))

private def vert (D : Set X) (x : X) : graph D := ⟨vertex x, trivial⟩

private theorem vertex_closed (D : Set X) : IsClosedEmbedding (vert D) :=
  (closed_graph D).isClosedEmbedding_subtypeVal.of_comp_iff.mp isClosedEmbedding_vertex

private def incEdge {D : Set X} (e : Edge D) := (⟨(e.val.1.val, e.val.2.val),
  fun h ↦ e.property (Subtype.ext h)⟩ : Edge X)

/-- Countably many edges over a separable vertex set give a separable graph. -/
theorem graph_separable {D : Set X} [Countable D] [SeparableSpace X] :
    SeparableSpace (graph D) := by
  let edge (e : Edge D) (t : OpenI) : graph D :=
    ⟨edgePt (incEdge e) t, e.val.1.property, e.val.2.property⟩
  have hcov : range (vert D) ∪ (⋃ e, range (edge e)) = univ := by
    apply eq_univ_of_forall
    rintro ⟨x | ⟨e, t⟩, hx⟩
    · exact Or.inl (mem_range_self x)
    · let f : Edge D := ⟨(⟨_, hx.1⟩, ⟨_, hx.2⟩), fun h ↦ e.property (congrArg Subtype.val h)⟩
      exact Or.inr (mem_iUnion.2 ⟨f, t, rfl⟩)
  apply isSeparable_univ_iff.1
  rw [← hcov]
  exact (isSeparable_range (vertex_closed D).continuous).union (IsSeparable.iUnion fun e ↦
    isSeparable_range ((continuous_edgePt (incEdge e)).subtype_mk _))

omit [TopologicalSpace X] in
/-- An edge interval lies in a set as soon as its endpoints and interior parameter values do. -/
private theorem arc_maps {e : Edge X} {B : Set unitInterval} {V : Set (CompleteArcSpace X)}
    (h₀ : 0 ∈ B → vertex e.val.1 ∈ V) (h₁ : 1 ∈ B → vertex e.val.2 ∈ V)
    (ht : ∀ s : OpenI, (⟨s.val, s.property.1.le, s.property.2.le⟩ : unitInterval) ∈ B →
      edgePt e s ∈ V) : MapsTo (edgeArcFun e) B V := by
  intro r hr
  by_cases h : r = 0
  · subst r; simpa only [edgeArcFun_zero] using h₀ hr
  by_cases h' : r = 1
  · subst r; simpa only [edgeArcFun_one] using h₁ hr
  let s : OpenI := ⟨r.val, lt_of_le_of_ne r.property.1 (fun he ↦ h (Subtype.ext he.symm)),
    lt_of_le_of_ne r.property.2 (fun he ↦ h' (Subtype.ext he))⟩
  rw [show r = ⟨s.val, s.property.1.le, s.property.2.le⟩ from rfl, edgeArcFun_of_mem_Ioo]
  exact ht s hr

private theorem preconnected_half {D U : Set X} (hd : Dense D) (ho : IsOpen U)
    {a : X} (ha : a ∈ U ∩ D) (ε : X → X → ℝ) :
    IsPreconnected (halfEdgeNbhd U (fun _ ↦ U) ε ∩ graph D) := by
  let N := halfEdgeNbhd U (fun _ ↦ U) ε ∩ graph D
  let A := connectedComponentIn N (vertex a)
  have hbase : vertex a ∈ A := mem_connectedComponentIn ⟨ha.1, trivial⟩
  have hpass {B : Set unitInterval} {e : Edge X} (hc : IsPreconnected B)
      (hm : MapsTo (edgeArcFun e) B N) {r : unitInterval} (hr : r ∈ B)
      (hA : edgeArcFun e r ∈ A) :
      ∀ s ∈ B, edgeArcFun e s ∈ A := by
    have he := connectedComponentIn_eq hA
    intro s hs
    change _ ∈ connectedComponentIn N (vertex a)
    rw [he]
    exact (hc.image _ (continuous_edgeArcFun e).continuousOn).subset_connectedComponentIn
      (mem_image_of_mem _ hr) hm.image_subset (mem_image_of_mem _ hs)
  have hv {u : X} (hu : u ∈ U ∩ D) : vertex u ∈ A := by
    by_cases he : a = u
    · exact he ▸ hbase
    let e : Edge X := ⟨(a, u), he⟩
    have hm : MapsTo (edgeArcFun e) univ N := arc_maps
      (fun _ ↦ ⟨ha.1, trivial⟩) (fun _ ↦ ⟨hu.1, trivial⟩)
      (fun _ _ ↦ ⟨Or.inl ⟨a, ha.1, ha.1, hu.1⟩, ha.2, hu.2⟩)
    simpa only [edgeArcFun_one] using hpass isPreconnected_univ hm (mem_univ 0)
      (by simpa only [edgeArcFun_zero] using hbase) 1 (mem_univ _)
  apply isPreconnected_connectedComponentIn.subset_closure
    (connectedComponentIn_subset N (vertex a))
  rintro (u | ⟨e,t⟩) hz
  · exact closure_mono (image_subset_iff.2 fun _ hu ↦ hv hu)
      (mem_closure_image continuous_vertex.continuousAt (ho.inter_closure ⟨hz.1, hd u⟩))
  · obtain ⟨hc, hb, hd'⟩ := hz
    let r : unitInterval := ⟨t.val, t.property.1.le, t.property.2.le⟩
    change edgePt e t ∈ closure A
    apply subset_closure
    rw [← edgeArcFun_of_mem_Ioo e t]
    change edgeArcFun e r ∈ A
    rcases hc with ⟨_, _, hu, hv'⟩ | ⟨hu, ht⟩ | ⟨hv', ht⟩
    · have hm : MapsTo (edgeArcFun e) univ N := arc_maps (fun _ ↦ ⟨hu, trivial⟩)
        (fun _ ↦ ⟨hv', trivial⟩) fun _ _ ↦ ⟨Or.inl ⟨_, hu, hu, hv'⟩, hb, hd'⟩
      exact hpass isPreconnected_univ hm (mem_univ 0)
        (by simpa only [edgeArcFun_zero] using hv ⟨hu, hb⟩) r (mem_univ _)
    · have hm : MapsTo (edgeArcFun e) (Iic r) N := arc_maps (fun _ ↦ ⟨hu, trivial⟩)
        (fun h ↦ (t.property.2.not_ge (show (1 : ℝ) ≤ t.val from h)).elim)
        fun s hs ↦ ⟨Or.inr (Or.inl ⟨hu, lt_of_le_of_lt (show s.val ≤ t.val from hs) ht⟩),
          hb, hd'⟩
      exact hpass isPreconnected_Iic hm (show (0 : unitInterval) ∈ Iic r from r.property.1)
        (by simpa only [edgeArcFun_zero] using hv ⟨hu, hb⟩) r le_rfl
    · have hm : MapsTo (edgeArcFun e) (Ici r) N := arc_maps
        (fun h ↦ (t.property.1.not_ge (show t.val ≤ 0 from h)).elim) (fun _ ↦ ⟨hv', trivial⟩)
        fun s hs ↦ ⟨Or.inr (Or.inr ⟨hv', lt_of_lt_of_le ht (show t.val ≤ s.val from hs)⟩),
          hb, hd'⟩
      exact hpass isPreconnected_Ici hm (show (1 : unitInterval) ∈ Ici r from r.property.2)
        (by simpa only [edgeArcFun_one] using hv ⟨hv', hd'⟩) r le_rfl

/-- Keeping all edges between a dense set of vertices gives a locally connected graph. -/
theorem graph_locallyConnected {D : Set X} (hd : Dense D) :
    LocallyConnectedSpace (graph D) := by
  classical
  rw [locallyConnectedSpace_iff_connected_subsets]
  rintro ⟨z, hzD⟩ S hS
  obtain ⟨V, hVS, hV, hzV⟩ := mem_nhds_iff.1 hS
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hV
  rcases z with x | ⟨e, t⟩
  · obtain ⟨U, ho, hx, hv, he⟩ := (isOpen_iff.1 hW).2.2.2 x hzV
    obtain ⟨a, haU, haD⟩ := hd.inter_open_nonempty U ho ⟨x, hx⟩
    have hwidth (u v : X) : ∃ r : ℝ, 0 < r ∧
        ∀ hu : u ∈ U, ∀ h : u ≠ v,
          (∀ t : OpenI, t.val < r → edgePt ⟨(u, v), h⟩ t ∈ W) ∧
          (∀ t : OpenI, 1 - r < t.val → edgePt ⟨(v, u), h.symm⟩ t ∈ W) := by
      by_cases h : u ∈ U ∧ u ≠ v
      · obtain ⟨⟨r, hr, hrW⟩, s, hs, hsW⟩ := (isOpen_iff.1 hW).2.2.1 u (hv h.1) v h.2
        exact ⟨min r s, lt_min hr hs, fun _ _ ↦
          ⟨fun t ht ↦ hrW t (ht.trans_le (min_le_left ..)), fun t ht ↦
            hsW t ((sub_le_sub_left (min_le_right ..) _).trans_lt ht)⟩⟩
      · exact ⟨1, one_pos, fun hu huv ↦ (h ⟨hu, huv⟩).elim⟩
    choose ε hε hεW using hwidth
    let C := halfEdgeNbhd U (fun _ ↦ U) ε
    have hC : IsOpen C := isOpen_halfEdgeNbhd ho (fun _ _ ↦ ho) (fun _ hu ↦ hu)
      (fun _ _ ↦ Subset.rfl) (fun u _ v _ ↦ hε u v)
    have hCW : C ⊆ W := by
      rintro (u | ⟨e, s⟩) hu
      · exact hv hu
      · rcases hu with ⟨_, _, h₁, h₂⟩ | ⟨h₁, ht⟩ | ⟨h₂, ht⟩
        · exact he _ h₁ _ h₂ _ s
        · exact (hεW _ _ h₁ e.property).1 s ht
        · exact (hεW _ _ h₂ e.property.symm).2 s ht
    refine ⟨Subtype.val ⁻¹' C, (hC.preimage continuous_subtypeVal).mem_nhds hx, ?_,
      (preimage_mono hCW).trans hVS⟩
    apply IsInducing.subtypeVal.isPreconnected_image.mp
    rw [image_preimage_eq_inter_range, Subtype.range_coe]
    exact preconnected_half hd ho ⟨haU, haD⟩ ε
  · have hWt : edgePt e ⁻¹' W ∈ 𝓝 t :=
      ((isOpen_iff.1 hW).2.1 e).mem_nhds hzV
    obtain ⟨P, hP, hPc, hPW⟩ := locallyConnectedSpace_iff_connected_subsets.1
      (isOpen_Ioo.isOpenEmbedding_subtypeVal.locallyConnectedSpace : LocallyConnectedSpace OpenI)
      t _ hWt
    let emb (s : OpenI) : graph D := ⟨edgePt e s, hzD⟩
    have hEmb : IsOpenEmbedding emb := by
      apply IsOpenEmbedding.of_continuous_injective_isOpenMap
        ((continuous_edgePt e).subtype_mk _)
        (fun _ _ h ↦ edgePt_injective e (congrArg Subtype.val h))
      intro Q hQ
      have hEq : emb '' Q = Subtype.val ⁻¹' (edgePt e '' Q) := by
        ext z
        exact ⟨fun ⟨u, hu, h⟩ ↦ ⟨u, hu, congrArg Subtype.val h⟩,
          fun ⟨u, hu, h⟩ ↦ ⟨u, hu, Subtype.ext h⟩⟩
      rw [hEq]
      exact ((isOpenEmbedding_edgePt e).isOpenMap _ hQ).preimage continuous_subtypeVal
    obtain ⟨O, hOP, hO, htO⟩ := mem_nhds_iff.1 hP
    exact ⟨emb '' P, Filter.mem_of_superset ((hEmb.isOpenMap O hO).mem_nhds
      (mem_image_of_mem emb htO)) (image_mono hOP), hPc.image _ hEmb.continuous.continuousOn,
      fun _ ⟨s, hs, h⟩ ↦ h ▸ hVS (hPW hs)⟩

end SparseGraph

/-- TBE-OP-5157. The sparse graph over the Franklin–Rajagopalan space retains a closed
non-Lindelöf copy of its vertex space while gaining local connectedness. -/
theorem op5157 :
    OtherPropertiesRowMUA5x009RegularAndNormalAndLocallyConnectedAndSeparableH99CCED := by
  let D := Set.range FranklinRajagopalan.nat
  have hD : Countable D := (Set.countable_range _).to_subtype
  have : NormalSpace (graph D) := (closed_graph D).isClosedEmbedding_subtypeVal.normalSpace
  refine ⟨graph D, inferInstance, fun _ ↦ ?_, graph_locallyConnected
    FranklinRajagopalan.dense_range_nat, inferInstance, inferInstance, graph_separable⟩
  have : LindelofSpace FranklinRajagopalan := (vertex_closed D).LindelofSpace
  exact FranklinRajagopalan.not_compactSpace LindelofSpace.compactSpace

end TopologyByExample.OpenProblems.Solutions.FrontierRemainder

end

end _Consolidated_003

-- Source: TbeOp6672/Cut.lean
section _Consolidated_004

/-!
# Further properties of the refined rigid tree

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut

open FrontierMined RigidTreeRefinement

private theorem has_rigid : RigidSpace X := inferInstance

private theorem has_totallySeparated : TotallySeparatedSpace X := inferInstance

private theorem no_completelyRegular : ¬(CompletelyRegularSpace X) := by
  intro h
  apply not_zeroDimensional
  exact inferInstance

private theorem no_regular : ¬(RegularSpace X) := by
  intro h
  apply not_semiregular
  exact inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace X :=
  inferInstance

private theorem no_realcompact : ¬(RealcompactSpace X) := by
  intro h
  apply no_completelyRegular
  exact inferInstance

private theorem has_t2 : T2Space X :=
  inferInstance

private theorem has_t1 : T1Space X := by
  have := has_t2
  exact inferInstance

private theorem has_sequentiallyDiscrete : SequentiallyDiscreteSpace X := inferInstance

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem no_fullyT4 : ¬(FullyT4Space X) := by
  intro h
  apply not_normal
  exact inferInstance

private theorem no_fullyNormal : ¬(FullyT4Space X ∧ T1Space X) := by
  intro h
  apply no_fullyT4
  exact fullyT4Space_of_fullyNormalSpace h

private theorem no_completelyNormal : ¬(CompletelyNormalSpace X) := by
  intro h
  apply not_normal
  exact inferInstance

private theorem has_urysohn : T25Space X :=
  inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace X :=
  inferInstance

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace X) := by
  intro h
  apply no_completelyNormal
  exact inferInstance

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace X :=
  SequentiallyDiscreteSpace.totallyPathDisconnectedSpace

private theorem has_kcSpace : KCSpace X := by
  have := has_t2
  exact kcSpace_of_t2Space

private theorem has_submetrizable : SubmetrizableSpace X := by
  have := has_functionallyHausdorff
  exact submetrizableSpace_of_countable_of_functionallyHausdorffSpace

private theorem no_paracompact : ¬(ParacompactSpace X) := by
  intro h
  have := has_t2
  apply not_normal
  exact normalSpace_of_paracompactSpace_of_t2Space

private theorem has_kcSquare : KCSquare X := by
  have := has_t2
  exact kcSquare_of_t2Space

private theorem has_lindelof : LindelofSpace X :=
  inferInstance

private theorem no_countablyParacompact : ¬(CountablyParacompactSpace X) := by
  intro h
  have := has_lindelof
  have := h
  apply no_paracompact
  exact paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace X) := by
  intro h
  have := has_t2
  apply no_completelyNormal
  exact CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

private theorem has_extremallyDisconnected : ExtremallyDisconnected X := inferInstance

private theorem has_sigmaCompact : SigmaCompactSpace X :=
  sigmaCompactSpace_of_countable

private theorem has_metacompact : MetacompactSpace X := by
  have := has_sigmaCompact
  have := has_t2
  exact metacompactSpace_of_sigmaCompactSpace_of_t2Space

private theorem has_countablyMetacompact : CountablyMetacompactSpace X := by
  have := has_metacompact
  exact inferInstance

/-- TBE-OP-6738 follows from the refined rigid tree. -/
theorem op6738 : Curated100Frontier6738 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_completelyRegular⟩

/-- TBE-OP-6782 follows from the refined rigid tree. -/
theorem op6782 : Curated100Frontier6782 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_regular⟩

/-- TBE-OP-6818 follows from the refined rigid tree. -/
theorem op6818 : Curated100Frontier6818 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_completelyRegular⟩

/-- TBE-OP-6853 follows from the refined rigid tree. -/
theorem op6853 : Curated100Frontier6853 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, not_semiregular⟩

/-- TBE-OP-6865 follows from the refined rigid tree. -/
theorem op6865 : Curated100Frontier6865 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, not_zeroDimensional⟩

/-- TBE-OP-6875 follows from the refined rigid tree. -/
theorem op6875 : Curated100Frontier6875 :=
  ⟨X, inferInstance, has_rigid, has_totallySeparated, no_realcompact⟩

/-- TBE-OP-6880 follows from the refined rigid tree. -/
theorem op6880 : Curated100Frontier6880 :=
  ⟨X, inferInstance, has_rigid, has_t1, no_completelyRegular⟩

/-- TBE-OP-6884 follows from the refined rigid tree. -/
theorem op6884 : Curated100Frontier6884 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_regular⟩

/-- TBE-OP-6968 follows from the refined rigid tree. -/
theorem op6968 : Curated100Frontier6968 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_regular⟩

/-- TBE-OP-6971 follows from the refined rigid tree. -/
theorem op6971 : Curated100Frontier6971 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_completelyRegular⟩

/-- TBE-OP-6979 follows from the refined rigid tree. -/
theorem op6979 : Curated100Frontier6979 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, no_completelyRegular⟩

/-- TBE-OP-6980 follows from the refined rigid tree. -/
theorem op6980 : Curated100Frontier6980 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, not_normal⟩

/-- TBE-OP-6981 follows from the refined rigid tree. -/
theorem op6981 : Curated100Frontier6981 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, no_realcompact⟩

/-- TBE-OP-6985 follows from the refined rigid tree. -/
theorem op6985 : Curated100Frontier6985 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, not_zeroDimensional⟩

/-- TBE-OP-7042 follows from the refined rigid tree. -/
theorem op7042 : Curated100Frontier7042 :=
  ⟨X, inferInstance, has_rigid, has_t1, no_regular⟩

/-- TBE-OP-7072 follows from the refined rigid tree. -/
theorem op7072 : Curated100Frontier7072 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_fullyNormal⟩

/-- TBE-OP-7075 follows from the refined rigid tree. -/
theorem op7075 : Curated100Frontier7075 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_completelyNormal⟩

/-- TBE-OP-7078 follows from the refined rigid tree. -/
theorem op7078 : Curated100Frontier7078 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, no_completelyRegular⟩

/-- TBE-OP-7110 follows from the refined rigid tree. -/
theorem op7110 : Curated100Frontier7110 :=
  ⟨X, inferInstance, has_rigid, has_totallyDisconnected, not_semiregular⟩

/-- TBE-OP-7137 follows from the refined rigid tree. -/
theorem op7137 : Curated100Frontier7137 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, no_regular⟩

/-- TBE-OP-7146 follows from the refined rigid tree. -/
theorem op7146 : Curated100Frontier7146 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, no_completelyRegular⟩

/-- TBE-OP-7148 follows from the refined rigid tree. -/
theorem op7148 : Curated100Frontier7148 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, no_regular⟩

/-- TBE-OP-7163 follows from the refined rigid tree. -/
theorem op7163 : Curated100Frontier7163 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_realcompact⟩

/-- TBE-OP-7164 follows from the refined rigid tree. -/
theorem op7164 : Curated100Frontier7164 :=
  ⟨X, inferInstance, has_rigid, has_t2, no_regular⟩

/-- TBE-OP-7165 follows from the refined rigid tree. -/
theorem op7165 : Curated100Frontier7165 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, no_regular⟩

/-- TBE-OP-7171 follows from the refined rigid tree. -/
theorem op7171 : Curated100Frontier7171 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_perfectlyNormal⟩

/-- TBE-OP-7176 follows from the refined rigid tree. -/
theorem op7176 : Curated100Frontier7176 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, not_zeroDimensional⟩

/-- TBE-OP-7178 follows from the refined rigid tree. -/
theorem op7178 : Curated100Frontier7178 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_completelyRegular⟩

/-- TBE-OP-7187 follows from the refined rigid tree. -/
theorem op7187 : Curated100Frontier7187 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, no_completelyRegular⟩

/-- TBE-OP-7188 follows from the refined rigid tree. -/
theorem op7188 : Curated100Frontier7188 :=
  ⟨X, inferInstance, has_rigid, has_t2, no_completelyRegular⟩

/-- TBE-OP-7210 follows from the refined rigid tree. -/
theorem op7210 : Curated100Frontier7210 :=
  ⟨X, inferInstance, has_rigid, has_t1, no_realcompact⟩

/-- TBE-OP-7223 follows from the refined rigid tree. -/
theorem op7223 : Curated100Frontier7223 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, no_realcompact⟩

/-- TBE-OP-7231 follows from the refined rigid tree. -/
theorem op7231 : Curated100Frontier7231 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, not_semiregular⟩

/-- TBE-OP-7238 follows from the refined rigid tree. -/
theorem op7238 : Curated100Frontier7238 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_completelyRegular⟩

/-- TBE-OP-7241 follows from the refined rigid tree. -/
theorem op7241 : Curated100Frontier7241 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, not_semiregular⟩

/-- TBE-OP-7244 follows from the refined rigid tree. -/
theorem op7244 : Curated100Frontier7244 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_paracompact⟩

/-- TBE-OP-7292 follows from the refined rigid tree. -/
theorem op7292 : Curated100Frontier7292 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_regular⟩

/-- TBE-OP-7295 follows from the refined rigid tree. -/
theorem op7295 : Curated100Frontier7295 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, no_regular⟩

/-- TBE-OP-7297 follows from the refined rigid tree. -/
theorem op7297 : Curated100Frontier7297 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, no_completelyRegular⟩

/-- TBE-OP-7333 follows from the refined rigid tree. -/
theorem op7333 : Curated100Frontier7333 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_regular⟩

/-- TBE-OP-7344 follows from the refined rigid tree. -/
theorem op7344 : Curated100Frontier7344 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_countablyParacompact⟩

/-- TBE-OP-7363 follows from the refined rigid tree. -/
theorem op7363 : Curated100Frontier7363 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, no_realcompact⟩

/-- TBE-OP-7368 follows from the refined rigid tree. -/
theorem op7368 : Curated100Frontier7368 :=
  ⟨X, inferInstance, has_rigid, has_t2, not_semiregular⟩

/-- TBE-OP-7374 follows from the refined rigid tree. -/
theorem op7374 : Curated100Frontier7374 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, not_normal⟩

/-- TBE-OP-7387 follows from the refined rigid tree. -/
theorem op7387 : Curated100Frontier7387 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, no_hereditarilyParacompact⟩

/-- TBE-OP-7436 follows from the refined rigid tree. -/
theorem op7436 : Curated100Frontier7436 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, no_regular⟩

/-- TBE-OP-7455 follows from the refined rigid tree. -/
theorem op7455 : Curated100Frontier7455 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, not_semiregular⟩

/-- TBE-OP-7456 follows from the refined rigid tree. -/
theorem op7456 : Curated100Frontier7456 :=
  ⟨X, inferInstance, has_rigid, has_sequentiallyDiscrete, not_semiregular⟩

/-- TBE-OP-7496 follows from the refined rigid tree. -/
theorem op7496 : Curated100Frontier7496 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, no_realcompact⟩

/-- TBE-OP-7511 follows from the refined rigid tree. -/
theorem op7511 : Curated100Frontier7511 :=
  ⟨X, inferInstance, has_kcSquare, has_rigid, not_semiregular⟩

/-- TBE-OP-7532 follows from the refined rigid tree. -/
theorem op7532 : Curated100Frontier7532 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_fullyNormal⟩

/-- TBE-OP-7623 follows from the refined rigid tree. -/
theorem op7623 : Curated100Frontier7623 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, no_realcompact⟩

/-- TBE-OP-7662 follows from the refined rigid tree. -/
theorem op7662 : Curated100Frontier7662 :=
  ⟨X, inferInstance, has_rigid, has_t2, no_realcompact⟩

/-- TBE-OP-7691 follows from the refined rigid tree. -/
theorem op7691 : Curated100Frontier7691 :=
  ⟨X, inferInstance, has_kcSpace, has_rigid, not_semiregular⟩

/-- TBE-OP-7696 follows from the refined rigid tree. -/
theorem op7696 : Curated100Frontier7696 :=
  ⟨X, inferInstance, has_rigid, has_urysohn, no_realcompact⟩

/-- TBE-OP-7795 follows from the refined rigid tree. -/
theorem op7795 : Curated100Frontier7795 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_countablyParacompact⟩

/-- TBE-OP-7916 follows from the refined rigid tree. -/
theorem op7916 : Curated100Frontier7916 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_submetrizable, no_realcompact⟩

/-- TBE-OP-7993 follows from the refined rigid tree. -/
theorem op7993 : Curated100Frontier7993 :=
  ⟨X, inferInstance, has_rigid, has_totallyPathDisconnected, not_semiregular⟩

/-- TBE-OP-8017 follows from the refined rigid tree. -/
theorem op8017 : Curated100Frontier8017 :=
  ⟨X, inferInstance, has_functionallyHausdorff, has_rigid, no_realcompact⟩

/-- TBE-OP-8019 follows from the refined rigid tree. -/
theorem op8019 : Curated100Frontier8019 :=
  ⟨X, inferInstance, has_rigid, has_uniqueSequentialLimits, not_semiregular⟩

/-- TBE-OP-8247 follows from the refined rigid tree. -/
theorem op8247 : Curated100Frontier8247 :=
  ⟨X, inferInstance, has_rigid, has_t1, not_semiregular⟩

/-- TBE-OP-8608 follows from the refined rigid tree. -/
theorem op8608 : Curated100Frontier8608 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_completelyNormal⟩

/-- TBE-OP-8835 follows from the refined rigid tree. -/
theorem op8835 : Curated100Frontier8835 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_hereditarilyParacompact⟩

/-- TBE-OP-9141 follows from the refined rigid tree. -/
theorem op9141 : Curated100Frontier9141 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_realcompact⟩

/-- TBE-OP-9599 follows from the refined rigid tree. -/
theorem op9599 : Curated100Frontier9599 :=
  ⟨X, inferInstance, has_rigid, has_submetrizable, no_perfectlyNormal⟩

/-- TBE-OP-9686 follows from the refined rigid tree. -/
theorem op9686 : Curated100Frontier9686 :=
  ⟨X, inferInstance, has_extremallyDisconnected, has_submetrizable, not_zeroDimensional⟩

/-- TBE-OP-10798 follows from the refined rigid tree. -/
theorem op10798 : Curated100Frontier10798 :=
  ⟨X, inferInstance, has_metacompact, has_rigid, no_countablyParacompact⟩

/-- TBE-OP-10981 follows from the refined rigid tree. -/
theorem op10981 : Curated100Frontier10981 :=
  ⟨X, inferInstance, has_countablyMetacompact, has_rigid, no_countablyParacompact⟩

/-- TBE-OP-11007 follows from the refined rigid tree. -/
theorem op11007 : Curated100Frontier11007 :=
  ⟨X, inferInstance, has_metacompact, has_rigid, no_paracompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6672.Cut

end

end _Consolidated_004

-- Source: TbeOp6698/Cells.lean
section _Consolidated_005

/-!
# Further properties of the rigid CW complex

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells

open FrontierMined RigidCW NonseparableRigidCW

private theorem has_cwComplex : CWComplexSpace cellData.X := inferInstance

private theorem has_rigid : RigidSpace cellData.X := inferInstance

private theorem has_perfectlyNormal : PerfectlyNormalSpace cellData.X :=
  CWComplexes.cw_perfectlyNormal

private theorem no_weaklyLocallyCompact : ¬(WeaklyLocallyCompactSpace cellData.X) := by
  intro h
  have := has_perfectlyNormal
  apply cellData.not_firstCountable
  exact firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace

private theorem no_countablyCompact : ¬(CountablyCompactSpace cellData.X) := by
  intro h
  have := has_perfectlyNormal
  apply cellData.not_firstCountable
  exact firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

private theorem no_sequentiallyCompact : ¬(SeqCompactSpace cellData.X) := by
  intro h
  apply no_countablyCompact
  exact inferInstance

private theorem has_t0 : T0Space cellData.X :=
  rigid_t0Space

private theorem no_weightAtMostC : ¬(WeightAtMostContinuum cellData.X) := by
  intro h
  have := has_t0
  apply not_mk_le
  exact CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace cellData.X) := by
  intro h
  apply cellData.not_separable
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_secondCountable : ¬(SecondCountableTopology cellData.X) := by
  intro h
  apply cellData.not_firstCountable
  exact inferInstance

private theorem no_sigmaLocallyFiniteBase : ¬(SigmaLocallyFiniteBase cellData.X) := by
  intro h
  apply cellData.not_firstCountable
  exact inferInstance

private theorem no_sigmaCompact : ¬(SigmaCompactSpace cellData.X) := by
  intro h
  apply cellData.not_lindelof
  exact inferInstance

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace cellData.X ∧ WeaklyLocallyCompactSpace
    cellData.X) := by
  intro h
  apply no_sigmaCompact
  exact sigmaCompactSpace_of_sigmaLocallyCompact h

private theorem no_linearlyOrderable : ¬(∃ o : LinearOrder cellData.X, @OrderTopology cellData.X _
    o.toPreorder) := by
  intro h
  have := has_perfectlyNormal
  apply cellData.not_firstCountable
  exact firstCountable_of_linearlyOrderable_perfectlyNormal h

private theorem has_locallyPathConnected : LocallyPathConnectedSpace cellData.X :=
  CWComplexes.cw_locallyPathConnected

private theorem has_locallyInjectivelyPathConnected : LocallyInjectivelyPathConnectedSpace
    cellData.X := by
  have := has_locallyPathConnected
  exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

private theorem has_sequential : SequentialSpace cellData.X :=
  CWComplexes.cw_sequential

/-- TBE-OP-6719 follows from the rigid CW complex. -/
theorem op6719 : Curated100Frontier6719 :=
  ⟨cellData.X, inferInstance, inferInstance, has_cwComplex, has_rigid⟩

/-- TBE-OP-6902 follows from the rigid CW complex. -/
theorem op6902 : Curated100Frontier6902 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_weaklyLocallyCompact⟩

/-- TBE-OP-6915 follows from the rigid CW complex. -/
theorem op6915 : Curated100Frontier6915 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_sequentiallyCompact⟩

/-- TBE-OP-6926 follows from the rigid CW complex. -/
theorem op6926 : Curated100Frontier6926 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_weightAtMostC⟩

/-- TBE-OP-7008 follows from the rigid CW complex. -/
theorem op7008 : Curated100Frontier7008 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, not_mk_le⟩

/-- TBE-OP-7147 follows from the rigid CW complex. -/
theorem op7147 : Curated100Frontier7147 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_hereditarilySeparable⟩

/-- TBE-OP-7192 follows from the rigid CW complex. -/
theorem op7192 : Curated100Frontier7192 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_secondCountable⟩

/-- TBE-OP-7274 follows from the rigid CW complex. -/
theorem op7274 : Curated100Frontier7274 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7293 follows from the rigid CW complex. -/
theorem op7293 : Curated100Frontier7293 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_sigmaLocallyCompact⟩

/-- TBE-OP-7704 follows from the rigid CW complex. -/
theorem op7704 : Curated100Frontier7704 :=
  ⟨cellData.X, inferInstance, has_cwComplex, has_rigid, no_linearlyOrderable⟩

/-- TBE-OP-8362 follows from the rigid CW complex. -/
theorem op8362 : Curated100Frontier8362 :=
  ⟨cellData.X, inferInstance, (haveI
      := has_locallyInjectivelyPathConnected; .of_locallyInjectivelyPathConnectedSpace), has_rigid,
      no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-8399 follows from the rigid CW complex. -/
theorem op8399 : Curated100Frontier8399 :=
  ⟨cellData.X, inferInstance, has_rigid, has_sequential, cellData.not_firstCountable⟩

/-- TBE-OP-8572 follows from the rigid CW complex. -/
theorem op8572 : Curated100Frontier8572 :=
  ⟨cellData.X, inferInstance, (haveI
      := has_locallyInjectivelyPathConnected; .of_locallyInjectivelyPathConnectedSpace), has_rigid,
      cellData.not_firstCountable⟩

/-- TBE-OP-10338 follows from the rigid CW complex. -/
theorem op10338 : Curated100Frontier10338 :=
  ⟨cellData.X, inferInstance, (haveI
      := has_locallyInjectivelyPathConnected; .of_locallyInjectivelyPathConnectedSpace), has_rigid,
      no_weightAtMostC⟩

/-- TBE-OP-10690 follows from the rigid CW complex. -/
theorem op10690 : Curated100Frontier10690 :=
  ⟨cellData.X, inferInstance, (haveI
      := has_locallyInjectivelyPathConnected; .of_locallyInjectivelyPathConnectedSpace), has_rigid,
      not_mk_le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6698.Cells

end

end _Consolidated_005

-- Source: TbeOp6698/Component.lean
section _Consolidated_006

/-!
# Further properties of the component through a vertex of the rigid CW complex

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component

open FrontierMined RigidCW NonseparableRigidCW

private theorem no_secondCountable : ¬(SecondCountableTopology RootComponent) := by
  intro h
  apply cellData.component_not_firstCountable root
  exact inferInstance

private theorem has_t0 : T0Space RootComponent := by
  have := (cellData.component_rigid root)
  exact rigid_t0Space

private theorem no_weightAtMostC : ¬(WeightAtMostContinuum RootComponent) := by
  intro h
  have := has_t0
  apply not_mk_rootComponent_le
  exact CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace RootComponent) := by
  intro h
  apply cellData.component_not_separable root
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace RootComponent) := by
  intro h
  apply cellData.component_not_lindelof root
  exact inferInstance

/-- TBE-OP-8561 follows from the component through a vertex of the rigid CW complex. -/
theorem op8561 : Curated100Frontier8561 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    no_secondCountable⟩

/-- TBE-OP-8787 follows from the component through a vertex of the rigid CW complex. -/
theorem op8787 : Curated100Frontier8787 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_cw root), no_weightAtMostC⟩

/-- TBE-OP-9374 follows from the component through a vertex of the rigid CW complex. -/
theorem op9374 : Curated100Frontier9374 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_cw root), not_mk_rootComponent_le⟩

/-- TBE-OP-9641 follows from the component through a vertex of the rigid CW complex. -/
theorem op9641 : Curated100Frontier9641 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    (cellData.component_not_firstCountable root)⟩

/-- TBE-OP-9899 follows from the component through a vertex of the rigid CW complex. -/
theorem op9899 : Curated100Frontier9899 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    no_hereditarilySeparable⟩

/-- TBE-OP-10064 follows from the component through a vertex of the rigid CW complex. -/
theorem op10064 : Curated100Frontier10064 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    no_hereditarilyLindelof⟩

/-- TBE-OP-10196 follows from the component through a vertex of the rigid CW complex. -/
theorem op10196 : Curated100Frontier10196 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    (cellData.component_not_ccc root)⟩

/-- TBE-OP-10282 follows from the component through a vertex of the rigid CW complex. -/
theorem op10282 : Curated100Frontier10282 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    (cellData.component_not_separable root)⟩

/-- TBE-OP-10552 follows from the component through a vertex of the rigid CW complex. -/
theorem op10552 : Curated100Frontier10552 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root), not_mk_rootComponent_le⟩

/-- TBE-OP-10554 follows from the component through a vertex of the rigid CW complex. -/
theorem op10554 : Curated100Frontier10554 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    (cellData.component_not_lindelof root)⟩

/-- TBE-OP-10655 follows from the component through a vertex of the rigid CW complex. -/
theorem op10655 : Curated100Frontier10655 :=
  ⟨RootComponent, inferInstance, (haveI
      := cellData.component_injectivelyPathConnected root; .of_injectivelyPathConnectedSpace),
    (cellData.component_rigid root),
    no_weightAtMostC⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6698.Component

end

end _Consolidated_006

-- Source: TripleCW.lean
section _Consolidated_007

/-!
# Three consequences of countable k-networks in CW-complexes

The countable chain condition gives countable extent by paracompactness.
The countable direct sum of lines shows that hereditary separability need
not give the Fréchet–Urysohn property.  The Baire problem is also settled here, by a different
argument (via homogeneity and local compactness) from the recorded one in `TbeOp11133`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TripleCW

open FrontierMined CWComplexes PolishSpaces TopologicalSpace

private theorem hereditary {X : Type} [TopologicalSpace X] [CWComplexSpace X]
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : HereditarilySeparableSpace X := by
  have : ParacompactSpace X := cw_paracompact
  have : LindelofSpace X := lindelofSpace_of_paracompactSpace_of_ccc h
  have : CountableKNetwork X :=
    cw_countableExtent_countableKNetwork countableExtent_of_lindelofSpace
  have : CountableNetwork X := CountableKNetwork.network
  exact CountableNetwork.hereditarilySeparable

/-- Every CW-complex satisfying the countable chain condition is hereditarily separable. -/
theorem op8274 : ¬ Curated100Frontier8274 := by
  rintro ⟨X, t, h, cw, hn⟩
  exact hn (hereditary h)

/-- The countable direct sum is a hereditarily separable non-Fréchet–Urysohn CW-complex. -/
theorem op10841 : Curated100Frontier10841 :=
  ⟨RealDirectSum, inferInstance, RealDirectSum.cwComplexSpace,
    RealDirectSum.hereditarilySeparableSpace,
    TailCleanupMainClosures.realDirectSum_not_frechetUrysohnSpace⟩

/-- An alternative proof that the same CW-complex is hereditarily separable and fails to be Baire,
via homogeneity and local compactness. -/
theorem op11133 : Curated100Frontier11133 := by
  refine ⟨RealDirectSum, inferInstance, RealDirectSum.cwComplexSpace,
    RealDirectSum.hereditarilySeparableSpace, fun h ↦ ?_⟩
  have : CWComplexSpace RealDirectSum := RealDirectSum.cwComplexSpace
  have : SeparableSpace RealDirectSum := RealDirectSum.separableSpace
  have : SigmaCompactSpace RealDirectSum := cw_separable_sigmaCompact
  have : T2Space RealDirectSum := cw_t2
  have : AdmitsTopologicalGroupStructure RealDirectSum :=
    RealDirectSum.admitsTopologicalGroupStructure
  have : BihomogeneousSpace RealDirectSum := admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace RealDirectSum := bihomogeneous_homogeneous
  have : LocallyCompactSpace RealDirectSum := homogeneous_sigmaCompact_t2_baire_locallyCompact
  exact RealDirectSum.not_compactOpenHomeoGroup cw_locallyCompact_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TripleCW

end

end _Consolidated_007

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Curated-100 size ≤ 3 frontier problems (shard 06)

Equivalence-class representatives of the minimal unwitnessed partial assignments of
size ≤ 3 over the curated 100 topological properties, surviving full 16-operator
closure and two-sided ZFC-independence filtering.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-9471: Space: extremally disconnected, KC, not totally path disconnected. Does there exist
a topological space that is extremally disconnected, is KC, and is not totally path
disconnected? -/
def Curated100Frontier9471 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-9472: Space: fully T₄, weakly locally compact, not locally relatively compact. Does there
exist a topological space that is fully T₄, is weakly locally compact, and is not locally
relatively compact? -/
def Curated100Frontier9472 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-9473: Space: hyperconnected, KC, not totally path disconnected. Does there exist a
topological space that is hyperconnected, is KC, and is not totally path disconnected? -/
def Curated100Frontier9473 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-9474: Space: KC, locally path connected, not KC square. Does there exist a topological
space that is KC, is locally path connected, and does not have a KC square? -/
def Curated100Frontier9474 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    LocallyPathConnectedSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-9475: Space: KC, locally path connected, not locally arc connected. Does there exist a
topological space that is KC, is locally path connected, and is not locally arc connected? -/
def Curated100Frontier9475 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    LocallyPathConnectedSpace X ∧
    ¬(TopologyByExample.LocallyArcConnectedSpace X)

/-- TBE-OP-9476: Space: paracompact, strongly connected, not σ-compact. Does there exist a
topological space that is paracompact, is strongly connected, and is not σ-compact? -/
def Curated100Frontier9476 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ParacompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-9477: Space: σ-compact, ultraconnected, not weakly locally compact. Does there exist a
topological space that is σ-compact, is ultraconnected, and is not weakly locally compact? -/
def Curated100Frontier9477 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SigmaCompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9478: Space: strongly connected, totally path disconnected, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is strongly connected, is totally
path disconnected, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9478 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.StronglyConnectedSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9479: Space: Fréchet–Urysohn, zero-dimensional, not countably metacompact. Does there
exist a topological space that is Fréchet–Urysohn, is zero-dimensional, and is not countably
metacompact? -/
def Curated100Frontier9479 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FrechetUrysohnSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9480: Space: locally relatively compact, has a σ-locally finite base, not countably
paracompact. Does there exist a topological space that is locally relatively compact, has a
σ-locally finite base, and is not countably paracompact? -/
def Curated100Frontier9480 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9481: Space: semiregular, σ-locally compact, not countably paracompact. Does there exist
a topological space that is semiregular, is σ-locally compact, and is not countably paracompact? -/
def Curated100Frontier9481 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9482: Space: has a σ-locally finite base, totally separated, not metacompact. Does there
exist a topological space that has a σ-locally finite base, is totally separated, and is not
metacompact? -/
def Curated100Frontier9482 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9483: Space: admits a topological group structure, Alexandrov, not has a σ-locally finite
base. Does there exist a topological space that admits a topological group structure, is
Alexandrov, and has no σ-locally finite base? -/
def Curated100Frontier9483 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    AlexandrovDiscrete X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-9484: Space: admits a topological group structure, extremally disconnected, not normal.
Does there exist a topological space that admits a topological group structure, is extremally
disconnected, and is not normal? -/
def Curated100Frontier9484 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9485: Space: admits a topological group structure, hereditarily Lindelöf, not weight at
most $\mathfrak{c}$. Does there exist a topological space that admits a topological group
structure, is hereditarily Lindelöf, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9485 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9486: Space: admits a topological group structure, submetrizable, not countably
metacompact. Does there exist a topological space that admits a topological group structure, is
submetrizable, and is not countably metacompact? -/
def Curated100Frontier9486 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9487: Space: contains a copy of $\beta\mathbb{N}$, fixed-point property, sequentially
discrete. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, has
the fixed-point property, and is sequentially discrete? -/
def Curated100Frontier9487 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-9488: Space: countable chain condition, P-space, not locally connected. Does there exist
a topological space that satisfies the countable chain condition, is a P-space, and is not
locally connected? -/
def Curated100Frontier9488 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9489: Space: fixed-point property, perfectly normal, not realcompact. Does there exist a
topological space that has the fixed-point property, is perfectly normal, and is not
realcompact? -/
def Curated100Frontier9489 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-9490: Space: fixed-point property, not semiregular, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, is not semiregular, and
does not have a torsion-free fundamental group? -/
def Curated100Frontier9490 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.SemiregularSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9491: Space: has a dispersion point, realcompact, not second category. Does there exist a
topological space that has a dispersion point, is realcompact, and is not of second category? -/
def Curated100Frontier9491 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9492: Space: hereditarily Lindelöf, zero-dimensional, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is hereditarily Lindelöf, is zero-dimensional, and
does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9492 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9493: Space: hereditarily paracompact, KC, not KC square. Does there exist a topological
space that is hereditarily paracompact, is KC, and does not have a KC square? -/
def Curated100Frontier9493 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-9494: Space: locally injectively path connected, unique sequential limits, not
well-filtered. Does there exist a topological space that is locally injectively path connected, has
unique sequential limits, and is not well-filtered? -/
def Curated100Frontier9494 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9495: Space: fixed-point property, not aspherical, not semiregular. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not semiregular? -/
def Curated100Frontier9495 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9496: Space: biconnected, Noetherian, not Baire. Does there exist a topological space
that is biconnected, is Noetherian, and is not a Baire space? -/
def Curated100Frontier9496 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9497: Space: fixed-point property, linearly orderable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has the fixed-point property, is
linearly orderable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9497 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9498: Space: fixed-point property, sequentially discrete, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has the fixed-point property, is
sequentially discrete, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9498 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9499: Space: rigid, scattered, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is rigid, is scattered, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier9499 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9500: Space: rigid, not cardinality equal to $\mathfrak{c}$, not Lindelöf. Does there
exist a topological space that is rigid, does not have cardinality equal to $\mathfrak{c}$, and
is not Lindelöf? -/
def Curated100Frontier9500 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X = Cardinal.continuum) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9501: Space: rigid, not coherent, not sequentially compact. Does there exist a
topological space that is rigid, is not coherent, and is not sequentially compact? -/
def Curated100Frontier9501 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-9502: Space: rigid, not coherent, not countable chain condition. Does there exist a
topological space that is rigid, is not coherent, and does not satisfy the countable chain
condition? -/
def Curated100Frontier9502 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9503: Space: hereditarily Lindelöf, semiregular, not countable tightness. Does there
exist a topological space that is hereditarily Lindelöf, is semiregular, and does not have
countable tightness? -/
def Curated100Frontier9503 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9504: Space: has a dispersion point, rigid, not fixed-point property. Does there exist a
topological space that has a dispersion point, is rigid, and does not have the fixed-point
property? -/
def Curated100Frontier9504 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-9505: Space: homogeneous, strongly connected, not hereditarily Lindelöf. Does there exist
a topological space that is homogeneous, is strongly connected, and is not hereditarily
Lindelöf? -/
def Curated100Frontier9505 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9506: Space: rigid, not Lindelöf, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is rigid, is not Lindelöf, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier9506 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9507: Space: rigid, not normal, not second category. Does there exist a topological space
that is rigid, is not normal, and is not of second category? -/
def Curated100Frontier9507 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(NormalSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9508: Space: admits a topological group structure, Alexandrov, not extremally
disconnected. Does there exist a topological space that admits a topological group structure, is
Alexandrov, and is not extremally disconnected? -/
def Curated100Frontier9508 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    AlexandrovDiscrete X ∧
    ¬(ExtremallyDisconnected X)

/-- TBE-OP-9509: Space: admits a topological group structure, anticompact, not countably
metacompact. Does there exist a topological space that admits a topological group structure, is
anticompact, and is not countably metacompact? -/
def Curated100Frontier9509 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.AnticompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9510: Space: admits a topological group structure, cardinality less than $\mathfrak{c}$,
not normal. Does there exist a topological space that admits a topological group structure, has
cardinality less than $\mathfrak{c}$, and is not normal? -/
def Curated100Frontier9510 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(NormalSpace X)

/-- TBE-OP-9511: Space: Alexandrov, fixed-point property, not second category. Does there exist a
topological space that is Alexandrov, has the fixed-point property, and is not of second
category? -/
def Curated100Frontier9511 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9512: Space: anticompact, cardinality equal to $\mathfrak{c}$, hereditarily separable.
Does there exist a topological space that is anticompact, has cardinality equal to
$\mathfrak{c}$, and is hereditarily separable? -/
def Curated100Frontier9512 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.HereditarilySeparableSpace X

/-- TBE-OP-9513: Space: anticompact, contractible, not second category. Does there exist a
topological space that is anticompact, is contractible, and is not of second category? -/
def Curated100Frontier9513 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    ContractibleSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9514: Space: anticompact, hereditarily separable, not Lindelöf. Does there exist a
topological space that is anticompact, is hereditarily separable, and is not Lindelöf? -/
def Curated100Frontier9514 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9515: Space: anticompact, hereditarily separable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is anticompact, is hereditarily
separable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9515 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9516: Space: biconnected, realcompact, not Fréchet–Urysohn. Does there exist a
topological space that is biconnected, is realcompact, and is not Fréchet–Urysohn? -/
def Curated100Frontier9516 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9517: Space: cardinality equal to $\mathfrak{c}$, semiregular, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is semiregular, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9517 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9518: Space: compact, homogeneous, not core-compact. Does there exist a topological space
that is compact, is homogeneous, and is not core-compact? -/
def Curated100Frontier9518 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-9519: Space: contractible, homogeneous, not paracompact. Does there exist a topological
space that is contractible, is homogeneous, and is not paracompact? -/
def Curated100Frontier9519 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-9520: Space: contractible, KC, not KC square. Does there exist a topological space that
is contractible, is KC, and does not have a KC square? -/
def Curated100Frontier9520 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-9521: Space: contractible, linearly orderable, not CW-complex. Does there exist a
topological space that is contractible, is linearly orderable, and is not a CW-complex? -/
def Curated100Frontier9521 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.CWComplexSpace X)

/-- TBE-OP-9522: Space: finite, fixed-point property, not simply connected. Does there exist a
topological space that is finite, has the fixed-point property, and is not simply connected? -/
def Curated100Frontier9522 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Finite X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(SimplyConnectedSpace X)

/-- TBE-OP-9523: Space: fixed-point property, regular, not functionally Hausdorff. Does there exist
a topological space that has the fixed-point property, is regular, and is not functionally
Hausdorff? -/
def Curated100Frontier9523 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    RegularSpace X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-9524: Space: has a countable dispersion set, P-space, not radial. Does there exist a
topological space that has a countable dispersion set, is a P-space, and is not radial? -/
def Curated100Frontier9524 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9525: Space: has a dispersion point, Noetherian, not P-space. Does there exist a
topological space that has a dispersion point, is Noetherian, and is not a P-space? -/
def Curated100Frontier9525 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-9526: Space: hereditarily paracompact, rigid, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is hereditarily paracompact, is rigid, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier9526 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9527: Space: hereditarily separable, totally disconnected, not metacompact. Does there
exist a topological space that is hereditarily separable, is totally disconnected, and is not
metacompact? -/
def Curated100Frontier9527 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9528: Space: homogeneous, totally disconnected, not unique sequential limits. Does there
exist a topological space that is homogeneous, is totally disconnected, and does not have unique
sequential limits? -/
def Curated100Frontier9528 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.UniqueSequentialLimitsSpace X)

/-- TBE-OP-9529: Space: extremally disconnected, sober, not Baire. Does there exist a topological
space that is extremally disconnected, is sober, and is not a Baire space? -/
def Curated100Frontier9529 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9530: Space: rigid, semiregular, not Baire. Does there exist a topological space that is
rigid, is semiregular, and is not a Baire space? -/
def Curated100Frontier9530 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9531: Space: weakly locally compact, not Baire, not has a nontrivial convergent sequence.
Does there exist a topological space that is weakly locally compact, is not a Baire space, and
has no nontrivial convergent sequence? -/
def Curated100Frontier9531 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    WeaklyLocallyCompactSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9532: Space: contractible, CW-complex, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is contractible, is a CW-complex, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9532 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.CWComplexSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9533: Space: rigid, not cardinality at most $2^{\mathfrak{c}}$, not second category. Does
there exist a topological space that is rigid, does not have cardinality at most
$2^{\mathfrak{c}}$, and is not of second category? -/
def Curated100Frontier9533 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9534: Space: countable, rigid, not coherent. Does there exist a topological space that is
countable, is rigid, and is not coherent? -/
def Curated100Frontier9534 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9535: Space: homogeneous, totally disconnected, not coherent. Does there exist a
topological space that is homogeneous, is totally disconnected, and is not coherent? -/
def Curated100Frontier9535 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9536: Space: ultraconnected, not coherent, not has a nontrivial convergent sequence. Does
there exist a topological space that is ultraconnected, is not coherent, and has no nontrivial
convergent sequence? -/
def Curated100Frontier9536 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9537: Space: fixed-point property, sequentially discrete, not countable chain condition.
Does there exist a topological space that has the fixed-point property, is sequentially
discrete, and does not satisfy the countable chain condition? -/
def Curated100Frontier9537 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9538: Space: hereditarily Lindelöf, zero-dimensional, not countable tightness. Does there
exist a topological space that is hereditarily Lindelöf, is zero-dimensional, and does not have
countable tightness? -/
def Curated100Frontier9538 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9539: Space: homogeneous, Noetherian, not countable tightness. Does there exist a
topological space that is homogeneous, is Noetherian, and does not have countable tightness? -/
def Curated100Frontier9539 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9540: Space: P-space, realcompact, not countably metacompact. Does there exist a
topological space that is a P-space, is realcompact, and is not countably metacompact? -/
def Curated100Frontier9540 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9541: Space: linearly orderable, perfectly normal, not has a countable dispersion set.
Does there exist a topological space that is linearly orderable, is perfectly normal, and has no
countable dispersion set? -/
def Curated100Frontier9541 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-9542: Space: ultraconnected, not has a nontrivial convergent sequence, not well-filtered.
Does there exist a topological space that is ultraconnected, has no nontrivial convergent
sequence, and is not well-filtered? -/
def Curated100Frontier9542 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9543: Space: admits a topological group structure, contains a copy of $\beta\mathbb{N}$,
simply connected. Does there exist a topological space that admits a topological group
structure, contains a copy of $\beta\mathbb{N}$, and is simply connected? -/
def Curated100Frontier9543 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.ContainsBetaNat X ∧
    SimplyConnectedSpace X

/-- TBE-OP-9544: Space: admits a topological group structure, contractible, not hereditarily
paracompact. Does there exist a topological space that admits a topological group structure, is
contractible, and is not hereditarily paracompact? -/
def Curated100Frontier9544 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ContractibleSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-9545: Space: admits a topological group structure, extremally disconnected, not radial.
Does there exist a topological space that admits a topological group structure, is extremally
disconnected, and is not radial? -/
def Curated100Frontier9545 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9546: Space: admits a topological group structure, pseudocompact, not Baire. Does there
exist a topological space that admits a topological group structure, is pseudocompact, and is
not a Baire space? -/
def Curated100Frontier9546 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9547: Space: Alexandrov, fixed-point property, not Baire. Does there exist a topological
space that is Alexandrov, has the fixed-point property, and is not a Baire space? -/
def Curated100Frontier9547 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9548: Space: anticompact, countably paracompact, not Baire. Does there exist a
topological space that is anticompact, is countably paracompact, and is not a Baire space? -/
def Curated100Frontier9548 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.CountablyParacompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9549: Space: anticompact, simply connected, not countable chain condition. Does there
exist a topological space that is anticompact, is simply connected, and does not satisfy the
countable chain condition? -/
def Curated100Frontier9549 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    SimplyConnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9550: Space: anticompact, hereditarily separable, not hereditarily Lindelöf. Does there
exist a topological space that is anticompact, is hereditarily separable, and is not
hereditarily Lindelöf? -/
def Curated100Frontier9550 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9551: Space: anticompact, simply connected, not locally connected. Does there exist a
topological space that is anticompact, is simply connected, and is not locally connected? -/
def Curated100Frontier9551 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9552: Space: arc connected, linearly orderable, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is arc connected, is linearly orderable, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier9552 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9553: Space: biconnected, realcompact, not separable. Does there exist a topological
space that is biconnected, is realcompact, and is not separable? -/
def Curated100Frontier9553 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9554: Space: biconnected, homogeneous, not countable chain condition. Does there exist a
topological space that is biconnected, is homogeneous, and does not satisfy the countable chain
condition? -/
def Curated100Frontier9554 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9555: Space: biconnected, submetrizable, not countable tightness. Does there exist a
topological space that is biconnected, is submetrizable, and does not have countable tightness? -/
def Curated100Frontier9555 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9556: Space: contractible, not has a nontrivial convergent sequence, not pseudocompact.
Does there exist a topological space that is contractible, has no nontrivial convergent
sequence, and is not pseudocompact? -/
def Curated100Frontier9556 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9557: Space: countable dense homogeneous, separable, not countable tightness. Does there
exist a topological space that is countable dense homogeneous, is separable, and does not have
countable tightness? -/
def Curated100Frontier9557 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9558: Space: countable dense homogeneous, hereditarily separable, not hereditarily
Lindelöf. Does there exist a topological space that is countable dense homogeneous, is
hereditarily separable, and is not hereditarily Lindelöf? -/
def Curated100Frontier9558 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9559: Space: fixed-point property, submetrizable, not perfectly normal. Does there exist
a topological space that has the fixed-point property, is submetrizable, and is not perfectly
normal? -/
def Curated100Frontier9559 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-9560: Space: fixed-point property, not radial, not torsion-free fundamental group. Does
there exist a topological space that has the fixed-point property, is not radial, and does not
have a torsion-free fundamental group? -/
def Curated100Frontier9560 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.RadialSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9561: Space: hereditarily separable, homogeneous, not Lindelöf. Does there exist a
topological space that is hereditarily separable, is homogeneous, and is not Lindelöf? -/
def Curated100Frontier9561 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9562: Space: homogeneous, sequentially compact, not radial. Does there exist a
topological space that is homogeneous, is sequentially compact, and is not radial? -/
def Curated100Frontier9562 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SeqCompactSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9563: Space: homogeneous, sequentially compact, not sequential. Does there exist a
topological space that is homogeneous, is sequentially compact, and is not sequential? -/
def Curated100Frontier9563 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SeqCompactSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9564: Space: hyperconnected, unique sequential limits, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is hyperconnected, has unique sequential limits, and
does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9564 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9565: Space: KC, locally arc connected, not sober. Does there exist a topological space
that is KC, is locally arc connected, and is not sober? -/
def Curated100Frontier9565 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9566: Space: KC, path connected, not sober. Does there exist a topological space that is
KC, is path connected, and is not sober? -/
def Curated100Frontier9566 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9567: Space: KC square, strongly connected, not weight at most $\mathfrak{c}$. Does there
exist a topological space that has a KC square, is strongly connected, and does not have weight
at most $\mathfrak{c}$? -/
def Curated100Frontier9567 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9568: Space: locally compact, P-space, not radial. Does there exist a topological space
that is locally compact, is a P-space, and is not radial? -/
def Curated100Frontier9568 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9569: Space: locally path connected, unique sequential limits, not sober. Does there
exist a topological space that is locally path connected, has unique sequential limits, and is
not sober? -/
def Curated100Frontier9569 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9570: Space: P-space, sequential, not weakly locally compact. Does there exist a
topological space that is a P-space, is sequential, and is not weakly locally compact? -/
def Curated100Frontier9570 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    SequentialSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9571: Space: simply connected, unique sequential limits, not well-filtered. Does there
exist a topological space that is simply connected, has unique sequential limits, and is not
well-filtered? -/
def Curated100Frontier9571 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9572: Space: completely normal, not anticompact, not has a nontrivial convergent
sequence. Does there exist a topological space that is completely normal, is not anticompact,
and has no nontrivial convergent sequence? -/
def Curated100Frontier9572 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9573: Space: hereditarily paracompact, not anticompact, not has a nontrivial convergent
sequence. Does there exist a topological space that is hereditarily paracompact, is not
anticompact, and has no nontrivial convergent sequence? -/
def Curated100Frontier9573 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9574: Space: fixed-point property, not aspherical, not radial. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not radial? -/
def Curated100Frontier9574 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9575: Space: core-compact, sequentially discrete, not Baire. Does there exist a
topological space that is core-compact, is sequentially discrete, and is not a Baire space? -/
def Curated100Frontier9575 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9576: Space: fixed-point property, realcompact, not Baire. Does there exist a topological
space that has the fixed-point property, is realcompact, and is not a Baire space? -/
def Curated100Frontier9576 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9577: Space: simply connected, not Baire, not has a nontrivial convergent sequence. Does
there exist a topological space that is simply connected, is not a Baire space, and has no
nontrivial convergent sequence? -/
def Curated100Frontier9577 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9578: Space: CW-complex, simply connected, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is a CW-complex, is simply connected, and does not
have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9578 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9579: Space: has a dispersion point, hereditarily separable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has a dispersion point, is
hereditarily separable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9579 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9580: Space: hereditarily separable, P-space, not core-compact. Does there exist a
topological space that is hereditarily separable, is a P-space, and is not core-compact? -/
def Curated100Frontier9580 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-9581: Space: P-space, sequential, not core-compact. Does there exist a topological space
that is a P-space, is sequential, and is not core-compact? -/
def Curated100Frontier9581 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    SequentialSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-9582: Space: path connected, not countable chain condition, not has a nontrivial
convergent sequence. Does there exist a topological space that is path connected, does not
satisfy the countable chain condition, and has no nontrivial convergent sequence? -/
def Curated100Frontier9582 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PathPreconnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9583: Space: has a dispersion point, realcompact, not countable tightness. Does there
exist a topological space that has a dispersion point, is realcompact, and does not have
countable tightness? -/
def Curated100Frontier9583 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9584: Space: hereditarily Lindelöf, rigid, not countable tightness. Does there exist a
topological space that is hereditarily Lindelöf, is rigid, and does not have countable
tightness? -/
def Curated100Frontier9584 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9585: Space: hereditarily paracompact, rigid, not countable tightness. Does there exist a
topological space that is hereditarily paracompact, is rigid, and does not have countable
tightness? -/
def Curated100Frontier9585 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9586: Space: rigid, weight at most $\mathfrak{c}$, not countable tightness. Does there
exist a topological space that is rigid, has weight at most $\mathfrak{c}$, and does not have
countable tightness? -/
def Curated100Frontier9586 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9587: Space: rigid, not extremally disconnected, not second category. Does there exist a
topological space that is rigid, is not extremally disconnected, and is not of second category? -/
def Curated100Frontier9587 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(ExtremallyDisconnected X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9588: Space: P-space, sequential, not Fréchet–Urysohn. Does there exist a topological
space that is a P-space, is sequential, and is not Fréchet–Urysohn? -/
def Curated100Frontier9588 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    SequentialSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9589: Space: simply connected, not has a nontrivial convergent sequence, not strongly
connected. Does there exist a topological space that is simply connected, has no nontrivial
convergent sequence, and is not strongly connected? -/
def Curated100Frontier9589 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-9590: Space: ultraconnected, not has a nontrivial convergent sequence, not Lindelöf. Does
there exist a topological space that is ultraconnected, has no nontrivial convergent sequence,
and is not Lindelöf? -/
def Curated100Frontier9590 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9591: Space: path connected, not has a nontrivial convergent sequence, not locally
connected. Does there exist a topological space that is path connected, has no nontrivial
convergent sequence, and is not locally connected? -/
def Curated100Frontier9591 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9592: Space: simply connected, not has a nontrivial convergent sequence, not locally path
connected. Does there exist a topological space that is simply connected, has no nontrivial
convergent sequence, and is not locally path connected? -/
def Curated100Frontier9592 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9593: Space: simply connected, not has a nontrivial convergent sequence, not separable.
Does there exist a topological space that is simply connected, has no nontrivial convergent
sequence, and is not separable? -/
def Curated100Frontier9593 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9594: Space: hereditarily separable, sequentially discrete, not hereditarily Lindelöf.
Does there exist a topological space that is hereditarily separable, is sequentially discrete,
and is not hereditarily Lindelöf? -/
def Curated100Frontier9594 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9595: Space: hereditarily separable, submetrizable, not hereditarily Lindelöf. Does there
exist a topological space that is hereditarily separable, is submetrizable, and is not
hereditarily Lindelöf? -/
def Curated100Frontier9595 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9596: Space: hereditarily separable, totally path disconnected, not hereditarily
Lindelöf. Does there exist a topological space that is hereditarily separable, is totally path
disconnected, and is not hereditarily Lindelöf? -/
def Curated100Frontier9596 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9597: Space: rigid, not hereditarily Lindelöf, not well-filtered. Does there exist a
topological space that is rigid, is not hereditarily Lindelöf, and is not well-filtered? -/
def Curated100Frontier9597 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(HereditarilyLindelofSpace X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9598: Space: P-space, sequential, not locally connected. Does there exist a topological
space that is a P-space, is sequential, and is not locally connected? -/
def Curated100Frontier9598 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    SequentialSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9599: Space: rigid, submetrizable, not perfectly normal. Does there exist a topological
space that is rigid, is submetrizable, and is not perfectly normal? -/
def Curated100Frontier9599 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-9600: Space: admits a topological group structure, cardinality less than $\mathfrak{c}$,
not metacompact. Does there exist a topological space that admits a topological group structure,
has cardinality less than $\mathfrak{c}$, and is not metacompact? -/
def Curated100Frontier9600 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9601: Space: admits a topological group structure, contains a copy of $\beta\mathbb{N}$,
not has a nontrivial convergent sequence. Does there exist a topological space that admits a
topological group structure, contains a copy of $\beta\mathbb{N}$, and has no nontrivial
convergent sequence? -/
def Curated100Frontier9601 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.ContainsBetaNat X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9602: Space: admits a topological group structure, Lindelöf, not countable chain
condition. Does there exist a topological space that admits a topological group structure, is
Lindelöf, and does not satisfy the countable chain condition? -/
def Curated100Frontier9602 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    LindelofSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9603: Space: admits a topological group structure, pseudocompact, not countable chain
condition. Does there exist a topological space that admits a topological group structure, is
pseudocompact, and does not satisfy the countable chain condition? -/
def Curated100Frontier9603 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PseudocompactSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9604: Space: Alexandrov, locally relatively compact, not countably paracompact. Does
there exist a topological space that is Alexandrov, is locally relatively compact, and is not
countably paracompact? -/
def Curated100Frontier9604 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9605: Space: arc connected, rigid, not countable tightness. Does there exist a
topological space that is arc connected, is rigid, and does not have countable tightness? -/
def Curated100Frontier9605 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9606: Space: biconnected, homogeneous, not pseudocompact. Does there exist a topological
space that is biconnected, is homogeneous, and is not pseudocompact? -/
def Curated100Frontier9606 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9607: Space: cardinality less than $\mathfrak{c}$, submetrizable, not totally separated.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is
submetrizable, and is not totally separated? -/
def Curated100Frontier9607 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-9608: Space: cardinality less than $\mathfrak{c}$, rigid, not locally compact. Does there
exist a topological space that has cardinality less than $\mathfrak{c}$, is rigid, and is not
locally compact? -/
def Curated100Frontier9608 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-9609: Space: completely normal, submetrizable, not countably metacompact. Does there
exist a topological space that is completely normal, is submetrizable, and is not countably
metacompact? -/
def Curated100Frontier9609 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9610: Space: contains a copy of $\beta\mathbb{N}$, homogeneous, sequentially compact.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is homogeneous,
and is sequentially compact? -/
def Curated100Frontier9610 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HomogeneousSpace X ∧
    SeqCompactSpace X

/-- TBE-OP-9611: Space: contractible, linearly orderable, not σ-compact. Does there exist a
topological space that is contractible, is linearly orderable, and is not σ-compact? -/
def Curated100Frontier9611 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-9612: Space: contractible, linearly orderable, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is contractible, is linearly orderable, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier9612 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9613: Space: contractible, unique sequential limits, not semiregular. Does there exist a
topological space that is contractible, has unique sequential limits, and is not semiregular? -/
def Curated100Frontier9613 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9614: Space: $d$-space, semiregular, not sober. Does there exist a topological space that
is a $d$-space, is semiregular, and is not sober? -/
def Curated100Frontier9614 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9615: Space: fixed-point property, homogeneous, not T₁. Does there exist a topological
space that has the fixed-point property, is homogeneous, and is not T₁? -/
def Curated100Frontier9615 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(T1Space X)

/-- TBE-OP-9616: Space: fixed-point property, sequentially discrete, not strongly connected. Does
there exist a topological space that has the fixed-point property, is sequentially discrete, and
is not strongly connected? -/
def Curated100Frontier9616 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-9617: Space: fixed-point property, sequentially discrete, not separable. Does there exist
a topological space that has the fixed-point property, is sequentially discrete, and is not
separable? -/
def Curated100Frontier9617 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9618: Space: fixed-point property, ultraconnected, not σ-compact. Does there exist a
topological space that has the fixed-point property, is ultraconnected, and is not σ-compact? -/
def Curated100Frontier9618 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-9619: Space: functionally Hausdorff, has a dispersion point, not submetrizable. Does
there exist a topological space that is functionally Hausdorff, has a dispersion point, and is
not submetrizable? -/
def Curated100Frontier9619 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-9620: Space: has a dispersion point, realcompact, not hereditarily separable. Does there
exist a topological space that has a dispersion point, is realcompact, and is not hereditarily
separable? -/
def Curated100Frontier9620 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-9621: Space: has a dispersion point, submetrizable, not second category. Does there exist
a topological space that has a dispersion point, is submetrizable, and is not of second
category? -/
def Curated100Frontier9621 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9622: Space: linearly orderable, not second category, not totally separated. Does there
exist a topological space that is linearly orderable, is not of second category, and is not
totally separated? -/
def Curated100Frontier9622 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-9623: Space: P-space, rigid, not sequential. Does there exist a topological space that is
a P-space, is rigid, and is not sequential? -/
def Curated100Frontier9623 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9624: Space: rigid, scattered, not sequential. Does there exist a topological space that
is rigid, is scattered, and is not sequential? -/
def Curated100Frontier9624 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9625: Space: rigid, not second category, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is rigid, is not of second category, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier9625 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9626: Space: compact, not Baire, not has a nontrivial convergent sequence. Does there
exist a topological space that is compact, is not a Baire space, and has no nontrivial
convergent sequence? -/
def Curated100Frontier9626 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9627: Space: rigid, not Baire, not countable chain condition. Does there exist a
topological space that is rigid, is not a Baire space, and does not satisfy the countable chain
condition? -/
def Curated100Frontier9627 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9628: Space: has a countable dispersion set, hereditarily Lindelöf, not cardinality at
most $2^{\mathfrak{c}}$. Does there exist a topological space that has a countable dispersion
set, is hereditarily Lindelöf, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9628 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    HereditarilyLindelofSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9629: Space: hereditarily Lindelöf, totally path disconnected, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hereditarily Lindelöf, is
totally path disconnected, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9629 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9630: Space: linearly orderable, simply connected, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is linearly orderable, is simply
connected, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9630 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    SimplyConnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9631: Space: rigid, has a σ-locally finite base, not coherent. Does there exist a
topological space that is rigid, has a σ-locally finite base, and is not coherent? -/
def Curated100Frontier9631 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9632: Space: fixed-point property, regular, not completely regular. Does there exist a
topological space that has the fixed-point property, is regular, and is not completely regular? -/
def Curated100Frontier9632 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    RegularSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-9633: Space: locally arc connected, rigid, not countable tightness. Does there exist a
topological space that is locally arc connected, is rigid, and does not have countable
tightness? -/
def Curated100Frontier9633 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9634: Space: fixed-point property, normal, not countably metacompact. Does there exist a
topological space that has the fixed-point property, is normal, and is not countably
metacompact? -/
def Curated100Frontier9634 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    NormalSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9635: Space: hereditarily separable, locally relatively compact, not countably
paracompact. Does there exist a topological space that is hereditarily separable, is locally
relatively compact, and is not countably paracompact? -/
def Curated100Frontier9635 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9636: Space: admits a topological group structure, anticompact, not fully T₄. Does there
exist a topological space that admits a topological group structure, is anticompact, and is not
fully T₄? -/
def Curated100Frontier9636 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.AnticompactSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-9637: Space: admits a topological group structure, P-space, not paracompact. Does there
exist a topological space that admits a topological group structure, is a P-space, and is not
paracompact? -/
def Curated100Frontier9637 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-9638: Space: admits a topological group structure, not Baire, not has a nontrivial
convergent sequence. Does there exist a topological space that admits a topological group
structure, is not a Baire space, and has no nontrivial convergent sequence? -/
def Curated100Frontier9638 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9639: Space: admits a topological group structure, radial, not normal. Does there exist a
topological space that admits a topological group structure, is radial, and is not normal? -/
def Curated100Frontier9639 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.RadialSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9640: Space: anticompact, totally separated, not Baire. Does there exist a topological
space that is anticompact, is totally separated, and is not a Baire space? -/
def Curated100Frontier9640 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9641: Space: arc connected, rigid, not first countable. Does there exist a topological
space that is arc connected, is rigid, and is not first countable? -/
def Curated100Frontier9641 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9642: Space: biconnected, homogeneous, not separable. Does there exist a topological
space that is biconnected, is homogeneous, and is not separable? -/
def Curated100Frontier9642 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9643: Space: cardinality equal to $\mathfrak{c}$, submetrizable, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is submetrizable, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9643 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9644: Space: contains a copy of $\beta\mathbb{N}$, KC, strongly connected. Does there
exist a topological space that contains a copy of $\beta\mathbb{N}$, is KC, and is strongly
connected? -/
def Curated100Frontier9644 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.KCSpace X ∧
    TopologyByExample.StronglyConnectedSpace X

/-- TBE-OP-9645: Space: countable dense homogeneous, separable, not normal. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not normal? -/
def Curated100Frontier9645 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9646: Space: fixed-point property, not hereditarily paracompact, not torsion-free
fundamental group. Does there exist a topological space that has the fixed-point property, is
not hereditarily paracompact, and does not have a torsion-free fundamental group? -/
def Curated100Frontier9646 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9647: Space: fixed-point property, submetrizable, not has a σ-locally finite base. Does
there exist a topological space that has the fixed-point property, is submetrizable, and has no
σ-locally finite base? -/
def Curated100Frontier9647 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-9648: Space: has a dispersion point, hereditarily separable, not Lindelöf. Does there
exist a topological space that has a dispersion point, is hereditarily separable, and is not
Lindelöf? -/
def Curated100Frontier9648 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9649: Space: has a dispersion point, P-space, not radial. Does there exist a topological
space that has a dispersion point, is a P-space, and is not radial? -/
def Curated100Frontier9649 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9650: Space: has a dispersion point, hereditarily separable, not hereditarily Lindelöf.
Does there exist a topological space that has a dispersion point, is hereditarily separable, and
is not hereditarily Lindelöf? -/
def Curated100Frontier9650 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9651: Space: hereditarily Lindelöf, unique sequential limits, not well-filtered. Does
there exist a topological space that is hereditarily Lindelöf, has unique sequential limits, and
is not well-filtered? -/
def Curated100Frontier9651 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9652: Space: hereditarily paracompact, semiregular, not normal. Does there exist a
topological space that is hereditarily paracompact, is semiregular, and is not normal? -/
def Curated100Frontier9652 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9653: Space: locally compact, P-space, not locally path connected. Does there exist a
topological space that is locally compact, is a P-space, and is not locally path connected? -/
def Curated100Frontier9653 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9654: Space: rigid, submetrizable, not has a σ-locally finite base. Does there exist a
topological space that is rigid, is submetrizable, and has no σ-locally finite base? -/
def Curated100Frontier9654 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-9655: Space: semiregular, T₁, not sober. Does there exist a topological space that is
semiregular, is T₁, and is not sober? -/
def Curated100Frontier9655 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9656: Space: simply connected, unique sequential limits, not injectively path connected.
Does there exist a topological space that is simply connected, has unique sequential limits, and is
not arc connected? -/
def Curated100Frontier9656 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.InjectivelyPathConnectedSpace X)

/-- TBE-OP-9657: Space: fixed-point property, not aspherical, not hereditarily paracompact. Does
there exist a topological space that has the fixed-point property, is not aspherical, and is not
hereditarily paracompact? -/
def Curated100Frontier9657 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-9658: Space: perfectly normal, not Baire, not has a nontrivial convergent sequence. Does
there exist a topological space that is perfectly normal, is not a Baire space, and has no
nontrivial convergent sequence? -/
def Curated100Frontier9658 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9659: Space: completely metrizable, realcompact, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is completely metrizable, is
realcompact, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9659 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9660: Space: rigid, not cardinality at most $2^{\mathfrak{c}}$, not has a nontrivial
convergent sequence. Does there exist a topological space that is rigid, does not have
cardinality at most $2^{\mathfrak{c}}$, and has no nontrivial convergent sequence? -/
def Curated100Frontier9660 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9661: Space: rigid, not cardinality at most $2^{\mathfrak{c}}$, not Lindelöf. Does there
exist a topological space that is rigid, does not have cardinality at most $2^{\mathfrak{c}}$,
and is not Lindelöf? -/
def Curated100Frontier9661 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9662: Space: rigid, not cardinality at most $2^{\mathfrak{c}}$, not radial. Does there
exist a topological space that is rigid, does not have cardinality at most $2^{\mathfrak{c}}$,
and is not radial? -/
def Curated100Frontier9662 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9663: Space: rigid, sequential, not coherent. Does there exist a topological space that
is rigid, is sequential, and is not coherent? -/
def Curated100Frontier9663 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    SequentialSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9664: Space: rigid, not coherent, not separable. Does there exist a topological space
that is rigid, is not coherent, and is not separable? -/
def Curated100Frontier9664 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9665: Space: hereditarily separable, not has a nontrivial convergent sequence, not
hereditarily Lindelöf. Does there exist a topological space that is hereditarily separable, has
no nontrivial convergent sequence, and is not hereditarily Lindelöf? -/
def Curated100Frontier9665 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9666: Space: rigid, not hereditarily paracompact, not second category. Does there exist a
topological space that is rigid, is not hereditarily paracompact, and is not of second category? -/
def Curated100Frontier9666 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9667: Space: rigid, not normal, not separable. Does there exist a topological space that
is rigid, is not normal, and is not separable? -/
def Curated100Frontier9667 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(NormalSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9668: Space: rigid, not radial, not sober. Does there exist a topological space that is
rigid, is not radial, and is not sober? -/
def Curated100Frontier9668 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9669: Space: admits a topological group structure, cardinality less than $\mathfrak{c}$,
not completely normal. Does there exist a topological space that admits a topological group
structure, has cardinality less than $\mathfrak{c}$, and is not completely normal? -/
def Curated100Frontier9669 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-9670: Space: admits a topological group structure, cardinality less than $\mathfrak{c}$,
not radial. Does there exist a topological space that admits a topological group structure, has
cardinality less than $\mathfrak{c}$, and is not radial? -/
def Curated100Frontier9670 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9671: Space: admits a topological group structure, normal, not countably metacompact.
Does there exist a topological space that admits a topological group structure, is normal, and
is not countably metacompact? -/
def Curated100Frontier9671 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    NormalSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9672: Space: anticompact, paracompact, not Baire. Does there exist a topological space
that is anticompact, is paracompact, and is not a Baire space? -/
def Curated100Frontier9672 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    ParacompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9673: Space: arc connected, linearly orderable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is arc connected, is linearly
orderable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9673 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9674: Space: injectively path connected, has a countable dispersion set, not
Fréchet–Urysohn. Does there exist a topological space that is injectively path connected, has a
countable dispersion set, and is not Fréchet–Urysohn? -/
def Curated100Frontier9674 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9675: Space: arc connected, rigid, not Fréchet–Urysohn. Does there exist a topological
space that is arc connected, is rigid, and is not Fréchet–Urysohn? -/
def Curated100Frontier9675 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9676: Space: biconnected, cardinality equal to $\mathfrak{c}$, rigid. Does there exist a
topological space that is biconnected, has cardinality equal to $\mathfrak{c}$, and is rigid? -/
def Curated100Frontier9676 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-9677: Space: cardinality at most $2^{\mathfrak{c}}$, rigid, not countable tightness. Does
there exist a topological space that has cardinality at most $2^{\mathfrak{c}}$, is rigid, and
does not have countable tightness? -/
def Curated100Frontier9677 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9678: Space: cardinality less than $\mathfrak{c}$, sequentially discrete, not countably
metacompact. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
is sequentially discrete, and is not countably metacompact? -/
def Curated100Frontier9678 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9679: Space: cardinality less than $\mathfrak{c}$, P-space, not locally path connected.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is a
P-space, and is not locally path connected? -/
def Curated100Frontier9679 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9680: Space: contractible, homogeneous, not locally path connected. Does there exist a
topological space that is contractible, is homogeneous, and is not locally path connected? -/
def Curated100Frontier9680 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9681: Space: contractible, unique sequential limits, not sober. Does there exist a
topological space that is contractible, has unique sequential limits, and is not sober? -/
def Curated100Frontier9681 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9682: Space: countable, rigid, not locally compact. Does there exist a topological space
that is countable, is rigid, and is not locally compact? -/
def Curated100Frontier9682 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-9683: Space: countable dense homogeneous, separable, not hereditarily Lindelöf. Does
there exist a topological space that is countable dense homogeneous, is separable, and is not
hereditarily Lindelöf? -/
def Curated100Frontier9683 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9684: Space: countable tightness, zero-dimensional, not countably metacompact. Does there
exist a topological space that has countable tightness, is zero-dimensional, and is not
countably metacompact? -/
def Curated100Frontier9684 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9685: Space: countable tightness, P-space, not locally connected. Does there exist a
topological space that has countable tightness, is a P-space, and is not locally connected? -/
def Curated100Frontier9685 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9686: Space: extremally disconnected, submetrizable, not zero-dimensional. Does there
exist a topological space that is extremally disconnected, is submetrizable, and is not
zero-dimensional? -/
def Curated100Frontier9686 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-9687: Space: extremally disconnected, sequential, not locally connected. Does there exist
a topological space that is extremally disconnected, is sequential, and is not locally
connected? -/
def Curated100Frontier9687 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    SequentialSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9688: Space: fixed-point property, submetrizable, not Fréchet–Urysohn. Does there exist a
topological space that has the fixed-point property, is submetrizable, and is not
Fréchet–Urysohn? -/
def Curated100Frontier9688 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9689: Space: fixed-point property, perfectly normal, not fully normal. Does there exist a
topological space that has the fixed-point property, is perfectly normal, and is not fully
normal? -/
def Curated100Frontier9689 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    PerfectlyNormalSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-9690: Space: fixed-point property, sequentially discrete, not hereditarily Lindelöf. Does
there exist a topological space that has the fixed-point property, is sequentially discrete, and
is not hereditarily Lindelöf? -/
def Curated100Frontier9690 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9691: Space: fixed-point property, sequentially discrete, not hereditarily separable.
Does there exist a topological space that has the fixed-point property, is sequentially
discrete, and is not hereditarily separable? -/
def Curated100Frontier9691 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-9692: Space: fixed-point property, regular, not normal. Does there exist a topological
space that has the fixed-point property, is regular, and is not normal? -/
def Curated100Frontier9692 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    RegularSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9693: Space: fully T₄, σ-locally compact, not locally relatively compact. Does there
exist a topological space that is fully T₄, is σ-locally compact, and is not locally relatively
compact? -/
def Curated100Frontier9693 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-9694: Space: hereditarily paracompact, pseudocompact, not σ-compact. Does there exist a
topological space that is hereditarily paracompact, is pseudocompact, and is not σ-compact? -/
def Curated100Frontier9694 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-9695: Space: hereditarily separable, unique sequential limits, not well-filtered. Does
there exist a topological space that is hereditarily separable, has unique sequential limits,
and is not well-filtered? -/
def Curated100Frontier9695 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9696: Space: hereditarily separable, totally path disconnected, not Lindelöf. Does there
exist a topological space that is hereditarily separable, is totally path disconnected, and is
not Lindelöf? -/
def Curated100Frontier9696 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9697: Space: linearly orderable, perfectly normal, not paracompact. Does there exist a
topological space that is linearly orderable, is perfectly normal, and is not paracompact? -/
def Curated100Frontier9697 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    PerfectlyNormalSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-9698: Space: locally arc connected, rigid, not radial. Does there exist a topological
space that is locally arc connected, is rigid, and is not radial? -/
def Curated100Frontier9698 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9699: Space: P-space, totally disconnected, not radial. Does there exist a topological
space that is a P-space, is totally disconnected, and is not radial? -/
def Curated100Frontier9699 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9700: Space: semiregular, sequentially discrete, not Hausdorff. Does there exist a
topological space that is semiregular, is sequentially discrete, and is not Hausdorff? -/
def Curated100Frontier9700 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-9701: Space: hereditarily paracompact, sequentially discrete, not anticompact. Does there
exist a topological space that is hereditarily paracompact, is sequentially discrete, and is not
anticompact? -/
def Curated100Frontier9701 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-9702: Space: fixed-point property, not aspherical, not countably compact. Does there
exist a topological space that has the fixed-point property, is not aspherical, and is not
countably compact? -/
def Curated100Frontier9702 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-9703: Space: biconnected, not Baire, not fixed-point property. Does there exist a
topological space that is biconnected, is not a Baire space, and does not have the fixed-point
property? -/
def Curated100Frontier9703 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-9704: Space: fixed-point property, submetrizable, not Baire. Does there exist a
topological space that has the fixed-point property, is submetrizable, and is not a Baire space? -/
def Curated100Frontier9704 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9705: Space: fully normal, has a dispersion point, not Baire. Does there exist a
topological space that is fully normal, has a dispersion point, and is not a Baire space? -/
def Curated100Frontier9705 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9706: Space: has a dispersion point, perfectly normal, not Baire. Does there exist a
topological space that has a dispersion point, is perfectly normal, and is not a Baire space? -/
def Curated100Frontier9706 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    PerfectlyNormalSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9707: Space: rigid, totally path disconnected, not Baire. Does there exist a topological
space that is rigid, is totally path disconnected, and is not a Baire space? -/
def Curated100Frontier9707 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9708: Space: rigid, not Baire, not separable. Does there exist a topological space that
is rigid, is not a Baire space, and is not separable? -/
def Curated100Frontier9708 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9709: Space: rigid, not Baire, not radial. Does there exist a topological space that is
rigid, is not a Baire space, and is not radial? -/
def Curated100Frontier9709 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9710: Space: countably compact, linearly orderable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is countably compact, is linearly
orderable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9710 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9711: Space: has a countable dispersion set, rigid, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has a countable dispersion set, is
rigid, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9711 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9712: Space: has a countable dispersion set, second countable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has a countable dispersion set, is
second countable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9712 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    SecondCountableTopology X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9713: Space: hereditarily separable, sober, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is hereditarily separable, is sober, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9713 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9714: Space: metrizable, realcompact, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is metrizable, is realcompact, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9714 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.MetrizableSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9715: Space: totally path disconnected, not cardinality at most $2^{\mathfrak{c}}$, not
countable dense homogeneous. Does there exist a topological space that is totally path
disconnected, does not have cardinality at most $2^{\mathfrak{c}}$, and is not countable dense
homogeneous? -/
def Curated100Frontier9715 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-9716: Space: Fréchet–Urysohn, rigid, not coherent. Does there exist a topological space
that is Fréchet–Urysohn, is rigid, and is not coherent? -/
def Curated100Frontier9716 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FrechetUrysohnSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9717: Space: fixed-point property, submetrizable, not completely normal. Does there exist
a topological space that has the fixed-point property, is submetrizable, and is not completely
normal? -/
def Curated100Frontier9717 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-9718: Space: countable tightness, P-space, not core-compact. Does there exist a
topological space that has countable tightness, is a P-space, and is not core-compact? -/
def Curated100Frontier9718 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-9719: Space: homogeneous, sequentially compact, not countable tightness. Does there exist
a topological space that is homogeneous, is sequentially compact, and does not have countable
tightness? -/
def Curated100Frontier9719 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SeqCompactSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9720: Space: fixed-point property, not countably compact, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not countably
compact, and does not have a torsion-free fundamental group? -/
def Curated100Frontier9720 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(CountablyCompactSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9721: Space: rigid, not countably compact, not second category. Does there exist a
topological space that is rigid, is not countably compact, and is not of second category? -/
def Curated100Frontier9721 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(CountablyCompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9722: Space: first countable, zero-dimensional, not countably metacompact. Does there
exist a topological space that is first countable, is zero-dimensional, and is not countably
metacompact? -/
def Curated100Frontier9722 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FirstCountableTopology X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9723: Space: normal, submetrizable, not countably metacompact. Does there exist a
topological space that is normal, is submetrizable, and is not countably metacompact? -/
def Curated100Frontier9723 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9724: Space: rigid, semiregular, not countably metacompact. Does there exist a
topological space that is rigid, is semiregular, and is not countably metacompact? -/
def Curated100Frontier9724 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9725: Space: locally connected, locally relatively compact, not countably paracompact.
Does there exist a topological space that is locally connected, is locally relatively compact,
and is not countably paracompact? -/
def Curated100Frontier9725 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyConnectedSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9726: Space: fixed-point property, submetrizable, not first countable. Does there exist a
topological space that has the fixed-point property, is submetrizable, and is not first
countable? -/
def Curated100Frontier9726 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9727: Space: Fréchet–Urysohn, rigid, not first countable. Does there exist a topological
space that is Fréchet–Urysohn, is rigid, and is not first countable? -/
def Curated100Frontier9727 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FrechetUrysohnSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9728: Space: Noetherian, rigid, not first countable. Does there exist a topological space
that is Noetherian, is rigid, and is not first countable? -/
def Curated100Frontier9728 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9729: Space: Noetherian, semiregular, not first countable. Does there exist a topological
space that is Noetherian, is semiregular, and is not first countable? -/
def Curated100Frontier9729 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9730: Space: rigid, submetrizable, not first countable. Does there exist a topological
space that is rigid, is submetrizable, and is not first countable? -/
def Curated100Frontier9730 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9731: Space: Noetherian, semiregular, not Fréchet–Urysohn. Does there exist a topological
space that is Noetherian, is semiregular, and is not Fréchet–Urysohn? -/
def Curated100Frontier9731 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9732: Space: P-space, rigid, not Fréchet–Urysohn. Does there exist a topological space
that is a P-space, is rigid, and is not Fréchet–Urysohn? -/
def Curated100Frontier9732 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9733: Space: rigid, scattered, not Fréchet–Urysohn. Does there exist a topological space
that is rigid, is scattered, and is not Fréchet–Urysohn? -/
def Curated100Frontier9733 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9734: Space: simply connected, not has a nontrivial convergent sequence, not
pseudocompact. Does there exist a topological space that is simply connected, has no nontrivial
convergent sequence, and is not pseudocompact? -/
def Curated100Frontier9734 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9735: Space: linearly orderable, P-space, not hereditarily paracompact. Does there exist
a topological space that is linearly orderable, is a P-space, and is not hereditarily
paracompact? -/
def Curated100Frontier9735 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-9736: Space: sequentially discrete, σ-locally compact, not locally relatively compact.
Does there exist a topological space that is sequentially discrete, is σ-locally compact, and is
not locally relatively compact? -/
def Curated100Frontier9736 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-9737: Space: biconnected, not torsion-free fundamental group. Does there exist a
topological space that is biconnected and does not have a torsion-free fundamental group? -/
def Curated100Frontier9737 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9738: Space: countable, not torsion-free fundamental group. Does there exist a
topological space that is countable and does not have a torsion-free fundamental group? -/
def Curated100Frontier9738 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9739: Space: biconnected, not aspherical. Does there exist a topological space that is
biconnected and is not aspherical? -/
def Curated100Frontier9739 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-9740: Space: countable, not aspherical. Does there exist a topological space that is
countable and is not aspherical? -/
def Curated100Frontier9740 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-9741: Space: cardinality less than $\mathfrak{c}$, totally disconnected, not countably
metacompact. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
is totally disconnected, and is not countably metacompact? -/
def Curated100Frontier9741 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9742: Space: countably compact, ultraconnected, not sequentially compact. Does there
exist a topological space that is countably compact, is ultraconnected, and is not sequentially
compact? -/
def Curated100Frontier9742 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-9743: Space: locally relatively compact, strongly connected, not σ-compact. Does there
exist a topological space that is locally relatively compact, is strongly connected, and is not
σ-compact? -/
def Curated100Frontier9743 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-9744: Space: locally injectively path connected, semiregular, not coherent. Does there
exist a topological space that is locally injectively path connected, is semiregular, and is not
coherent? -/
def Curated100Frontier9744 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9745: Space: semiregular, sequentially discrete, not KC square. Does there exist a
topological space that is semiregular, is sequentially discrete, and does not have a KC square? -/
def Curated100Frontier9745 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-9746: Space: sequentially discrete, weakly locally compact, not locally relatively
compact. Does there exist a topological space that is sequentially discrete, is weakly locally
compact, and is not locally relatively compact? -/
def Curated100Frontier9746 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-9747: Space: admits a topological group structure, pseudocompact, not second category.
Does there exist a topological space that admits a topological group structure, is
pseudocompact, and is not of second category? -/
def Curated100Frontier9747 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9748: Space: admits a topological group structure, P-space, not normal. Does there exist
a topological space that admits a topological group structure, is a P-space, and is not normal? -/
def Curated100Frontier9748 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9749: Space: cardinality equal to $\mathfrak{c}$, rigid, not radial. Does there exist a
topological space that has cardinality equal to $\mathfrak{c}$, is rigid, and is not radial? -/
def Curated100Frontier9749 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9750: Space: contractible, linearly orderable, not realcompact. Does there exist a
topological space that is contractible, is linearly orderable, and is not realcompact? -/
def Curated100Frontier9750 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-9751: Space: core-compact, totally path disconnected, not countably metacompact. Does
there exist a topological space that is core-compact, is totally path disconnected, and is not
countably metacompact? -/
def Curated100Frontier9751 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9752: Space: fixed-point property, sequentially discrete, not pseudocompact. Does there
exist a topological space that has the fixed-point property, is sequentially discrete, and is
not pseudocompact? -/
def Curated100Frontier9752 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9753: Space: homogeneous, totally disconnected, not totally separated. Does there exist a
topological space that is homogeneous, is totally disconnected, and is not totally separated? -/
def Curated100Frontier9753 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-9754: Space: homogeneous, ultraconnected, not locally connected. Does there exist a
topological space that is homogeneous, is ultraconnected, and is not locally connected? -/
def Curated100Frontier9754 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9755: Space: locally relatively compact, P-space, not paracompact. Does there exist a
topological space that is locally relatively compact, is a P-space, and is not paracompact? -/
def Curated100Frontier9755 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-9756: Space: functionally Hausdorff, pseudocompact, not Baire. Does there exist a
topological space that is functionally Hausdorff, is pseudocompact, and is not a Baire space? -/
def Curated100Frontier9756 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9757: Space: pseudocompact, totally disconnected, not Baire. Does there exist a
topological space that is pseudocompact, is totally disconnected, and is not a Baire space? -/
def Curated100Frontier9757 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9758: Space: compact, linearly orderable, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is compact, is linearly orderable, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9758 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9759: Space: Noetherian, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is Noetherian, is rigid, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier9759 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9760: Space: perfectly normal, realcompact, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is perfectly normal, is realcompact, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9760 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9761: Space: sequentially discrete, not cardinality at most $2^{\mathfrak{c}}$, not
countable dense homogeneous. Does there exist a topological space that is sequentially discrete,
does not have cardinality at most $2^{\mathfrak{c}}$, and is not countable dense homogeneous? -/
def Curated100Frontier9761 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-9762: Space: contractible, unique sequential limits, not coherent. Does there exist a
topological space that is contractible, has unique sequential limits, and is not coherent? -/
def Curated100Frontier9762 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9763: Space: homogeneous, ultraconnected, not countable chain condition. Does there exist
a topological space that is homogeneous, is ultraconnected, and does not satisfy the countable
chain condition? -/
def Curated100Frontier9763 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9764: Space: rigid, not countable chain condition, not normal. Does there exist a
topological space that is rigid, does not satisfy the countable chain condition, and is not
normal? -/
def Curated100Frontier9764 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(NormalSpace X)

/-- TBE-OP-9765: Space: CW-complex, not countable dense homogeneous, not hereditarily separable.
Does there exist a topological space that is a CW-complex, is not countable dense homogeneous,
and is not hereditarily separable? -/
def Curated100Frontier9765 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-9766: Space: linearly orderable, not countable dense homogeneous, not has a countable
dispersion set. Does there exist a topological space that is linearly orderable, is not
countable dense homogeneous, and has no countable dispersion set? -/
def Curated100Frontier9766 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-9767: Space: Noetherian, semiregular, not countable tightness. Does there exist a
topological space that is Noetherian, is semiregular, and does not have countable tightness? -/
def Curated100Frontier9767 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9768: Space: P-space, rigid, not countable tightness. Does there exist a topological
space that is a P-space, is rigid, and does not have countable tightness? -/
def Curated100Frontier9768 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9769: Space: fixed-point property, sequentially discrete, not countably metacompact. Does
there exist a topological space that has the fixed-point property, is sequentially discrete, and
is not countably metacompact? -/
def Curated100Frontier9769 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9770: Space: Noetherian, P-space, not locally path connected. Does there exist a
topological space that is Noetherian, is a P-space, and is not locally path connected? -/
def Curated100Frontier9770 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9771: Space: rigid, not pseudocompact, not second category. Does there exist a
topological space that is rigid, is not pseudocompact, and is not of second category? -/
def Curated100Frontier9771 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9772: Space: rigid, submetrizable, not radial. Does there exist a topological space that
is rigid, is submetrizable, and is not radial? -/
def Curated100Frontier9772 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9773: Space: admits a topological group structure, anticompact, not normal. Does there
exist a topological space that admits a topological group structure, is anticompact, and is not
normal? -/
def Curated100Frontier9773 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.AnticompactSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9774: Space: admits a topological group structure, anticompact, not second category. Does
there exist a topological space that admits a topological group structure, is anticompact, and
is not of second category? -/
def Curated100Frontier9774 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.AnticompactSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9775: Space: admits a topological group structure, not completely normal, not has a
nontrivial convergent sequence. Does there exist a topological space that admits a topological
group structure, is not completely normal, and has no nontrivial convergent sequence? -/
def Curated100Frontier9775 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬(CompletelyNormalSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9776: Space: admits a topological group structure, P-space, not countably metacompact.
Does there exist a topological space that admits a topological group structure, is a P-space,
and is not countably metacompact? -/
def Curated100Frontier9776 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9777: Space: admits a topological group structure, sequentially discrete, not second
category. Does there exist a topological space that admits a topological group structure, is
sequentially discrete, and is not of second category? -/
def Curated100Frontier9777 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9778: Space: Alexandrov, fixed-point property, not scattered. Does there exist a
topological space that is Alexandrov, has the fixed-point property, and is not scattered? -/
def Curated100Frontier9778 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.ScatteredSpace X)

/-- TBE-OP-9779: Space: Alexandrov, fully T₄, not locally relatively compact. Does there exist a
topological space that is Alexandrov, is fully T₄, and is not locally relatively compact? -/
def Curated100Frontier9779 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.FullyT4Space X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-9780: Space: Alexandrov, hereditarily paracompact, not locally relatively compact. Does
there exist a topological space that is Alexandrov, is hereditarily paracompact, and is not
locally relatively compact? -/
def Curated100Frontier9780 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-9781: Space: Alexandrov, semiregular, not countably metacompact. Does there exist a
topological space that is Alexandrov, is semiregular, and is not countably metacompact? -/
def Curated100Frontier9781 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9782: Space: injectively path connected, KC square, not sober. Does there exist a
topological space that is injectively path connected, has a KC square, and is not sober? -/
def Curated100Frontier9782 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9783: Space: biconnected, core-compact, not strongly connected. Does there exist a
topological space that is biconnected, is core-compact, and is not strongly connected? -/
def Curated100Frontier9783 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-9784: Space: biconnected, hereditarily separable, not hereditarily Lindelöf. Does there
exist a topological space that is biconnected, is hereditarily separable, and is not
hereditarily Lindelöf? -/
def Curated100Frontier9784 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9785: Space: biconnected, submetrizable, not realcompact. Does there exist a topological
space that is biconnected, is submetrizable, and is not realcompact? -/
def Curated100Frontier9785 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-9786: Space: cardinality equal to $\mathfrak{c}$, linearly orderable, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is linearly orderable, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9786 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9787: Space: cardinality equal to $\mathfrak{c}$, totally separated, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is totally separated, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9787 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9788: Space: cardinality less than $\mathfrak{c}$, submetrizable, not countably
metacompact. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
is submetrizable, and is not countably metacompact? -/
def Curated100Frontier9788 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9789: Space: connected, realcompact, not countably metacompact. Does there exist a
topological space that is connected, is realcompact, and is not countably metacompact? -/
def Curated100Frontier9789 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9790: Space: countable, rigid, not locally connected. Does there exist a topological
space that is countable, is rigid, and is not locally connected? -/
def Curated100Frontier9790 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9791: Space: fixed-point property, P-space, not well-filtered. Does there exist a
topological space that has the fixed-point property, is a P-space, and is not well-filtered? -/
def Curated100Frontier9791 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9792: Space: fixed-point property, perfectly normal, not weight at most $\mathfrak{c}$.
Does there exist a topological space that has the fixed-point property, is perfectly normal, and
does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9792 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9793: Space: fixed-point property, realcompact, not Lindelöf. Does there exist a
topological space that has the fixed-point property, is realcompact, and is not Lindelöf? -/
def Curated100Frontier9793 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9794: Space: fixed-point property, ultraconnected, not Lindelöf. Does there exist a
topological space that has the fixed-point property, is ultraconnected, and is not Lindelöf? -/
def Curated100Frontier9794 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9795: Space: fixed-point property, not Lindelöf, not torsion-free fundamental group. Does
there exist a topological space that has the fixed-point property, is not Lindelöf, and does not
have a torsion-free fundamental group? -/
def Curated100Frontier9795 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(LindelofSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9796: Space: fixed-point property, not normal, not torsion-free fundamental group. Does
there exist a topological space that has the fixed-point property, is not normal, and does not
have a torsion-free fundamental group? -/
def Curated100Frontier9796 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(NormalSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9797: Space: has a countable dispersion set, hereditarily separable, not hereditarily
Lindelöf. Does there exist a topological space that has a countable dispersion set, is
hereditarily separable, and is not hereditarily Lindelöf? -/
def Curated100Frontier9797 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9798: Space: hereditarily paracompact, strongly connected, not limit point compact. Does
there exist a topological space that is hereditarily paracompact, is strongly connected, and is
not limit point compact? -/
def Curated100Frontier9798 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-9799: Space: homogeneous, weakly locally compact, not locally compact. Does there exist a
topological space that is homogeneous, is weakly locally compact, and is not locally compact? -/
def Curated100Frontier9799 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-9800: Space: homogeneous, totally separated, not semiregular. Does there exist a
topological space that is homogeneous, is totally separated, and is not semiregular? -/
def Curated100Frontier9800 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9801: Space: hyperconnected, rigid, not path connected. Does there exist a topological
space that is hyperconnected, is rigid, and is not path connected? -/
def Curated100Frontier9801 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-9802: Space: linearly orderable, not second category, not zero-dimensional. Does there
exist a topological space that is linearly orderable, is not of second category, and is not
zero-dimensional? -/
def Curated100Frontier9802 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-9803: Space: locally compact, P-space, not locally connected. Does there exist a
topological space that is locally compact, is a P-space, and is not locally connected? -/
def Curated100Frontier9803 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9804: Space: strongly connected, totally path disconnected, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is strongly connected, is totally path
disconnected, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9804 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.StronglyConnectedSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9805: Space: Noetherian, semiregular, not Alexandrov. Does there exist a topological
space that is Noetherian, is semiregular, and is not Alexandrov? -/
def Curated100Frontier9805 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(AlexandrovDiscrete X)

/-- TBE-OP-9806: Space: fixed-point property, not aspherical, not Lindelöf. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not Lindelöf? -/
def Curated100Frontier9806 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9807: Space: fixed-point property, not aspherical, not normal. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not normal? -/
def Curated100Frontier9807 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(NormalSpace X)

/-- TBE-OP-9808: Space: radial, not Baire, not has a nontrivial convergent sequence. Does there
exist a topological space that is radial, is not a Baire space, and has no nontrivial convergent
sequence? -/
def Curated100Frontier9808 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9809: Space: has a dispersion point, realcompact, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has a dispersion point, is
realcompact, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9809 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9810: Space: KC square, not cardinality at most $2^{\mathfrak{c}}$, not countable dense
homogeneous. Does there exist a topological space that has a KC square, does not have
cardinality at most $2^{\mathfrak{c}}$, and is not countable dense homogeneous? -/
def Curated100Frontier9810 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-9811: Space: countable, rigid, not core-compact. Does there exist a topological space
that is countable, is rigid, and is not core-compact? -/
def Curated100Frontier9811 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-9812: Space: has a dispersion point, realcompact, not countable chain condition. Does
there exist a topological space that has a dispersion point, is realcompact, and does not
satisfy the countable chain condition? -/
def Curated100Frontier9812 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9813: Space: fixed-point property, submetrizable, not countable tightness. Does there
exist a topological space that has the fixed-point property, is submetrizable, and does not have
countable tightness? -/
def Curated100Frontier9813 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9814: Space: hereditarily Lindelöf, totally separated, not countable tightness. Does
there exist a topological space that is hereditarily Lindelöf, is totally separated, and does
not have countable tightness? -/
def Curated100Frontier9814 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9815: Space: fixed-point property, semiregular, not countably paracompact. Does there
exist a topological space that has the fixed-point property, is semiregular, and is not
countably paracompact? -/
def Curated100Frontier9815 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9816: Space: homogeneous, locally relatively compact, not countably paracompact. Does
there exist a topological space that is homogeneous, is locally relatively compact, and is not
countably paracompact? -/
def Curated100Frontier9816 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9817: Space: homogeneous, simply connected, not countably paracompact. Does there exist a
topological space that is homogeneous, is simply connected, and is not countably paracompact? -/
def Curated100Frontier9817 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9818: Space: simply connected, submetrizable, not realcompact. Does there exist a
topological space that is simply connected, is submetrizable, and is not realcompact? -/
def Curated100Frontier9818 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-9819: Space: admits a topological group structure, anticompact, not Baire. Does there
exist a topological space that admits a topological group structure, is anticompact, and is not
a Baire space? -/
def Curated100Frontier9819 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.AnticompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9820: Space: admits a topological group structure, anticompact, not countably
paracompact. Does there exist a topological space that admits a topological group structure, is
anticompact, and is not countably paracompact? -/
def Curated100Frontier9820 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.AnticompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9821: Space: admits a topological group structure, sequentially discrete, not Baire. Does
there exist a topological space that admits a topological group structure, is sequentially
discrete, and is not a Baire space? -/
def Curated100Frontier9821 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9822: Space: admits a topological group structure, pseudocompact, not countably compact.
Does there exist a topological space that admits a topological group structure, is
pseudocompact, and is not countably compact? -/
def Curated100Frontier9822 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-9823: Space: admits a topological group structure, simply connected, not normal. Does
there exist a topological space that admits a topological group structure, is simply connected,
and is not normal? -/
def Curated100Frontier9823 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SimplyConnectedSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9824: Space: Alexandrov, locally relatively compact, not paracompact. Does there exist a
topological space that is Alexandrov, is locally relatively compact, and is not paracompact? -/
def Curated100Frontier9824 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-9825: Space: anticompact, contractible, not locally path connected. Does there exist a
topological space that is anticompact, is contractible, and is not locally path connected? -/
def Curated100Frontier9825 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    ContractibleSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9826: Space: anticompact, contractible, not separable. Does there exist a topological
space that is anticompact, is contractible, and is not separable? -/
def Curated100Frontier9826 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    ContractibleSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9827: Space: anticompact, contractible, not strongly connected. Does there exist a
topological space that is anticompact, is contractible, and is not strongly connected? -/
def Curated100Frontier9827 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    ContractibleSpace X ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-9828: Space: anticompact, realcompact, not totally disconnected. Does there exist a
topological space that is anticompact, is realcompact, and is not totally disconnected? -/
def Curated100Frontier9828 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TotallyDisconnectedSpace X)

/-- TBE-OP-9829: Space: anticompact, contractible, not Baire. Does there exist a topological space
that is anticompact, is contractible, and is not a Baire space? -/
def Curated100Frontier9829 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    ContractibleSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9830: Space: anticompact, path connected, not Baire. Does there exist a topological space
that is anticompact, is path connected, and is not a Baire space? -/
def Curated100Frontier9830 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9831: Space: anticompact, radial, not P-space. Does there exist a topological space that
is anticompact, is radial, and is not a P-space? -/
def Curated100Frontier9831 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RadialSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-9832: Space: anticompact, simply connected, not second category. Does there exist a
topological space that is anticompact, is simply connected, and is not of second category? -/
def Curated100Frontier9832 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9833: Space: injectively path connected, extremally disconnected, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is injectively path connected, is
extremally disconnected, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9833 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9834: Space: biconnected, realcompact, not sequential. Does there exist a topological
space that is biconnected, is realcompact, and is not sequential? -/
def Curated100Frontier9834 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9835: Space: biconnected, hereditarily Lindelöf, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is biconnected, is hereditarily
Lindelöf, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9835 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    HereditarilyLindelofSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9836: Space: biconnected, not countable chain condition, not has a nontrivial convergent
sequence. Does there exist a topological space that is biconnected, does not satisfy the
countable chain condition, and has no nontrivial convergent sequence? -/
def Curated100Frontier9836 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9837: Space: biconnected, submetrizable, not radial. Does there exist a topological space
that is biconnected, is submetrizable, and is not radial? -/
def Curated100Frontier9837 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9838: Space: cardinality at most $2^{\mathfrak{c}}$, contains a copy of
$\beta\mathbb{N}$, rigid. Does there exist a topological space that has cardinality at most
$2^{\mathfrak{c}}$, contains a copy of $\beta\mathbb{N}$, and is rigid? -/
def Curated100Frontier9838 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-9839: Space: cardinality equal to $\mathfrak{c}$, fully normal, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is fully normal, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9839 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9840: Space: cardinality equal to $\mathfrak{c}$, ultraconnected, not has a nontrivial
convergent sequence. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is ultraconnected, and has no nontrivial convergent sequence? -/
def Curated100Frontier9840 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9841: Space: cardinality less than $\mathfrak{c}$, P-space, not sequential. Does there
exist a topological space that has cardinality less than $\mathfrak{c}$, is a P-space, and is
not sequential? -/
def Curated100Frontier9841 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.PSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9842: Space: cardinality less than $\mathfrak{c}$, P-space, not core-compact. Does there
exist a topological space that has cardinality less than $\mathfrak{c}$, is a P-space, and is
not core-compact? -/
def Curated100Frontier9842 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-9843: Space: cardinality less than $\mathfrak{c}$, P-space, not locally connected. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is a P-space, and
is not locally connected? -/
def Curated100Frontier9843 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9844: Space: completely regular, fixed-point property, not normal. Does there exist a
topological space that is completely regular, has the fixed-point property, and is not normal? -/
def Curated100Frontier9844 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9845: Space: contains a copy of $\beta\mathbb{N}$, core-compact, rigid. Does there exist
a topological space that contains a copy of $\beta\mathbb{N}$, is core-compact, and is rigid? -/
def Curated100Frontier9845 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-9846: Space: contractible, not countable chain condition, not has a nontrivial convergent
sequence. Does there exist a topological space that is contractible, does not satisfy the
countable chain condition, and has no nontrivial convergent sequence? -/
def Curated100Frontier9846 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9847: Space: contractible, homogeneous, not countably metacompact. Does there exist a
topological space that is contractible, is homogeneous, and is not countably metacompact? -/
def Curated100Frontier9847 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9848: Space: contractible, not has a nontrivial convergent sequence, not locally
connected. Does there exist a topological space that is contractible, has no nontrivial
convergent sequence, and is not locally connected? -/
def Curated100Frontier9848 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9849: Space: contractible, submetrizable, not regular. Does there exist a topological
space that is contractible, is submetrizable, and is not regular? -/
def Curated100Frontier9849 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-9850: Space: core-compact, unique sequential limits, not locally compact. Does there
exist a topological space that is core-compact, has unique sequential limits, and is not locally
compact? -/
def Curated100Frontier9850 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-9851: Space: fixed-point property, homogeneous, not KC. Does there exist a topological
space that has the fixed-point property, is homogeneous, and is not KC? -/
def Curated100Frontier9851 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-9852: Space: fixed-point property, sequentially discrete, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has the fixed-point property, is
sequentially discrete, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9852 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9853: Space: fixed-point property, submetrizable, not weight at most $\mathfrak{c}$. Does
there exist a topological space that has the fixed-point property, is submetrizable, and does
not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9853 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9854: Space: fixed-point property, Urysohn, not functionally Hausdorff. Does there exist
a topological space that has the fixed-point property, is Urysohn, and is not functionally
Hausdorff? -/
def Curated100Frontier9854 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T25Space X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-9855: Space: fixed-point property, realcompact, not metacompact. Does there exist a
topological space that has the fixed-point property, is realcompact, and is not metacompact? -/
def Curated100Frontier9855 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9856: Space: fixed-point property, submetrizable, not metacompact. Does there exist a
topological space that has the fixed-point property, is submetrizable, and is not metacompact? -/
def Curated100Frontier9856 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9857: Space: fixed-point property, submetrizable, not sequential. Does there exist a
topological space that has the fixed-point property, is submetrizable, and is not sequential? -/
def Curated100Frontier9857 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9858: Space: fully normal, has a dispersion point, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is fully normal, has a dispersion point, and does not
have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9858 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9859: Space: has a countable dispersion set, unique sequential limits, not well-filtered.
Does there exist a topological space that has a countable dispersion set, has unique sequential
limits, and is not well-filtered? -/
def Curated100Frontier9859 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9860: Space: has a dispersion point, realcompact, not weight at most $\mathfrak{c}$. Does
there exist a topological space that has a dispersion point, is realcompact, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier9860 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9861: Space: hereditarily paracompact, locally compact, not locally relatively compact.
Does there exist a topological space that is hereditarily paracompact, is locally compact, and
is not locally relatively compact? -/
def Curated100Frontier9861 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    LocallyCompactSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-9862: Space: hereditarily paracompact, pseudocompact, not weakly locally compact. Does
there exist a topological space that is hereditarily paracompact, is pseudocompact, and is not
weakly locally compact? -/
def Curated100Frontier9862 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9863: Space: hereditarily paracompact, pseudocompact, not Lindelöf. Does there exist a
topological space that is hereditarily paracompact, is pseudocompact, and is not Lindelöf? -/
def Curated100Frontier9863 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9864: Space: hereditarily separable, locally relatively compact, not metacompact. Does
there exist a topological space that is hereditarily separable, is locally relatively compact,
and is not metacompact? -/
def Curated100Frontier9864 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9865: Space: homogeneous, totally separated, not regular. Does there exist a topological
space that is homogeneous, is totally separated, and is not regular? -/
def Curated100Frontier9865 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-9866: Space: hyperconnected, KC square, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is hyperconnected, has a KC square, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier9866 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9867: Space: hyperconnected, sequentially discrete, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is hyperconnected, is sequentially discrete, and does
not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9867 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9868: Space: KC square, locally path connected, not sober. Does there exist a topological
space that has a KC square, is locally path connected, and is not sober? -/
def Curated100Frontier9868 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    LocallyPathConnectedSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9869: Space: locally path connected, unique sequential limits, not well-filtered. Does
there exist a topological space that is locally path connected, has unique sequential limits,
and is not well-filtered? -/
def Curated100Frontier9869 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9870: Space: Noetherian, semiregular, not sequential. Does there exist a topological
space that is Noetherian, is semiregular, and is not sequential? -/
def Curated100Frontier9870 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9871: Space: rigid, not second category, not sequentially compact. Does there exist a
topological space that is rigid, is not of second category, and is not sequentially compact? -/
def Curated100Frontier9871 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-9872: Space: countably compact, not Baire, not has a nontrivial convergent sequence. Does
there exist a topological space that is countably compact, is not a Baire space, and has no
nontrivial convergent sequence? -/
def Curated100Frontier9872 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9873: Space: has a dispersion point, realcompact, not Baire. Does there exist a
topological space that has a dispersion point, is realcompact, and is not a Baire space? -/
def Curated100Frontier9873 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9874: Space: radial, sequentially discrete, not Baire. Does there exist a topological
space that is radial, is sequentially discrete, and is not a Baire space? -/
def Curated100Frontier9874 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9875: Space: rigid, not Baire, not countably metacompact. Does there exist a topological
space that is rigid, is not a Baire space, and is not countably metacompact? -/
def Curated100Frontier9875 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9876: Space: completely normal, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is completely normal, is rigid, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9876 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9877: Space: has a countable dispersion set, Noetherian, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has a countable dispersion set, is
Noetherian, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9877 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9878: Space: Noetherian, sober, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is Noetherian, is sober, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier9878 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9879: Space: KC, not cardinality at most $2^{\mathfrak{c}}$, not countable dense
homogeneous. Does there exist a topological space that is KC, does not have cardinality at most
$2^{\mathfrak{c}}$, and is not countable dense homogeneous? -/
def Curated100Frontier9879 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-9880: Space: ultraconnected, not cardinality at most $2^{\mathfrak{c}}$, not has a
nontrivial convergent sequence. Does there exist a topological space that is ultraconnected,
does not have cardinality at most $2^{\mathfrak{c}}$, and has no nontrivial convergent sequence? -/
def Curated100Frontier9880 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9881: Space: has a countable dispersion set, Noetherian, not cardinality less than
$\mathfrak{c}$. Does there exist a topological space that has a countable dispersion set, is
Noetherian, and does not have cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier9881 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-9882: Space: radial, rigid, not coherent. Does there exist a topological space that is
radial, is rigid, and is not coherent? -/
def Curated100Frontier9882 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9883: Space: rigid, not coherent, not locally compact. Does there exist a topological
space that is rigid, is not coherent, and is not locally compact? -/
def Curated100Frontier9883 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-9884: Space: rigid, not coherent, not radial. Does there exist a topological space that
is rigid, is not coherent, and is not radial? -/
def Curated100Frontier9884 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9885: Space: Noetherian, semiregular, not completely normal. Does there exist a
topological space that is Noetherian, is semiregular, and is not completely normal? -/
def Curated100Frontier9885 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-9886: Space: simply connected, submetrizable, not completely regular. Does there exist a
topological space that is simply connected, is submetrizable, and is not completely regular? -/
def Curated100Frontier9886 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-9887: Space: fixed-point property, ultraconnected, not contractible. Does there exist a
topological space that has the fixed-point property, is ultraconnected, and is not contractible? -/
def Curated100Frontier9887 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(ContractibleSpace X)

/-- TBE-OP-9888: Space: fixed-point property, sequentially discrete, not countable tightness. Does
there exist a topological space that has the fixed-point property, is sequentially discrete, and
does not have countable tightness? -/
def Curated100Frontier9888 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9889: Space: hereditarily Lindelöf, Urysohn, not countable tightness. Does there exist a
topological space that is hereditarily Lindelöf, is Urysohn, and does not have countable
tightness? -/
def Curated100Frontier9889 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9890: Space: hereditarily separable, totally disconnected, not countably metacompact.
Does there exist a topological space that is hereditarily separable, is totally disconnected,
and is not countably metacompact? -/
def Curated100Frontier9890 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9891: Space: fixed-point property, P-space, not $d$-space. Does there exist a topological
space that has the fixed-point property, is a P-space, and is not a $d$-space? -/
def Curated100Frontier9891 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-9892: Space: rigid, not Fréchet–Urysohn, not Lindelöf. Does there exist a topological
space that is rigid, is not Fréchet–Urysohn, and is not Lindelöf? -/
def Curated100Frontier9892 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9893: Space: rigid, not fully T₄, not second category. Does there exist a topological
space that is rigid, is not fully T₄, and is not of second category? -/
def Curated100Frontier9893 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.FullyT4Space X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9894: Space: path connected, not has a nontrivial convergent sequence, not pseudocompact.
Does there exist a topological space that is path connected, has no nontrivial convergent
sequence, and is not pseudocompact? -/
def Curated100Frontier9894 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9895: Space: rigid, not has a nontrivial convergent sequence, not sober. Does there exist
a topological space that is rigid, has no nontrivial convergent sequence, and is not sober? -/
def Curated100Frontier9895 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9896: Space: rigid, not locally connected, not second category. Does there exist a
topological space that is rigid, is not locally connected, and is not of second category? -/
def Curated100Frontier9896 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyConnectedSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9897: Space: admits a topological group structure, linearly orderable, not hereditarily
paracompact. Does there exist a topological space that admits a topological group structure, is
linearly orderable, and is not hereditarily paracompact? -/
def Curated100Frontier9897 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-9898: Space: arc connected, rigid, not sequential. Does there exist a topological space
that is arc connected, is rigid, and is not sequential? -/
def Curated100Frontier9898 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9899: Space: arc connected, rigid, not hereditarily separable. Does there exist a
topological space that is arc connected, is rigid, and is not hereditarily separable? -/
def Curated100Frontier9899 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-9900: Space: biconnected, hereditarily separable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is biconnected, is hereditarily
separable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9900 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9901: Space: cardinality equal to $\mathfrak{c}$, rigid, not has a nontrivial convergent
sequence. Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, is
rigid, and has no nontrivial convergent sequence? -/
def Curated100Frontier9901 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9902: Space: completely regular, P-space, not normal. Does there exist a topological
space that is completely regular, is a P-space, and is not normal? -/
def Curated100Frontier9902 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9903: Space: core-compact, P-space, not countable tightness. Does there exist a
topological space that is core-compact, is a P-space, and does not have countable tightness? -/
def Curated100Frontier9903 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9904: Space: core-compact, P-space, not locally path connected. Does there exist a
topological space that is core-compact, is a P-space, and is not locally path connected? -/
def Curated100Frontier9904 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9905: Space: countable chain condition, linearly orderable, not has a countable
dispersion set. Does there exist a topological space that satisfies the countable chain
condition, is linearly orderable, and has no countable dispersion set? -/
def Curated100Frontier9905 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-9906: Space: countable tightness, P-space, not sequential. Does there exist a topological
space that has countable tightness, is a P-space, and is not sequential? -/
def Curated100Frontier9906 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9907: Space: hereditarily separable, locally relatively compact, not σ-compact. Does
there exist a topological space that is hereditarily separable, is locally relatively compact,
and is not σ-compact? -/
def Curated100Frontier9907 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-9908: Space: linearly orderable, submetrizable, not perfectly normal. Does there exist a
topological space that is linearly orderable, is submetrizable, and is not perfectly normal? -/
def Curated100Frontier9908 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-9909: Space: linearly orderable, not perfectly normal, not second category. Does there
exist a topological space that is linearly orderable, is not perfectly normal, and is not of
second category? -/
def Curated100Frontier9909 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(PerfectlyNormalSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9910: Space: linearly orderable, not second category, not totally path disconnected. Does
there exist a topological space that is linearly orderable, is not of second category, and is
not totally path disconnected? -/
def Curated100Frontier9910 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-9911: Space: locally arc connected, rigid, not sequential. Does there exist a topological
space that is locally arc connected, is rigid, and is not sequential? -/
def Curated100Frontier9911 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9912: Space: contractible, unique sequential limits, not injectively path connected. Does
there exist a topological space that is contractible, has unique sequential limits, and is not arc
connected? -/
def Curated100Frontier9912 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.InjectivelyPathConnectedSpace X)

/-- TBE-OP-9913: Space: fixed-point property, not aspherical, not completely normal. Does there
exist a topological space that has the fixed-point property, is not aspherical, and is not
completely normal? -/
def Curated100Frontier9913 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-9914: Space: countably compact, sequentially discrete, not Baire. Does there exist a
topological space that is countably compact, is sequentially discrete, and is not a Baire space? -/
def Curated100Frontier9914 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9915: Space: KC square, sequentially compact, not Baire. Does there exist a topological
space that has a KC square, is sequentially compact, and is not a Baire space? -/
def Curated100Frontier9915 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    SeqCompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9916: Space: hereditarily separable, sequentially discrete, not cardinality less than
$\mathfrak{c}$. Does there exist a topological space that is hereditarily separable, is
sequentially discrete, and does not have cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier9916 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-9917: Space: fixed-point property, not completely normal, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not completely
normal, and does not have a torsion-free fundamental group? -/
def Curated100Frontier9917 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(CompletelyNormalSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9918: Space: linearly orderable, not countable dense homogeneous, not metrizable. Does
there exist a topological space that is linearly orderable, is not countable dense homogeneous,
and is not metrizable? -/
def Curated100Frontier9918 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-9919: Space: unique sequential limits, not countable dense homogeneous, not
well-filtered. Does there exist a topological space that has unique sequential limits, is not
countable dense homogeneous, and is not well-filtered? -/
def Curated100Frontier9919 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9920: Space: functionally Hausdorff, hereditarily Lindelöf, not countable tightness. Does
there exist a topological space that is functionally Hausdorff, is hereditarily Lindelöf, and
does not have countable tightness? -/
def Curated100Frontier9920 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9921: Space: rigid, scattered, not first countable. Does there exist a topological space
that is rigid, is scattered, and is not first countable? -/
def Curated100Frontier9921 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9922: Space: linearly orderable, separable, not has a countable dispersion set. Does
there exist a topological space that is linearly orderable, is separable, and has no countable
dispersion set? -/
def Curated100Frontier9922 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-9923: Space: hereditarily separable, not has a nontrivial convergent sequence, not
Lindelöf. Does there exist a topological space that is hereditarily separable, has no nontrivial
convergent sequence, and is not Lindelöf? -/
def Curated100Frontier9923 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9924: Space: linearly orderable, submetrizable, not hereditarily paracompact. Does there
exist a topological space that is linearly orderable, is submetrizable, and is not hereditarily
paracompact? -/
def Curated100Frontier9924 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-9925: Space: linearly orderable, not hereditarily paracompact, not second category. Does
there exist a topological space that is linearly orderable, is not hereditarily paracompact, and
is not of second category? -/
def Curated100Frontier9925 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9926: Space: anticompact, perfectly normal, not zero-dimensional. Does there exist a
topological space that is anticompact, is perfectly normal, and is not zero-dimensional? -/
def Curated100Frontier9926 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-9927: Space: arc connected, has a countable dispersion set, not countable chain
condition. Does there exist a topological space that is arc connected, has a countable
dispersion set, and does not satisfy the countable chain condition? -/
def Curated100Frontier9927 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9928: Space: biconnected, unique sequential limits, not coherent. Does there exist a
topological space that is biconnected, has unique sequential limits, and is not coherent? -/
def Curated100Frontier9928 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9929: Space: biconnected, σ-compact, not pseudocompact. Does there exist a topological
space that is biconnected, is σ-compact, and is not pseudocompact? -/
def Curated100Frontier9929 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    SigmaCompactSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9930: Space: cardinality less than $\mathfrak{c}$, ultraconnected, not σ-locally compact.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is
ultraconnected, and is not σ-locally compact? -/
def Curated100Frontier9930 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.UltraconnectedSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-9931: Space: completely normal, hyperconnected, not weakly locally compact. Does there
exist a topological space that is completely normal, is hyperconnected, and is not weakly
locally compact? -/
def Curated100Frontier9931 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    PreirreducibleSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9932: Space: extremally disconnected, perfectly normal, not metacompact. Does there exist
a topological space that is extremally disconnected, is perfectly normal, and is not
metacompact? -/
def Curated100Frontier9932 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9933: Space: has a dispersion point, locally relatively compact, not metacompact. Does
there exist a topological space that has a dispersion point, is locally relatively compact, and
is not metacompact? -/
def Curated100Frontier9933 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9934: Space: has a dispersion point, locally relatively compact, not pseudocompact. Does
there exist a topological space that has a dispersion point, is locally relatively compact, and
is not pseudocompact? -/
def Curated100Frontier9934 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9935: Space: has a dispersion point, unique sequential limits, not KC. Does there exist a
topological space that has a dispersion point, has unique sequential limits, and is not KC? -/
def Curated100Frontier9935 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-9936: Space: perfectly normal, sequentially discrete, not scattered. Does there exist a
topological space that is perfectly normal, is sequentially discrete, and is not scattered? -/
def Curated100Frontier9936 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.ScatteredSpace X)

/-- TBE-OP-9937: Space: locally connected, semiregular, not coherent. Does there exist a topological
space that is locally connected, is semiregular, and is not coherent? -/
def Curated100Frontier9937 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyConnectedSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9938: Space: path connected, unique sequential limits, not coherent. Does there exist a
topological space that is path connected, has unique sequential limits, and is not coherent? -/
def Curated100Frontier9938 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PathPreconnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9939: Space: has a dispersion point, locally relatively compact, not countably
paracompact. Does there exist a topological space that has a dispersion point, is locally
relatively compact, and is not countably paracompact? -/
def Curated100Frontier9939 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9940: Space: paracompact, strongly connected, not locally relatively compact. Does there
exist a topological space that is paracompact, is strongly connected, and is not locally
relatively compact? -/
def Curated100Frontier9940 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ParacompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-9941: Space: semiregular, weakly locally compact, not locally relatively compact. Does
there exist a topological space that is semiregular, is weakly locally compact, and is not
locally relatively compact? -/
def Curated100Frontier9941 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-9942: Space: semiregular, has a σ-locally finite base, not metacompact. Does there exist
a topological space that is semiregular, has a σ-locally finite base, and is not metacompact? -/
def Curated100Frontier9942 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9943: Space: injectively path connected, has a countable dispersion set, not sequential.
Does there exist a topological space that is injectively path connected, has a countable dispersion
set, and is not sequential? -/
def Curated100Frontier9943 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9944: Space: biconnected, σ-locally compact, not pseudocompact. Does there exist a
topological space that is biconnected, is σ-locally compact, and is not pseudocompact? -/
def Curated100Frontier9944 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9945: Space: cardinality less than $\mathfrak{c}$, ultraconnected, not weakly locally
compact. Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is
ultraconnected, and is not weakly locally compact? -/
def Curated100Frontier9945 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9946: Space: completely normal, strongly connected, not weakly locally compact. Does
there exist a topological space that is completely normal, is strongly connected, and is not
weakly locally compact? -/
def Curated100Frontier9946 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9947: Space: completely normal, sequentially discrete, not countably metacompact. Does
there exist a topological space that is completely normal, is sequentially discrete, and is not
countably metacompact? -/
def Curated100Frontier9947 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9948: Space: extremally disconnected, KC square, not totally path disconnected. Does
there exist a topological space that is extremally disconnected, has a KC square, and is not
totally path disconnected? -/
def Curated100Frontier9948 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-9949: Space: extremally disconnected, totally disconnected, not sequentially discrete.
Does there exist a topological space that is extremally disconnected, is totally disconnected,
and is not sequentially discrete? -/
def Curated100Frontier9949 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.SequentiallyDiscreteSpace X)

/-- TBE-OP-9950: Space: has a countable dispersion set, locally injectively path connected, not
sequential. Does there exist a topological space that has a countable dispersion set, is locally
injectively path connected, and is not sequential? -/
def Curated100Frontier9950 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9951: Space: has a countable dispersion set, ultraconnected, not weakly locally compact.
Does there exist a topological space that has a countable dispersion set, is ultraconnected, and
is not weakly locally compact? -/
def Curated100Frontier9951 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9952: Space: has a dispersion point, locally relatively compact, not paracompact. Does
there exist a topological space that has a dispersion point, is locally relatively compact, and
is not paracompact? -/
def Curated100Frontier9952 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-9953: Space: hyperconnected, unique sequential limits, not totally path disconnected.
Does there exist a topological space that is hyperconnected, has unique sequential limits, and
is not totally path disconnected? -/
def Curated100Frontier9953 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-9954: Space: locally compact, semiregular, not locally relatively compact. Does there
exist a topological space that is locally compact, is semiregular, and is not locally relatively
compact? -/
def Curated100Frontier9954 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-9955: Space: paracompact, strongly connected, not weakly locally compact. Does there
exist a topological space that is paracompact, is strongly connected, and is not weakly locally
compact? -/
def Curated100Frontier9955 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ParacompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9956: Space: has a dispersion point, unique sequential limits, not coherent. Does there
exist a topological space that has a dispersion point, has unique sequential limits, and is not
coherent? -/
def Curated100Frontier9956 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9957: Space: has a countable dispersion set, locally arc connected, not countable
tightness. Does there exist a topological space that has a countable dispersion set, is locally
arc connected, and does not have countable tightness? -/
def Curated100Frontier9957 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9958: Space: semiregular, has a σ-locally finite base, not countably metacompact. Does
there exist a topological space that is semiregular, has a σ-locally finite base, and is not
countably metacompact? -/
def Curated100Frontier9958 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9959: Space: sequential, zero-dimensional, not countably metacompact. Does there exist a
topological space that is sequential, is zero-dimensional, and is not countably metacompact? -/
def Curated100Frontier9959 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SequentialSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9960: Space: locally compact, sequentially discrete, not countably paracompact. Does
there exist a topological space that is locally compact, is sequentially discrete, and is not
countably paracompact? -/
def Curated100Frontier9960 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9961: Space: paracompact, strongly connected, not Lindelöf. Does there exist a
topological space that is paracompact, is strongly connected, and is not Lindelöf? -/
def Curated100Frontier9961 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ParacompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9962: Space: locally path connected, unique sequential limits, not locally injectively
path connected. Does there exist a topological space that is locally path connected, has unique
sequential limits, and is not locally injectively path connected? -/
def Curated100Frontier9962 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X)

/-- TBE-OP-9963: Space: admits a topological group structure, anticompact, not hereditarily
paracompact. Does there exist a topological space that admits a topological group structure, is
anticompact, and is not hereditarily paracompact? -/
def Curated100Frontier9963 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.AnticompactSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-9964: Space: admits a topological group structure, countably metacompact, not normal.
Does there exist a topological space that admits a topological group structure, is countably
metacompact, and is not normal? -/
def Curated100Frontier9964 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.CountablyMetacompactSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9965: Space: admits a topological group structure, P-space, not hereditarily paracompact.
Does there exist a topological space that admits a topological group structure, is a P-space,
and is not hereditarily paracompact? -/
def Curated100Frontier9965 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-9966: Space: Alexandrov, semiregular, not coherent. Does there exist a topological space
that is Alexandrov, is semiregular, and is not coherent? -/
def Curated100Frontier9966 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9967: Space: injectively path connected, contains a copy of $\beta\mathbb{N}$, has a
countable dispersion set. Does there exist a topological space that is injectively path connected,
contains a copy of $\beta\mathbb{N}$, and has a countable dispersion set? -/
def Curated100Frontier9967 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasCountableDispersionSet X

/-- TBE-OP-9968: Space: arc connected, rigid, not normal. Does there exist a topological space that
is arc connected, is rigid, and is not normal? -/
def Curated100Frontier9968 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9969: Space: biconnected, P-space, not radial. Does there exist a topological space that
is biconnected, is a P-space, and is not radial? -/
def Curated100Frontier9969 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9970: Space: cardinality equal to $\mathfrak{c}$, hereditarily separable, sequentially
discrete. Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, is
hereditarily separable, and is sequentially discrete? -/
def Curated100Frontier9970 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-9971: Space: cardinality equal to $\mathfrak{c}$, Noetherian, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is Noetherian, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9971 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9972: Space: completely normal, hyperconnected, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is completely normal, is hyperconnected, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier9972 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    PreirreducibleSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9973: Space: contractible, linearly orderable, not submetrizable. Does there exist a
topological space that is contractible, is linearly orderable, and is not submetrizable? -/
def Curated100Frontier9973 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-9974: Space: core-compact, unique sequential limits, not locally relatively compact. Does
there exist a topological space that is core-compact, has unique sequential limits, and is not
locally relatively compact? -/
def Curated100Frontier9974 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-9975: Space: fixed-point property, homogeneous, not KC square. Does there exist a
topological space that has the fixed-point property, is homogeneous, and does not have a KC
square? -/
def Curated100Frontier9975 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-9976: Space: fixed-point property, ultraconnected, not weakly locally compact. Does there
exist a topological space that has the fixed-point property, is ultraconnected, and is not
weakly locally compact? -/
def Curated100Frontier9976 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9977: Space: fixed-point property, sequentially discrete, not Lindelöf. Does there exist
a topological space that has the fixed-point property, is sequentially discrete, and is not
Lindelöf? -/
def Curated100Frontier9977 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9978: Space: fixed-point property, not torsion-free fundamental group, not weakly locally
compact. Does there exist a topological space that has the fixed-point property, does not have a
torsion-free fundamental group, and is not weakly locally compact? -/
def Curated100Frontier9978 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X) ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9979: Space: linearly orderable, submetrizable, not metacompact. Does there exist a
topological space that is linearly orderable, is submetrizable, and is not metacompact? -/
def Curated100Frontier9979 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9980: Space: linearly orderable, not metacompact, not second category. Does there exist a
topological space that is linearly orderable, is not metacompact, and is not of second category? -/
def Curated100Frontier9980 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.MetacompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9981: Space: P-space, rigid, not radial. Does there exist a topological space that is a
P-space, is rigid, and is not radial? -/
def Curated100Frontier9981 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9982: Space: P-space, semiregular, not radial. Does there exist a topological space that
is a P-space, is semiregular, and is not radial? -/
def Curated100Frontier9982 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9983: Space: rigid, not second category, not ultraconnected. Does there exist a
topological space that is rigid, is not of second category, and is not ultraconnected? -/
def Curated100Frontier9983 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(TopologyByExample.UltraconnectedSpace X)

/-- TBE-OP-9984: Space: rigid, not second category, not weakly locally compact. Does there exist a
topological space that is rigid, is not of second category, and is not weakly locally compact? -/
def Curated100Frontier9984 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9985: Space: semiregular, sequentially discrete, not sober. Does there exist a
topological space that is semiregular, is sequentially discrete, and is not sober? -/
def Curated100Frontier9985 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9986: Space: biconnected, homogeneous, not anticompact. Does there exist a topological
space that is biconnected, is homogeneous, and is not anticompact? -/
def Curated100Frontier9986 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-9987: Space: fixed-point property, not aspherical, not weakly locally compact. Does there
exist a topological space that has the fixed-point property, is not aspherical, and is not
weakly locally compact? -/
def Curated100Frontier9987 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9988: Space: compact, totally disconnected, not Baire. Does there exist a topological
space that is compact, is totally disconnected, and is not a Baire space? -/
def Curated100Frontier9988 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9989: Space: hereditarily separable, scattered, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hereditarily separable, is
scattered, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9989 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9990: Space: linearly orderable, realcompact, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is linearly orderable, is realcompact, and does not
have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9990 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9991: Space: rigid, not cardinality at most $2^{\mathfrak{c}}$, not coherent. Does there
exist a topological space that is rigid, does not have cardinality at most $2^{\mathfrak{c}}$,
and is not coherent? -/
def Curated100Frontier9991 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9992: Space: fixed-point property, P-space, not contractible. Does there exist a
topological space that has the fixed-point property, is a P-space, and is not contractible? -/
def Curated100Frontier9992 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.PSpace X ∧
    ¬(ContractibleSpace X)

/-- TBE-OP-9993: Space: fixed-point property, scattered, not contractible. Does there exist a
topological space that has the fixed-point property, is scattered, and is not contractible? -/
def Curated100Frontier9993 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(ContractibleSpace X)

/-- TBE-OP-9994: Space: hereditarily Lindelöf, Hausdorff, not countable tightness. Does there exist
a topological space that is hereditarily Lindelöf, is Hausdorff, and does not have countable
tightness? -/
def Curated100Frontier9994 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    T2Space X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9995: Space: rigid, not first countable, not Lindelöf. Does there exist a topological
space that is rigid, is not first countable, and is not Lindelöf? -/
def Curated100Frontier9995 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9996: Space: rigid, not has a nontrivial convergent sequence, not limit point compact.
Does there exist a topological space that is rigid, has no nontrivial convergent sequence, and
is not limit point compact? -/
def Curated100Frontier9996 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-9997: Space: linearly orderable, not homogeneous, not second category. Does there exist a
topological space that is linearly orderable, is not homogeneous, and is not of second category? -/
def Curated100Frontier9997 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.HomogeneousSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9998: Space: P-space, realcompact, not normal. Does there exist a topological space that
is a P-space, is realcompact, and is not normal? -/
def Curated100Frontier9998 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9999: Space: rigid, scattered, not radial. Does there exist a topological space that is
rigid, is scattered, and is not radial? -/
def Curated100Frontier9999 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10000: Space: admits a topological group structure, cardinality less than $\mathfrak{c}$,
not sequential. Does there exist a topological space that admits a topological group structure,
has cardinality less than $\mathfrak{c}$, and is not sequential? -/
def Curated100Frontier10000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(SequentialSpace X)

/-- TBE-OP-10001: Space: admits a topological group structure, extremally disconnected, not P-space.
Does there exist a topological space that admits a topological group structure, is extremally
disconnected, and is not a P-space? -/
def Curated100Frontier10001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-10002: Space: admits a topological group structure, sequentially discrete, not totally
disconnected. Does there exist a topological space that admits a topological group structure, is
sequentially discrete, and is not totally disconnected? -/
def Curated100Frontier10002 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TotallyDisconnectedSpace X)

/-- TBE-OP-10003: Space: admits a topological group structure, P-space, not countably paracompact.
Does there exist a topological space that admits a topological group structure, is a P-space,
and is not countably paracompact? -/
def Curated100Frontier10003 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10004: Space: admits a topological group structure, submetrizable, not countably
paracompact. Does there exist a topological space that admits a topological group structure, is
submetrizable, and is not countably paracompact? -/
def Curated100Frontier10004 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10005: Space: arc connected, rigid, not radial. Does there exist a topological space that
is arc connected, is rigid, and is not radial? -/
def Curated100Frontier10005 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10006: Space: biconnected, contains a copy of $\beta\mathbb{N}$, sequentially discrete.
Does there exist a topological space that is biconnected, contains a copy of $\beta\mathbb{N}$,
and is sequentially discrete? -/
def Curated100Frontier10006 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-10007: Space: biconnected, not separable, not sober. Does there exist a topological space
that is biconnected, is not separable, and is not sober? -/
def Curated100Frontier10007 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10008: Space: cardinality equal to $\mathfrak{c}$, P-space, not radial. Does there exist
a topological space that has cardinality equal to $\mathfrak{c}$, is a P-space, and is not
radial? -/
def Curated100Frontier10008 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10009: Space: cardinality equal to $\mathfrak{c}$, perfectly normal, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is perfectly normal, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10009 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10010: Space: cardinality equal to $\mathfrak{c}$, totally disconnected, not weight at
most $\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is totally disconnected, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10010 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10011: Space: compact, homogeneous, not locally compact. Does there exist a topological
space that is compact, is homogeneous, and is not locally compact? -/
def Curated100Frontier10011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10012: Space: completely normal, realcompact, not countably metacompact. Does there exist
a topological space that is completely normal, is realcompact, and is not countably metacompact? -/
def Curated100Frontier10012 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10013: Space: contains a copy of $\beta\mathbb{N}$, strongly connected, Hausdorff. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is strongly
connected, and is Hausdorff? -/
def Curated100Frontier10013 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    T2Space X

/-- TBE-OP-10014: Space: contractible, CW-complex, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is contractible, is a CW-complex, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier10014 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.CWComplexSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10015: Space: contractible, not has a nontrivial convergent sequence, not second
category. Does there exist a topological space that is contractible, has no nontrivial
convergent sequence, and is not of second category? -/
def Curated100Frontier10015 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10016: Space: countable, rigid, not locally path connected. Does there exist a
topological space that is countable, is rigid, and is not locally path connected? -/
def Curated100Frontier10016 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-10017: Space: countable tightness, realcompact, not countably metacompact. Does there
exist a topological space that has countable tightness, is realcompact, and is not countably
metacompact? -/
def Curated100Frontier10017 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10018: Space: CW-complex, fixed-point property, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is a CW-complex, has the fixed-point property, and does not
have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10018 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10019: Space: $d$-space, rigid, not well-filtered. Does there exist a topological space
that is a $d$-space, is rigid, and is not well-filtered? -/
def Curated100Frontier10019 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10020: Space: fixed-point property, scattered, not simply connected. Does there exist a
topological space that has the fixed-point property, is scattered, and is not simply connected? -/
def Curated100Frontier10020 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(SimplyConnectedSpace X)

/-- TBE-OP-10021: Space: fixed-point property, sequentially discrete, not σ-compact. Does there
exist a topological space that has the fixed-point property, is sequentially discrete, and is
not σ-compact? -/
def Curated100Frontier10021 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-10022: Space: fixed-point property, not hereditarily separable, not torsion-free
fundamental group. Does there exist a topological space that has the fixed-point property, is
not hereditarily separable, and does not have a torsion-free fundamental group? -/
def Curated100Frontier10022 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10023: Space: fixed-point property, sequentially discrete, not metacompact. Does there
exist a topological space that has the fixed-point property, is sequentially discrete, and is
not metacompact? -/
def Curated100Frontier10023 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10024: Space: fixed-point property, not σ-compact, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, is not σ-compact, and
does not have a torsion-free fundamental group? -/
def Curated100Frontier10024 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(SigmaCompactSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10025: Space: fully T₄, homogeneous, not regular. Does there exist a topological space
that is fully T₄, is homogeneous, and is not regular? -/
def Curated100Frontier10025 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-10026: Space: has a countable dispersion set, Noetherian, not hereditarily separable.
Does there exist a topological space that has a countable dispersion set, is Noetherian, and is
not hereditarily separable? -/
def Curated100Frontier10026 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-10027: Space: hereditarily separable, sequentially discrete, not σ-compact. Does there
exist a topological space that is hereditarily separable, is sequentially discrete, and is not
σ-compact? -/
def Curated100Frontier10027 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-10028: Space: hereditarily separable, totally separated, not metacompact. Does there
exist a topological space that is hereditarily separable, is totally separated, and is not
metacompact? -/
def Curated100Frontier10028 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10029: Space: KC, semiregular, not sober. Does there exist a topological space that is
KC, is semiregular, and is not sober? -/
def Curated100Frontier10029 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10030: Space: KC, simply connected, not KC square. Does there exist a topological space
that is KC, is simply connected, and does not have a KC square? -/
def Curated100Frontier10030 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-10031: Space: Noetherian, well-filtered, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is Noetherian, is well-filtered, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10031 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.WellFilteredSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10032: Space: rigid, scattered, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is rigid, is scattered, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10032 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10033: Space: rigid, not second category, not σ-compact. Does there exist a topological
space that is rigid, is not of second category, and is not σ-compact? -/
def Curated100Frontier10033 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-10034: Space: separable, submetrizable, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is separable, is submetrizable, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10034 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-! ### Follow-ups with arcs as embeddings -/

/-- TBE-OP-11167: Space: arc connected, has a countable dispersion set, not Fréchet–Urysohn (with
arcs). Does there exist a topological space that is arc connected, has a countable dispersion set,
and is not Fréchet–Urysohn, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11167 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-11168: Space: arc connected, has a countable dispersion set, not sequential (with arcs).
Does there exist a topological space that is arc connected, has a countable dispersion set, and is
not sequential, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11168 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-11169: Space: arc connected, contains a copy of $\beta\mathbb{N}$, has a countable
dispersion set (with arcs). Does there exist a topological space that is arc connected, contains a
copy of $\beta\mathbb{N}$, and has a countable dispersion set, where arcs are embeddings of [0, 1]?
-/
def Curated100Frontier11169 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasCountableDispersionSet X

/-- TBE-OP-11174: Space: arc connected, extremally disconnected, not weight at most $\mathfrak{c}$
(with arcs). Does there exist a topological space that is arc connected, is extremally disconnected,
and does not have weight at most $\mathfrak{c}$, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11174 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11181: Space: locally arc connected, semiregular, not coherent (with arcs). Does there
exist a topological space that is locally arc connected, is semiregular, and is not coherent, where
arcs are embeddings of [0, 1]? -/
def Curated100Frontier11181 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-11184: Space: has a countable dispersion set, locally arc connected, not sequential (with
arcs). Does there exist a topological space that has a countable dispersion set, is locally arc
connected, and is not sequential, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11184 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-11185: Space: arc connected, KC square, not sober (with arcs). Does there exist a
topological space that is arc connected, has a KC square, and is not sober, where arcs are
embeddings of [0, 1]? -/
def Curated100Frontier11185 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-11190: Space: simply connected, unique sequential limits, not arc connected (with arcs).
Does there exist a topological space that is simply connected, has unique sequential limits, and is
not arc connected, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11190 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X)

/-- TBE-OP-11191: Space: contractible, unique sequential limits, not arc connected (with arcs). Does
there exist a topological space that is contractible, has unique sequential limits, and is not arc
connected, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11191 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X)

/-- TBE-OP-11192: Space: locally path connected, unique sequential limits, not locally arc connected
(with arcs). Does there exist a topological space that is locally path connected, has unique
sequential limits, and is not locally arc connected, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11192 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.LocallyArcConnectedSpace X)
/-- TBE-OP-11195: Space: locally arc connected, unique sequential limits, not well-filtered (with
arcs). Does there exist a topological space that is locally arc connected, has unique sequential
limits, and is not well-filtered, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11195 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

end TopologyByExample.OpenProblems.FrontierMined

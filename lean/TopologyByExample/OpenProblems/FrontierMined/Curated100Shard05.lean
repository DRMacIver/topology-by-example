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
# Curated-100 size ≤ 3 frontier problems (shard 05)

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

/-- TBE-OP-8907: Space: cardinality less than $\mathfrak{c}$, T₁, not totally path disconnected.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is T₁, and
is not totally path disconnected? -/
def Curated100Frontier8907 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    T1Space X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-8908: Space: compact, homogeneous, not countable chain condition. Does there exist a
topological space that is compact, is homogeneous, and does not satisfy the countable chain
condition? -/
def Curated100Frontier8908 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8909: Space: completely normal, rigid, not sequential. Does there exist a topological
space that is completely normal, is rigid, and is not sequential? -/
def Curated100Frontier8909 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8910: Space: completely normal, rigid, not countable tightness. Does there exist a
topological space that is completely normal, is rigid, and does not have countable tightness? -/
def Curated100Frontier8910 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8911: Space: contractible, linearly orderable, not Lindelöf. Does there exist a
topological space that is contractible, is linearly orderable, and is not Lindelöf? -/
def Curated100Frontier8911 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8912: Space: countable dense homogeneous, separable, not countably paracompact. Does
there exist a topological space that is countable dense homogeneous, is separable, and is not
countably paracompact? -/
def Curated100Frontier8912 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8913: Space: countable dense homogeneous, separable, not Fréchet–Urysohn. Does there
exist a topological space that is countable dense homogeneous, is separable, and is not
Fréchet–Urysohn? -/
def Curated100Frontier8913 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8914: Space: countable dense homogeneous, separable, not metacompact. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not metacompact? -/
def Curated100Frontier8914 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8915: Space: fixed-point property, regular, not second category. Does there exist a
topological space that has the fixed-point property, is regular, and is not of second category? -/
def Curated100Frontier8915 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    RegularSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8916: Space: has a dispersion point, hereditarily Lindelöf, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has a dispersion point, is
hereditarily Lindelöf, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8916 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8917: Space: homogeneous, sequentially discrete, not KC. Does there exist a topological
space that is homogeneous, is sequentially discrete, and is not KC? -/
def Curated100Frontier8917 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-8918: Space: KC, locally arc connected, not KC square. Does there exist a topological
space that is KC, is locally arc connected, and does not have a KC square? -/
def Curated100Frontier8918 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-8919: Space: paracompact, strongly connected, not σ-locally compact. Does there exist a
topological space that is paracompact, is strongly connected, and is not σ-locally compact? -/
def Curated100Frontier8919 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ParacompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-8920: Space: radial, rigid, not sequential. Does there exist a topological space that is
radial, is rigid, and is not sequential? -/
def Curated100Frontier8920 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8921: Space: completely normal, sequentially discrete, not Baire. Does there exist a
topological space that is completely normal, is sequentially discrete, and is not a Baire space? -/
def Curated100Frontier8921 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8922: Space: fixed-point property, fully normal, not Baire. Does there exist a
topological space that has the fixed-point property, is fully normal, and is not a Baire space? -/
def Curated100Frontier8922 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    ¬(BaireSpace X)

/-- TBE-OP-8923: Space: fixed-point property, perfectly normal, not Baire. Does there exist a
topological space that has the fixed-point property, is perfectly normal, and is not a Baire
space? -/
def Curated100Frontier8923 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    PerfectlyNormalSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8924: Space: sequentially discrete, zero-dimensional, not Baire. Does there exist a
topological space that is sequentially discrete, is zero-dimensional, and is not a Baire space? -/
def Curated100Frontier8924 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8925: Space: hereditarily Lindelöf, KC square, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hereditarily Lindelöf, has a KC
square, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8925 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8926: Space: rigid, not coherent, not σ-compact. Does there exist a topological space
that is rigid, is not coherent, and is not σ-compact? -/
def Curated100Frontier8926 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-8927: Space: rigid, not coherent, not Fréchet–Urysohn. Does there exist a topological
space that is rigid, is not coherent, and is not Fréchet–Urysohn? -/
def Curated100Frontier8927 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8928: Space: hereditarily paracompact, strongly connected, not compact. Does there exist
a topological space that is hereditarily paracompact, is strongly connected, and is not compact? -/
def Curated100Frontier8928 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(CompactSpace X)

/-- TBE-OP-8929: Space: has a dispersion point, submetrizable, not completely normal. Does there
exist a topological space that has a dispersion point, is submetrizable, and is not completely
normal? -/
def Curated100Frontier8929 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-8930: Space: homogeneous, sequentially compact, not countable chain condition. Does there
exist a topological space that is homogeneous, is sequentially compact, and does not satisfy the
countable chain condition? -/
def Curated100Frontier8930 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SeqCompactSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8931: Space: locally arc connected, rigid, not countable chain condition. Does there
exist a topological space that is locally arc connected, is rigid, and does not satisfy the
countable chain condition? -/
def Curated100Frontier8931 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8932: Space: fixed-point property, Urysohn, not countably metacompact. Does there exist a
topological space that has the fixed-point property, is Urysohn, and is not countably
metacompact? -/
def Curated100Frontier8932 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T25Space X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8933: Space: rigid, not countably paracompact, not separable. Does there exist a
topological space that is rigid, is not countably paracompact, and is not separable? -/
def Curated100Frontier8933 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8934: Space: has a dispersion point, submetrizable, not first countable. Does there exist
a topological space that has a dispersion point, is submetrizable, and is not first countable? -/
def Curated100Frontier8934 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8935: Space: hereditarily separable, P-space, not Fréchet–Urysohn. Does there exist a
topological space that is hereditarily separable, is a P-space, and is not Fréchet–Urysohn? -/
def Curated100Frontier8935 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8936: Space: locally compact, P-space, not Fréchet–Urysohn. Does there exist a
topological space that is locally compact, is a P-space, and is not Fréchet–Urysohn? -/
def Curated100Frontier8936 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8937: Space: hereditarily separable, zero-dimensional, not hereditarily paracompact. Does
there exist a topological space that is hereditarily separable, is zero-dimensional, and is not
hereditarily paracompact? -/
def Curated100Frontier8937 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8938: Space: rigid, not metacompact, not separable. Does there exist a topological space
that is rigid, is not metacompact, and is not separable? -/
def Curated100Frontier8938 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8939: Space: has a σ-locally finite base, totally disconnected, not metacompact. Does
there exist a topological space that has a σ-locally finite base, is totally disconnected, and
is not metacompact? -/
def Curated100Frontier8939 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8940: Space: admits a topological group structure, first countable, not hereditarily
paracompact. Does there exist a topological space that admits a topological group structure, is
first countable, and is not hereditarily paracompact? -/
def Curated100Frontier8940 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FirstCountableTopology X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8941: Space: regular, rigid, not realcompact. Does there exist a topological space that
is regular, is rigid, and is not realcompact? -/
def Curated100Frontier8941 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-8942: Space: anticompact, fully normal, not has a countable dispersion set. Does there
exist a topological space that is anticompact, is fully normal, and has no countable dispersion
set? -/
def Curated100Frontier8942 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-8943: Space: anticompact, path connected, not strongly connected. Does there exist a
topological space that is anticompact, is path connected, and is not strongly connected? -/
def Curated100Frontier8943 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-8944: Space: biconnected, limit point compact, not pseudocompact. Does there exist a
topological space that is biconnected, is limit point compact, and is not pseudocompact? -/
def Curated100Frontier8944 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-8945: Space: biconnected, locally compact, not strongly connected. Does there exist a
topological space that is biconnected, is locally compact, and is not strongly connected? -/
def Curated100Frontier8945 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    LocallyCompactSpace X ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-8946: Space: biconnected, fully normal, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is biconnected, is fully normal, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8946 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8947: Space: biconnected, limit point compact, not countably metacompact. Does there
exist a topological space that is biconnected, is limit point compact, and is not countably
metacompact? -/
def Curated100Frontier8947 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8948: Space: cardinality equal to $\mathfrak{c}$, compact, not sequentially compact. Does
there exist a topological space that has cardinality equal to $\mathfrak{c}$, is compact, and is
not sequentially compact? -/
def Curated100Frontier8948 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    CompactSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-8949: Space: cardinality less than $\mathfrak{c}$, functionally Hausdorff, not totally
disconnected. Does there exist a topological space that has cardinality less than
$\mathfrak{c}$, is functionally Hausdorff, and is not totally disconnected? -/
def Curated100Frontier8949 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(TotallyDisconnectedSpace X)

/-- TBE-OP-8950: Space: fully T₄, locally compact, not locally relatively compact. Does there exist
a topological space that is fully T₄, is locally compact, and is not locally relatively compact? -/
def Curated100Frontier8950 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    LocallyCompactSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-8951: Space: fully T₄, pseudocompact, not σ-compact. Does there exist a topological space
that is fully T₄, is pseudocompact, and is not σ-compact? -/
def Curated100Frontier8951 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-8952: Space: KC square, locally arc connected, not Hausdorff. Does there exist a
topological space that has a KC square, is locally arc connected, and is not Hausdorff? -/
def Curated100Frontier8952 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-8953: Space: KC, path connected, not arc connected. Does there exist a topological space
that is KC, is path connected, and is not arc connected? -/
def Curated100Frontier8953 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X)

/-- TBE-OP-8954: Space: hyperconnected, T₁, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is hyperconnected, is T₁, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier8954 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    T1Space X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8955: Space: hyperconnected, totally path disconnected, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hyperconnected, is totally path
disconnected, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8955 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8956: Space: locally connected, sequentially discrete, not coherent. Does there exist a
topological space that is locally connected, is sequentially discrete, and is not coherent? -/
def Curated100Frontier8956 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyConnectedSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8957: Space: sequentially discrete, strongly connected, not coherent. Does there exist a
topological space that is sequentially discrete, is strongly connected, and is not coherent? -/
def Curated100Frontier8957 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8958: Space: perfectly normal, separable, not countable tightness. Does there exist a
topological space that is perfectly normal, is separable, and does not have countable tightness? -/
def Curated100Frontier8958 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8959: Space: has a σ-locally finite base, totally disconnected, not countably
metacompact. Does there exist a topological space that has a σ-locally finite base, is totally
disconnected, and is not countably metacompact? -/
def Curated100Frontier8959 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8960: Space: injectively path connected, semiregular, not coherent. Does there exist a
topological space that is injectively path connected, is semiregular, and is not coherent? -/
def Curated100Frontier8960 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8961: Space: biconnected, locally compact, not pseudocompact. Does there exist a
topological space that is biconnected, is locally compact, and is not pseudocompact? -/
def Curated100Frontier8961 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    LocallyCompactSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-8962: Space: cardinality less than $\mathfrak{c}$, regular, not countably metacompact.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is regular,
and is not countably metacompact? -/
def Curated100Frontier8962 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    RegularSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8963: Space: KC square, locally path connected, not Hausdorff. Does there exist a
topological space that has a KC square, is locally path connected, and is not Hausdorff? -/
def Curated100Frontier8963 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    LocallyPathConnectedSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-8964: Space: perfectly normal, sequentially discrete, not totally separated. Does there
exist a topological space that is perfectly normal, is sequentially discrete, and is not totally
separated? -/
def Curated100Frontier8964 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-8965: Space: separable, totally disconnected, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is separable, is totally disconnected, and does not
have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8965 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.SeparableSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8966: Space: countable, unique sequential limits, not coherent. Does there exist a
topological space that is countable, has unique sequential limits, and is not coherent? -/
def Curated100Frontier8966 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8967: Space: admits a topological group structure, contains a copy of $\beta\mathbb{N}$,
extremally disconnected. Does there exist a topological space that admits a topological group
structure, contains a copy of $\beta\mathbb{N}$, and is extremally disconnected? -/
def Curated100Frontier8967 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.ContainsBetaNat X ∧
    ExtremallyDisconnected X

/-- TBE-OP-8968: Space: admits a topological group structure, extremally disconnected, not has a
σ-locally finite base. Does there exist a topological space that admits a topological group
structure, is extremally disconnected, and has no σ-locally finite base? -/
def Curated100Frontier8968 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-8969: Space: admits a topological group structure, linearly orderable, not metacompact.
Does there exist a topological space that admits a topological group structure, is linearly
orderable, and is not metacompact? -/
def Curated100Frontier8969 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8970: Space: admits a topological group structure, simply connected, not hereditarily
paracompact. Does there exist a topological space that admits a topological group structure, is
simply connected, and is not hereditarily paracompact? -/
def Curated100Frontier8970 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8971: Space: arc connected, rigid, not coherent. Does there exist a topological space
that is arc connected, is rigid, and is not coherent? -/
def Curated100Frontier8971 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8972: Space: cardinality equal to $\mathfrak{c}$, has a dispersion point, not fixed-point
property. Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, has
a dispersion point, and does not have the fixed-point property? -/
def Curated100Frontier8972 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-8973: Space: cardinality less than $\mathfrak{c}$, dyadic, not scattered. Does there
exist a topological space that has cardinality less than $\mathfrak{c}$, is dyadic, and is not
scattered? -/
def Curated100Frontier8973 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.DyadicSpace X ∧
    ¬(TopologyByExample.ScatteredSpace X)

/-- TBE-OP-8974: Space: contractible, KC square, not sober. Does there exist a topological space
that is contractible, has a KC square, and is not sober? -/
def Curated100Frontier8974 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-8975: Space: fixed-point property, realcompact, not second category. Does there exist a
topological space that has the fixed-point property, is realcompact, and is not of second
category? -/
def Curated100Frontier8975 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8976: Space: hereditarily Lindelöf, submetrizable, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is hereditarily Lindelöf, is submetrizable, and does
not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8976 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8977: Space: path connected, unique sequential limits, not sober. Does there exist a
topological space that is path connected, has unique sequential limits, and is not sober? -/
def Curated100Frontier8977 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PathPreconnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-8978: Space: contractible, KC square, not arc connected. Does there exist a topological
space that is contractible, has a KC square, and is not arc connected? -/
def Curated100Frontier8978 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.ArcConnectedSpace X)

/-- TBE-OP-8979: Space: fixed-point property, not aspherical, not countably metacompact. Does there
exist a topological space that has the fixed-point property, is not aspherical, and is not
countably metacompact? -/
def Curated100Frontier8979 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8980: Space: compact, sequentially discrete, not Baire. Does there exist a topological
space that is compact, is sequentially discrete, and is not a Baire space? -/
def Curated100Frontier8980 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8981: Space: hereditarily separable, totally disconnected, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hereditarily separable, is
totally disconnected, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8981 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8982: Space: rigid, not coherent, not scattered. Does there exist a topological space
that is rigid, is not coherent, and is not scattered? -/
def Curated100Frontier8982 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.ScatteredSpace X)

/-- TBE-OP-8983: Space: rigid, not coherent, not second category. Does there exist a topological
space that is rigid, is not coherent, and is not of second category? -/
def Curated100Frontier8983 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8984: Space: contractible, linearly orderable, not completely metrizable. Does there
exist a topological space that is contractible, is linearly orderable, and is not completely
metrizable? -/
def Curated100Frontier8984 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologicalSpace.IsCompletelyMetrizableSpace X)

/-- TBE-OP-8985: Space: homogeneous, pseudocompact, not countable chain condition. Does there exist
a topological space that is homogeneous, is pseudocompact, and does not satisfy the countable
chain condition? -/
def Curated100Frontier8985 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.PseudocompactSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8986: Space: linearly orderable, rigid, not countable dense homogeneous. Does there exist
a topological space that is linearly orderable, is rigid, and is not countable dense
homogeneous? -/
def Curated100Frontier8986 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-8987: Space: has a dispersion point, submetrizable, not countable tightness. Does there
exist a topological space that has a dispersion point, is submetrizable, and does not have
countable tightness? -/
def Curated100Frontier8987 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8988: Space: fixed-point property, not countably metacompact, not torsion-free
fundamental group. Does there exist a topological space that has the fixed-point property, is
not countably metacompact, and does not have a torsion-free fundamental group? -/
def Curated100Frontier8988 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8989: Space: rigid, not countably metacompact, not second category. Does there exist a
topological space that is rigid, is not countably metacompact, and is not of second category? -/
def Curated100Frontier8989 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8990: Space: path connected, not has a nontrivial convergent sequence, not separable.
Does there exist a topological space that is path connected, has no nontrivial convergent
sequence, and is not separable? -/
def Curated100Frontier8990 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8991: Space: path connected, not has a nontrivial convergent sequence, not locally path
connected. Does there exist a topological space that is path connected, has no nontrivial
convergent sequence, and is not locally path connected? -/
def Curated100Frontier8991 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-8992: Space: admits a topological group structure, completely normal, not hereditarily
paracompact. Does there exist a topological space that admits a topological group structure, is
completely normal, and is not hereditarily paracompact? -/
def Curated100Frontier8992 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    CompletelyNormalSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8993: Space: admits a topological group structure, extremally disconnected, not second
category. Does there exist a topological space that admits a topological group structure, is
extremally disconnected, and is not of second category? -/
def Curated100Frontier8993 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8994: Space: admits a topological group structure, perfectly normal, not metacompact.
Does there exist a topological space that admits a topological group structure, is perfectly
normal, and is not metacompact? -/
def Curated100Frontier8994 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8995: Space: biconnected, functionally Hausdorff, not submetrizable. Does there exist a
topological space that is biconnected, is functionally Hausdorff, and is not submetrizable? -/
def Curated100Frontier8995 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-8996: Space: contains a copy of $\beta\mathbb{N}$, countable dense homogeneous,
separable. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
countable dense homogeneous, and is separable? -/
def Curated100Frontier8996 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X

/-- TBE-OP-8997: Space: $d$-space, rigid, not sober. Does there exist a topological space that is a
$d$-space, is rigid, and is not sober? -/
def Curated100Frontier8997 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-8998: Space: fixed-point property, sequentially discrete, not well-filtered. Does there
exist a topological space that has the fixed-point property, is sequentially discrete, and is
not well-filtered? -/
def Curated100Frontier8998 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8999: Space: fixed-point property, not realcompact, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, is not realcompact, and
does not have a torsion-free fundamental group? -/
def Curated100Frontier8999 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.RealcompactSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9000: Space: fixed-point property, not second countable, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not second
countable, and does not have a torsion-free fundamental group? -/
def Curated100Frontier9000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(SecondCountableTopology X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9001: Space: hereditarily Lindelöf, semiregular, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is hereditarily Lindelöf, is semiregular, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier9001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9002: Space: hereditarily paracompact, strongly connected, not weakly locally compact.
Does there exist a topological space that is hereditarily paracompact, is strongly connected,
and is not weakly locally compact? -/
def Curated100Frontier9002 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9003: Space: hereditarily paracompact, strongly connected, not Lindelöf. Does there exist
a topological space that is hereditarily paracompact, is strongly connected, and is not
Lindelöf? -/
def Curated100Frontier9003 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9004: Space: fixed-point property, not aspherical, not realcompact. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not realcompact? -/
def Curated100Frontier9004 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-9005: Space: fixed-point property, not aspherical, not second countable. Does there exist
a topological space that has the fixed-point property, is not aspherical, and is not second
countable? -/
def Curated100Frontier9005 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-9006: Space: realcompact, rigid, not Baire. Does there exist a topological space that is
realcompact, is rigid, and is not a Baire space? -/
def Curated100Frontier9006 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9007: Space: fixed-point property, sequentially discrete, not coherent. Does there exist
a topological space that has the fixed-point property, is sequentially discrete, and is not
coherent? -/
def Curated100Frontier9007 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9008: Space: realcompact, not contains a copy of $\beta\mathbb{N}$, not countably
metacompact. Does there exist a topological space that is realcompact, does not contain a copy
of $\beta\mathbb{N}$, and is not countably metacompact? -/
def Curated100Frontier9008 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9009: Space: Noetherian, P-space, not countable tightness. Does there exist a topological
space that is Noetherian, is a P-space, and does not have countable tightness? -/
def Curated100Frontier9009 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9010: Space: anticompact, cardinality equal to $\mathfrak{c}$, rigid. Does there exist a
topological space that is anticompact, has cardinality equal to $\mathfrak{c}$, and is rigid? -/
def Curated100Frontier9010 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-9011: Space: anticompact, contractible, not pseudocompact. Does there exist a topological
space that is anticompact, is contractible, and is not pseudocompact? -/
def Curated100Frontier9011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    ContractibleSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9012: Space: anticompact, ultraconnected, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is anticompact, is ultraconnected, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier9012 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9013: Space: anticompact, rigid, not Lindelöf. Does there exist a topological space that
is anticompact, is rigid, and is not Lindelöf? -/
def Curated100Frontier9013 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9014: Space: Baire, rigid, not countable chain condition. Does there exist a topological
space that is a Baire space, is rigid, and does not satisfy the countable chain condition? -/
def Curated100Frontier9014 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    BaireSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9015: Space: biconnected, realcompact, not hereditarily separable. Does there exist a
topological space that is biconnected, is realcompact, and is not hereditarily separable? -/
def Curated100Frontier9015 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-9016: Space: contains a copy of $\beta\mathbb{N}$, homogeneous, hyperconnected. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is homogeneous, and
is hyperconnected? -/
def Curated100Frontier9016 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HomogeneousSpace X ∧
    PreirreducibleSpace X

/-- TBE-OP-9017: Space: contains a copy of $\beta\mathbb{N}$, strongly connected, T₁. Does there
exist a topological space that contains a copy of $\beta\mathbb{N}$, is strongly connected, and
is T₁? -/
def Curated100Frontier9017 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    T1Space X

/-- TBE-OP-9018: Space: contractible, linearly orderable, not σ-locally compact. Does there exist a
topological space that is contractible, is linearly orderable, and is not σ-locally compact? -/
def Curated100Frontier9018 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-9019: Space: countable dense homogeneous, hereditarily separable, not sequential. Does
there exist a topological space that is countable dense homogeneous, is hereditarily separable,
and is not sequential? -/
def Curated100Frontier9019 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9020: Space: Noetherian, P-space, not radial. Does there exist a topological space that
is Noetherian, is a P-space, and is not radial? -/
def Curated100Frontier9020 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9021: Space: rigid, not Alexandrov, not second category. Does there exist a topological
space that is rigid, is not Alexandrov, and is not of second category? -/
def Curated100Frontier9021 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(AlexandrovDiscrete X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9022: Space: contractible, linearly orderable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is contractible, is linearly
orderable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9022 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9023: Space: dyadic, fixed-point property, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is dyadic, has the fixed-point property, and does not
have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9023 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DyadicSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9024: Space: rigid, not countable, not second category. Does there exist a topological
space that is rigid, is not countable, and is not of second category? -/
def Curated100Frontier9024 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Countable X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9025: Space: homogeneous, Lindelöf, not countable chain condition. Does there exist a
topological space that is homogeneous, is Lindelöf, and does not satisfy the countable chain
condition? -/
def Curated100Frontier9025 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    LindelofSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9026: Space: fixed-point property, Hausdorff, not countably paracompact. Does there exist
a topological space that has the fixed-point property, is Hausdorff, and is not countably
paracompact? -/
def Curated100Frontier9026 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T2Space X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9027: Space: homogeneous, sequentially compact, not Fréchet–Urysohn. Does there exist a
topological space that is homogeneous, is sequentially compact, and is not Fréchet–Urysohn? -/
def Curated100Frontier9027 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SeqCompactSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9028: Space: simply connected, unique sequential limits, not semiregular. Does there
exist a topological space that is simply connected, has unique sequential limits, and is not
semiregular? -/
def Curated100Frontier9028 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9029: Space: admits a topological group structure, first countable, not has a σ-locally
finite base. Does there exist a topological space that admits a topological group structure, is
first countable, and has no σ-locally finite base? -/
def Curated100Frontier9029 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FirstCountableTopology X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-9030: Space: biconnected, realcompact, not countably metacompact. Does there exist a
topological space that is biconnected, is realcompact, and is not countably metacompact? -/
def Curated100Frontier9030 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9031: Space: contains a copy of $\beta\mathbb{N}$, rigid, not locally compact. Does there
exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not
locally compact? -/
def Curated100Frontier9031 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-9032: Space: Corson compact, fixed-point property, not hereditarily paracompact. Does
there exist a topological space that is Corson compact, has the fixed-point property, and is not
hereditarily paracompact? -/
def Curated100Frontier9032 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-9033: Space: fixed-point property, not metacompact, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, is not metacompact, and
does not have a torsion-free fundamental group? -/
def Curated100Frontier9033 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.MetacompactSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9034: Space: fixed-point property, not second category, not strongly connected. Does
there exist a topological space that has the fixed-point property, is not of second category,
and is not strongly connected? -/
def Curated100Frontier9034 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-9035: Space: hereditarily paracompact, KC, not semiregular. Does there exist a
topological space that is hereditarily paracompact, is KC, and is not semiregular? -/
def Curated100Frontier9035 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9036: Space: homogeneous, unique sequential limits, not KC. Does there exist a
topological space that is homogeneous, has unique sequential limits, and is not KC? -/
def Curated100Frontier9036 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-9037: Space: fixed-point property, not aspherical, not metacompact. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not metacompact? -/
def Curated100Frontier9037 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9038: Space: fixed-point property, not aspherical, not countable tightness. Does there
exist a topological space that has the fixed-point property, is not aspherical, and does not
have countable tightness? -/
def Curated100Frontier9038 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9039: Space: completely normal, not Baire, not has a nontrivial convergent sequence. Does
there exist a topological space that is completely normal, is not a Baire space, and has no
nontrivial convergent sequence? -/
def Curated100Frontier9039 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9040: Space: fixed-point property, metrizable, not Baire. Does there exist a topological
space that has the fixed-point property, is metrizable, and is not a Baire space? -/
def Curated100Frontier9040 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9041: Space: fixed-point property, not countable tightness, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, does not have
countable tightness, and does not have a torsion-free fundamental group? -/
def Curated100Frontier9041 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9042: Space: rigid, not countable tightness, not Lindelöf. Does there exist a topological
space that is rigid, does not have countable tightness, and is not Lindelöf? -/
def Curated100Frontier9042 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9043: Space: fixed-point property, unique sequential limits, not countably metacompact.
Does there exist a topological space that has the fixed-point property, has unique sequential
limits, and is not countably metacompact? -/
def Curated100Frontier9043 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9044: Space: locally arc connected, rigid, not hereditarily Lindelöf. Does there exist a
topological space that is locally arc connected, is rigid, and is not hereditarily Lindelöf? -/
def Curated100Frontier9044 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9045: Space: perfectly normal, separable, not hereditarily separable. Does there exist a
topological space that is perfectly normal, is separable, and is not hereditarily separable? -/
def Curated100Frontier9045 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-9046: Space: rigid, not radial, not second category. Does there exist a topological space
that is rigid, is not radial, and is not of second category? -/
def Curated100Frontier9046 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9047: Space: admits a topological group structure, cardinality less than $\mathfrak{c}$,
not countably paracompact. Does there exist a topological space that admits a topological group
structure, has cardinality less than $\mathfrak{c}$, and is not countably paracompact? -/
def Curated100Frontier9047 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9048: Space: admits a topological group structure, cardinality less than $\mathfrak{c}$,
not first countable. Does there exist a topological space that admits a topological group
structure, has cardinality less than $\mathfrak{c}$, and is not first countable? -/
def Curated100Frontier9048 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9049: Space: admits a topological group structure, contractible, not locally path
connected. Does there exist a topological space that admits a topological group structure, is
contractible, and is not locally path connected? -/
def Curated100Frontier9049 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ContractibleSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9050: Space: admits a topological group structure, contractible, not metacompact. Does
there exist a topological space that admits a topological group structure, is contractible, and
is not metacompact? -/
def Curated100Frontier9050 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ContractibleSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9051: Space: admits a topological group structure, countable, not Fréchet–Urysohn. Does
there exist a topological space that admits a topological group structure, is countable, and is
not Fréchet–Urysohn? -/
def Curated100Frontier9051 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Countable X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9052: Space: admits a topological group structure, simply connected, not countably
metacompact. Does there exist a topological space that admits a topological group structure, is
simply connected, and is not countably metacompact? -/
def Curated100Frontier9052 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9053: Space: admits a topological group structure, extremally disconnected, not countably
paracompact. Does there exist a topological space that admits a topological group structure, is
extremally disconnected, and is not countably paracompact? -/
def Curated100Frontier9053 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9054: Space: anticompact, linearly orderable, not hereditarily paracompact. Does there
exist a topological space that is anticompact, is linearly orderable, and is not hereditarily
paracompact? -/
def Curated100Frontier9054 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-9055: Space: biconnected, cardinality equal to $\mathfrak{c}$, Noetherian. Does there
exist a topological space that is biconnected, has cardinality equal to $\mathfrak{c}$, and is
Noetherian? -/
def Curated100Frontier9055 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    TopologicalSpace.NoetherianSpace X

/-- TBE-OP-9056: Space: biconnected, contains a copy of $\beta\mathbb{N}$, homogeneous. Does there
exist a topological space that is biconnected, contains a copy of $\beta\mathbb{N}$, and is
homogeneous? -/
def Curated100Frontier9056 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HomogeneousSpace X

/-- TBE-OP-9057: Space: biconnected, not extremally disconnected, not sober. Does there exist a
topological space that is biconnected, is not extremally disconnected, and is not sober? -/
def Curated100Frontier9057 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(ExtremallyDisconnected X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9058: Space: contains a copy of $\beta\mathbb{N}$, strongly connected, unique sequential
limits. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
strongly connected, and has unique sequential limits? -/
def Curated100Frontier9058 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X

/-- TBE-OP-9059: Space: contractible, KC, not sober. Does there exist a topological space that is
contractible, is KC, and is not sober? -/
def Curated100Frontier9059 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9060: Space: contractible, Urysohn, not semiregular. Does there exist a topological space
that is contractible, is Urysohn, and is not semiregular? -/
def Curated100Frontier9060 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9061: Space: countable dense homogeneous, separable, not Lindelöf. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not Lindelöf? -/
def Curated100Frontier9061 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9062: Space: countable tightness, P-space, not locally path connected. Does there exist a
topological space that has countable tightness, is a P-space, and is not locally path connected? -/
def Curated100Frontier9062 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9063: Space: fixed-point property, functionally Hausdorff, not normal. Does there exist a
topological space that has the fixed-point property, is functionally Hausdorff, and is not
normal? -/
def Curated100Frontier9063 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9064: Space: fixed-point property, submetrizable, not second category. Does there exist a
topological space that has the fixed-point property, is submetrizable, and is not of second
category? -/
def Curated100Frontier9064 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9065: Space: has a countable dispersion set, rigid, not weight at most $\mathfrak{c}$.
Does there exist a topological space that has a countable dispersion set, is rigid, and does not
have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9065 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9066: Space: hereditarily separable, P-space, not sequential. Does there exist a
topological space that is hereditarily separable, is a P-space, and is not sequential? -/
def Curated100Frontier9066 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9067: Space: homogeneous, totally disconnected, not regular. Does there exist a
topological space that is homogeneous, is totally disconnected, and is not regular? -/
def Curated100Frontier9067 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-9068: Space: KC square, simply connected, not sober. Does there exist a topological space
that has a KC square, is simply connected, and is not sober? -/
def Curated100Frontier9068 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9069: Space: KC square, simply connected, not semiregular. Does there exist a topological
space that has a KC square, is simply connected, and is not semiregular? -/
def Curated100Frontier9069 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9070: Space: Noetherian, semiregular, not has a σ-locally finite base. Does there exist a
topological space that is Noetherian, is semiregular, and has no σ-locally finite base? -/
def Curated100Frontier9070 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-9071: Space: rigid, not second category, not separable. Does there exist a topological
space that is rigid, is not of second category, and is not separable? -/
def Curated100Frontier9071 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9072: Space: sequentially discrete, weight at most $\mathfrak{c}$, not well-filtered.
Does there exist a topological space that is sequentially discrete, has weight at most
$\mathfrak{c}$, and is not well-filtered? -/
def Curated100Frontier9072 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9073: Space: contractible, KC, not arc connected. Does there exist a topological space
that is contractible, is KC, and is not arc connected? -/
def Curated100Frontier9073 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X)

/-- TBE-OP-9074: Space: KC square, simply connected, not arc connected. Does there exist a
topological space that has a KC square, is simply connected, and is not arc connected? -/
def Curated100Frontier9074 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X)

/-- TBE-OP-9075: Space: completely regular, has a dispersion point, not Baire. Does there exist a
topological space that is completely regular, has a dispersion point, and is not a Baire space? -/
def Curated100Frontier9075 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9076: Space: CW-complex, fixed-point property, not Baire. Does there exist a topological
space that is a CW-complex, has the fixed-point property, and is not a Baire space? -/
def Curated100Frontier9076 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9077: Space: has a dispersion point, metrizable, not Baire. Does there exist a
topological space that has a dispersion point, is metrizable, and is not a Baire space? -/
def Curated100Frontier9077 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9078: Space: has a dispersion point, not Baire, not pseudocompact. Does there exist a
topological space that has a dispersion point, is not a Baire space, and is not pseudocompact? -/
def Curated100Frontier9078 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9079: Space: fixed-point property, realcompact, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has the fixed-point property, is
realcompact, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9079 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9080: Space: hereditarily separable, KC, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is hereditarily separable, is KC, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9080 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9081: Space: hereditarily separable, sequentially discrete, not countable. Does there
exist a topological space that is hereditarily separable, is sequentially discrete, and is not
countable? -/
def Curated100Frontier9081 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Countable X)

/-- TBE-OP-9082: Space: homogeneous, σ-locally compact, not countable chain condition. Does there
exist a topological space that is homogeneous, is σ-locally compact, and does not satisfy the
countable chain condition? -/
def Curated100Frontier9082 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9083: Space: rigid, not countable chain condition, not fully T₄. Does there exist a
topological space that is rigid, does not satisfy the countable chain condition, and is not
fully T₄? -/
def Curated100Frontier9083 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-9084: Space: ultraconnected, not countable chain condition, not has a nontrivial
convergent sequence. Does there exist a topological space that is ultraconnected, does not
satisfy the countable chain condition, and has no nontrivial convergent sequence? -/
def Curated100Frontier9084 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9085: Space: locally compact, P-space, not countable tightness. Does there exist a
topological space that is locally compact, is a P-space, and does not have countable tightness? -/
def Curated100Frontier9085 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9086: Space: ultraconnected, not countable tightness, not has a nontrivial convergent
sequence. Does there exist a topological space that is ultraconnected, does not have countable
tightness, and has no nontrivial convergent sequence? -/
def Curated100Frontier9086 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9087: Space: hereditarily separable, semiregular, not countably metacompact. Does there
exist a topological space that is hereditarily separable, is semiregular, and is not countably
metacompact? -/
def Curated100Frontier9087 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9088: Space: fixed-point property, submetrizable, not countably paracompact. Does there
exist a topological space that has the fixed-point property, is submetrizable, and is not
countably paracompact? -/
def Curated100Frontier9088 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9089: Space: rigid, semiregular, not countably paracompact. Does there exist a
topological space that is rigid, is semiregular, and is not countably paracompact? -/
def Curated100Frontier9089 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9090: Space: hereditarily separable, rigid, not first countable. Does there exist a
topological space that is hereditarily separable, is rigid, and is not first countable? -/
def Curated100Frontier9090 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9091: Space: ultraconnected, not has a nontrivial convergent sequence, not locally
connected. Does there exist a topological space that is ultraconnected, has no nontrivial
convergent sequence, and is not locally connected? -/
def Curated100Frontier9091 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9092: Space: simply connected, unique sequential limits, not KC. Does there exist a
topological space that is simply connected, has unique sequential limits, and is not KC? -/
def Curated100Frontier9092 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-9093: Space: sequentially discrete, weight at most $\mathfrak{c}$, not KC square. Does
there exist a topological space that is sequentially discrete, has weight at most
$\mathfrak{c}$, and does not have a KC square? -/
def Curated100Frontier9093 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-9094: Space: rigid, not metacompact, not second category. Does there exist a topological
space that is rigid, is not metacompact, and is not of second category? -/
def Curated100Frontier9094 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9095: Space: simply connected, submetrizable, not semiregular. Does there exist a
topological space that is simply connected, is submetrizable, and is not semiregular? -/
def Curated100Frontier9095 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9096: Space: cardinality at most $2^{\mathfrak{c}}$, rigid, not radial. Does there exist
a topological space that has cardinality at most $2^{\mathfrak{c}}$, is rigid, and is not
radial? -/
def Curated100Frontier9096 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9097: Space: cardinality equal to $\mathfrak{c}$, rigid, not sequential. Does there exist
a topological space that has cardinality equal to $\mathfrak{c}$, is rigid, and is not
sequential? -/
def Curated100Frontier9097 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9098: Space: cardinality equal to $\mathfrak{c}$, unique sequential limits, not
well-filtered. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, has unique sequential limits, and is not well-filtered? -/
def Curated100Frontier9098 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9099: Space: countable dense homogeneous, separable, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is countable dense homogeneous, is separable, and does
not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9099 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9100: Space: countable tightness, unique sequential limits, not well-filtered. Does there
exist a topological space that has countable tightness, has unique sequential limits, and is not
well-filtered? -/
def Curated100Frontier9100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9101: Space: fixed-point property, Hausdorff, not regular. Does there exist a topological
space that has the fixed-point property, is Hausdorff, and is not regular? -/
def Curated100Frontier9101 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T2Space X ∧
    ¬(RegularSpace X)

/-- TBE-OP-9102: Space: fixed-point property, not sequential, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, is not sequential, and
does not have a torsion-free fundamental group? -/
def Curated100Frontier9102 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(SequentialSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9103: Space: Fréchet–Urysohn, P-space, not locally compact. Does there exist a
topological space that is Fréchet–Urysohn, is a P-space, and is not locally compact? -/
def Curated100Frontier9103 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FrechetUrysohnSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-9104: Space: locally arc connected, rigid, not separable. Does there exist a topological
space that is locally arc connected, is rigid, and is not separable? -/
def Curated100Frontier9104 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9105: Space: fixed-point property, not aspherical, not sequential. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not sequential? -/
def Curated100Frontier9105 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9106: Space: sequentially compact, Urysohn, not Baire. Does there exist a topological
space that is sequentially compact, is Urysohn, and is not a Baire space? -/
def Curated100Frontier9106 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SeqCompactSpace X ∧
    T25Space X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9107: Space: zero-dimensional, not Baire, not has a nontrivial convergent sequence. Does
there exist a topological space that is zero-dimensional, is not a Baire space, and has no
nontrivial convergent sequence? -/
def Curated100Frontier9107 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ZeroDimensionalSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9108: Space: hereditarily separable, not cardinality less than $\mathfrak{c}$, not has a
nontrivial convergent sequence. Does there exist a topological space that is hereditarily
separable, does not have cardinality less than $\mathfrak{c}$, and has no nontrivial convergent
sequence? -/
def Curated100Frontier9108 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9109: Space: sequentially discrete, weight at most $\mathfrak{c}$, not coherent. Does
there exist a topological space that is sequentially discrete, has weight at most
$\mathfrak{c}$, and is not coherent? -/
def Curated100Frontier9109 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9110: Space: has a dispersion point, not countable chain condition, not has a nontrivial
convergent sequence. Does there exist a topological space that has a dispersion point, does not
satisfy the countable chain condition, and has no nontrivial convergent sequence? -/
def Curated100Frontier9110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9111: Space: sequentially discrete, not countable dense homogeneous, not well-filtered.
Does there exist a topological space that is sequentially discrete, is not countable dense
homogeneous, and is not well-filtered? -/
def Curated100Frontier9111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9112: Space: fixed-point property, KC, not countably metacompact. Does there exist a
topological space that has the fixed-point property, is KC, and is not countably metacompact? -/
def Curated100Frontier9112 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9113: Space: admits a topological group structure, simply connected, not locally path
connected. Does there exist a topological space that admits a topological group structure, is
simply connected, and is not locally path connected? -/
def Curated100Frontier9113 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SimplyConnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9114: Space: biconnected, homogeneous, not Lindelöf. Does there exist a topological space
that is biconnected, is homogeneous, and is not Lindelöf? -/
def Curated100Frontier9114 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9115: Space: biconnected, Noetherian, not path connected. Does there exist a topological
space that is biconnected, is Noetherian, and is not path connected? -/
def Curated100Frontier9115 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-9116: Space: biconnected, realcompact, not countably paracompact. Does there exist a
topological space that is biconnected, is realcompact, and is not countably paracompact? -/
def Curated100Frontier9116 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9117: Space: cardinality equal to $\mathfrak{c}$, has a dispersion point, rigid. Does
there exist a topological space that has cardinality equal to $\mathfrak{c}$, has a dispersion
point, and is rigid? -/
def Curated100Frontier9117 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-9118: Space: cardinality less than $\mathfrak{c}$, P-space, not radial. Does there exist
a topological space that has cardinality less than $\mathfrak{c}$, is a P-space, and is not
radial? -/
def Curated100Frontier9118 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9119: Space: contractible, Hausdorff, not semiregular. Does there exist a topological
space that is contractible, is Hausdorff, and is not semiregular? -/
def Curated100Frontier9119 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    T2Space X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9120: Space: core-compact, sequentially discrete, not locally compact. Does there exist a
topological space that is core-compact, is sequentially discrete, and is not locally compact? -/
def Curated100Frontier9120 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-9121: Space: countable dense homogeneous, hereditarily separable, not first countable.
Does there exist a topological space that is countable dense homogeneous, is hereditarily
separable, and is not first countable? -/
def Curated100Frontier9121 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9122: Space: has a countable dispersion set, sequentially discrete, not well-filtered.
Does there exist a topological space that has a countable dispersion set, is sequentially
discrete, and is not well-filtered? -/
def Curated100Frontier9122 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9123: Space: has a dispersion point, realcompact, not Lindelöf. Does there exist a
topological space that has a dispersion point, is realcompact, and is not Lindelöf? -/
def Curated100Frontier9123 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9124: Space: has a dispersion point, submetrizable, not perfectly normal. Does there
exist a topological space that has a dispersion point, is submetrizable, and is not perfectly
normal? -/
def Curated100Frontier9124 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-9125: Space: hereditarily Lindelöf, totally disconnected, not metacompact. Does there
exist a topological space that is hereditarily Lindelöf, is totally disconnected, and is not
metacompact? -/
def Curated100Frontier9125 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9126: Space: hereditarily Lindelöf, totally separated, not metacompact. Does there exist
a topological space that is hereditarily Lindelöf, is totally separated, and is not metacompact? -/
def Curated100Frontier9126 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9127: Space: hereditarily paracompact, pseudocompact, not σ-locally compact. Does there
exist a topological space that is hereditarily paracompact, is pseudocompact, and is not
σ-locally compact? -/
def Curated100Frontier9127 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.PseudocompactSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-9128: Space: hereditarily separable, P-space, not locally path connected. Does there
exist a topological space that is hereditarily separable, is a P-space, and is not locally path
connected? -/
def Curated100Frontier9128 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9129: Space: homogeneous, simply connected, not locally path connected. Does there exist
a topological space that is homogeneous, is simply connected, and is not locally path connected? -/
def Curated100Frontier9129 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9130: Space: locally compact, P-space, not sequential. Does there exist a topological
space that is locally compact, is a P-space, and is not sequential? -/
def Curated100Frontier9130 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9131: Space: fully T₄, not Baire, not has a nontrivial convergent sequence. Does there
exist a topological space that is fully T₄, is not a Baire space, and has no nontrivial
convergent sequence? -/
def Curated100Frontier9131 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9132: Space: hereditarily separable, unique sequential limits, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hereditarily separable, has
unique sequential limits, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9132 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9133: Space: rigid, not countable tightness, not well-filtered. Does there exist a
topological space that is rigid, does not have countable tightness, and is not well-filtered? -/
def Curated100Frontier9133 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9134: Space: fixed-point property, KC square, not countably metacompact. Does there exist
a topological space that has the fixed-point property, has a KC square, and is not countably
metacompact? -/
def Curated100Frontier9134 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9135: Space: Noetherian, rigid, not Fréchet–Urysohn. Does there exist a topological space
that is Noetherian, is rigid, and is not Fréchet–Urysohn? -/
def Curated100Frontier9135 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9136: Space: rigid, weight at most $\mathfrak{c}$, not Fréchet–Urysohn. Does there exist
a topological space that is rigid, has weight at most $\mathfrak{c}$, and is not
Fréchet–Urysohn? -/
def Curated100Frontier9136 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9137: Space: ultraconnected, not has a nontrivial convergent sequence, not locally path
connected. Does there exist a topological space that is ultraconnected, has no nontrivial
convergent sequence, and is not locally path connected? -/
def Curated100Frontier9137 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9138: Space: rigid, not hereditarily Lindelöf, not second category. Does there exist a
topological space that is rigid, is not hereditarily Lindelöf, and is not of second category? -/
def Curated100Frontier9138 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(HereditarilyLindelofSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9139: Space: sequentially discrete, weight at most $\mathfrak{c}$, not KC. Does there
exist a topological space that is sequentially discrete, has weight at most $\mathfrak{c}$, and
is not KC? -/
def Curated100Frontier9139 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-9140: Space: rigid, not paracompact, not second category. Does there exist a topological
space that is rigid, is not paracompact, and is not of second category? -/
def Curated100Frontier9140 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(ParacompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9141: Space: rigid, submetrizable, not realcompact. Does there exist a topological space
that is rigid, is submetrizable, and is not realcompact? -/
def Curated100Frontier9141 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-9142: Space: simply connected, Hausdorff, not semiregular. Does there exist a topological
space that is simply connected, is Hausdorff, and is not semiregular? -/
def Curated100Frontier9142 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    T2Space X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9143: Space: admits a topological group structure, completely normal, not metacompact.
Does there exist a topological space that admits a topological group structure, is completely
normal, and is not metacompact? -/
def Curated100Frontier9143 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    CompletelyNormalSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9144: Space: admits a topological group structure, contractible, not fully T₄. Does there
exist a topological space that admits a topological group structure, is contractible, and is not
fully T₄? -/
def Curated100Frontier9144 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ContractibleSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-9145: Space: admits a topological group structure, countable tightness, not normal. Does
there exist a topological space that admits a topological group structure, has countable
tightness, and is not normal? -/
def Curated100Frontier9145 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.CountablyTightSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9146: Space: admits a topological group structure, extremally disconnected, not
Fréchet–Urysohn. Does there exist a topological space that admits a topological group structure,
is extremally disconnected, and is not Fréchet–Urysohn? -/
def Curated100Frontier9146 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9147: Space: anticompact, locally relatively compact, not metacompact. Does there exist a
topological space that is anticompact, is locally relatively compact, and is not metacompact? -/
def Curated100Frontier9147 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9148: Space: biconnected, submetrizable, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is biconnected, is submetrizable, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9148 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9149: Space: cardinality less than $\mathfrak{c}$, P-space, not locally compact. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is a P-space, and
is not locally compact? -/
def Curated100Frontier9149 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-9150: Space: fixed-point property, has a σ-locally finite base, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has the fixed-point property, has a
σ-locally finite base, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9150 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9151: Space: fixed-point property, not Fréchet–Urysohn, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not
Fréchet–Urysohn, and does not have a torsion-free fundamental group? -/
def Curated100Frontier9151 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(FrechetUrysohnSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9152: Space: fully T₄, pseudocompact, not Lindelöf. Does there exist a topological space
that is fully T₄, is pseudocompact, and is not Lindelöf? -/
def Curated100Frontier9152 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9153: Space: has a dispersion point, not has a nontrivial convergent sequence, not
separable. Does there exist a topological space that has a dispersion point, has no nontrivial
convergent sequence, and is not separable? -/
def Curated100Frontier9153 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9154: Space: hereditarily separable, P-space, not locally compact. Does there exist a
topological space that is hereditarily separable, is a P-space, and is not locally compact? -/
def Curated100Frontier9154 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-9155: Space: homogeneous, totally disconnected, not Hausdorff. Does there exist a
topological space that is homogeneous, is totally disconnected, and is not Hausdorff? -/
def Curated100Frontier9155 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-9156: Space: locally compact, sequentially discrete, not locally relatively compact. Does
there exist a topological space that is locally compact, is sequentially discrete, and is not
locally relatively compact? -/
def Curated100Frontier9156 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-9157: Space: separable, sequentially discrete, not well-filtered. Does there exist a
topological space that is separable, is sequentially discrete, and is not well-filtered? -/
def Curated100Frontier9157 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9158: Space: fixed-point property, not aspherical, not Fréchet–Urysohn. Does there exist
a topological space that has the fixed-point property, is not aspherical, and is not
Fréchet–Urysohn? -/
def Curated100Frontier9158 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9159: Space: biconnected, rigid, not Baire. Does there exist a topological space that is
biconnected, is rigid, and is not a Baire space? -/
def Curated100Frontier9159 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9160: Space: hereditarily separable, T₁, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is hereditarily separable, is T₁, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9160 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    T1Space X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9161: Space: ultraconnected, not cardinality less than $\mathfrak{c}$, not has a
nontrivial convergent sequence. Does there exist a topological space that is ultraconnected,
does not have cardinality less than $\mathfrak{c}$, and has no nontrivial convergent sequence? -/
def Curated100Frontier9161 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9162: Space: rigid, not coherent, not σ-locally compact. Does there exist a topological
space that is rigid, is not coherent, and is not σ-locally compact? -/
def Curated100Frontier9162 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-9163: Space: fixed-point property, Hausdorff, not countably metacompact. Does there exist
a topological space that has the fixed-point property, is Hausdorff, and is not countably
metacompact? -/
def Curated100Frontier9163 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T2Space X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9164: Space: Fréchet–Urysohn, P-space, not first countable. Does there exist a
topological space that is Fréchet–Urysohn, is a P-space, and is not first countable? -/
def Curated100Frontier9164 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FrechetUrysohnSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9165: Space: Noetherian, P-space, not first countable. Does there exist a topological
space that is Noetherian, is a P-space, and is not first countable? -/
def Curated100Frontier9165 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9166: Space: rigid, not first countable, not second category. Does there exist a
topological space that is rigid, is not first countable, and is not of second category? -/
def Curated100Frontier9166 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9167: Space: has a countable dispersion set, locally arc connected, not Fréchet–Urysohn.
Does there exist a topological space that has a countable dispersion set, is locally arc
connected, and is not Fréchet–Urysohn? -/
def Curated100Frontier9167 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9168: Space: ultraconnected, not has a nontrivial convergent sequence, not hereditarily
Lindelöf. Does there exist a topological space that is ultraconnected, has no nontrivial
convergent sequence, and is not hereditarily Lindelöf? -/
def Curated100Frontier9168 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9169: Space: rigid, not has a nontrivial convergent sequence, not radial. Does there
exist a topological space that is rigid, has no nontrivial convergent sequence, and is not
radial? -/
def Curated100Frontier9169 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9170: Space: rigid, not hereditarily separable, not second category. Does there exist a
topological space that is rigid, is not hereditarily separable, and is not of second category? -/
def Curated100Frontier9170 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9171: Space: cardinality less than $\mathfrak{c}$, totally path disconnected, not
countably metacompact. Does there exist a topological space that has cardinality less than
$\mathfrak{c}$, is totally path disconnected, and is not countably metacompact? -/
def Curated100Frontier9171 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9172: Space: extremally disconnected, has a σ-locally finite base, not locally connected.
Does there exist a topological space that is extremally disconnected, has a σ-locally finite
base, and is not locally connected? -/
def Curated100Frontier9172 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9173: Space: has a dispersion point, weakly locally compact, not pseudocompact. Does
there exist a topological space that has a dispersion point, is weakly locally compact, and is
not pseudocompact? -/
def Curated100Frontier9173 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9174: Space: sequentially discrete, strongly connected, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is sequentially discrete, is
strongly connected, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9174 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9175: Space: locally path connected, unique sequential limits, not coherent. Does there
exist a topological space that is locally path connected, has unique sequential limits, and is
not coherent? -/
def Curated100Frontier9175 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9176: Space: semiregular, sequentially discrete, not KC. Does there exist a topological
space that is semiregular, is sequentially discrete, and is not KC? -/
def Curated100Frontier9176 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-9177: Space: anticompact, fully normal, not totally separated. Does there exist a
topological space that is anticompact, is fully normal, and is not totally separated? -/
def Curated100Frontier9177 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-9178: Space: anticompact, fully normal, not zero-dimensional. Does there exist a
topological space that is anticompact, is fully normal, and is not zero-dimensional? -/
def Curated100Frontier9178 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-9179: Space: anticompact, locally relatively compact, not paracompact. Does there exist a
topological space that is anticompact, is locally relatively compact, and is not paracompact? -/
def Curated100Frontier9179 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-9180: Space: anticompact, path connected, not pseudocompact. Does there exist a
topological space that is anticompact, is path connected, and is not pseudocompact? -/
def Curated100Frontier9180 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9181: Space: anticompact, path connected, not countable chain condition. Does there exist
a topological space that is anticompact, is path connected, and does not satisfy the countable
chain condition? -/
def Curated100Frontier9181 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9182: Space: anticompact, path connected, not locally connected. Does there exist a
topological space that is anticompact, is path connected, and is not locally connected? -/
def Curated100Frontier9182 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9183: Space: biconnected, extremally disconnected, not separable. Does there exist a
topological space that is biconnected, is extremally disconnected, and is not separable? -/
def Curated100Frontier9183 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ExtremallyDisconnected X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9184: Space: biconnected, limit point compact, not countably paracompact. Does there
exist a topological space that is biconnected, is limit point compact, and is not countably
paracompact? -/
def Curated100Frontier9184 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9185: Space: countable, functionally Hausdorff, not totally separated. Does there exist a
topological space that is countable, is functionally Hausdorff, and is not totally separated? -/
def Curated100Frontier9185 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-9186: Space: countably paracompact, σ-locally compact, not locally relatively compact.
Does there exist a topological space that is countably paracompact, is σ-locally compact, and is
not locally relatively compact? -/
def Curated100Frontier9186 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyParacompactSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-9187: Space: extremally disconnected, first countable, not locally connected. Does there
exist a topological space that is extremally disconnected, is first countable, and is not
locally connected? -/
def Curated100Frontier9187 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    FirstCountableTopology X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9188: Space: extremally disconnected, Fréchet–Urysohn, not locally connected. Does there
exist a topological space that is extremally disconnected, is Fréchet–Urysohn, and is not
locally connected? -/
def Curated100Frontier9188 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    FrechetUrysohnSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9189: Space: extremally disconnected, perfectly normal, not fully T₄. Does there exist a
topological space that is extremally disconnected, is perfectly normal, and is not fully T₄? -/
def Curated100Frontier9189 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-9190: Space: has a dispersion point, locally compact, not strongly connected. Does there
exist a topological space that has a dispersion point, is locally compact, and is not strongly
connected? -/
def Curated100Frontier9190 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    LocallyCompactSpace X ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-9191: Space: perfectly normal, sequentially discrete, not zero-dimensional. Does there
exist a topological space that is perfectly normal, is sequentially discrete, and is not
zero-dimensional? -/
def Curated100Frontier9191 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-9192: Space: KC square, path connected, not arc connected. Does there exist a topological
space that has a KC square, is path connected, and is not arc connected? -/
def Curated100Frontier9192 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X)

/-- TBE-OP-9193: Space: fully normal, has a dispersion point, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is fully normal, has a dispersion
point, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9193 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9194: Space: KC square, separable, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that has a KC square, is separable, and does not have cardinality at
most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9194 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9195: Space: separable, sequentially discrete, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is separable, is sequentially
discrete, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9195 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9196: Space: fully normal, perfectly normal, not countable tightness. Does there exist a
topological space that is fully normal, is perfectly normal, and does not have countable
tightness? -/
def Curated100Frontier9196 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9197: Space: sequentially discrete, weakly locally compact, not countably metacompact.
Does there exist a topological space that is sequentially discrete, is weakly locally compact,
and is not countably metacompact? -/
def Curated100Frontier9197 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9198: Space: has a σ-locally finite base, totally separated, not countably metacompact.
Does there exist a topological space that has a σ-locally finite base, is totally separated, and
is not countably metacompact? -/
def Curated100Frontier9198 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9199: Space: locally arc connected, locally relatively compact, not countably
paracompact. Does there exist a topological space that is locally arc connected, is locally
relatively compact, and is not countably paracompact? -/
def Curated100Frontier9199 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9200: Space: admits a topological group structure, contains a copy of $\beta\mathbb{N}$,
contractible. Does there exist a topological space that admits a topological group structure,
contains a copy of $\beta\mathbb{N}$, and is contractible? -/
def Curated100Frontier9200 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.ContainsBetaNat X ∧
    ContractibleSpace X

/-- TBE-OP-9201: Space: admits a topological group structure, contractible, not normal. Does there
exist a topological space that admits a topological group structure, is contractible, and is not
normal? -/
def Curated100Frontier9201 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ContractibleSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9202: Space: cardinality equal to $\mathfrak{c}$, linearly orderable, rigid. Does there
exist a topological space that has cardinality equal to $\mathfrak{c}$, is linearly orderable,
and is rigid? -/
def Curated100Frontier9202 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-9203: Space: cardinality equal to $\mathfrak{c}$, Urysohn, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is Urysohn, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9203 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    T25Space X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9204: Space: contains a copy of $\beta\mathbb{N}$, hyperconnected, locally injectively
path connected. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
hyperconnected, and is locally injectively path connected? -/
def Curated100Frontier9204 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    PreirreducibleSpace X ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X

/-- TBE-OP-9205: Space: contractible, unique sequential limits, not well-filtered. Does there exist
a topological space that is contractible, has unique sequential limits, and is not
well-filtered? -/
def Curated100Frontier9205 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9206: Space: Corson compact, countable chain condition, not first countable. Does there
exist a topological space that is Corson compact, satisfies the countable chain condition, and
is not first countable? -/
def Curated100Frontier9206 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9207: Space: has a countable dispersion set, hereditarily Lindelöf, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has a countable dispersion set, is
hereditarily Lindelöf, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9207 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9208: Space: hereditarily paracompact, sequentially discrete, not semiregular. Does there
exist a topological space that is hereditarily paracompact, is sequentially discrete, and is not
semiregular? -/
def Curated100Frontier9208 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9209: Space: semiregular, T₀, not sober. Does there exist a topological space that is
semiregular, is T₀, and is not sober? -/
def Curated100Frontier9209 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    T0Space X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9210: Space: locally compact, sequentially discrete, not Baire. Does there exist a
topological space that is locally compact, is sequentially discrete, and is not a Baire space? -/
def Curated100Frontier9210 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9211: Space: perfectly normal, sequentially discrete, not Baire. Does there exist a
topological space that is perfectly normal, is sequentially discrete, and is not a Baire space? -/
def Curated100Frontier9211 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9212: Space: hereditarily paracompact, semiregular, not completely normal. Does there
exist a topological space that is hereditarily paracompact, is semiregular, and is not
completely normal? -/
def Curated100Frontier9212 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-9213: Space: hereditarily separable, regular, not completely regular. Does there exist a
topological space that is hereditarily separable, is regular, and is not completely regular? -/
def Curated100Frontier9213 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    RegularSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-9214: Space: fixed-point property, T₁, not countably metacompact. Does there exist a
topological space that has the fixed-point property, is T₁, and is not countably metacompact? -/
def Curated100Frontier9214 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T1Space X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9215: Space: semiregular, submetrizable, not countably metacompact. Does there exist a
topological space that is semiregular, is submetrizable, and is not countably metacompact? -/
def Curated100Frontier9215 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9216: Space: hereditarily separable, homogeneous, not hereditarily Lindelöf. Does there
exist a topological space that is hereditarily separable, is homogeneous, and is not
hereditarily Lindelöf? -/
def Curated100Frontier9216 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9217: Space: rigid, not Lindelöf, not second category. Does there exist a topological
space that is rigid, is not Lindelöf, and is not of second category? -/
def Curated100Frontier9217 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9218: Space: admits a topological group structure, contains a copy of $\beta\mathbb{N}$,
sequentially discrete. Does there exist a topological space that admits a topological group
structure, contains a copy of $\beta\mathbb{N}$, and is sequentially discrete? -/
def Curated100Frontier9218 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-9219: Space: admits a topological group structure, countable, not sequential. Does there
exist a topological space that admits a topological group structure, is countable, and is not
sequential? -/
def Curated100Frontier9219 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Countable X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9220: Space: admits a topological group structure, not contains a copy of
$\beta\mathbb{N}$, not normal. Does there exist a topological space that admits a topological
group structure, does not contain a copy of $\beta\mathbb{N}$, and is not normal? -/
def Curated100Frontier9220 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(NormalSpace X)

/-- TBE-OP-9221: Space: admits a topological group structure, hereditarily Lindelöf, not countable
tightness. Does there exist a topological space that admits a topological group structure, is
hereditarily Lindelöf, and does not have countable tightness? -/
def Curated100Frontier9221 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9222: Space: admits a topological group structure, extremally disconnected, not countably
metacompact. Does there exist a topological space that admits a topological group structure, is
extremally disconnected, and is not countably metacompact? -/
def Curated100Frontier9222 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9223: Space: anticompact, contractible, not countable chain condition. Does there exist a
topological space that is anticompact, is contractible, and does not satisfy the countable chain
condition? -/
def Curated100Frontier9223 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    ContractibleSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9224: Space: anticompact, contractible, not locally connected. Does there exist a
topological space that is anticompact, is contractible, and is not locally connected? -/
def Curated100Frontier9224 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    ContractibleSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9225: Space: anticompact, perfectly normal, not Baire. Does there exist a topological
space that is anticompact, is perfectly normal, and is not a Baire space? -/
def Curated100Frontier9225 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9226: Space: anticompact, rigid, not has a countable dispersion set. Does there exist a
topological space that is anticompact, is rigid, and has no countable dispersion set? -/
def Curated100Frontier9226 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-9227: Space: arc connected, contains a copy of $\beta\mathbb{N}$, rigid. Does there exist
a topological space that is arc connected, contains a copy of $\beta\mathbb{N}$, and is rigid? -/
def Curated100Frontier9227 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-9228: Space: biconnected, fully normal, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is biconnected, is fully normal, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier9228 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9229: Space: biconnected, hereditarily Lindelöf, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is biconnected, is hereditarily Lindelöf, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier9229 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9230: Space: biconnected, not has a nontrivial convergent sequence, not separable. Does
there exist a topological space that is biconnected, has no nontrivial convergent sequence, and
is not separable? -/
def Curated100Frontier9230 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9231: Space: cardinality equal to $\mathfrak{c}$, CW-complex, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is a CW-complex, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9231 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.CWComplexSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9232: Space: cardinality equal to $\mathfrak{c}$, rigid, not countable tightness. Does
there exist a topological space that has cardinality equal to $\mathfrak{c}$, is rigid, and does
not have countable tightness? -/
def Curated100Frontier9232 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9233: Space: cardinality less than $\mathfrak{c}$, submetrizable, not totally path
disconnected. Does there exist a topological space that has cardinality less than
$\mathfrak{c}$, is submetrizable, and is not totally path disconnected? -/
def Curated100Frontier9233 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-9234: Space: completely normal, rigid, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is completely normal, is rigid, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier9234 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9235: Space: contains a copy of $\beta\mathbb{N}$, locally arc connected, rigid. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is locally arc
connected, and is rigid? -/
def Curated100Frontier9235 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-9236: Space: contains a copy of $\beta\mathbb{N}$, rigid, weight at most $\mathfrak{c}$.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and
has weight at most $\mathfrak{c}$? -/
def Curated100Frontier9236 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WeightAtMostContinuum X

/-- TBE-OP-9237: Space: core-compact, paracompact, not locally relatively compact. Does there exist
a topological space that is core-compact, is paracompact, and is not locally relatively compact? -/
def Curated100Frontier9237 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    ParacompactSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-9238: Space: fixed-point property, realcompact, not normal. Does there exist a
topological space that has the fixed-point property, is realcompact, and is not normal? -/
def Curated100Frontier9238 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9239: Space: Fréchet–Urysohn, P-space, not weakly locally compact. Does there exist a
topological space that is Fréchet–Urysohn, is a P-space, and is not weakly locally compact? -/
def Curated100Frontier9239 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FrechetUrysohnSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9240: Space: Fréchet–Urysohn, P-space, not locally connected. Does there exist a
topological space that is Fréchet–Urysohn, is a P-space, and is not locally connected? -/
def Curated100Frontier9240 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FrechetUrysohnSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9241: Space: fully normal, P-space, not radial. Does there exist a topological space that
is fully normal, is a P-space, and is not radial? -/
def Curated100Frontier9241 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9242: Space: has a dispersion point, submetrizable, not radial. Does there exist a
topological space that has a dispersion point, is submetrizable, and is not radial? -/
def Curated100Frontier9242 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9243: Space: hereditarily Lindelöf, totally path disconnected, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is hereditarily Lindelöf, is totally
path disconnected, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9243 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9244: Space: hereditarily separable, locally relatively compact, not paracompact. Does
there exist a topological space that is hereditarily separable, is locally relatively compact,
and is not paracompact? -/
def Curated100Frontier9244 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-9245: Space: hyperconnected, T₁, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is hyperconnected, is T₁, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier9245 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9246: Space: KC, strongly connected, not weight at most $\mathfrak{c}$. Does there exist
a topological space that is KC, is strongly connected, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier9246 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9247: Space: KC square, locally arc connected, not sober. Does there exist a topological
space that has a KC square, is locally arc connected, and is not sober? -/
def Curated100Frontier9247 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9248: Space: Noetherian, rigid, not radial. Does there exist a topological space that is
Noetherian, is rigid, and is not radial? -/
def Curated100Frontier9248 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9249: Space: P-space, realcompact, not radial. Does there exist a topological space that
is a P-space, is realcompact, and is not radial? -/
def Curated100Frontier9249 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9250: Space: rigid, scattered, not Alexandrov. Does there exist a topological space that
is rigid, is scattered, and is not Alexandrov? -/
def Curated100Frontier9250 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(AlexandrovDiscrete X)

/-- TBE-OP-9251: Space: extremally disconnected, submetrizable, not Baire. Does there exist a
topological space that is extremally disconnected, is submetrizable, and is not a Baire space? -/
def Curated100Frontier9251 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9252: Space: pseudocompact, submetrizable, not Baire. Does there exist a topological
space that is pseudocompact, is submetrizable, and is not a Baire space? -/
def Curated100Frontier9252 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9253: Space: rigid, not Baire, not fully T₄. Does there exist a topological space that is
rigid, is not a Baire space, and is not fully T₄? -/
def Curated100Frontier9253 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-9254: Space: path connected, not Baire, not has a nontrivial convergent sequence. Does
there exist a topological space that is path connected, is not a Baire space, and has no
nontrivial convergent sequence? -/
def Curated100Frontier9254 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9255: Space: rigid, not Baire, not hereditarily paracompact. Does there exist a
topological space that is rigid, is not a Baire space, and is not hereditarily paracompact? -/
def Curated100Frontier9255 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-9256: Space: hereditarily separable, KC square, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hereditarily separable, has a
KC square, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9256 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9257: Space: rigid, second countable, not coherent. Does there exist a topological space
that is rigid, is second countable, and is not coherent? -/
def Curated100Frontier9257 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    SecondCountableTopology X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9258: Space: rigid, not coherent, not Lindelöf. Does there exist a topological space that
is rigid, is not coherent, and is not Lindelöf? -/
def Curated100Frontier9258 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9259: Space: Corson compact, fixed-point property, not completely normal. Does there
exist a topological space that is Corson compact, has the fixed-point property, and is not
completely normal? -/
def Curated100Frontier9259 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-9260: Space: Fréchet–Urysohn, P-space, not core-compact. Does there exist a topological
space that is Fréchet–Urysohn, is a P-space, and is not core-compact? -/
def Curated100Frontier9260 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FrechetUrysohnSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-9261: Space: has a dispersion point, not fixed-point property, not semiregular. Does
there exist a topological space that has a dispersion point, does not have the fixed-point
property, and is not semiregular? -/
def Curated100Frontier9261 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9262: Space: path connected, not has a nontrivial convergent sequence, not strongly
connected. Does there exist a topological space that is path connected, has no nontrivial
convergent sequence, and is not strongly connected? -/
def Curated100Frontier9262 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-9263: Space: rigid, not hereditarily Lindelöf, not sober. Does there exist a topological
space that is rigid, is not hereditarily Lindelöf, and is not sober? -/
def Curated100Frontier9263 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(HereditarilyLindelofSpace X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9264: Space: admits a topological group structure, arc connected, not locally arc
connected. Does there exist a topological space that admits a topological group structure, is
arc connected, and is not locally arc connected? -/
def Curated100Frontier9264 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.ArcConnectedSpace X ∧
    ¬(TopologyByExample.LocallyArcConnectedSpace X)

/-- TBE-OP-9265: Space: admits a topological group structure, extremally disconnected, not
metacompact. Does there exist a topological space that admits a topological group structure, is
extremally disconnected, and is not metacompact? -/
def Curated100Frontier9265 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9266: Space: admits a topological group structure, extremally disconnected, not countable
tightness. Does there exist a topological space that admits a topological group structure, is
extremally disconnected, and does not have countable tightness? -/
def Curated100Frontier9266 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9267: Space: anticompact, normal, not Baire. Does there exist a topological space that is
anticompact, is normal, and is not a Baire space? -/
def Curated100Frontier9267 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    NormalSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9268: Space: anticompact, realcompact, not Baire. Does there exist a topological space
that is anticompact, is realcompact, and is not a Baire space? -/
def Curated100Frontier9268 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9269: Space: anticompact, simply connected, not pseudocompact. Does there exist a
topological space that is anticompact, is simply connected, and is not pseudocompact? -/
def Curated100Frontier9269 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9270: Space: biconnected, Noetherian, not radial. Does there exist a topological space
that is biconnected, is Noetherian, and is not radial? -/
def Curated100Frontier9270 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9271: Space: biconnected, submetrizable, not countably metacompact. Does there exist a
topological space that is biconnected, is submetrizable, and is not countably metacompact? -/
def Curated100Frontier9271 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9272: Space: biconnected, realcompact, not normal. Does there exist a topological space
that is biconnected, is realcompact, and is not normal? -/
def Curated100Frontier9272 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9273: Space: cardinality equal to $\mathfrak{c}$, regular, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is regular, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9273 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    RegularSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9274: Space: contains a copy of $\beta\mathbb{N}$, rigid, not has a countable dispersion
set. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid,
and has no countable dispersion set? -/
def Curated100Frontier9274 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-9275: Space: contractible, homogeneous, not locally connected. Does there exist a
topological space that is contractible, is homogeneous, and is not locally connected? -/
def Curated100Frontier9275 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9276: Space: finite, semiregular, not fully T₄. Does there exist a topological space that
is finite, is semiregular, and is not fully T₄? -/
def Curated100Frontier9276 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Finite X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-9277: Space: Fréchet–Urysohn, P-space, not locally path connected. Does there exist a
topological space that is Fréchet–Urysohn, is a P-space, and is not locally path connected? -/
def Curated100Frontier9277 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FrechetUrysohnSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9278: Space: hereditarily paracompact, strongly connected, not locally relatively
compact. Does there exist a topological space that is hereditarily paracompact, is strongly
connected, and is not locally relatively compact? -/
def Curated100Frontier9278 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-9279: Space: hereditarily paracompact, strongly connected, not sequentially compact. Does
there exist a topological space that is hereditarily paracompact, is strongly connected, and is
not sequentially compact? -/
def Curated100Frontier9279 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-9280: Space: rigid, submetrizable, not sequential. Does there exist a topological space
that is rigid, is submetrizable, and is not sequential? -/
def Curated100Frontier9280 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9281: Space: separable, unique sequential limits, not well-filtered. Does there exist a
topological space that is separable, has unique sequential limits, and is not well-filtered? -/
def Curated100Frontier9281 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9282: Space: extremally disconnected, totally disconnected, not Baire. Does there exist a
topological space that is extremally disconnected, is totally disconnected, and is not a Baire
space? -/
def Curated100Frontier9282 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TotallyDisconnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9283: Space: ultraconnected, not Baire, not has a nontrivial convergent sequence. Does
there exist a topological space that is ultraconnected, is not a Baire space, and has no
nontrivial convergent sequence? -/
def Curated100Frontier9283 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9284: Space: T₁, not cardinality at most $2^{\mathfrak{c}}$, not countable dense
homogeneous. Does there exist a topological space that is T₁, does not have cardinality at most
$2^{\mathfrak{c}}$, and is not countable dense homogeneous? -/
def Curated100Frontier9284 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T1Space X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-9285: Space: rigid, not cardinality at most $2^{\mathfrak{c}}$, not first countable. Does
there exist a topological space that is rigid, does not have cardinality at most
$2^{\mathfrak{c}}$, and is not first countable? -/
def Curated100Frontier9285 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9286: Space: rigid, not cardinality less than $\mathfrak{c}$, not coherent. Does there
exist a topological space that is rigid, does not have cardinality less than $\mathfrak{c}$, and
is not coherent? -/
def Curated100Frontier9286 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum) ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9287: Space: countable tightness, rigid, not coherent. Does there exist a topological
space that has countable tightness, is rigid, and is not coherent? -/
def Curated100Frontier9287 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9288: Space: rigid, not coherent, not countable tightness. Does there exist a topological
space that is rigid, is not coherent, and does not have countable tightness? -/
def Curated100Frontier9288 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9289: Space: rigid, not coherent, not P-space. Does there exist a topological space that
is rigid, is not coherent, and is not a P-space? -/
def Curated100Frontier9289 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-9290: Space: rigid, not countable chain condition, not radial. Does there exist a
topological space that is rigid, does not satisfy the countable chain condition, and is not
radial? -/
def Curated100Frontier9290 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9291: Space: rigid, not $d$-space, not radial. Does there exist a topological space that
is rigid, is not a $d$-space, and is not radial? -/
def Curated100Frontier9291 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.DSpace X) ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9292: Space: admits a topological group structure, extremally disconnected, not
sequential. Does there exist a topological space that admits a topological group structure, is
extremally disconnected, and is not sequential? -/
def Curated100Frontier9292 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9293: Space: admits a topological group structure, radial, not countably metacompact.
Does there exist a topological space that admits a topological group structure, is radial, and
is not countably metacompact? -/
def Curated100Frontier9293 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.RadialSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-9294: Space: admits a topological group structure, normal, not metacompact. Does there
exist a topological space that admits a topological group structure, is normal, and is not
metacompact? -/
def Curated100Frontier9294 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    NormalSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9295: Space: anticompact, fully T₄, not Baire. Does there exist a topological space that
is anticompact, is fully T₄, and is not a Baire space? -/
def Curated100Frontier9295 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.FullyT4Space X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9296: Space: anticompact, hereditarily separable, not cardinality less than
$\mathfrak{c}$. Does there exist a topological space that is anticompact, is hereditarily
separable, and does not have cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier9296 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-9297: Space: cardinality equal to $\mathfrak{c}$, completely regular, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is completely regular, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9297 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    CompletelyRegularSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9298: Space: countable tightness, rigid, not sequential. Does there exist a topological
space that has countable tightness, is rigid, and is not sequential? -/
def Curated100Frontier9298 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9299: Space: fixed-point property, sequentially discrete, not KC. Does there exist a
topological space that has the fixed-point property, is sequentially discrete, and is not KC? -/
def Curated100Frontier9299 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-9300: Space: fixed-point property, Urysohn, not semiregular. Does there exist a
topological space that has the fixed-point property, is Urysohn, and is not semiregular? -/
def Curated100Frontier9300 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T25Space X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9301: Space: hereditarily separable, P-space, not weakly locally compact. Does there
exist a topological space that is hereditarily separable, is a P-space, and is not weakly
locally compact? -/
def Curated100Frontier9301 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9302: Space: homogeneous, perfectly normal, not paracompact. Does there exist a
topological space that is homogeneous, is perfectly normal, and is not paracompact? -/
def Curated100Frontier9302 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-9303: Space: simply connected, unique sequential limits, not sober. Does there exist a
topological space that is simply connected, has unique sequential limits, and is not sober? -/
def Curated100Frontier9303 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9304: Space: completely regular, P-space, not Baire. Does there exist a topological space
that is completely regular, is a P-space, and is not a Baire space? -/
def Curated100Frontier9304 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9305: Space: rigid, not Baire, not hereditarily Lindelöf. Does there exist a topological
space that is rigid, is not a Baire space, and is not hereditarily Lindelöf? -/
def Curated100Frontier9305 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9306: Space: rigid, not Baire, not paracompact. Does there exist a topological space that
is rigid, is not a Baire space, and is not paracompact? -/
def Curated100Frontier9306 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-9307: Space: fixed-point property, has a σ-locally finite base, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has the fixed-point property, has
a σ-locally finite base, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9307 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9308: Space: hereditarily Lindelöf, sequentially discrete, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hereditarily Lindelöf, is
sequentially discrete, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9308 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9309: Space: hereditarily separable, totally path disconnected, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hereditarily separable, is
totally path disconnected, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9309 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9310: Space: rigid, not cardinality at most $2^{\mathfrak{c}}$, not countable tightness.
Does there exist a topological space that is rigid, does not have cardinality at most
$2^{\mathfrak{c}}$, and does not have countable tightness? -/
def Curated100Frontier9310 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9311: Space: has a dispersion point, realcompact, not completely normal. Does there exist
a topological space that has a dispersion point, is realcompact, and is not completely normal? -/
def Curated100Frontier9311 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-9312: Space: fixed-point property, functionally Hausdorff, not countably paracompact.
Does there exist a topological space that has the fixed-point property, is functionally
Hausdorff, and is not countably paracompact? -/
def Curated100Frontier9312 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9313: Space: rigid, not has a nontrivial convergent sequence, not locally connected. Does
there exist a topological space that is rigid, has no nontrivial convergent sequence, and is not
locally connected? -/
def Curated100Frontier9313 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9314: Space: locally arc connected, rigid, not Lindelöf. Does there exist a topological
space that is locally arc connected, is rigid, and is not Lindelöf? -/
def Curated100Frontier9314 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9315: Space: admits a topological group structure, cardinality less than $\mathfrak{c}$,
not hereditarily paracompact. Does there exist a topological space that admits a topological
group structure, has cardinality less than $\mathfrak{c}$, and is not hereditarily paracompact? -/
def Curated100Frontier9315 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-9316: Space: admits a topological group structure, sequentially compact, not weight at
most $\mathfrak{c}$. Does there exist a topological space that admits a topological group
structure, is sequentially compact, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9316 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SeqCompactSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9317: Space: admits a topological group structure, extremally disconnected, not
completely normal. Does there exist a topological space that admits a topological group
structure, is extremally disconnected, and is not completely normal? -/
def Curated100Frontier9317 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-9318: Space: admits a topological group structure, simply connected, not countably
paracompact. Does there exist a topological space that admits a topological group structure, is
simply connected, and is not countably paracompact? -/
def Curated100Frontier9318 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9319: Space: admits a topological group structure, submetrizable, not fully normal. Does
there exist a topological space that admits a topological group structure, is submetrizable, and
is not fully normal? -/
def Curated100Frontier9319 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-9320: Space: admits a topological group structure, radial, not metacompact. Does there
exist a topological space that admits a topological group structure, is radial, and is not
metacompact? -/
def Curated100Frontier9320 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.RadialSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9321: Space: biconnected, submetrizable, not countably paracompact. Does there exist a
topological space that is biconnected, is submetrizable, and is not countably paracompact? -/
def Curated100Frontier9321 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9322: Space: biconnected, realcompact, not metacompact. Does there exist a topological
space that is biconnected, is realcompact, and is not metacompact? -/
def Curated100Frontier9322 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9323: Space: cardinality equal to $\mathfrak{c}$, rigid, not first countable. Does there
exist a topological space that has cardinality equal to $\mathfrak{c}$, is rigid, and is not
first countable? -/
def Curated100Frontier9323 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9324: Space: cardinality less than $\mathfrak{c}$, P-space, not weakly locally compact.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is a
P-space, and is not weakly locally compact? -/
def Curated100Frontier9324 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.PSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9325: Space: contains a copy of $\beta\mathbb{N}$, rigid, not sober. Does there exist a
topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not sober? -/
def Curated100Frontier9325 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9326: Space: contractible, KC, not Hausdorff. Does there exist a topological space that
is contractible, is KC, and is not Hausdorff? -/
def Curated100Frontier9326 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-9327: Space: contractible, KC square, not Hausdorff. Does there exist a topological space
that is contractible, has a KC square, and is not Hausdorff? -/
def Curated100Frontier9327 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(T2Space X)

/-- TBE-OP-9328: Space: countable dense homogeneous, separable, not semiregular. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not semiregular? -/
def Curated100Frontier9328 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9329: Space: fixed-point property, realcompact, not fully normal. Does there exist a
topological space that has the fixed-point property, is realcompact, and is not fully normal? -/
def Curated100Frontier9329 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RealcompactSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-9330: Space: fixed-point property, not pseudocompact, not second category. Does there
exist a topological space that has the fixed-point property, is not pseudocompact, and is not of
second category? -/
def Curated100Frontier9330 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.PseudocompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9331: Space: fixed-point property, not has a σ-locally finite base, not torsion-free
fundamental group. Does there exist a topological space that has the fixed-point property, has
no σ-locally finite base, and does not have a torsion-free fundamental group? -/
def Curated100Frontier9331 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9332: Space: functionally Hausdorff, P-space, not radial. Does there exist a topological
space that is functionally Hausdorff, is a P-space, and is not radial? -/
def Curated100Frontier9332 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9333: Space: has a dispersion point, not has a nontrivial convergent sequence, not
pseudocompact. Does there exist a topological space that has a dispersion point, has no
nontrivial convergent sequence, and is not pseudocompact? -/
def Curated100Frontier9333 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9334: Space: has a dispersion point, not has a nontrivial convergent sequence, not second
category. Does there exist a topological space that has a dispersion point, has no nontrivial
convergent sequence, and is not of second category? -/
def Curated100Frontier9334 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9335: Space: hereditarily Lindelöf, totally disconnected, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is hereditarily Lindelöf, is totally
disconnected, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9335 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9336: Space: homogeneous, simply connected, not locally connected. Does there exist a
topological space that is homogeneous, is simply connected, and is not locally connected? -/
def Curated100Frontier9336 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9337: Space: P-space, realcompact, not paracompact. Does there exist a topological space
that is a P-space, is realcompact, and is not paracompact? -/
def Curated100Frontier9337 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-9338: Space: pseudocompact, has a σ-locally finite base, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is pseudocompact, has a σ-locally
finite base, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9338 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9339: Space: radial, not second category, not sequential. Does there exist a topological
space that is radial, is not of second category, and is not sequential? -/
def Curated100Frontier9339 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9340: Space: radial, submetrizable, not sequential. Does there exist a topological space
that is radial, is submetrizable, and is not sequential? -/
def Curated100Frontier9340 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9341: Space: ultraconnected, not anticompact, not has a nontrivial convergent sequence.
Does there exist a topological space that is ultraconnected, is not anticompact, and has no
nontrivial convergent sequence? -/
def Curated100Frontier9341 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9342: Space: fixed-point property, not aspherical, not has a σ-locally finite base. Does
there exist a topological space that has the fixed-point property, is not aspherical, and has no
σ-locally finite base? -/
def Curated100Frontier9342 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-9343: Space: countably compact, totally disconnected, not Baire. Does there exist a
topological space that is countably compact, is totally disconnected, and is not a Baire space? -/
def Curated100Frontier9343 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9344: Space: rigid, not Baire, not countable tightness. Does there exist a topological
space that is rigid, is not a Baire space, and does not have countable tightness? -/
def Curated100Frontier9344 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9345: Space: rigid, not cardinality at most $2^{\mathfrak{c}}$, not Fréchet–Urysohn. Does
there exist a topological space that is rigid, does not have cardinality at most
$2^{\mathfrak{c}}$, and is not Fréchet–Urysohn? -/
def Curated100Frontier9345 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9346: Space: rigid, not coherent, not locally path connected. Does there exist a
topological space that is rigid, is not coherent, and is not locally path connected? -/
def Curated100Frontier9346 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9347: Space: countable dense homogeneous, separable, not completely normal. Does there
exist a topological space that is countable dense homogeneous, is separable, and is not
completely normal? -/
def Curated100Frontier9347 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-9348: Space: rigid, not countable chain condition, not has a nontrivial convergent
sequence. Does there exist a topological space that is rigid, does not satisfy the countable
chain condition, and has no nontrivial convergent sequence? -/
def Curated100Frontier9348 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9349: Space: rigid, not countable tightness, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is rigid, does not have countable tightness, and does not
have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9349 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9350: Space: fixed-point property, limit point compact, not countably compact. Does there
exist a topological space that has the fixed-point property, is limit point compact, and is not
countably compact? -/
def Curated100Frontier9350 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-9351: Space: rigid, not $d$-space, not first countable. Does there exist a topological
space that is rigid, is not a $d$-space, and is not first countable? -/
def Curated100Frontier9351 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.DSpace X) ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9352: Space: locally arc connected, rigid, not Fréchet–Urysohn. Does there exist a
topological space that is locally arc connected, is rigid, and is not Fréchet–Urysohn? -/
def Curated100Frontier9352 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9353: Space: rigid, submetrizable, not Fréchet–Urysohn. Does there exist a topological
space that is rigid, is submetrizable, and is not Fréchet–Urysohn? -/
def Curated100Frontier9353 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9354: Space: homogeneous, totally disconnected, not functionally Hausdorff. Does there
exist a topological space that is homogeneous, is totally disconnected, and is not functionally
Hausdorff? -/
def Curated100Frontier9354 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-9355: Space: rigid, not has a nontrivial convergent sequence, not Lindelöf. Does there
exist a topological space that is rigid, has no nontrivial convergent sequence, and is not
Lindelöf? -/
def Curated100Frontier9355 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-9356: Space: ultraconnected, not has a nontrivial convergent sequence, not P-space. Does
there exist a topological space that is ultraconnected, has no nontrivial convergent sequence,
and is not a P-space? -/
def Curated100Frontier9356 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-9357: Space: ultraconnected, not has a nontrivial convergent sequence, not radial. Does
there exist a topological space that is ultraconnected, has no nontrivial convergent sequence,
and is not radial? -/
def Curated100Frontier9357 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9358: Space: ultraconnected, not has a nontrivial convergent sequence, not separable.
Does there exist a topological space that is ultraconnected, has no nontrivial convergent
sequence, and is not separable? -/
def Curated100Frontier9358 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9359: Space: rigid, semiregular, not normal. Does there exist a topological space that is
rigid, is semiregular, and is not normal? -/
def Curated100Frontier9359 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9360: Space: rigid, not radial, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is rigid, is not radial, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9360 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9361: Space: admits a topological group structure, cardinality less than $\mathfrak{c}$,
not Fréchet–Urysohn. Does there exist a topological space that admits a topological group
structure, has cardinality less than $\mathfrak{c}$, and is not Fréchet–Urysohn? -/
def Curated100Frontier9361 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9362: Space: admits a topological group structure, cardinality less than $\mathfrak{c}$,
not fully T₄. Does there exist a topological space that admits a topological group structure,
has cardinality less than $\mathfrak{c}$, and is not fully T₄? -/
def Curated100Frontier9362 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-9363: Space: admits a topological group structure, contractible, not perfectly normal.
Does there exist a topological space that admits a topological group structure, is contractible,
and is not perfectly normal? -/
def Curated100Frontier9363 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ContractibleSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-9364: Space: admits a topological group structure, countable, not first countable. Does
there exist a topological space that admits a topological group structure, is countable, and is
not first countable? -/
def Curated100Frontier9364 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Countable X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9365: Space: admits a topological group structure, extremally disconnected, not first
countable. Does there exist a topological space that admits a topological group structure, is
extremally disconnected, and is not first countable? -/
def Curated100Frontier9365 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9366: Space: admits a topological group structure, extremally disconnected, not perfectly
normal. Does there exist a topological space that admits a topological group structure, is
extremally disconnected, and is not perfectly normal? -/
def Curated100Frontier9366 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-9367: Space: admits a topological group structure, countably compact, not countable chain
condition. Does there exist a topological space that admits a topological group structure, is
countably compact, and does not satisfy the countable chain condition? -/
def Curated100Frontier9367 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    CountablyCompactSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9368: Space: admits a topological group structure, σ-compact, not countable chain
condition. Does there exist a topological space that admits a topological group structure, is
σ-compact, and does not satisfy the countable chain condition? -/
def Curated100Frontier9368 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SigmaCompactSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9369: Space: admits a topological group structure, σ-locally compact, not countable chain
condition. Does there exist a topological space that admits a topological group structure, is
σ-locally compact, and does not satisfy the countable chain condition? -/
def Curated100Frontier9369 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9370: Space: admits a topological group structure, radial, not countably paracompact.
Does there exist a topological space that admits a topological group structure, is radial, and
is not countably paracompact? -/
def Curated100Frontier9370 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.RadialSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9371: Space: Alexandrov, fixed-point property, not sober. Does there exist a topological
space that is Alexandrov, has the fixed-point property, and is not sober? -/
def Curated100Frontier9371 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9372: Space: anticompact, linearly orderable, not P-space. Does there exist a topological
space that is anticompact, is linearly orderable, and is not a P-space? -/
def Curated100Frontier9372 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-9373: Space: anticompact, zero-dimensional, not Baire. Does there exist a topological
space that is anticompact, is zero-dimensional, and is not a Baire space? -/
def Curated100Frontier9373 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9374: Space: arc connected, CW-complex, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is arc connected, is a CW-complex, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier9374 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.CWComplexSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-9375: Space: biconnected, locally relatively compact, not paracompact. Does there exist a
topological space that is biconnected, is locally relatively compact, and is not paracompact? -/
def Curated100Frontier9375 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-9376: Space: biconnected, Noetherian, not P-space. Does there exist a topological space
that is biconnected, is Noetherian, and is not a P-space? -/
def Curated100Frontier9376 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-9377: Space: biconnected, realcompact, not completely normal. Does there exist a
topological space that is biconnected, is realcompact, and is not completely normal? -/
def Curated100Frontier9377 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-9378: Space: biconnected, submetrizable, not metacompact. Does there exist a topological
space that is biconnected, is submetrizable, and is not metacompact? -/
def Curated100Frontier9378 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9379: Space: biconnected, submetrizable, not sequential. Does there exist a topological
space that is biconnected, is submetrizable, and is not sequential? -/
def Curated100Frontier9379 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9380: Space: cardinality equal to $\mathfrak{c}$, rigid, not Fréchet–Urysohn. Does there
exist a topological space that has cardinality equal to $\mathfrak{c}$, is rigid, and is not
Fréchet–Urysohn? -/
def Curated100Frontier9380 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9381: Space: cardinality less than $\mathfrak{c}$, locally relatively compact, not
paracompact. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
is locally relatively compact, and is not paracompact? -/
def Curated100Frontier9381 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-9382: Space: cardinality less than $\mathfrak{c}$, unique sequential limits, not
well-filtered. Does there exist a topological space that has cardinality less than
$\mathfrak{c}$, has unique sequential limits, and is not well-filtered? -/
def Curated100Frontier9382 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9383: Space: cardinality less than $\mathfrak{c}$, unique sequential limits, not
coherent. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
has unique sequential limits, and is not coherent? -/
def Curated100Frontier9383 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9384: Space: cardinality less than $\mathfrak{c}$, P-space, not Fréchet–Urysohn. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is a P-space, and
is not Fréchet–Urysohn? -/
def Curated100Frontier9384 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.PSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9385: Space: completely normal, rigid, not radial. Does there exist a topological space
that is completely normal, is rigid, and is not radial? -/
def Curated100Frontier9385 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9386: Space: completely regular, P-space, not radial. Does there exist a topological
space that is completely regular, is a P-space, and is not radial? -/
def Curated100Frontier9386 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9387: Space: completely regular, fixed-point property, not countably paracompact. Does
there exist a topological space that is completely regular, has the fixed-point property, and is
not countably paracompact? -/
def Curated100Frontier9387 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9388: Space: contains a copy of $\beta\mathbb{N}$, rigid, not weight at most
$\mathfrak{c}$. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$,
is rigid, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9388 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9389: Space: contractible, KC, not semiregular. Does there exist a topological space that
is contractible, is KC, and is not semiregular? -/
def Curated100Frontier9389 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9390: Space: contractible, KC square, not semiregular. Does there exist a topological
space that is contractible, has a KC square, and is not semiregular? -/
def Curated100Frontier9390 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9391: Space: contractible, unique sequential limits, not KC. Does there exist a
topological space that is contractible, has unique sequential limits, and is not KC? -/
def Curated100Frontier9391 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-9392: Space: core-compact, P-space, not sequential. Does there exist a topological space
that is core-compact, is a P-space, and is not sequential? -/
def Curated100Frontier9392 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9393: Space: countable dense homogeneous, separable, not sequential. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not sequential? -/
def Curated100Frontier9393 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9394: Space: countable dense homogeneous, separable, not radial. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not radial? -/
def Curated100Frontier9394 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9395: Space: countable tightness, P-space, not weakly locally compact. Does there exist a
topological space that has countable tightness, is a P-space, and is not weakly locally compact? -/
def Curated100Frontier9395 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-9396: Space: extremally disconnected, second countable, not locally connected. Does there
exist a topological space that is extremally disconnected, is second countable, and is not
locally connected? -/
def Curated100Frontier9396 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    SecondCountableTopology X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9397: Space: extremally disconnected, unique sequential limits, not totally path
disconnected. Does there exist a topological space that is extremally disconnected, has unique
sequential limits, and is not totally path disconnected? -/
def Curated100Frontier9397 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-9398: Space: fixed-point property, linearly orderable, not pseudocompact. Does there
exist a topological space that has the fixed-point property, is linearly orderable, and is not
pseudocompact? -/
def Curated100Frontier9398 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9399: Space: fixed-point property, not fully T₄, not torsion-free fundamental group. Does
there exist a topological space that has the fixed-point property, is not fully T₄, and does not
have a torsion-free fundamental group? -/
def Curated100Frontier9399 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.FullyT4Space X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9400: Space: fixed-point property, sequentially discrete, not KC square. Does there exist
a topological space that has the fixed-point property, is sequentially discrete, and does not
have a KC square? -/
def Curated100Frontier9400 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-9401: Space: fixed-point property, Urysohn, not regular. Does there exist a topological
space that has the fixed-point property, is Urysohn, and is not regular? -/
def Curated100Frontier9401 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T25Space X ∧
    ¬(RegularSpace X)

/-- TBE-OP-9402: Space: fixed-point property, ultraconnected, not sequentially compact. Does there
exist a topological space that has the fixed-point property, is ultraconnected, and is not
sequentially compact? -/
def Curated100Frontier9402 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-9403: Space: fixed-point property, ultraconnected, not σ-locally compact. Does there
exist a topological space that has the fixed-point property, is ultraconnected, and is not
σ-locally compact? -/
def Curated100Frontier9403 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-9404: Space: functionally Hausdorff, simply connected, not semiregular. Does there exist
a topological space that is functionally Hausdorff, is simply connected, and is not semiregular? -/
def Curated100Frontier9404 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9405: Space: has a countable dispersion set, ultraconnected, not σ-locally compact. Does
there exist a topological space that has a countable dispersion set, is ultraconnected, and is
not σ-locally compact? -/
def Curated100Frontier9405 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-9406: Space: has a dispersion point, submetrizable, not weight at most $\mathfrak{c}$.
Does there exist a topological space that has a dispersion point, is submetrizable, and does not
have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9406 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9407: Space: has a dispersion point, not has a nontrivial convergent sequence, not
strongly connected. Does there exist a topological space that has a dispersion point, has no
nontrivial convergent sequence, and is not strongly connected? -/
def Curated100Frontier9407 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-9408: Space: has a dispersion point, realcompact, not perfectly normal. Does there exist
a topological space that has a dispersion point, is realcompact, and is not perfectly normal? -/
def Curated100Frontier9408 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-9409: Space: has a dispersion point, σ-locally compact, not pseudocompact. Does there
exist a topological space that has a dispersion point, is σ-locally compact, and is not
pseudocompact? -/
def Curated100Frontier9409 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-9410: Space: has a dispersion point, submetrizable, not has a σ-locally finite base. Does
there exist a topological space that has a dispersion point, is submetrizable, and has no
σ-locally finite base? -/
def Curated100Frontier9410 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-9411: Space: hereditarily Lindelöf, rigid, not sequential. Does there exist a topological
space that is hereditarily Lindelöf, is rigid, and is not sequential? -/
def Curated100Frontier9411 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9412: Space: hereditarily Lindelöf, semiregular, not metacompact. Does there exist a
topological space that is hereditarily Lindelöf, is semiregular, and is not metacompact? -/
def Curated100Frontier9412 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-9413: Space: hereditarily Lindelöf, rigid, not radial. Does there exist a topological
space that is hereditarily Lindelöf, is rigid, and is not radial? -/
def Curated100Frontier9413 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9414: Space: hereditarily paracompact, rigid, not sequential. Does there exist a
topological space that is hereditarily paracompact, is rigid, and is not sequential? -/
def Curated100Frontier9414 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9415: Space: hereditarily paracompact, rigid, not radial. Does there exist a topological
space that is hereditarily paracompact, is rigid, and is not radial? -/
def Curated100Frontier9415 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9416: Space: homogeneous, totally disconnected, not Urysohn. Does there exist a
topological space that is homogeneous, is totally disconnected, and is not Urysohn? -/
def Curated100Frontier9416 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(T25Space X)

/-- TBE-OP-9417: Space: homogeneous, sequentially discrete, not KC square. Does there exist a
topological space that is homogeneous, is sequentially discrete, and does not have a KC square? -/
def Curated100Frontier9417 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-9418: Space: hyperconnected, KC square, not totally path disconnected. Does there exist a
topological space that is hyperconnected, has a KC square, and is not totally path disconnected? -/
def Curated100Frontier9418 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-9419: Space: KC, simply connected, not sober. Does there exist a topological space that
is KC, is simply connected, and is not sober? -/
def Curated100Frontier9419 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9420: Space: KC square, simply connected, not Hausdorff. Does there exist a topological
space that has a KC square, is simply connected, and is not Hausdorff? -/
def Curated100Frontier9420 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    SimplyConnectedSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-9421: Space: KC square, locally path connected, not locally arc connected. Does there
exist a topological space that has a KC square, is locally path connected, and is not locally
arc connected? -/
def Curated100Frontier9421 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    LocallyPathConnectedSpace X ∧
    ¬(TopologyByExample.LocallyArcConnectedSpace X)

/-- TBE-OP-9422: Space: linearly orderable, submetrizable, not paracompact. Does there exist a
topological space that is linearly orderable, is submetrizable, and is not paracompact? -/
def Curated100Frontier9422 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-9423: Space: linearly orderable, not paracompact, not second category. Does there exist a
topological space that is linearly orderable, is not paracompact, and is not of second category? -/
def Curated100Frontier9423 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(ParacompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-9424: Space: linearly orderable, not second category, not totally disconnected. Does
there exist a topological space that is linearly orderable, is not of second category, and is
not totally disconnected? -/
def Curated100Frontier9424 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(TotallyDisconnectedSpace X)

/-- TBE-OP-9425: Space: locally relatively compact, has a σ-locally finite base, not paracompact.
Does there exist a topological space that is locally relatively compact, has a σ-locally finite
base, and is not paracompact? -/
def Curated100Frontier9425 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-9426: Space: Noetherian, semiregular, not normal. Does there exist a topological space
that is Noetherian, is semiregular, and is not normal? -/
def Curated100Frontier9426 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-9427: Space: pseudocompact, submetrizable, not σ-compact. Does there exist a topological
space that is pseudocompact, is submetrizable, and is not σ-compact? -/
def Curated100Frontier9427 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-9428: Space: rigid, weight at most $\mathfrak{c}$, not sequential. Does there exist a
topological space that is rigid, has weight at most $\mathfrak{c}$, and is not sequential? -/
def Curated100Frontier9428 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9429: Space: fixed-point property, sequentially discrete, not anticompact. Does there
exist a topological space that has the fixed-point property, is sequentially discrete, and is
not anticompact? -/
def Curated100Frontier9429 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-9430: Space: perfectly normal, sequentially discrete, not anticompact. Does there exist a
topological space that is perfectly normal, is sequentially discrete, and is not anticompact? -/
def Curated100Frontier9430 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-9431: Space: KC, simply connected, not arc connected. Does there exist a topological
space that is KC, is simply connected, and is not arc connected? -/
def Curated100Frontier9431 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X)

/-- TBE-OP-9432: Space: fixed-point property, not aspherical, not fully T₄. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not fully T₄? -/
def Curated100Frontier9432 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-9433: Space: fixed-point property, not aspherical, not first countable. Does there exist
a topological space that has the fixed-point property, is not aspherical, and is not first
countable? -/
def Curated100Frontier9433 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-9434: Space: functionally Hausdorff, P-space, not Baire. Does there exist a topological
space that is functionally Hausdorff, is a P-space, and is not a Baire space? -/
def Curated100Frontier9434 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9435: Space: has a dispersion point, not Baire, not has a nontrivial convergent sequence.
Does there exist a topological space that has a dispersion point, is not a Baire space, and has
no nontrivial convergent sequence? -/
def Curated100Frontier9435 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-9436: Space: realcompact, sequentially discrete, not Baire. Does there exist a
topological space that is realcompact, is sequentially discrete, and is not a Baire space? -/
def Curated100Frontier9436 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9437: Space: sequentially compact, Hausdorff, not Baire. Does there exist a topological
space that is sequentially compact, is Hausdorff, and is not a Baire space? -/
def Curated100Frontier9437 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SeqCompactSpace X ∧
    T2Space X ∧
    ¬(BaireSpace X)

/-- TBE-OP-9438: Space: rigid, not cardinality at most $2^{\mathfrak{c}}$, not sequential. Does
there exist a topological space that is rigid, does not have cardinality at most
$2^{\mathfrak{c}}$, and is not sequential? -/
def Curated100Frontier9438 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9439: Space: fixed-point property, sequentially discrete, not cardinality less than
$\mathfrak{c}$. Does there exist a topological space that has the fixed-point property, is
sequentially discrete, and does not have cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier9439 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-9440: Space: first countable, rigid, not coherent. Does there exist a topological space
that is first countable, is rigid, and is not coherent? -/
def Curated100Frontier9440 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FirstCountableTopology X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9441: Space: locally connected, unique sequential limits, not coherent. Does there exist
a topological space that is locally connected, has unique sequential limits, and is not
coherent? -/
def Curated100Frontier9441 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9442: Space: rigid, not coherent, not sequential. Does there exist a topological space
that is rigid, is not coherent, and is not sequential? -/
def Curated100Frontier9442 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-9443: Space: semiregular, ultraconnected, not coherent. Does there exist a topological
space that is semiregular, is ultraconnected, and is not coherent? -/
def Curated100Frontier9443 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-9444: Space: rigid, not coherent, not hereditarily separable. Does there exist a
topological space that is rigid, is not coherent, and is not hereditarily separable? -/
def Curated100Frontier9444 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-9445: Space: rigid, not coherent, not locally connected. Does there exist a topological
space that is rigid, is not coherent, and is not locally connected? -/
def Curated100Frontier9445 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-9446: Space: countable dense homogeneous, hereditarily separable, not completely normal.
Does there exist a topological space that is countable dense homogeneous, is hereditarily
separable, and is not completely normal? -/
def Curated100Frontier9446 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-9447: Space: fixed-point property, functionally Hausdorff, not completely regular. Does
there exist a topological space that has the fixed-point property, is functionally Hausdorff,
and is not completely regular? -/
def Curated100Frontier9447 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-9448: Space: has a countable dispersion set, rigid, not countable chain condition. Does
there exist a topological space that has a countable dispersion set, is rigid, and does not
satisfy the countable chain condition? -/
def Curated100Frontier9448 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9449: Space: rigid, not countable tightness, not sober. Does there exist a topological
space that is rigid, does not have countable tightness, and is not sober? -/
def Curated100Frontier9449 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-9450: Space: fixed-point property, regular, not countably paracompact. Does there exist a
topological space that has the fixed-point property, is regular, and is not countably
paracompact? -/
def Curated100Frontier9450 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    RegularSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9451: Space: rigid, not $d$-space, not Fréchet–Urysohn. Does there exist a topological
space that is rigid, is not a $d$-space, and is not Fréchet–Urysohn? -/
def Curated100Frontier9451 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.DSpace X) ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-9452: Space: fixed-point property, not first countable, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not first
countable, and does not have a torsion-free fundamental group? -/
def Curated100Frontier9452 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(FirstCountableTopology X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9453: Space: rigid, not has a nontrivial convergent sequence, not separable. Does there
exist a topological space that is rigid, has no nontrivial convergent sequence, and is not
separable? -/
def Curated100Frontier9453 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9454: Space: rigid, not has a nontrivial convergent sequence, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is rigid, has no nontrivial convergent
sequence, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier9454 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-9455: Space: hereditarily separable, totally disconnected, not hereditarily Lindelöf.
Does there exist a topological space that is hereditarily separable, is totally disconnected,
and is not hereditarily Lindelöf? -/
def Curated100Frontier9455 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-9456: Space: P-space, sequential, not locally compact. Does there exist a topological
space that is a P-space, is sequential, and is not locally compact? -/
def Curated100Frontier9456 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    SequentialSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-9457: Space: P-space, sequential, not locally path connected. Does there exist a
topological space that is a P-space, is sequential, and is not locally path connected? -/
def Curated100Frontier9457 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    SequentialSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-9458: Space: rigid, weight at most $\mathfrak{c}$, not radial. Does there exist a
topological space that is rigid, has weight at most $\mathfrak{c}$, and is not radial? -/
def Curated100Frontier9458 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-9459: Space: rigid, not radial, not well-filtered. Does there exist a topological space
that is rigid, is not radial, and is not well-filtered? -/
def Curated100Frontier9459 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-9460: Space: simply connected, Urysohn, not semiregular. Does there exist a topological
space that is simply connected, is Urysohn, and is not semiregular? -/
def Curated100Frontier9460 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-9461: Space: has a countable dispersion set, not torsion-free fundamental group. Does
there exist a topological space that has a countable dispersion set and does not have a
torsion-free fundamental group? -/
def Curated100Frontier9461 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-9462: Space: has a countable dispersion set, not aspherical. Does there exist a
topological space that has a countable dispersion set and is not aspherical? -/
def Curated100Frontier9462 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-9463: Space: anticompact, biconnected, not countable chain condition. Does there exist a
topological space that is anticompact, is biconnected, and does not satisfy the countable chain
condition? -/
def Curated100Frontier9463 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.BiconnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9464: Space: anticompact, biconnected, not separable. Does there exist a topological
space that is anticompact, is biconnected, and is not separable? -/
def Curated100Frontier9464 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9465: Space: injectively path connected, has a countable dispersion set, not countable
tightness. Does there exist a topological space that is injectively path connected, has a countable
dispersion set, and does not have countable tightness? -/
def Curated100Frontier9465 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-9466: Space: arc connected, locally relatively compact, not countably paracompact. Does
there exist a topological space that is arc connected, is locally relatively compact, and is not
countably paracompact? -/
def Curated100Frontier9466 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-9467: Space: biconnected, sequentially discrete, not countable chain condition. Does
there exist a topological space that is biconnected, is sequentially discrete, and does not
satisfy the countable chain condition? -/
def Curated100Frontier9467 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-9468: Space: biconnected, sequentially discrete, not separable. Does there exist a
topological space that is biconnected, is sequentially discrete, and is not separable? -/
def Curated100Frontier9468 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-9469: Space: cardinality less than $\mathfrak{c}$, compact, not sequentially compact.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is compact,
and is not sequentially compact? -/
def Curated100Frontier9469 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    CompactSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-9470: Space: cardinality less than $\mathfrak{c}$, locally relatively compact, not
countably paracompact. Does there exist a topological space that has cardinality less than
$\mathfrak{c}$, is locally relatively compact, and is not countably paracompact? -/
def Curated100Frontier9470 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-! ### Follow-ups with arcs as embeddings -/

/-- TBE-OP-11166: Space: arc connected, has a countable dispersion set, not countable tightness
(with arcs). Does there exist a topological space that is arc connected, has a countable dispersion
set, and does not have countable tightness, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11166 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-11173: Space: contains a copy of $\beta\mathbb{N}$, hyperconnected, locally arc connected
(with arcs). Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
hyperconnected, and is locally arc connected, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11173 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    PreirreducibleSpace X ∧
    TopologyByExample.LocallyArcConnectedSpace X

/-- TBE-OP-11180: Space: arc connected, semiregular, not coherent (with arcs). Does there exist a
topological space that is arc connected, is semiregular, and is not coherent, where arcs are
embeddings of [0, 1]? -/
def Curated100Frontier11180 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

end TopologyByExample.OpenProblems.FrontierMined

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
# Curated-100 size ≤ 3 frontier problems (shard 02)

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

/-- TBE-OP-7215: Space: admits a topological group structure, biconnected, contains a copy of
$\beta\mathbb{N}$. Does there exist a topological space that admits a topological group
structure, is biconnected, and contains a copy of $\beta\mathbb{N}$? -/
def Curated100Frontier7215 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X

/-- TBE-OP-7216: Space: linearly orderable, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is linearly orderable, is rigid, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7216 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7217: Space: contains a copy of $\beta\mathbb{N}$, ultraconnected, not simply connected.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
ultraconnected, and is not simply connected? -/
def Curated100Frontier7217 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(SimplyConnectedSpace X)

/-- TBE-OP-7218: Space: rigid, not contains a copy of $\beta\mathbb{N}$, not Fréchet–Urysohn. Does
there exist a topological space that is rigid, does not contain a copy of $\beta\mathbb{N}$, and
is not Fréchet–Urysohn? -/
def Curated100Frontier7218 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-7219: Space: admits a topological group structure, biconnected, not countably
paracompact. Does there exist a topological space that admits a topological group structure, is
biconnected, and is not countably paracompact? -/
def Curated100Frontier7219 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7220: Space: countable dense homogeneous, separable, not fully normal. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not fully normal? -/
def Curated100Frontier7220 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-7221: Space: rigid, totally separated, not countable dense homogeneous. Does there exist
a topological space that is rigid, is totally separated, and is not countable dense homogeneous? -/
def Curated100Frontier7221 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-7222: Space: admits a topological group structure, biconnected, not metacompact. Does
there exist a topological space that admits a topological group structure, is biconnected, and
is not metacompact? -/
def Curated100Frontier7222 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7223: Space: rigid, unique sequential limits, not realcompact. Does there exist a
topological space that is rigid, has unique sequential limits, and is not realcompact? -/
def Curated100Frontier7223 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7224: Space: admits a topological group structure, Corson compact, not weight at most
$\mathfrak{c}$. Does there exist a topological space that admits a topological group structure,
is Corson compact, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7224 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.CorsonCompactSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7225: Space: biconnected, not fixed-point property, not second countable. Does there
exist a topological space that is biconnected, does not have the fixed-point property, and is
not second countable? -/
def Curated100Frontier7225 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7226: Space: countable dense homogeneous, separable, not perfectly normal. Does there
exist a topological space that is countable dense homogeneous, is separable, and is not
perfectly normal? -/
def Curated100Frontier7226 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7227: Space: admits a topological group structure, Corson compact, not countable chain
condition. Does there exist a topological space that admits a topological group structure, is
Corson compact, and does not satisfy the countable chain condition? -/
def Curated100Frontier7227 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.CorsonCompactSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7228: Space: rigid, submetrizable, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is rigid, is submetrizable, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier7228 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7229: Space: admits a topological group structure, biconnected, not completely normal.
Does there exist a topological space that admits a topological group structure, is biconnected,
and is not completely normal? -/
def Curated100Frontier7229 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7230: Space: cardinality equal to $\mathfrak{c}$, rigid, totally disconnected. Does there
exist a topological space that has cardinality equal to $\mathfrak{c}$, is rigid, and is totally
disconnected? -/
def Curated100Frontier7230 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X

/-- TBE-OP-7231: Space: functionally Hausdorff, rigid, not semiregular. Does there exist a
topological space that is functionally Hausdorff, is rigid, and is not semiregular? -/
def Curated100Frontier7231 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-7232: Space: admits a topological group structure, biconnected, not sequential. Does
there exist a topological space that admits a topological group structure, is biconnected, and
is not sequential? -/
def Curated100Frontier7232 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-7233: Space: biconnected, homogeneous, not locally connected. Does there exist a
topological space that is biconnected, is homogeneous, and is not locally connected? -/
def Curated100Frontier7233 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-7234: Space: completely regular, rigid, not normal. Does there exist a topological space
that is completely regular, is rigid, and is not normal? -/
def Curated100Frontier7234 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7235: Space: realcompact, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is realcompact, is rigid, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier7235 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7236: Space: Corson compact, rigid, not countable chain condition. Does there exist a
topological space that is Corson compact, is rigid, and does not satisfy the countable chain
condition? -/
def Curated100Frontier7236 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7237: Space: rigid, not compact, not countable tightness. Does there exist a topological
space that is rigid, is not compact, and does not have countable tightness? -/
def Curated100Frontier7237 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(CompactSpace X) ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7238: Space: rigid, submetrizable, not completely regular. Does there exist a topological
space that is rigid, is submetrizable, and is not completely regular? -/
def Curated100Frontier7238 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-7239: Space: admits a topological group structure, biconnected, not separable. Does there
exist a topological space that admits a topological group structure, is biconnected, and is not
separable? -/
def Curated100Frontier7239 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7240: Space: regular, rigid, not countably metacompact. Does there exist a topological
space that is regular, is rigid, and is not countably metacompact? -/
def Curated100Frontier7240 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7241: Space: rigid, Urysohn, not semiregular. Does there exist a topological space that
is rigid, is Urysohn, and is not semiregular? -/
def Curated100Frontier7241 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-7242: Space: sequentially discrete, not contains a copy of $\beta\mathbb{N}$, not KC
square. Does there exist a topological space that is sequentially discrete, does not contain a
copy of $\beta\mathbb{N}$, and does not have a KC square? -/
def Curated100Frontier7242 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-7243: Space: rigid, totally path disconnected, not completely normal. Does there exist a
topological space that is rigid, is totally path disconnected, and is not completely normal? -/
def Curated100Frontier7243 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7244: Space: rigid, sequentially discrete, not paracompact. Does there exist a
topological space that is rigid, is sequentially discrete, and is not paracompact? -/
def Curated100Frontier7244 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-7245: Space: completely regular, rigid, not countably paracompact. Does there exist a
topological space that is completely regular, is rigid, and is not countably paracompact? -/
def Curated100Frontier7245 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7246: Space: countable dense homogeneous, hereditarily separable, not fully normal. Does
there exist a topological space that is countable dense homogeneous, is hereditarily separable,
and is not fully normal? -/
def Curated100Frontier7246 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-7247: Space: has a dispersion point, sequentially discrete, not countably metacompact.
Does there exist a topological space that has a dispersion point, is sequentially discrete, and
is not countably metacompact? -/
def Curated100Frontier7247 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7248: Space: has a dispersion point, sequentially discrete, not countable chain
condition. Does there exist a topological space that has a dispersion point, is sequentially
discrete, and does not satisfy the countable chain condition? -/
def Curated100Frontier7248 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7249: Space: perfectly normal, rigid, not fully normal. Does there exist a topological
space that is perfectly normal, is rigid, and is not fully normal? -/
def Curated100Frontier7249 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-7250: Space: has a dispersion point, sequentially discrete, not pseudocompact. Does there
exist a topological space that has a dispersion point, is sequentially discrete, and is not
pseudocompact? -/
def Curated100Frontier7250 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-7251: Space: regular, rigid, not normal. Does there exist a topological space that is
regular, is rigid, and is not normal? -/
def Curated100Frontier7251 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7252: Space: has a dispersion point, sequentially discrete, not semiregular. Does there
exist a topological space that has a dispersion point, is sequentially discrete, and is not
semiregular? -/
def Curated100Frontier7252 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-7253: Space: has a dispersion point, sequentially discrete, not weakly locally compact.
Does there exist a topological space that has a dispersion point, is sequentially discrete, and
is not weakly locally compact? -/
def Curated100Frontier7253 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-7254: Space: has a dispersion point, sequentially discrete, not Lindelöf. Does there
exist a topological space that has a dispersion point, is sequentially discrete, and is not
Lindelöf? -/
def Curated100Frontier7254 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7255: Space: has a dispersion point, sequentially discrete, not second category. Does
there exist a topological space that has a dispersion point, is sequentially discrete, and is
not of second category? -/
def Curated100Frontier7255 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-7256: Space: realcompact, rigid, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is realcompact, is rigid, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier7256 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7257: Space: has a dispersion point, sequentially discrete, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has a dispersion point, is
sequentially discrete, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7257 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7258: Space: sequentially discrete, not contains a copy of $\beta\mathbb{N}$, not KC.
Does there exist a topological space that is sequentially discrete, does not contain a copy of
$\beta\mathbb{N}$, and is not KC? -/
def Curated100Frontier7258 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-7259: Space: realcompact, rigid, not fully normal. Does there exist a topological space
that is realcompact, is rigid, and is not fully normal? -/
def Curated100Frontier7259 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-7260: Space: rigid, not countable tightness, not countably compact. Does there exist a
topological space that is rigid, does not have countable tightness, and is not countably
compact? -/
def Curated100Frontier7260 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-7261: Space: functionally Hausdorff, rigid, not countably metacompact. Does there exist a
topological space that is functionally Hausdorff, is rigid, and is not countably metacompact? -/
def Curated100Frontier7261 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7262: Space: Corson compact, rigid, not perfectly normal. Does there exist a topological
space that is Corson compact, is rigid, and is not perfectly normal? -/
def Curated100Frontier7262 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7263: Space: regular, rigid, not countably paracompact. Does there exist a topological
space that is regular, is rigid, and is not countably paracompact? -/
def Curated100Frontier7263 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7264: Space: regular, rigid, not metacompact. Does there exist a topological space that
is regular, is rigid, and is not metacompact? -/
def Curated100Frontier7264 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7265: Space: countable dense homogeneous, second countable, not Hausdorff. Does there
exist a topological space that is countable dense homogeneous, is second countable, and is not
Hausdorff? -/
def Curated100Frontier7265 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    ¬(T2Space X)

/-- TBE-OP-7266: Space: has a dispersion point, sequentially discrete, not submetrizable. Does there
exist a topological space that has a dispersion point, is sequentially discrete, and is not
submetrizable? -/
def Curated100Frontier7266 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-7267: Space: has a dispersion point, sequentially discrete, not P-space. Does there exist
a topological space that has a dispersion point, is sequentially discrete, and is not a P-space? -/
def Curated100Frontier7267 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-7268: Space: has a dispersion point, sequentially discrete, not realcompact. Does there
exist a topological space that has a dispersion point, is sequentially discrete, and is not
realcompact? -/
def Curated100Frontier7268 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7269: Space: KC, rigid, not weight at most $\mathfrak{c}$. Does there exist a topological
space that is KC, is rigid, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7269 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7270: Space: perfectly normal, totally path disconnected, not realcompact. Does there
exist a topological space that is perfectly normal, is totally path disconnected, and is not
realcompact? -/
def Curated100Frontier7270 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7271: Space: rigid, sequentially discrete, not submetrizable. Does there exist a
topological space that is rigid, is sequentially discrete, and is not submetrizable? -/
def Curated100Frontier7271 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-7272: Space: rigid, sequentially discrete, not totally separated. Does there exist a
topological space that is rigid, is sequentially discrete, and is not totally separated? -/
def Curated100Frontier7272 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-7273: Space: regular, rigid, not completely normal. Does there exist a topological space
that is regular, is rigid, and is not completely normal? -/
def Curated100Frontier7273 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7274: Space: CW-complex, rigid, not has a σ-locally finite base. Does there exist a
topological space that is a CW-complex, is rigid, and has no σ-locally finite base? -/
def Curated100Frontier7274 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-7275: Space: KC square, rigid, not weight at most $\mathfrak{c}$. Does there exist a
topological space that has a KC square, is rigid, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier7275 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7276: Space: KC square, σ-locally compact, not paracompact. Does there exist a
topological space that has a KC square, is σ-locally compact, and is not paracompact? -/
def Curated100Frontier7276 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-7277: Space: rigid, T₁, not Hausdorff. Does there exist a topological space that is
rigid, is T₁, and is not Hausdorff? -/
def Curated100Frontier7277 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(T2Space X)

/-- TBE-OP-7278: Space: perfectly normal, totally disconnected, not realcompact. Does there exist a
topological space that is perfectly normal, is totally disconnected, and is not realcompact? -/
def Curated100Frontier7278 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7279: Space: contains a copy of $\beta\mathbb{N}$, rigid, Hausdorff. Does there exist a
topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is Hausdorff? -/
def Curated100Frontier7279 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    T2Space X

/-- TBE-OP-7280: Space: has a dispersion point, rigid, not σ-locally compact. Does there exist a
topological space that has a dispersion point, is rigid, and is not σ-locally compact? -/
def Curated100Frontier7280 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-7281: Space: linearly orderable, perfectly normal, not realcompact. Does there exist a
topological space that is linearly orderable, is perfectly normal, and is not realcompact? -/
def Curated100Frontier7281 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7282: Space: rigid, Hausdorff, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is rigid, is Hausdorff, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7282 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7283: Space: biconnected, completely metrizable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is biconnected, is completely
metrizable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7283 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7284: Space: fully T₄, sequentially discrete, not realcompact. Does there exist a
topological space that is fully T₄, is sequentially discrete, and is not realcompact? -/
def Curated100Frontier7284 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7285: Space: perfectly normal, scattered, not realcompact. Does there exist a topological
space that is perfectly normal, is scattered, and is not realcompact? -/
def Curated100Frontier7285 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7286: Space: perfectly normal, sequentially discrete, not realcompact. Does there exist a
topological space that is perfectly normal, is sequentially discrete, and is not realcompact? -/
def Curated100Frontier7286 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7287: Space: perfectly normal, totally separated, not realcompact. Does there exist a
topological space that is perfectly normal, is totally separated, and is not realcompact? -/
def Curated100Frontier7287 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7288: Space: rigid, Urysohn, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is rigid, is Urysohn, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7288 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7289: Space: perfectly normal, rigid, not Lindelöf. Does there exist a topological space
that is perfectly normal, is rigid, and is not Lindelöf? -/
def Curated100Frontier7289 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7290: Space: has a dispersion point, not countably metacompact, not fixed-point property.
Does there exist a topological space that has a dispersion point, is not countably metacompact,
and does not have the fixed-point property? -/
def Curated100Frontier7290 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7291: Space: perfectly normal, rigid, not hereditarily separable. Does there exist a
topological space that is perfectly normal, is rigid, and is not hereditarily separable? -/
def Curated100Frontier7291 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7292: Space: rigid, totally path disconnected, not regular. Does there exist a
topological space that is rigid, is totally path disconnected, and is not regular? -/
def Curated100Frontier7292 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-7293: Space: CW-complex, rigid, not σ-locally compact. Does there exist a topological
space that is a CW-complex, is rigid, and is not σ-locally compact? -/
def Curated100Frontier7293 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-7294: Space: rigid, unique sequential limits, not functionally Hausdorff. Does there
exist a topological space that is rigid, has unique sequential limits, and is not functionally
Hausdorff? -/
def Curated100Frontier7294 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-7295: Space: KC square, rigid, not regular. Does there exist a topological space that has
a KC square, is rigid, and is not regular? -/
def Curated100Frontier7295 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-7296: Space: has a dispersion point, not countable tightness, not fixed-point property.
Does there exist a topological space that has a dispersion point, does not have countable
tightness, and does not have the fixed-point property? -/
def Curated100Frontier7296 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7297: Space: KC square, rigid, not completely regular. Does there exist a topological
space that has a KC square, is rigid, and is not completely regular? -/
def Curated100Frontier7297 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-7298: Space: has a dispersion point, not countably paracompact, not fixed-point property.
Does there exist a topological space that has a dispersion point, is not countably paracompact,
and does not have the fixed-point property? -/
def Curated100Frontier7298 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7299: Space: biconnected, metrizable, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is biconnected, is metrizable, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7299 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7300: Space: rigid, totally path disconnected, not Hausdorff. Does there exist a
topological space that is rigid, is totally path disconnected, and is not Hausdorff? -/
def Curated100Frontier7300 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-7301: Space: rigid, totally path disconnected, not functionally Hausdorff. Does there
exist a topological space that is rigid, is totally path disconnected, and is not functionally
Hausdorff? -/
def Curated100Frontier7301 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-7302: Space: completely metrizable, fixed-point property, not Lindelöf. Does there exist
a topological space that is completely metrizable, has the fixed-point property, and is not
Lindelöf? -/
def Curated100Frontier7302 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7303: Space: rigid, has a σ-locally finite base, not second countable. Does there exist a
topological space that is rigid, has a σ-locally finite base, and is not second countable? -/
def Curated100Frontier7303 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7304: Space: countable tightness, sequentially discrete, not anticompact. Does there
exist a topological space that has countable tightness, is sequentially discrete, and is not
anticompact? -/
def Curated100Frontier7304 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-7305: Space: admits a topological group structure, locally compact, not paracompact. Does
there exist a topological space that admits a topological group structure, is locally compact,
and is not paracompact? -/
def Curated100Frontier7305 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    LocallyCompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-7306: Space: countable, sequentially discrete, not KC square. Does there exist a
topological space that is countable, is sequentially discrete, and does not have a KC square? -/
def Curated100Frontier7306 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-7307: Space: hereditarily paracompact, KC square, not normal. Does there exist a
topological space that is hereditarily paracompact, has a KC square, and is not normal? -/
def Curated100Frontier7307 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7308: Space: cardinality equal to $\mathfrak{c}$, sequentially discrete, not KC square.
Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, is
sequentially discrete, and does not have a KC square? -/
def Curated100Frontier7308 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-7309: Space: countable tightness, sequentially discrete, not KC square. Does there exist
a topological space that has countable tightness, is sequentially discrete, and does not have a
KC square? -/
def Curated100Frontier7309 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-7310: Space: fixed-point property, metrizable, not second countable. Does there exist a
topological space that has the fixed-point property, is metrizable, and is not second countable? -/
def Curated100Frontier7310 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7311: Space: contains a copy of $\beta\mathbb{N}$, ultraconnected, not weakly locally
compact. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
ultraconnected, and is not weakly locally compact? -/
def Curated100Frontier7311 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-7312: Space: countably compact, linearly orderable, not locally compact. Does there exist
a topological space that is countably compact, is linearly orderable, and is not locally
compact? -/
def Curated100Frontier7312 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-7313: Space: anticompact, has a dispersion point, not locally connected. Does there exist
a topological space that is anticompact, has a dispersion point, and is not locally connected? -/
def Curated100Frontier7313 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-7314: Space: rigid, not has a nontrivial convergent sequence, not scattered. Does there
exist a topological space that is rigid, has no nontrivial convergent sequence, and is not
scattered? -/
def Curated100Frontier7314 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.ScatteredSpace X)

/-- TBE-OP-7315: Space: rigid, zero-dimensional, not countable dense homogeneous. Does there exist a
topological space that is rigid, is zero-dimensional, and is not countable dense homogeneous? -/
def Curated100Frontier7315 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-7316: Space: locally arc connected, not has a nontrivial convergent sequence, not
realcompact. Does there exist a topological space that is locally arc connected, has no
nontrivial convergent sequence, and is not realcompact? -/
def Curated100Frontier7316 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7317: Space: fixed-point property, rigid, not Lindelöf. Does there exist a topological
space that has the fixed-point property, is rigid, and is not Lindelöf? -/
def Curated100Frontier7317 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7318: Space: linearly orderable, rigid, not realcompact. Does there exist a topological
space that is linearly orderable, is rigid, and is not realcompact? -/
def Curated100Frontier7318 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7319: Space: biconnected, sequentially discrete, not homogeneous. Does there exist a
topological space that is biconnected, is sequentially discrete, and is not homogeneous? -/
def Curated100Frontier7319 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.HomogeneousSpace X)

/-- TBE-OP-7320: Space: contains a copy of $\beta\mathbb{N}$, rigid, sequentially discrete. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is
sequentially discrete? -/
def Curated100Frontier7320 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-7321: Space: fixed-point property, ultraconnected, not simply connected. Does there exist
a topological space that has the fixed-point property, is ultraconnected, and is not simply
connected? -/
def Curated100Frontier7321 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(SimplyConnectedSpace X)

/-- TBE-OP-7322: Space: admits a topological group structure, biconnected, not countably
metacompact. Does there exist a topological space that admits a topological group structure, is
biconnected, and is not countably metacompact? -/
def Curated100Frontier7322 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7323: Space: second category, ultraconnected, not simply connected. Does there exist a
topological space that is of second category, is ultraconnected, and is not simply connected? -/
def Curated100Frontier7323 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬ IsMeagre (Set.univ : Set X) ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(SimplyConnectedSpace X)

/-- TBE-OP-7324: Space: cardinality equal to $\mathfrak{c}$, ultraconnected, not simply connected.
Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, is
ultraconnected, and is not simply connected? -/
def Curated100Frontier7324 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(SimplyConnectedSpace X)

/-- TBE-OP-7325: Space: ultraconnected, not arc connected, not simply connected. Does there exist a
topological space that is ultraconnected, is not arc connected, and is not simply connected? -/
def Curated100Frontier7325 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X) ∧
    ¬(SimplyConnectedSpace X)

/-- TBE-OP-7326: Space: ultraconnected, not countable dense homogeneous, not simply connected. Does
there exist a topological space that is ultraconnected, is not countable dense homogeneous, and
is not simply connected? -/
def Curated100Frontier7326 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(SimplyConnectedSpace X)

/-- TBE-OP-7327: Space: ultraconnected, not homogeneous, not simply connected. Does there exist a
topological space that is ultraconnected, is not homogeneous, and is not simply connected? -/
def Curated100Frontier7327 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HomogeneousSpace X) ∧
    ¬(SimplyConnectedSpace X)

/-- TBE-OP-7328: Space: ultraconnected, not simply connected, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is ultraconnected, is not simply connected, and does
not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7328 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(SimplyConnectedSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7329: Space: realcompact, rigid, not countably metacompact. Does there exist a
topological space that is realcompact, is rigid, and is not countably metacompact? -/
def Curated100Frontier7329 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7330: Space: CW-complex, rigid, not Fréchet–Urysohn. Does there exist a topological space
that is a CW-complex, is rigid, and is not Fréchet–Urysohn? -/
def Curated100Frontier7330 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-7331: Space: hereditarily separable, regular, not hereditarily Lindelöf. Does there exist
a topological space that is hereditarily separable, is regular, and is not hereditarily
Lindelöf? -/
def Curated100Frontier7331 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    RegularSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7332: Space: rigid, totally path disconnected, not perfectly normal. Does there exist a
topological space that is rigid, is totally path disconnected, and is not perfectly normal? -/
def Curated100Frontier7332 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7333: Space: rigid, submetrizable, not regular. Does there exist a topological space that
is rigid, is submetrizable, and is not regular? -/
def Curated100Frontier7333 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-7334: Space: admits a topological group structure, biconnected, not countable tightness.
Does there exist a topological space that admits a topological group structure, is biconnected,
and does not have countable tightness? -/
def Curated100Frontier7334 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7335: Space: countable, sequentially discrete, not well-filtered. Does there exist a
topological space that is countable, is sequentially discrete, and is not well-filtered? -/
def Curated100Frontier7335 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-7336: Space: $d$-space, rigid, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is a $d$-space, is rigid, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier7336 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7337: Space: biconnected, homogeneous, not hyperconnected. Does there exist a topological
space that is biconnected, is homogeneous, and is not hyperconnected? -/
def Curated100Frontier7337 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(PreirreducibleSpace X)

/-- TBE-OP-7338: Space: biconnected, homogeneous, not cardinality less than $\mathfrak{c}$. Does
there exist a topological space that is biconnected, is homogeneous, and does not have
cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier7338 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-7339: Space: countable dense homogeneous, hereditarily separable, not metrizable. Does
there exist a topological space that is countable dense homogeneous, is hereditarily separable,
and is not metrizable? -/
def Curated100Frontier7339 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-7340: Space: regular, rigid, not completely regular. Does there exist a topological space
that is regular, is rigid, and is not completely regular? -/
def Curated100Frontier7340 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-7341: Space: admits a topological group structure, biconnected, not weight at most
$\mathfrak{c}$. Does there exist a topological space that admits a topological group structure,
is biconnected, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7341 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7342: Space: contractible, perfectly normal, not metacompact. Does there exist a
topological space that is contractible, is perfectly normal, and is not metacompact? -/
def Curated100Frontier7342 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7343: Space: admits a topological group structure, biconnected, not radial. Does there
exist a topological space that admits a topological group structure, is biconnected, and is not
radial? -/
def Curated100Frontier7343 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-7344: Space: rigid, sequentially discrete, not countably paracompact. Does there exist a
topological space that is rigid, is sequentially discrete, and is not countably paracompact? -/
def Curated100Frontier7344 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7345: Space: completely metrizable, has a dispersion point, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is completely metrizable, has a
dispersion point, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7345 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7346: Space: linearly orderable, rigid, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is linearly orderable, is rigid, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier7346 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7347: Space: admits a topological group structure, biconnected, not Baire. Does there
exist a topological space that admits a topological group structure, is biconnected, and is not
a Baire space? -/
def Curated100Frontier7347 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-7348: Space: biconnected, homogeneous, not σ-compact. Does there exist a topological
space that is biconnected, is homogeneous, and is not σ-compact? -/
def Curated100Frontier7348 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-7349: Space: ultraconnected, not has a nontrivial convergent sequence, not second
countable. Does there exist a topological space that is ultraconnected, has no nontrivial
convergent sequence, and is not second countable? -/
def Curated100Frontier7349 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7350: Space: rigid, sequentially discrete, not metacompact. Does there exist a
topological space that is rigid, is sequentially discrete, and is not metacompact? -/
def Curated100Frontier7350 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7351: Space: rigid, sequentially discrete, not separable. Does there exist a topological
space that is rigid, is sequentially discrete, and is not separable? -/
def Curated100Frontier7351 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7352: Space: completely regular, hereditarily separable, not hereditarily Lindelöf. Does
there exist a topological space that is completely regular, is hereditarily separable, and is
not hereditarily Lindelöf? -/
def Curated100Frontier7352 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7353: Space: rigid, totally disconnected, not countable dense homogeneous. Does there
exist a topological space that is rigid, is totally disconnected, and is not countable dense
homogeneous? -/
def Curated100Frontier7353 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-7354: Space: hereditarily separable, regular, not hereditarily paracompact. Does there
exist a topological space that is hereditarily separable, is regular, and is not hereditarily
paracompact? -/
def Curated100Frontier7354 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    RegularSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7355: Space: admits a topological group structure, biconnected, not anticompact. Does
there exist a topological space that admits a topological group structure, is biconnected, and
is not anticompact? -/
def Curated100Frontier7355 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-7356: Space: rigid, well-filtered, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is rigid, is well-filtered, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier7356 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WellFilteredSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7357: Space: rigid, T₁, not weight at most $\mathfrak{c}$. Does there exist a topological
space that is rigid, is T₁, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7357 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7358: Space: rigid, totally path disconnected, not coherent. Does there exist a
topological space that is rigid, is totally path disconnected, and is not coherent? -/
def Curated100Frontier7358 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7359: Space: rigid, semiregular, not countable chain condition. Does there exist a
topological space that is rigid, is semiregular, and does not satisfy the countable chain
condition? -/
def Curated100Frontier7359 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7360: Space: Corson compact, rigid, not first countable. Does there exist a topological
space that is Corson compact, is rigid, and is not first countable? -/
def Curated100Frontier7360 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-7361: Space: linearly orderable, locally connected, not locally relatively compact. Does
there exist a topological space that is linearly orderable, is locally connected, and is not
locally relatively compact? -/
def Curated100Frontier7361 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    LocallyConnectedSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-7362: Space: countable dense homogeneous, hereditarily separable, not perfectly normal.
Does there exist a topological space that is countable dense homogeneous, is hereditarily
separable, and is not perfectly normal? -/
def Curated100Frontier7362 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7363: Space: KC, rigid, not realcompact. Does there exist a topological space that is KC,
is rigid, and is not realcompact? -/
def Curated100Frontier7363 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7364: Space: rigid, not Lindelöf, not separable. Does there exist a topological space
that is rigid, is not Lindelöf, and is not separable? -/
def Curated100Frontier7364 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7365: Space: completely regular, hereditarily separable, not hereditarily paracompact.
Does there exist a topological space that is completely regular, is hereditarily separable, and
is not hereditarily paracompact? -/
def Curated100Frontier7365 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7366: Space: countable dense homogeneous, second countable, not sober. Does there exist a
topological space that is countable dense homogeneous, is second countable, and is not sober? -/
def Curated100Frontier7366 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-7367: Space: has a dispersion point, metrizable, not weight at most $\mathfrak{c}$. Does
there exist a topological space that has a dispersion point, is metrizable, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier7367 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7368: Space: rigid, Hausdorff, not semiregular. Does there exist a topological space that
is rigid, is Hausdorff, and is not semiregular? -/
def Curated100Frontier7368 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-7369: Space: realcompact, rigid, not countable chain condition. Does there exist a
topological space that is realcompact, is rigid, and does not satisfy the countable chain
condition? -/
def Curated100Frontier7369 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7370: Space: rigid, sequentially discrete, not hereditarily separable. Does there exist a
topological space that is rigid, is sequentially discrete, and is not hereditarily separable? -/
def Curated100Frontier7370 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7371: Space: rigid, sober, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is rigid, is sober, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7371 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7372: Space: rigid, unique sequential limits, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is rigid, has unique sequential limits, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier7372 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7373: Space: rigid, not countable chain condition, not Lindelöf. Does there exist a
topological space that is rigid, does not satisfy the countable chain condition, and is not
Lindelöf? -/
def Curated100Frontier7373 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7374: Space: rigid, submetrizable, not normal. Does there exist a topological space that
is rigid, is submetrizable, and is not normal? -/
def Curated100Frontier7374 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7375: Space: biconnected, not first countable, not fixed-point property. Does there exist
a topological space that is biconnected, is not first countable, and does not have the
fixed-point property? -/
def Curated100Frontier7375 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(FirstCountableTopology X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7376: Space: cardinality equal to $\mathfrak{c}$, has a dispersion point, sequentially
discrete. Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, has
a dispersion point, and is sequentially discrete? -/
def Curated100Frontier7376 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-7377: Space: has a dispersion point, not fixed-point property, not pseudocompact. Does
there exist a topological space that has a dispersion point, does not have the fixed-point
property, and is not pseudocompact? -/
def Curated100Frontier7377 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-7378: Space: rigid, not countable tightness, not σ-locally compact. Does there exist a
topological space that is rigid, does not have countable tightness, and is not σ-locally
compact? -/
def Curated100Frontier7378 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-7379: Space: contains a copy of $\beta\mathbb{N}$, locally compact, rigid. Does there
exist a topological space that contains a copy of $\beta\mathbb{N}$, is locally compact, and is
rigid? -/
def Curated100Frontier7379 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    LocallyCompactSpace X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-7380: Space: has a dispersion point, sequentially discrete, not hereditarily separable.
Does there exist a topological space that has a dispersion point, is sequentially discrete, and
is not hereditarily separable? -/
def Curated100Frontier7380 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7381: Space: rigid, sequentially discrete, not anticompact. Does there exist a
topological space that is rigid, is sequentially discrete, and is not anticompact? -/
def Curated100Frontier7381 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-7382: Space: rigid, sequentially discrete, not countably compact. Does there exist a
topological space that is rigid, is sequentially discrete, and is not countably compact? -/
def Curated100Frontier7382 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-7383: Space: biconnected, rigid, not σ-locally compact. Does there exist a topological
space that is biconnected, is rigid, and is not σ-locally compact? -/
def Curated100Frontier7383 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-7384: Space: has a dispersion point, sequentially discrete, not hereditarily paracompact.
Does there exist a topological space that has a dispersion point, is sequentially discrete, and
is not hereditarily paracompact? -/
def Curated100Frontier7384 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7385: Space: pseudocompact, submetrizable, not σ-locally compact. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not σ-locally compact? -/
def Curated100Frontier7385 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-7386: Space: semiregular, weakly locally compact, not countably metacompact. Does there
exist a topological space that is semiregular, is weakly locally compact, and is not countably
metacompact? -/
def Curated100Frontier7386 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7387: Space: rigid, sequentially discrete, not hereditarily paracompact. Does there exist
a topological space that is rigid, is sequentially discrete, and is not hereditarily
paracompact? -/
def Curated100Frontier7387 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7388: Space: rigid, sequentially discrete, not P-space. Does there exist a topological
space that is rigid, is sequentially discrete, and is not a P-space? -/
def Curated100Frontier7388 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-7389: Space: locally compact, submetrizable, not realcompact. Does there exist a
topological space that is locally compact, is submetrizable, and is not realcompact? -/
def Curated100Frontier7389 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7390: Space: rigid, sequentially discrete, not hyperconnected. Does there exist a
topological space that is rigid, is sequentially discrete, and is not hyperconnected? -/
def Curated100Frontier7390 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(PreirreducibleSpace X)

/-- TBE-OP-7391: Space: contractible, linearly orderable, not locally compact. Does there exist a
topological space that is contractible, is linearly orderable, and is not locally compact? -/
def Curated100Frontier7391 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-7392: Space: rigid, Urysohn, not countably metacompact. Does there exist a topological
space that is rigid, is Urysohn, and is not countably metacompact? -/
def Curated100Frontier7392 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7393: Space: countable dense homogeneous, separable, not functionally Hausdorff. Does
there exist a topological space that is countable dense homogeneous, is separable, and is not
functionally Hausdorff? -/
def Curated100Frontier7393 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-7394: Space: rigid, not countable tightness, not σ-compact. Does there exist a
topological space that is rigid, does not have countable tightness, and is not σ-compact? -/
def Curated100Frontier7394 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-7395: Space: rigid, not countable tightness, not weakly locally compact. Does there exist
a topological space that is rigid, does not have countable tightness, and is not weakly locally
compact? -/
def Curated100Frontier7395 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-7396: Space: has a dispersion point, rigid, not countable tightness. Does there exist a
topological space that has a dispersion point, is rigid, and does not have countable tightness? -/
def Curated100Frontier7396 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7397: Space: rigid, not countable tightness, not limit point compact. Does there exist a
topological space that is rigid, does not have countable tightness, and is not limit point
compact? -/
def Curated100Frontier7397 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-7398: Space: connected, linearly orderable, not locally compact. Does there exist a
topological space that is connected, is linearly orderable, and is not locally compact? -/
def Curated100Frontier7398 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreconnectedSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-7399: Space: completely regular, rigid, not completely normal. Does there exist a
topological space that is completely regular, is rigid, and is not completely normal? -/
def Curated100Frontier7399 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7400: Space: rigid, not countable tightness, not pseudocompact. Does there exist a
topological space that is rigid, does not have countable tightness, and is not pseudocompact? -/
def Curated100Frontier7400 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-7401: Space: countable dense homogeneous, separable, not Urysohn. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not Urysohn? -/
def Curated100Frontier7401 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(T25Space X)

/-- TBE-OP-7402: Space: has a dispersion point, not countable, not fixed-point property. Does there
exist a topological space that has a dispersion point, is not countable, and does not have the
fixed-point property? -/
def Curated100Frontier7402 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(Countable X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7403: Space: rigid, Hausdorff, not countably metacompact. Does there exist a topological
space that is rigid, is Hausdorff, and is not countably metacompact? -/
def Curated100Frontier7403 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7404: Space: has a dispersion point, not fixed-point property, not second countable. Does
there exist a topological space that has a dispersion point, does not have the fixed-point
property, and is not second countable? -/
def Curated100Frontier7404 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7405: Space: locally arc connected, not has a nontrivial convergent sequence, not
perfectly normal. Does there exist a topological space that is locally arc connected, has no
nontrivial convergent sequence, and is not perfectly normal? -/
def Curated100Frontier7405 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7406: Space: countable dense homogeneous, separable, not Hausdorff. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not Hausdorff? -/
def Curated100Frontier7406 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-7407: Space: functionally Hausdorff, rigid, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is functionally Hausdorff, is rigid, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier7407 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7408: Space: rigid, totally path disconnected, not KC. Does there exist a topological
space that is rigid, is totally path disconnected, and is not KC? -/
def Curated100Frontier7408 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-7409: Space: anticompact, ultraconnected, not σ-locally compact. Does there exist a
topological space that is anticompact, is ultraconnected, and is not σ-locally compact? -/
def Curated100Frontier7409 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-7410: Space: functionally Hausdorff, rigid, not metacompact. Does there exist a
topological space that is functionally Hausdorff, is rigid, and is not metacompact? -/
def Curated100Frontier7410 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7411: Space: linearly orderable, simply connected, not weakly locally compact. Does there
exist a topological space that is linearly orderable, is simply connected, and is not weakly
locally compact? -/
def Curated100Frontier7411 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    SimplyConnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-7412: Space: linearly orderable, rigid, not countable. Does there exist a topological
space that is linearly orderable, is rigid, and is not countable? -/
def Curated100Frontier7412 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Countable X)

/-- TBE-OP-7413: Space: functionally Hausdorff, rigid, not countably paracompact. Does there exist a
topological space that is functionally Hausdorff, is rigid, and is not countably paracompact? -/
def Curated100Frontier7413 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7414: Space: has a dispersion point, rigid, not hereditarily Lindelöf. Does there exist a
topological space that has a dispersion point, is rigid, and is not hereditarily Lindelöf? -/
def Curated100Frontier7414 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7415: Space: has a dispersion point, not compact, not fixed-point property. Does there
exist a topological space that has a dispersion point, is not compact, and does not have the
fixed-point property? -/
def Curated100Frontier7415 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(CompactSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7416: Space: rigid, totally path disconnected, not KC square. Does there exist a
topological space that is rigid, is totally path disconnected, and does not have a KC square? -/
def Curated100Frontier7416 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-7417: Space: contains a copy of $\beta\mathbb{N}$, KC square, rigid. Does there exist a
topological space that contains a copy of $\beta\mathbb{N}$, has a KC square, and is rigid? -/
def Curated100Frontier7417 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-7418: Space: countable dense homogeneous, hereditarily separable, not unique sequential
limits. Does there exist a topological space that is countable dense homogeneous, is
hereditarily separable, and does not have unique sequential limits? -/
def Curated100Frontier7418 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.UniqueSequentialLimitsSpace X)

/-- TBE-OP-7419: Space: has a dispersion point, rigid, not Lindelöf. Does there exist a topological
space that has a dispersion point, is rigid, and is not Lindelöf? -/
def Curated100Frontier7419 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7420: Space: has a dispersion point, not fixed-point property, not Lindelöf. Does there
exist a topological space that has a dispersion point, does not have the fixed-point property,
and is not Lindelöf? -/
def Curated100Frontier7420 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7421: Space: has a dispersion point, not fixed-point property, not weakly locally
compact. Does there exist a topological space that has a dispersion point, does not have the
fixed-point property, and is not weakly locally compact? -/
def Curated100Frontier7421 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-7422: Space: Corson compact, homogeneous, not perfectly normal. Does there exist a
topological space that is Corson compact, is homogeneous, and is not perfectly normal? -/
def Curated100Frontier7422 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7423: Space: countable dense homogeneous, hereditarily separable, not KC. Does there
exist a topological space that is countable dense homogeneous, is hereditarily separable, and is
not KC? -/
def Curated100Frontier7423 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-7424: Space: fixed-point property, has a σ-locally finite base, not Lindelöf. Does there
exist a topological space that has the fixed-point property, has a σ-locally finite base, and is
not Lindelöf? -/
def Curated100Frontier7424 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7425: Space: has a dispersion point, rigid, not weakly locally compact. Does there exist
a topological space that has a dispersion point, is rigid, and is not weakly locally compact? -/
def Curated100Frontier7425 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-7426: Space: locally compact, rigid, not countable tightness. Does there exist a
topological space that is locally compact, is rigid, and does not have countable tightness? -/
def Curated100Frontier7426 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7427: Space: has a dispersion point, rigid, not countably metacompact. Does there exist a
topological space that has a dispersion point, is rigid, and is not countably metacompact? -/
def Curated100Frontier7427 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7428: Space: KC, weakly locally compact, not countably metacompact. Does there exist a
topological space that is KC, is weakly locally compact, and is not countably metacompact? -/
def Curated100Frontier7428 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7429: Space: locally compact, unique sequential limits, not countably metacompact. Does
there exist a topological space that is locally compact, has unique sequential limits, and is
not countably metacompact? -/
def Curated100Frontier7429 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7430: Space: rigid, Urysohn, not countably paracompact. Does there exist a topological
space that is rigid, is Urysohn, and is not countably paracompact? -/
def Curated100Frontier7430 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7431: Space: rigid, Urysohn, not metacompact. Does there exist a topological space that
is rigid, is Urysohn, and is not metacompact? -/
def Curated100Frontier7431 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7432: Space: cardinality less than $\mathfrak{c}$, sequentially discrete, not coherent.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is
sequentially discrete, and is not coherent? -/
def Curated100Frontier7432 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7433: Space: rigid, totally path disconnected, not Urysohn. Does there exist a
topological space that is rigid, is totally path disconnected, and is not Urysohn? -/
def Curated100Frontier7433 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(T25Space X)

/-- TBE-OP-7434: Space: rigid, submetrizable, not separable. Does there exist a topological space
that is rigid, is submetrizable, and is not separable? -/
def Curated100Frontier7434 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7435: Space: KC square, weakly locally compact, not countably metacompact. Does there
exist a topological space that has a KC square, is weakly locally compact, and is not countably
metacompact? -/
def Curated100Frontier7435 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7436: Space: KC, rigid, not regular. Does there exist a topological space that is KC, is
rigid, and is not regular? -/
def Curated100Frontier7436 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-7437: Space: rigid, unique sequential limits, not Urysohn. Does there exist a topological
space that is rigid, has unique sequential limits, and is not Urysohn? -/
def Curated100Frontier7437 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(T25Space X)

/-- TBE-OP-7438: Space: has a dispersion point, not fixed-point property, not sequential. Does there
exist a topological space that has a dispersion point, does not have the fixed-point property,
and is not sequential? -/
def Curated100Frontier7438 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-7439: Space: linearly orderable, sequentially discrete, not paracompact. Does there exist
a topological space that is linearly orderable, is sequentially discrete, and is not
paracompact? -/
def Curated100Frontier7439 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-7440: Space: perfectly normal, σ-locally compact, not separable. Does there exist a
topological space that is perfectly normal, is σ-locally compact, and is not separable? -/
def Curated100Frontier7440 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7441: Space: countable chain condition, perfectly normal, not metacompact. Does there
exist a topological space that satisfies the countable chain condition, is perfectly normal, and
is not metacompact? -/
def Curated100Frontier7441 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7442: Space: contains a copy of $\beta\mathbb{N}$, hyperconnected, not locally path
connected. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
hyperconnected, and is not locally path connected? -/
def Curated100Frontier7442 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    PreirreducibleSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-7443: Space: cardinality equal to $\mathfrak{c}$, sequentially discrete, not coherent.
Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, is
sequentially discrete, and is not coherent? -/
def Curated100Frontier7443 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7444: Space: cardinality less than $\mathfrak{c}$, sequentially discrete, not
anticompact. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
is sequentially discrete, and is not anticompact? -/
def Curated100Frontier7444 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-7445: Space: countable tightness, sequentially discrete, not coherent. Does there exist a
topological space that has countable tightness, is sequentially discrete, and is not coherent? -/
def Curated100Frontier7445 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7446: Space: cardinality equal to $\mathfrak{c}$, sequentially discrete, not KC. Does
there exist a topological space that has cardinality equal to $\mathfrak{c}$, is sequentially
discrete, and is not KC? -/
def Curated100Frontier7446 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-7447: Space: countable tightness, sequentially discrete, not KC. Does there exist a
topological space that has countable tightness, is sequentially discrete, and is not KC? -/
def Curated100Frontier7447 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-7448: Space: hereditarily paracompact, sequentially discrete, not Hausdorff. Does there
exist a topological space that is hereditarily paracompact, is sequentially discrete, and is not
Hausdorff? -/
def Curated100Frontier7448 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-7449: Space: cardinality less than $\mathfrak{c}$, sequentially discrete, not KC. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is sequentially
discrete, and is not KC? -/
def Curated100Frontier7449 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-7450: Space: countable, sequentially discrete, not anticompact. Does there exist a
topological space that is countable, is sequentially discrete, and is not anticompact? -/
def Curated100Frontier7450 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-7451: Space: anticompact, ultraconnected, not countable. Does there exist a topological
space that is anticompact, is ultraconnected, and is not countable? -/
def Curated100Frontier7451 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(Countable X)

/-- TBE-OP-7452: Space: locally arc connected, zero-dimensional, not has a σ-locally finite base.
Does there exist a topological space that is locally arc connected, is zero-dimensional, and has
no σ-locally finite base? -/
def Curated100Frontier7452 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-7453: Space: locally arc connected, zero-dimensional, not extremally disconnected. Does
there exist a topological space that is locally arc connected, is zero-dimensional, and is not
extremally disconnected? -/
def Curated100Frontier7453 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(ExtremallyDisconnected X)

/-- TBE-OP-7454: Space: rigid, semiregular, not Lindelöf. Does there exist a topological space that
is rigid, is semiregular, and is not Lindelöf? -/
def Curated100Frontier7454 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7455: Space: rigid, submetrizable, not semiregular. Does there exist a topological space
that is rigid, is submetrizable, and is not semiregular? -/
def Curated100Frontier7455 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-7456: Space: rigid, sequentially discrete, not semiregular. Does there exist a
topological space that is rigid, is sequentially discrete, and is not semiregular? -/
def Curated100Frontier7456 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-7457: Space: admits a topological group structure, biconnected, not normal. Does there
exist a topological space that admits a topological group structure, is biconnected, and is not
normal? -/
def Curated100Frontier7457 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7458: Space: biconnected, homogeneous, not countable. Does there exist a topological
space that is biconnected, is homogeneous, and is not countable? -/
def Curated100Frontier7458 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(Countable X)

/-- TBE-OP-7459: Space: fixed-point property, rigid, not countable tightness. Does there exist a
topological space that has the fixed-point property, is rigid, and does not have countable
tightness? -/
def Curated100Frontier7459 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7460: Space: admits a topological group structure, Corson compact, not cardinality at
most $2^{\mathfrak{c}}$. Does there exist a topological space that admits a topological group
structure, is Corson compact, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7460 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.CorsonCompactSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7461: Space: CW-complex, rigid, not Baire. Does there exist a topological space that is a
CW-complex, is rigid, and is not a Baire space? -/
def Curated100Frontier7461 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-7462: Space: rigid, sequentially discrete, not countable chain condition. Does there
exist a topological space that is rigid, is sequentially discrete, and does not satisfy the
countable chain condition? -/
def Curated100Frontier7462 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7463: Space: rigid, sequentially discrete, not countably metacompact. Does there exist a
topological space that is rigid, is sequentially discrete, and is not countably metacompact? -/
def Curated100Frontier7463 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7464: Space: fixed-point property, rigid, not countable chain condition. Does there exist
a topological space that has the fixed-point property, is rigid, and does not satisfy the
countable chain condition? -/
def Curated100Frontier7464 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7465: Space: regular, rigid, not functionally Hausdorff. Does there exist a topological
space that is regular, is rigid, and is not functionally Hausdorff? -/
def Curated100Frontier7465 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-7466: Space: hereditarily separable, semiregular, not hereditarily Lindelöf. Does there
exist a topological space that is hereditarily separable, is semiregular, and is not
hereditarily Lindelöf? -/
def Curated100Frontier7466 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7467: Space: hereditarily paracompact, KC, not realcompact. Does there exist a
topological space that is hereditarily paracompact, is KC, and is not realcompact? -/
def Curated100Frontier7467 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7468: Space: realcompact, rigid, not normal. Does there exist a topological space that is
realcompact, is rigid, and is not normal? -/
def Curated100Frontier7468 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7469: Space: fixed-point property, rigid, not weight at most $\mathfrak{c}$. Does there
exist a topological space that has the fixed-point property, is rigid, and does not have weight
at most $\mathfrak{c}$? -/
def Curated100Frontier7469 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7470: Space: admits a topological group structure, biconnected, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that admits a topological group
structure, is biconnected, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7470 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7471: Space: admits a topological group structure, biconnected, not countable chain
condition. Does there exist a topological space that admits a topological group structure, is
biconnected, and does not satisfy the countable chain condition? -/
def Curated100Frontier7471 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7472: Space: hereditarily paracompact, KC square, not realcompact. Does there exist a
topological space that is hereditarily paracompact, has a KC square, and is not realcompact? -/
def Curated100Frontier7472 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7473: Space: realcompact, rigid, not countably paracompact. Does there exist a
topological space that is realcompact, is rigid, and is not countably paracompact? -/
def Curated100Frontier7473 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7474: Space: realcompact, rigid, not metacompact. Does there exist a topological space
that is realcompact, is rigid, and is not metacompact? -/
def Curated100Frontier7474 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7475: Space: rigid, sequentially discrete, not countable tightness. Does there exist a
topological space that is rigid, is sequentially discrete, and does not have countable
tightness? -/
def Curated100Frontier7475 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7476: Space: countable dense homogeneous, second countable, not T₁. Does there exist a
topological space that is countable dense homogeneous, is second countable, and is not T₁? -/
def Curated100Frontier7476 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    ¬(T1Space X)

/-- TBE-OP-7477: Space: completely regular, submetrizable, not realcompact. Does there exist a
topological space that is completely regular, is submetrizable, and is not realcompact? -/
def Curated100Frontier7477 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7478: Space: countable tightness, P-space, not first countable. Does there exist a
topological space that has countable tightness, is a P-space, and is not first countable? -/
def Curated100Frontier7478 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-7479: Space: rigid, sequentially discrete, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is rigid, is sequentially discrete, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier7479 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7480: Space: rigid, unique sequential limits, not coherent. Does there exist a
topological space that is rigid, has unique sequential limits, and is not coherent? -/
def Curated100Frontier7480 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7481: Space: rigid, Urysohn, not functionally Hausdorff. Does there exist a topological
space that is rigid, is Urysohn, and is not functionally Hausdorff? -/
def Curated100Frontier7481 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-7482: Space: rigid, not contains a copy of $\beta\mathbb{N}$, not sequential. Does there
exist a topological space that is rigid, does not contain a copy of $\beta\mathbb{N}$, and is
not sequential? -/
def Curated100Frontier7482 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-7483: Space: biconnected, not fixed-point property, not has a σ-locally finite base. Does
there exist a topological space that is biconnected, does not have the fixed-point property, and
has no σ-locally finite base? -/
def Curated100Frontier7483 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-7484: Space: hereditarily separable, semiregular, not Lindelöf. Does there exist a
topological space that is hereditarily separable, is semiregular, and is not Lindelöf? -/
def Curated100Frontier7484 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7485: Space: normal, submetrizable, not realcompact. Does there exist a topological space
that is normal, is submetrizable, and is not realcompact? -/
def Curated100Frontier7485 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7486: Space: rigid, not countable, not has a nontrivial convergent sequence. Does there
exist a topological space that is rigid, is not countable, and has no nontrivial convergent
sequence? -/
def Curated100Frontier7486 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Countable X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-7487: Space: rigid, sequentially discrete, not hereditarily Lindelöf. Does there exist a
topological space that is rigid, is sequentially discrete, and is not hereditarily Lindelöf? -/
def Curated100Frontier7487 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7488: Space: completely normal, submetrizable, not realcompact. Does there exist a
topological space that is completely normal, is submetrizable, and is not realcompact? -/
def Curated100Frontier7488 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7489: Space: has a dispersion point, sequentially discrete, not hereditarily Lindelöf.
Does there exist a topological space that has a dispersion point, is sequentially discrete, and
is not hereditarily Lindelöf? -/
def Curated100Frontier7489 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7490: Space: biconnected, Noetherian, not anticompact. Does there exist a topological
space that is biconnected, is Noetherian, and is not anticompact? -/
def Curated100Frontier7490 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-7491: Space: rigid, sequentially discrete, not cardinality less than $\mathfrak{c}$. Does
there exist a topological space that is rigid, is sequentially discrete, and does not have
cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier7491 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-7492: Space: rigid, Hausdorff, not functionally Hausdorff. Does there exist a topological
space that is rigid, is Hausdorff, and is not functionally Hausdorff? -/
def Curated100Frontier7492 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-7493: Space: admits a topological group structure, sequentially compact, not hereditarily
Lindelöf. Does there exist a topological space that admits a topological group structure, is
sequentially compact, and is not hereditarily Lindelöf? -/
def Curated100Frontier7493 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SeqCompactSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7494: Space: rigid, sequentially discrete, not σ-locally compact. Does there exist a
topological space that is rigid, is sequentially discrete, and is not σ-locally compact? -/
def Curated100Frontier7494 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-7495: Space: rigid, sequentially discrete, not totally disconnected. Does there exist a
topological space that is rigid, is sequentially discrete, and is not totally disconnected? -/
def Curated100Frontier7495 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TotallyDisconnectedSpace X)

/-- TBE-OP-7496: Space: KC square, rigid, not realcompact. Does there exist a topological space that
has a KC square, is rigid, and is not realcompact? -/
def Curated100Frontier7496 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7497: Space: contractible, linearly orderable, not sequential. Does there exist a
topological space that is contractible, is linearly orderable, and is not sequential? -/
def Curated100Frontier7497 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-7498: Space: KC square, rigid, not Urysohn. Does there exist a topological space that has
a KC square, is rigid, and is not Urysohn? -/
def Curated100Frontier7498 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(T25Space X)

/-- TBE-OP-7499: Space: has a dispersion point, rigid, not countable chain condition. Does there
exist a topological space that has a dispersion point, is rigid, and does not satisfy the
countable chain condition? -/
def Curated100Frontier7499 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7500: Space: anticompact, linearly orderable, not realcompact. Does there exist a
topological space that is anticompact, is linearly orderable, and is not realcompact? -/
def Curated100Frontier7500 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7501: Space: biconnected, not fixed-point property, not hereditarily Lindelöf. Does there
exist a topological space that is biconnected, does not have the fixed-point property, and is
not hereditarily Lindelöf? -/
def Curated100Frontier7501 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7502: Space: biconnected, not fixed-point property, not sequentially compact. Does there
exist a topological space that is biconnected, does not have the fixed-point property, and is
not sequentially compact? -/
def Curated100Frontier7502 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-7503: Space: linearly orderable, submetrizable, not realcompact. Does there exist a
topological space that is linearly orderable, is submetrizable, and is not realcompact? -/
def Curated100Frontier7503 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7504: Space: linearly orderable, simply connected, not Baire. Does there exist a
topological space that is linearly orderable, is simply connected, and is not a Baire space? -/
def Curated100Frontier7504 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    SimplyConnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-7505: Space: admits a topological group structure, submetrizable, not realcompact. Does
there exist a topological space that admits a topological group structure, is submetrizable, and
is not realcompact? -/
def Curated100Frontier7505 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7506: Space: admits a topological group structure, totally separated, not realcompact.
Does there exist a topological space that admits a topological group structure, is totally
separated, and is not realcompact? -/
def Curated100Frontier7506 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7507: Space: biconnected, submetrizable, not countable chain condition. Does there exist
a topological space that is biconnected, is submetrizable, and does not satisfy the countable
chain condition? -/
def Curated100Frontier7507 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7508: Space: extremally disconnected, linearly orderable, not realcompact. Does there
exist a topological space that is extremally disconnected, is linearly orderable, and is not
realcompact? -/
def Curated100Frontier7508 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7509: Space: linearly orderable, P-space, not realcompact. Does there exist a topological
space that is linearly orderable, is a P-space, and is not realcompact? -/
def Curated100Frontier7509 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7510: Space: rigid, T₁, not metacompact. Does there exist a topological space that is
rigid, is T₁, and is not metacompact? -/
def Curated100Frontier7510 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7511: Space: KC square, rigid, not semiregular. Does there exist a topological space that
has a KC square, is rigid, and is not semiregular? -/
def Curated100Frontier7511 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-7512: Space: unique sequential limits, weakly locally compact, not countably metacompact.
Does there exist a topological space that has unique sequential limits, is weakly locally
compact, and is not countably metacompact? -/
def Curated100Frontier7512 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7513: Space: sequentially discrete, not second category, not well-filtered. Does there
exist a topological space that is sequentially discrete, is not of second category, and is not
well-filtered? -/
def Curated100Frontier7513 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-7514: Space: anticompact, ultraconnected, not countable tightness. Does there exist a
topological space that is anticompact, is ultraconnected, and does not have countable tightness? -/
def Curated100Frontier7514 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7515: Space: biconnected, not countably compact, not fixed-point property. Does there
exist a topological space that is biconnected, is not countably compact, and does not have the
fixed-point property? -/
def Curated100Frontier7515 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(CountablyCompactSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7516: Space: biconnected, rigid, not hereditarily Lindelöf. Does there exist a
topological space that is biconnected, is rigid, and is not hereditarily Lindelöf? -/
def Curated100Frontier7516 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7517: Space: locally arc connected, not completely regular, not has a nontrivial
convergent sequence. Does there exist a topological space that is locally arc connected, is not
completely regular, and has no nontrivial convergent sequence? -/
def Curated100Frontier7517 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(CompletelyRegularSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-7518: Space: arc connected, linearly orderable, not Baire. Does there exist a topological
space that is arc connected, is linearly orderable, and is not a Baire space? -/
def Curated100Frontier7518 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(BaireSpace X)

/-- TBE-OP-7519: Space: ultraconnected, not first countable, not has a nontrivial convergent
sequence. Does there exist a topological space that is ultraconnected, is not first countable,
and has no nontrivial convergent sequence? -/
def Curated100Frontier7519 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(FirstCountableTopology X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-7520: Space: locally arc connected, not fully T₄, not has a nontrivial convergent
sequence. Does there exist a topological space that is locally arc connected, is not fully T₄,
and has no nontrivial convergent sequence? -/
def Curated100Frontier7520 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.FullyT4Space X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-7521: Space: locally arc connected, not has a nontrivial convergent sequence, not
hereditarily paracompact. Does there exist a topological space that is locally arc connected,
has no nontrivial convergent sequence, and is not hereditarily paracompact? -/
def Curated100Frontier7521 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7522: Space: biconnected, not fixed-point property, not Fréchet–Urysohn. Does there exist
a topological space that is biconnected, does not have the fixed-point property, and is not
Fréchet–Urysohn? -/
def Curated100Frontier7522 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-7523: Space: rigid, totally path disconnected, not paracompact. Does there exist a
topological space that is rigid, is totally path disconnected, and is not paracompact? -/
def Curated100Frontier7523 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-7524: Space: biconnected, not fixed-point property, not paracompact. Does there exist a
topological space that is biconnected, does not have the fixed-point property, and is not
paracompact? -/
def Curated100Frontier7524 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-7525: Space: KC square, rigid, not functionally Hausdorff. Does there exist a topological
space that has a KC square, is rigid, and is not functionally Hausdorff? -/
def Curated100Frontier7525 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-7526: Space: rigid, unique sequential limits, not metacompact. Does there exist a
topological space that is rigid, has unique sequential limits, and is not metacompact? -/
def Curated100Frontier7526 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7527: Space: admits a topological group structure, hereditarily separable, not Lindelöf.
Does there exist a topological space that admits a topological group structure, is hereditarily
separable, and is not Lindelöf? -/
def Curated100Frontier7527 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7528: Space: countable dense homogeneous, second countable, not Urysohn. Does there exist
a topological space that is countable dense homogeneous, is second countable, and is not
Urysohn? -/
def Curated100Frontier7528 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    ¬(T25Space X)

/-- TBE-OP-7529: Space: has a dispersion point, rigid, not sequentially compact. Does there exist a
topological space that has a dispersion point, is rigid, and is not sequentially compact? -/
def Curated100Frontier7529 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-7530: Space: KC, rigid, not Urysohn. Does there exist a topological space that is KC, is
rigid, and is not Urysohn? -/
def Curated100Frontier7530 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(T25Space X)

/-- TBE-OP-7531: Space: rigid, unique sequential limits, not countably paracompact. Does there exist
a topological space that is rigid, has unique sequential limits, and is not countably
paracompact? -/
def Curated100Frontier7531 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7532: Space: rigid, submetrizable, not fully normal. Does there exist a topological space
that is rigid, is submetrizable, and is not fully normal? -/
def Curated100Frontier7532 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-7533: Space: anticompact, ultraconnected, not locally path connected. Does there exist a
topological space that is anticompact, is ultraconnected, and is not locally path connected? -/
def Curated100Frontier7533 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-7534: Space: realcompact, rigid, not completely normal. Does there exist a topological
space that is realcompact, is rigid, and is not completely normal? -/
def Curated100Frontier7534 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7535: Space: has a dispersion point, not fixed-point property, not perfectly normal. Does
there exist a topological space that has a dispersion point, does not have the fixed-point
property, and is not perfectly normal? -/
def Curated100Frontier7535 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7536: Space: countable dense homogeneous, second countable, not functionally Hausdorff.
Does there exist a topological space that is countable dense homogeneous, is second countable,
and is not functionally Hausdorff? -/
def Curated100Frontier7536 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-7537: Space: has a dispersion point, rigid, not separable. Does there exist a topological
space that has a dispersion point, is rigid, and is not separable? -/
def Curated100Frontier7537 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7538: Space: hereditarily paracompact, rigid, not Lindelöf. Does there exist a
topological space that is hereditarily paracompact, is rigid, and is not Lindelöf? -/
def Curated100Frontier7538 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7539: Space: KC, rigid, not metacompact. Does there exist a topological space that is KC,
is rigid, and is not metacompact? -/
def Curated100Frontier7539 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7540: Space: linearly orderable, rigid, not second countable. Does there exist a
topological space that is linearly orderable, is rigid, and is not second countable? -/
def Curated100Frontier7540 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7541: Space: fully normal, rigid, not completely normal. Does there exist a topological
space that is fully normal, is rigid, and is not completely normal? -/
def Curated100Frontier7541 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7542: Space: KC square, rigid, not countably metacompact. Does there exist a topological
space that has a KC square, is rigid, and is not countably metacompact? -/
def Curated100Frontier7542 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7543: Space: has a dispersion point, rigid, not first countable. Does there exist a
topological space that has a dispersion point, is rigid, and is not first countable? -/
def Curated100Frontier7543 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-7544: Space: biconnected, not fixed-point property, not Lindelöf. Does there exist a
topological space that is biconnected, does not have the fixed-point property, and is not
Lindelöf? -/
def Curated100Frontier7544 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7545: Space: countable dense homogeneous, hereditarily separable, not functionally
Hausdorff. Does there exist a topological space that is countable dense homogeneous, is
hereditarily separable, and is not functionally Hausdorff? -/
def Curated100Frontier7545 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-7546: Space: countable dense homogeneous, separable, not KC square. Does there exist a
topological space that is countable dense homogeneous, is separable, and does not have a KC
square? -/
def Curated100Frontier7546 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-7547: Space: has a dispersion point, rigid, not hereditarily separable. Does there exist
a topological space that has a dispersion point, is rigid, and is not hereditarily separable? -/
def Curated100Frontier7547 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7548: Space: has a dispersion point, rigid, not locally compact. Does there exist a
topological space that has a dispersion point, is rigid, and is not locally compact? -/
def Curated100Frontier7548 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-7549: Space: rigid, T₁, not KC square. Does there exist a topological space that is
rigid, is T₁, and does not have a KC square? -/
def Curated100Frontier7549 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-7550: Space: contains a copy of $\beta\mathbb{N}$, KC, rigid. Does there exist a
topological space that contains a copy of $\beta\mathbb{N}$, is KC, and is rigid? -/
def Curated100Frontier7550 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-7551: Space: countable dense homogeneous, hereditarily separable, not KC square. Does
there exist a topological space that is countable dense homogeneous, is hereditarily separable,
and does not have a KC square? -/
def Curated100Frontier7551 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-7552: Space: KC square, rigid, not metacompact. Does there exist a topological space that
has a KC square, is rigid, and is not metacompact? -/
def Curated100Frontier7552 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7553: Space: sequentially discrete, σ-locally compact, not countably metacompact. Does
there exist a topological space that is sequentially discrete, is σ-locally compact, and is not
countably metacompact? -/
def Curated100Frontier7553 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7554: Space: KC, rigid, not countably paracompact. Does there exist a topological space
that is KC, is rigid, and is not countably paracompact? -/
def Curated100Frontier7554 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7555: Space: has a dispersion point, not fixed-point property, not metacompact. Does
there exist a topological space that has a dispersion point, does not have the fixed-point
property, and is not metacompact? -/
def Curated100Frontier7555 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7556: Space: has a dispersion point, not fixed-point property, not radial. Does there
exist a topological space that has a dispersion point, does not have the fixed-point property,
and is not radial? -/
def Curated100Frontier7556 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-7557: Space: countable dense homogeneous, hereditarily separable, not Urysohn. Does there
exist a topological space that is countable dense homogeneous, is hereditarily separable, and is
not Urysohn? -/
def Curated100Frontier7557 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(T25Space X)

/-- TBE-OP-7558: Space: countable dense homogeneous, second countable, not submetrizable. Does there
exist a topological space that is countable dense homogeneous, is second countable, and is not
submetrizable? -/
def Curated100Frontier7558 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-7559: Space: countable dense homogeneous, separable, not KC. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not KC? -/
def Curated100Frontier7559 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-7560: Space: has a dispersion point, rigid, not countably compact. Does there exist a
topological space that has a dispersion point, is rigid, and is not countably compact? -/
def Curated100Frontier7560 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-7561: Space: has a dispersion point, not fixed-point property, not has a σ-locally finite
base. Does there exist a topological space that has a dispersion point, does not have the
fixed-point property, and has no σ-locally finite base? -/
def Curated100Frontier7561 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-7562: Space: KC, rigid, not functionally Hausdorff. Does there exist a topological space
that is KC, is rigid, and is not functionally Hausdorff? -/
def Curated100Frontier7562 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-7563: Space: rigid, submetrizable, not hereditarily separable. Does there exist a
topological space that is rigid, is submetrizable, and is not hereditarily separable? -/
def Curated100Frontier7563 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7564: Space: countable dense homogeneous, hereditarily separable, not Hausdorff. Does
there exist a topological space that is countable dense homogeneous, is hereditarily separable,
and is not Hausdorff? -/
def Curated100Frontier7564 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-7565: Space: rigid, unique sequential limits, not Hausdorff. Does there exist a
topological space that is rigid, has unique sequential limits, and is not Hausdorff? -/
def Curated100Frontier7565 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-7566: Space: has a dispersion point, not cardinality at most $2^{\mathfrak{c}}$, not
fixed-point property. Does there exist a topological space that has a dispersion point, does not
have cardinality at most $2^{\mathfrak{c}}$, and does not have the fixed-point property? -/
def Curated100Frontier7566 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7567: Space: has a dispersion point, not cardinality less than $\mathfrak{c}$, not
fixed-point property. Does there exist a topological space that has a dispersion point, does not
have cardinality less than $\mathfrak{c}$, and does not have the fixed-point property? -/
def Curated100Frontier7567 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(Cardinal.mk X < Cardinal.continuum) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7568: Space: has a dispersion point, rigid, not countably paracompact. Does there exist a
topological space that has a dispersion point, is rigid, and is not countably paracompact? -/
def Curated100Frontier7568 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7569: Space: KC square, rigid, not countably paracompact. Does there exist a topological
space that has a KC square, is rigid, and is not countably paracompact? -/
def Curated100Frontier7569 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7570: Space: rigid, Hausdorff, not countably paracompact. Does there exist a topological
space that is rigid, is Hausdorff, and is not countably paracompact? -/
def Curated100Frontier7570 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7571: Space: has a dispersion point, not first countable, not fixed-point property. Does
there exist a topological space that has a dispersion point, is not first countable, and does
not have the fixed-point property? -/
def Curated100Frontier7571 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(FirstCountableTopology X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7572: Space: has a dispersion point, not fixed-point property, not hereditarily
paracompact. Does there exist a topological space that has a dispersion point, does not have the
fixed-point property, and is not hereditarily paracompact? -/
def Curated100Frontier7572 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7573: Space: has a dispersion point, not fixed-point property, not limit point compact.
Does there exist a topological space that has a dispersion point, does not have the fixed-point
property, and is not limit point compact? -/
def Curated100Frontier7573 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-7574: Space: has a dispersion point, not fixed-point property, not paracompact. Does
there exist a topological space that has a dispersion point, does not have the fixed-point
property, and is not paracompact? -/
def Curated100Frontier7574 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-7575: Space: has a dispersion point, not fixed-point property, not sequentially compact.
Does there exist a topological space that has a dispersion point, does not have the fixed-point
property, and is not sequentially compact? -/
def Curated100Frontier7575 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-7576: Space: has a dispersion point, not fixed-point property, not σ-compact. Does there
exist a topological space that has a dispersion point, does not have the fixed-point property,
and is not σ-compact? -/
def Curated100Frontier7576 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-7577: Space: has a dispersion point, not fixed-point property, not Fréchet–Urysohn. Does
there exist a topological space that has a dispersion point, does not have the fixed-point
property, and is not Fréchet–Urysohn? -/
def Curated100Frontier7577 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-7578: Space: has a dispersion point, rigid, not Fréchet–Urysohn. Does there exist a
topological space that has a dispersion point, is rigid, and is not Fréchet–Urysohn? -/
def Curated100Frontier7578 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-7579: Space: rigid, Hausdorff, not metacompact. Does there exist a topological space that
is rigid, is Hausdorff, and is not metacompact? -/
def Curated100Frontier7579 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7580: Space: Corson compact, homogeneous, not first countable. Does there exist a
topological space that is Corson compact, is homogeneous, and is not first countable? -/
def Curated100Frontier7580 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-7581: Space: has a dispersion point, not coherent, not fixed-point property. Does there
exist a topological space that has a dispersion point, is not coherent, and does not have the
fixed-point property? -/
def Curated100Frontier7581 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7582: Space: has a dispersion point, not countably compact, not fixed-point property.
Does there exist a topological space that has a dispersion point, is not countably compact, and
does not have the fixed-point property? -/
def Curated100Frontier7582 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(CountablyCompactSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7583: Space: has a dispersion point, not fixed-point property, not hereditarily
separable. Does there exist a topological space that has a dispersion point, does not have the
fixed-point property, and is not hereditarily separable? -/
def Curated100Frontier7583 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7584: Space: has a dispersion point, not fixed-point property, not locally compact. Does
there exist a topological space that has a dispersion point, does not have the fixed-point
property, and is not locally compact? -/
def Curated100Frontier7584 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-7585: Space: has a dispersion point, not fixed-point property, not hereditarily Lindelöf.
Does there exist a topological space that has a dispersion point, does not have the fixed-point
property, and is not hereditarily Lindelöf? -/
def Curated100Frontier7585 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7586: Space: Corson compact, fixed-point property, not metrizable. Does there exist a
topological space that is Corson compact, has the fixed-point property, and is not metrizable? -/
def Curated100Frontier7586 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-7587: Space: locally compact, perfectly normal, not metacompact. Does there exist a
topological space that is locally compact, is perfectly normal, and is not metacompact? -/
def Curated100Frontier7587 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7588: Space: admits a topological group structure, not functionally Hausdorff, not limit
point compact. Does there exist a topological space that admits a topological group structure,
is not functionally Hausdorff, and is not limit point compact? -/
def Curated100Frontier7588 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X) ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-7589: Space: cardinality less than $\mathfrak{c}$, sequentially discrete, not KC square.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is
sequentially discrete, and does not have a KC square? -/
def Curated100Frontier7589 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-7590: Space: perfectly normal, simply connected, not metacompact. Does there exist a
topological space that is perfectly normal, is simply connected, and is not metacompact? -/
def Curated100Frontier7590 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7591: Space: biconnected, submetrizable, not second countable. Does there exist a
topological space that is biconnected, is submetrizable, and is not second countable? -/
def Curated100Frontier7591 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7592: Space: countable dense homogeneous, separable, not realcompact. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not realcompact? -/
def Curated100Frontier7592 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7593: Space: rigid, sequentially discrete, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is rigid, is sequentially discrete, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7593 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7594: Space: perfectly normal, rigid, not metacompact. Does there exist a topological
space that is perfectly normal, is rigid, and is not metacompact? -/
def Curated100Frontier7594 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7595: Space: admits a topological group structure, biconnected, not pseudocompact. Does
there exist a topological space that admits a topological group structure, is biconnected, and
is not pseudocompact? -/
def Curated100Frontier7595 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-7596: Space: admits a topological group structure, biconnected, not second category. Does
there exist a topological space that admits a topological group structure, is biconnected, and
is not of second category? -/
def Curated100Frontier7596 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-7597: Space: contains a copy of $\beta\mathbb{N}$, has a dispersion point, sequentially
discrete. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, has a
dispersion point, and is sequentially discrete? -/
def Curated100Frontier7597 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-7598: Space: unique sequential limits, not second category, not well-filtered. Does there
exist a topological space that has unique sequential limits, is not of second category, and is
not well-filtered? -/
def Curated100Frontier7598 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-7599: Space: perfectly normal, rigid, not second countable. Does there exist a
topological space that is perfectly normal, is rigid, and is not second countable? -/
def Curated100Frontier7599 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7600: Space: Corson compact, rigid, not completely normal. Does there exist a topological
space that is Corson compact, is rigid, and is not completely normal? -/
def Curated100Frontier7600 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7601: Space: perfectly normal, rigid, not countable tightness. Does there exist a
topological space that is perfectly normal, is rigid, and does not have countable tightness? -/
def Curated100Frontier7601 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7602: Space: homogeneous, sequentially compact, not hereditarily Lindelöf. Does there
exist a topological space that is homogeneous, is sequentially compact, and is not hereditarily
Lindelöf? -/
def Curated100Frontier7602 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SeqCompactSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7603: Space: coherent, rigid, not countable chain condition. Does there exist a
topological space that is coherent, is rigid, and does not satisfy the countable chain
condition? -/
def Curated100Frontier7603 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoherentSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7604: Space: admits a topological group structure, biconnected, has a nontrivial
convergent sequence. Does there exist a topological space that admits a topological group
structure, is biconnected, and has a nontrivial convergent sequence? -/
def Curated100Frontier7604 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HasNontrivialConvergentSequence X

/-- TBE-OP-7605: Space: rigid, not countable tightness, not sequentially compact. Does there exist a
topological space that is rigid, does not have countable tightness, and is not sequentially
compact? -/
def Curated100Frontier7605 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-7606: Space: rigid, sequentially discrete, not Lindelöf. Does there exist a topological
space that is rigid, is sequentially discrete, and is not Lindelöf? -/
def Curated100Frontier7606 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7607: Space: cardinality less than $\mathfrak{c}$, dyadic, not sequentially compact. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is dyadic, and is
not sequentially compact? -/
def Curated100Frontier7607 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.DyadicSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-7608: Space: admits a topological group structure, biconnected, cardinality equal to
$\mathfrak{c}$. Does there exist a topological space that admits a topological group structure,
is biconnected, and has cardinality equal to $\mathfrak{c}$? -/
def Curated100Frontier7608 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    Cardinal.mk X = Cardinal.continuum

/-- TBE-OP-7609: Space: coherent, rigid, not countable tightness. Does there exist a topological
space that is coherent, is rigid, and does not have countable tightness? -/
def Curated100Frontier7609 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoherentSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7610: Space: admits a topological group structure, countable tightness, not hereditarily
paracompact. Does there exist a topological space that admits a topological group structure, has
countable tightness, and is not hereditarily paracompact? -/
def Curated100Frontier7610 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.CountablyTightSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7611: Space: contractible, linearly orderable, not second category. Does there exist a
topological space that is contractible, is linearly orderable, and is not of second category? -/
def Curated100Frontier7611 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-7612: Space: hereditarily separable, realcompact, not countably metacompact. Does there
exist a topological space that is hereditarily separable, is realcompact, and is not countably
metacompact? -/
def Curated100Frontier7612 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7613: Space: regular, submetrizable, not realcompact. Does there exist a topological
space that is regular, is submetrizable, and is not realcompact? -/
def Curated100Frontier7613 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7614: Space: hereditarily separable, realcompact, not countably paracompact. Does there
exist a topological space that is hereditarily separable, is realcompact, and is not countably
paracompact? -/
def Curated100Frontier7614 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7615: Space: contractible, linearly orderable, not Baire. Does there exist a topological
space that is contractible, is linearly orderable, and is not a Baire space? -/
def Curated100Frontier7615 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(BaireSpace X)

/-- TBE-OP-7616: Space: admits a topological group structure, sequentially compact, not has a
σ-locally finite base. Does there exist a topological space that admits a topological group
structure, is sequentially compact, and has no σ-locally finite base? -/
def Curated100Frontier7616 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SeqCompactSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-7617: Space: Corson compact, rigid, not hereditarily paracompact. Does there exist a
topological space that is Corson compact, is rigid, and is not hereditarily paracompact? -/
def Curated100Frontier7617 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7618: Space: countable dense homogeneous, hereditarily separable, not realcompact. Does
there exist a topological space that is countable dense homogeneous, is hereditarily separable,
and is not realcompact? -/
def Curated100Frontier7618 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7619: Space: rigid, sequentially discrete, not σ-compact. Does there exist a topological
space that is rigid, is sequentially discrete, and is not σ-compact? -/
def Curated100Frontier7619 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-7620: Space: rigid, semiregular, not paracompact. Does there exist a topological space
that is rigid, is semiregular, and is not paracompact? -/
def Curated100Frontier7620 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-7621: Space: biconnected, submetrizable, not hereditarily separable. Does there exist a
topological space that is biconnected, is submetrizable, and is not hereditarily separable? -/
def Curated100Frontier7621 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7622: Space: has a dispersion point, sequentially discrete, not Baire. Does there exist a
topological space that has a dispersion point, is sequentially discrete, and is not a Baire
space? -/
def Curated100Frontier7622 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-7623: Space: rigid, totally path disconnected, not realcompact. Does there exist a
topological space that is rigid, is totally path disconnected, and is not realcompact? -/
def Curated100Frontier7623 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7624: Space: admits a topological group structure, countable tightness, not perfectly
normal. Does there exist a topological space that admits a topological group structure, has
countable tightness, and is not perfectly normal? -/
def Curated100Frontier7624 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.CountablyTightSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7625: Space: has a dispersion point, sequentially discrete, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has a dispersion point, is
sequentially discrete, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7625 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7626: Space: linearly orderable, simply connected, not second category. Does there exist
a topological space that is linearly orderable, is simply connected, and is not of second
category? -/
def Curated100Frontier7626 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    SimplyConnectedSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-7627: Space: rigid, totally path disconnected, not hereditarily paracompact. Does there
exist a topological space that is rigid, is totally path disconnected, and is not hereditarily
paracompact? -/
def Curated100Frontier7627 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7628: Space: admits a topological group structure, hereditarily separable, not countably
paracompact. Does there exist a topological space that admits a topological group structure, is
hereditarily separable, and is not countably paracompact? -/
def Curated100Frontier7628 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7629: Space: biconnected, submetrizable, not hereditarily Lindelöf. Does there exist a
topological space that is biconnected, is submetrizable, and is not hereditarily Lindelöf? -/
def Curated100Frontier7629 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7630: Space: KC square, rigid, not Hausdorff. Does there exist a topological space that
has a KC square, is rigid, and is not Hausdorff? -/
def Curated100Frontier7630 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-7631: Space: rigid, sequentially discrete, not radial. Does there exist a topological
space that is rigid, is sequentially discrete, and is not radial? -/
def Curated100Frontier7631 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-7632: Space: countable dense homogeneous, separable, not submetrizable. Does there exist
a topological space that is countable dense homogeneous, is separable, and is not submetrizable? -/
def Curated100Frontier7632 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-7633: Space: has a dispersion point, sequentially discrete, not radial. Does there exist
a topological space that has a dispersion point, is sequentially discrete, and is not radial? -/
def Curated100Frontier7633 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-7634: Space: biconnected, submetrizable, not separable. Does there exist a topological
space that is biconnected, is submetrizable, and is not separable? -/
def Curated100Frontier7634 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7635: Space: linearly orderable, sequentially discrete, not realcompact. Does there exist
a topological space that is linearly orderable, is sequentially discrete, and is not
realcompact? -/
def Curated100Frontier7635 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7636: Space: rigid, sequentially discrete, not strongly connected. Does there exist a
topological space that is rigid, is sequentially discrete, and is not strongly connected? -/
def Curated100Frontier7636 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-7637: Space: rigid, sequentially discrete, not locally compact. Does there exist a
topological space that is rigid, is sequentially discrete, and is not locally compact? -/
def Curated100Frontier7637 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-7638: Space: biconnected, submetrizable, not Lindelöf. Does there exist a topological
space that is biconnected, is submetrizable, and is not Lindelöf? -/
def Curated100Frontier7638 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7639: Space: has a countable dispersion set, rigid, not first countable. Does there exist
a topological space that has a countable dispersion set, is rigid, and is not first countable? -/
def Curated100Frontier7639 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-7640: Space: biconnected, not fixed-point property, not hereditarily paracompact. Does
there exist a topological space that is biconnected, does not have the fixed-point property, and
is not hereditarily paracompact? -/
def Curated100Frontier7640 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7641: Space: countable, rigid, not Fréchet–Urysohn. Does there exist a topological space
that is countable, is rigid, and is not Fréchet–Urysohn? -/
def Curated100Frontier7641 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-7642: Space: countable dense homogeneous, hereditarily separable, not $d$-space. Does
there exist a topological space that is countable dense homogeneous, is hereditarily separable,
and is not a $d$-space? -/
def Curated100Frontier7642 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-7643: Space: locally compact, submetrizable, not countably metacompact. Does there exist
a topological space that is locally compact, is submetrizable, and is not countably metacompact? -/
def Curated100Frontier7643 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7644: Space: submetrizable, zero-dimensional, not realcompact. Does there exist a
topological space that is submetrizable, is zero-dimensional, and is not realcompact? -/
def Curated100Frontier7644 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SubmetrizableSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7645: Space: biconnected, rigid, not sequentially compact. Does there exist a topological
space that is biconnected, is rigid, and is not sequentially compact? -/
def Curated100Frontier7645 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-7646: Space: countably compact, perfectly normal, not hereditarily separable. Does there
exist a topological space that is countably compact, is perfectly normal, and is not
hereditarily separable? -/
def Curated100Frontier7646 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7647: Space: rigid, T₁, not countably paracompact. Does there exist a topological space
that is rigid, is T₁, and is not countably paracompact? -/
def Curated100Frontier7647 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7648: Space: locally arc connected, not has a nontrivial convergent sequence, not
paracompact. Does there exist a topological space that is locally arc connected, has no
nontrivial convergent sequence, and is not paracompact? -/
def Curated100Frontier7648 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-7649: Space: locally arc connected, not has a nontrivial convergent sequence, not
regular. Does there exist a topological space that is locally arc connected, has no nontrivial
convergent sequence, and is not regular? -/
def Curated100Frontier7649 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(RegularSpace X)

/-- TBE-OP-7650: Space: admits a topological group structure, sequential, not completely normal.
Does there exist a topological space that admits a topological group structure, is sequential,
and is not completely normal? -/
def Curated100Frontier7650 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SequentialSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7651: Space: biconnected, not fixed-point property, not hereditarily separable. Does
there exist a topological space that is biconnected, does not have the fixed-point property, and
is not hereditarily separable? -/
def Curated100Frontier7651 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7652: Space: $d$-space, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is a $d$-space, is rigid, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier7652 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7653: Space: admits a topological group structure, Fréchet–Urysohn, not hereditarily
paracompact. Does there exist a topological space that admits a topological group structure, is
Fréchet–Urysohn, and is not hereditarily paracompact? -/
def Curated100Frontier7653 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FrechetUrysohnSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7654: Space: admits a topological group structure, sequentially compact, not hereditarily
paracompact. Does there exist a topological space that admits a topological group structure, is
sequentially compact, and is not hereditarily paracompact? -/
def Curated100Frontier7654 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SeqCompactSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7655: Space: biconnected, rigid, not first countable. Does there exist a topological
space that is biconnected, is rigid, and is not first countable? -/
def Curated100Frontier7655 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-7656: Space: countable dense homogeneous, second countable, not countably paracompact.
Does there exist a topological space that is countable dense homogeneous, is second countable,
and is not countably paracompact? -/
def Curated100Frontier7656 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7657: Space: hereditarily separable, regular, not perfectly normal. Does there exist a
topological space that is hereditarily separable, is regular, and is not perfectly normal? -/
def Curated100Frontier7657 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    RegularSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7658: Space: KC, rigid, not Hausdorff. Does there exist a topological space that is KC,
is rigid, and is not Hausdorff? -/
def Curated100Frontier7658 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-7659: Space: has a dispersion point, rigid, not Baire. Does there exist a topological
space that has a dispersion point, is rigid, and is not a Baire space? -/
def Curated100Frontier7659 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-7660: Space: rigid, T₁, not coherent. Does there exist a topological space that is rigid,
is T₁, and is not coherent? -/
def Curated100Frontier7660 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7661: Space: locally arc connected, not has a nontrivial convergent sequence, not sober.
Does there exist a topological space that is locally arc connected, has no nontrivial convergent
sequence, and is not sober? -/
def Curated100Frontier7661 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-7662: Space: rigid, Hausdorff, not realcompact. Does there exist a topological space that
is rigid, is Hausdorff, and is not realcompact? -/
def Curated100Frontier7662 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7663: Space: anticompact, ultraconnected, not locally connected. Does there exist a
topological space that is anticompact, is ultraconnected, and is not locally connected? -/
def Curated100Frontier7663 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-7664: Space: biconnected, completely metrizable, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is biconnected, is completely metrizable, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier7664 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7665: Space: anticompact, rigid, not second countable. Does there exist a topological
space that is anticompact, is rigid, and is not second countable? -/
def Curated100Frontier7665 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7666: Space: biconnected, rigid, not hereditarily separable. Does there exist a
topological space that is biconnected, is rigid, and is not hereditarily separable? -/
def Curated100Frontier7666 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7667: Space: countable dense homogeneous, hereditarily separable, not T₁. Does there
exist a topological space that is countable dense homogeneous, is hereditarily separable, and is
not T₁? -/
def Curated100Frontier7667 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(T1Space X)

/-- TBE-OP-7668: Space: countable dense homogeneous, hereditarily separable, not well-filtered. Does
there exist a topological space that is countable dense homogeneous, is hereditarily separable,
and is not well-filtered? -/
def Curated100Frontier7668 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-7669: Space: extremally disconnected, linearly orderable, not paracompact. Does there
exist a topological space that is extremally disconnected, is linearly orderable, and is not
paracompact? -/
def Curated100Frontier7669 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-7670: Space: KC square, σ-locally compact, not semiregular. Does there exist a
topological space that has a KC square, is σ-locally compact, and is not semiregular? -/
def Curated100Frontier7670 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-7671: Space: rigid, totally path disconnected, not sober. Does there exist a topological
space that is rigid, is totally path disconnected, and is not sober? -/
def Curated100Frontier7671 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-7672: Space: has a countable dispersion set, rigid, not Fréchet–Urysohn. Does there exist
a topological space that has a countable dispersion set, is rigid, and is not Fréchet–Urysohn? -/
def Curated100Frontier7672 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-7673: Space: hereditarily separable, KC square, not hereditarily Lindelöf. Does there
exist a topological space that is hereditarily separable, has a KC square, and is not
hereditarily Lindelöf? -/
def Curated100Frontier7673 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7674: Space: rigid, totally path disconnected, not hereditarily separable. Does there
exist a topological space that is rigid, is totally path disconnected, and is not hereditarily
separable? -/
def Curated100Frontier7674 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7675: Space: metacompact, rigid, not Lindelöf. Does there exist a topological space that
is metacompact, is rigid, and is not Lindelöf? -/
def Curated100Frontier7675 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.MetacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7676: Space: biconnected, Noetherian, not second countable. Does there exist a
topological space that is biconnected, is Noetherian, and is not second countable? -/
def Curated100Frontier7676 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7677: Space: paracompact, rigid, not Lindelöf. Does there exist a topological space that
is paracompact, is rigid, and is not Lindelöf? -/
def Curated100Frontier7677 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ParacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7678: Space: admits a topological group structure, Fréchet–Urysohn, not perfectly normal.
Does there exist a topological space that admits a topological group structure, is
Fréchet–Urysohn, and is not perfectly normal? -/
def Curated100Frontier7678 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FrechetUrysohnSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7679: Space: biconnected, rigid, not countably compact. Does there exist a topological
space that is biconnected, is rigid, and is not countably compact? -/
def Curated100Frontier7679 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-7680: Space: contains a copy of $\beta\mathbb{N}$, rigid, totally path disconnected. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is
totally path disconnected? -/
def Curated100Frontier7680 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X

/-- TBE-OP-7681: Space: hereditarily separable, Hausdorff, not hereditarily Lindelöf. Does there
exist a topological space that is hereditarily separable, is Hausdorff, and is not hereditarily
Lindelöf? -/
def Curated100Frontier7681 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    T2Space X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7682: Space: admits a topological group structure, sequentially compact, not completely
normal. Does there exist a topological space that admits a topological group structure, is
sequentially compact, and is not completely normal? -/
def Curated100Frontier7682 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SeqCompactSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7683: Space: biconnected, Noetherian, not first countable. Does there exist a topological
space that is biconnected, is Noetherian, and is not first countable? -/
def Curated100Frontier7683 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-7684: Space: biconnected, rigid, not Fréchet–Urysohn. Does there exist a topological
space that is biconnected, is rigid, and is not Fréchet–Urysohn? -/
def Curated100Frontier7684 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-7685: Space: fully T₄, rigid, not Lindelöf. Does there exist a topological space that is
fully T₄, is rigid, and is not Lindelöf? -/
def Curated100Frontier7685 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7686: Space: locally path connected, unique sequential limits, not Hausdorff. Does there
exist a topological space that is locally path connected, has unique sequential limits, and is
not Hausdorff? -/
def Curated100Frontier7686 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-7687: Space: rigid, well-filtered, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is rigid, is well-filtered, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier7687 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WellFilteredSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7688: Space: CW-complex, not submetrizable. Does there exist a topological space that is
a CW-complex and is not submetrizable? -/
def Curated100Frontier7688 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-7689: Space: anticompact, ultraconnected, not countable chain condition. Does there exist
a topological space that is anticompact, is ultraconnected, and does not satisfy the countable
chain condition? -/
def Curated100Frontier7689 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7690: Space: completely regular, hereditarily separable, not perfectly normal. Does there
exist a topological space that is completely regular, is hereditarily separable, and is not
perfectly normal? -/
def Curated100Frontier7690 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7691: Space: KC, rigid, not semiregular. Does there exist a topological space that is KC,
is rigid, and is not semiregular? -/
def Curated100Frontier7691 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-7692: Space: rigid, unique sequential limits, not sober. Does there exist a topological
space that is rigid, has unique sequential limits, and is not sober? -/
def Curated100Frontier7692 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-7693: Space: rigid, T₁, not cardinality at most $2^{\mathfrak{c}}$. Does there exist a
topological space that is rigid, is T₁, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier7693 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7694: Space: hereditarily separable, Urysohn, not hereditarily Lindelöf. Does there exist
a topological space that is hereditarily separable, is Urysohn, and is not hereditarily
Lindelöf? -/
def Curated100Frontier7694 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    T25Space X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7695: Space: rigid, unique sequential limits, not KC. Does there exist a topological
space that is rigid, has unique sequential limits, and is not KC? -/
def Curated100Frontier7695 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-7696: Space: rigid, Urysohn, not realcompact. Does there exist a topological space that
is rigid, is Urysohn, and is not realcompact? -/
def Curated100Frontier7696 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7697: Space: admits a topological group structure, Fréchet–Urysohn, not completely
normal. Does there exist a topological space that admits a topological group structure, is
Fréchet–Urysohn, and is not completely normal? -/
def Curated100Frontier7697 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FrechetUrysohnSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7698: Space: biconnected, not fixed-point property, not limit point compact. Does there
exist a topological space that is biconnected, does not have the fixed-point property, and is
not limit point compact? -/
def Curated100Frontier7698 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-7699: Space: biconnected, not fixed-point property, not sequential. Does there exist a
topological space that is biconnected, does not have the fixed-point property, and is not
sequential? -/
def Curated100Frontier7699 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-7700: Space: linearly orderable, simply connected, not sequential. Does there exist a
topological space that is linearly orderable, is simply connected, and is not sequential? -/
def Curated100Frontier7700 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    SimplyConnectedSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-7701: Space: admits a topological group structure, sequentially compact, not first
countable. Does there exist a topological space that admits a topological group structure, is
sequentially compact, and is not first countable? -/
def Curated100Frontier7701 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SeqCompactSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-7702: Space: biconnected, metrizable, not weight at most $\mathfrak{c}$. Does there exist
a topological space that is biconnected, is metrizable, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier7702 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7703: Space: countable dense homogeneous, hereditarily separable, not sober. Does there
exist a topological space that is countable dense homogeneous, is hereditarily separable, and is
not sober? -/
def Curated100Frontier7703 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-7704: Space: CW-complex, rigid, not linearly orderable. Does there exist a topological
space that is a CW-complex, is rigid, and is not linearly orderable? -/
def Curated100Frontier7704 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder))

/-- TBE-OP-7705: Space: functionally Hausdorff, hereditarily separable, not hereditarily Lindelöf.
Does there exist a topological space that is functionally Hausdorff, is hereditarily separable,
and is not hereditarily Lindelöf? -/
def Curated100Frontier7705 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7706: Space: rigid, unique sequential limits, not KC square. Does there exist a
topological space that is rigid, has unique sequential limits, and does not have a KC square? -/
def Curated100Frontier7706 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-7707: Space: biconnected, Noetherian, not countable. Does there exist a topological space
that is biconnected, is Noetherian, and is not countable? -/
def Curated100Frontier7707 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(Countable X)

/-- TBE-OP-7708: Space: completely regular, hereditarily separable, not countably paracompact. Does
there exist a topological space that is completely regular, is hereditarily separable, and is
not countably paracompact? -/
def Curated100Frontier7708 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7709: Space: contains a copy of $\beta\mathbb{N}$, rigid, not locally relatively compact.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is
not locally relatively compact? -/
def Curated100Frontier7709 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-7710: Space: rigid, sober, not cardinality at most $2^{\mathfrak{c}}$. Does there exist a
topological space that is rigid, is sober, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier7710 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7711: Space: rigid, unique sequential limits, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is rigid, has unique sequential limits, and does not
have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7711 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7712: Space: has a dispersion point, not fixed-point property, not fully T₄. Does there
exist a topological space that has a dispersion point, does not have the fixed-point property,
and is not fully T₄? -/
def Curated100Frontier7712 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-7713: Space: biconnected, not countable tightness, not fixed-point property. Does there
exist a topological space that is biconnected, does not have countable tightness, and does not
have the fixed-point property? -/
def Curated100Frontier7713 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7714: Space: biconnected, rigid, not countably paracompact. Does there exist a
topological space that is biconnected, is rigid, and is not countably paracompact? -/
def Curated100Frontier7714 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7715: Space: biconnected, not countably paracompact, not fixed-point property. Does there
exist a topological space that is biconnected, is not countably paracompact, and does not have
the fixed-point property? -/
def Curated100Frontier7715 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7716: Space: contains a copy of $\beta\mathbb{N}$, rigid, T₁. Does there exist a
topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is T₁? -/
def Curated100Frontier7716 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    T1Space X

/-- TBE-OP-7717: Space: hereditarily separable, realcompact, not perfectly normal. Does there exist
a topological space that is hereditarily separable, is realcompact, and is not perfectly normal? -/
def Curated100Frontier7717 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7718: Space: second countable, totally separated, not countably metacompact. Does there
exist a topological space that is second countable, is totally separated, and is not countably
metacompact? -/
def Curated100Frontier7718 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SecondCountableTopology X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7719: Space: has a dispersion point, rigid, not sequential. Does there exist a
topological space that has a dispersion point, is rigid, and is not sequential? -/
def Curated100Frontier7719 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-7720: Space: KC, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does there exist a
topological space that is KC, is rigid, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier7720 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7721: Space: has a dispersion point, not completely regular, not fixed-point property.
Does there exist a topological space that has a dispersion point, is not completely regular, and
does not have the fixed-point property? -/
def Curated100Frontier7721 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(CompletelyRegularSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7722: Space: anticompact, ultraconnected, not separable. Does there exist a topological
space that is anticompact, is ultraconnected, and is not separable? -/
def Curated100Frontier7722 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7723: Space: biconnected, rigid, not countably metacompact. Does there exist a
topological space that is biconnected, is rigid, and is not countably metacompact? -/
def Curated100Frontier7723 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7724: Space: has a dispersion point, rigid, not σ-compact. Does there exist a topological
space that has a dispersion point, is rigid, and is not σ-compact? -/
def Curated100Frontier7724 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-7725: Space: pseudocompact, submetrizable, not second countable. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not second countable? -/
def Curated100Frontier7725 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7726: Space: has a dispersion point, not anticompact, not fixed-point property. Does
there exist a topological space that has a dispersion point, is not anticompact, and does not
have the fixed-point property? -/
def Curated100Frontier7726 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.AnticompactSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7727: Space: KC square, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that has a KC square, is rigid, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier7727 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7728: Space: linearly orderable, rigid, not compact. Does there exist a topological space
that is linearly orderable, is rigid, and is not compact? -/
def Curated100Frontier7728 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompactSpace X)

/-- TBE-OP-7729: Space: has a dispersion point, not completely normal, not fixed-point property.
Does there exist a topological space that has a dispersion point, is not completely normal, and
does not have the fixed-point property? -/
def Curated100Frontier7729 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(CompletelyNormalSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7730: Space: KC, rigid, not countably metacompact. Does there exist a topological space
that is KC, is rigid, and is not countably metacompact? -/
def Curated100Frontier7730 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7731: Space: has a dispersion point, not fixed-point property, not P-space. Does there
exist a topological space that has a dispersion point, does not have the fixed-point property,
and is not a P-space? -/
def Curated100Frontier7731 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-7732: Space: has a dispersion point, not fixed-point property, not regular. Does there
exist a topological space that has a dispersion point, does not have the fixed-point property,
and is not regular? -/
def Curated100Frontier7732 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(RegularSpace X)

/-- TBE-OP-7733: Space: has a dispersion point, not fixed-point property, not σ-locally compact.
Does there exist a topological space that has a dispersion point, does not have the fixed-point
property, and is not σ-locally compact? -/
def Curated100Frontier7733 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-7734: Space: rigid, submetrizable, not Lindelöf. Does there exist a topological space
that is rigid, is submetrizable, and is not Lindelöf? -/
def Curated100Frontier7734 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7735: Space: contains a copy of $\beta\mathbb{N}$, rigid, unique sequential limits. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and has
unique sequential limits? -/
def Curated100Frontier7735 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X

/-- TBE-OP-7736: Space: countable dense homogeneous, has a dispersion point, not fixed-point
property. Does there exist a topological space that is countable dense homogeneous, has a
dispersion point, and does not have the fixed-point property? -/
def Curated100Frontier7736 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7737: Space: has a dispersion point, Noetherian, not second countable. Does there exist a
topological space that has a dispersion point, is Noetherian, and is not second countable? -/
def Curated100Frontier7737 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7738: Space: has a dispersion point, rigid, not limit point compact. Does there exist a
topological space that has a dispersion point, is rigid, and is not limit point compact? -/
def Curated100Frontier7738 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-7739: Space: KC square, locally relatively compact, not semiregular. Does there exist a
topological space that has a KC square, is locally relatively compact, and is not semiregular? -/
def Curated100Frontier7739 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-7740: Space: has a dispersion point, has a σ-locally finite base, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has a dispersion point, has a
σ-locally finite base, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7740 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7741: Space: has a dispersion point, not fixed-point property, not locally relatively
compact. Does there exist a topological space that has a dispersion point, does not have the
fixed-point property, and is not locally relatively compact? -/
def Curated100Frontier7741 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-7742: Space: has a dispersion point, not fixed-point property, not normal. Does there
exist a topological space that has a dispersion point, does not have the fixed-point property,
and is not normal? -/
def Curated100Frontier7742 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(NormalSpace X)

/-- TBE-OP-7743: Space: has a dispersion point, not fixed-point property, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has a dispersion point, does not have
the fixed-point property, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7743 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7744: Space: KC, P-space, not countable dense homogeneous. Does there exist a topological
space that is KC, is a P-space, and is not countable dense homogeneous? -/
def Curated100Frontier7744 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-7745: Space: locally compact, zero-dimensional, not countably metacompact. Does there
exist a topological space that is locally compact, is zero-dimensional, and is not countably
metacompact? -/
def Curated100Frontier7745 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7746: Space: cardinality equal to $\mathfrak{c}$, rigid, sequentially discrete. Does
there exist a topological space that has cardinality equal to $\mathfrak{c}$, is rigid, and is
sequentially discrete? -/
def Curated100Frontier7746 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-7747: Space: rigid, submetrizable, not countably metacompact. Does there exist a
topological space that is rigid, is submetrizable, and is not countably metacompact? -/
def Curated100Frontier7747 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7748: Space: has a countable dispersion set, rigid, not σ-locally compact. Does there
exist a topological space that has a countable dispersion set, is rigid, and is not σ-locally
compact? -/
def Curated100Frontier7748 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-7749: Space: hereditarily separable, semiregular, not metacompact. Does there exist a
topological space that is hereditarily separable, is semiregular, and is not metacompact? -/
def Curated100Frontier7749 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7750: Space: homogeneous, totally disconnected, not realcompact. Does there exist a
topological space that is homogeneous, is totally disconnected, and is not realcompact? -/
def Curated100Frontier7750 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7751: Space: rigid, Hausdorff, not Urysohn. Does there exist a topological space that is
rigid, is Hausdorff, and is not Urysohn? -/
def Curated100Frontier7751 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(T25Space X)

/-- TBE-OP-7752: Space: rigid, not hereditarily separable, not Lindelöf. Does there exist a
topological space that is rigid, is not hereditarily separable, and is not Lindelöf? -/
def Curated100Frontier7752 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7753: Space: hereditarily paracompact, sequentially discrete, not realcompact. Does there
exist a topological space that is hereditarily paracompact, is sequentially discrete, and is not
realcompact? -/
def Curated100Frontier7753 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7754: Space: anticompact, rigid, not countable tightness. Does there exist a topological
space that is anticompact, is rigid, and does not have countable tightness? -/
def Curated100Frontier7754 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7755: Space: extremally disconnected, linearly orderable, not Baire. Does there exist a
topological space that is extremally disconnected, is linearly orderable, and is not a Baire
space? -/
def Curated100Frontier7755 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(BaireSpace X)

/-- TBE-OP-7756: Space: rigid, sequentially discrete, not Baire. Does there exist a topological
space that is rigid, is sequentially discrete, and is not a Baire space? -/
def Curated100Frontier7756 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-7757: Space: not has a nontrivial convergent sequence, not second category, not
well-filtered. Does there exist a topological space that has no nontrivial convergent sequence,
is not of second category, and is not well-filtered? -/
def Curated100Frontier7757 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-7758: Space: contains a copy of $\beta\mathbb{N}$, has a dispersion point, not
fixed-point property. Does there exist a topological space that contains a copy of
$\beta\mathbb{N}$, has a dispersion point, and does not have the fixed-point property? -/
def Curated100Frontier7758 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7759: Space: KC square, rigid, not sober. Does there exist a topological space that has a
KC square, is rigid, and is not sober? -/
def Curated100Frontier7759 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-7760: Space: rigid, submetrizable, not countable tightness. Does there exist a
topological space that is rigid, is submetrizable, and does not have countable tightness? -/
def Curated100Frontier7760 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7761: Space: admits a topological group structure, hereditarily separable, not countably
metacompact. Does there exist a topological space that admits a topological group structure, is
hereditarily separable, and is not countably metacompact? -/
def Curated100Frontier7761 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7762: Space: admits a topological group structure, not limit point compact, not
realcompact. Does there exist a topological space that admits a topological group structure, is
not limit point compact, and is not realcompact? -/
def Curated100Frontier7762 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7763: Space: hereditarily separable, realcompact, not normal. Does there exist a
topological space that is hereditarily separable, is realcompact, and is not normal? -/
def Curated100Frontier7763 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7764: Space: homogeneous, sequentially compact, not hereditarily separable. Does there
exist a topological space that is homogeneous, is sequentially compact, and is not hereditarily
separable? -/
def Curated100Frontier7764 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SeqCompactSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7765: Space: admits a topological group structure, sequentially compact, not normal. Does
there exist a topological space that admits a topological group structure, is sequentially
compact, and is not normal? -/
def Curated100Frontier7765 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SeqCompactSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7766: Space: Alexandrov, rigid, not coherent. Does there exist a topological space that
is Alexandrov, is rigid, and is not coherent? -/
def Curated100Frontier7766 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7767: Space: coherent, rigid, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is coherent, is rigid, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7767 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoherentSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7768: Space: rigid, semiregular, not fully T₄. Does there exist a topological space that
is rigid, is semiregular, and is not fully T₄? -/
def Curated100Frontier7768 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-7769: Space: contains a copy of $\beta\mathbb{N}$, has a dispersion point, realcompact.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, has a dispersion
point, and is realcompact? -/
def Curated100Frontier7769 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X

/-- TBE-OP-7770: Space: countable, rigid, not sequential. Does there exist a topological space that
is countable, is rigid, and is not sequential? -/
def Curated100Frontier7770 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-7771: Space: countably paracompact, submetrizable, not realcompact. Does there exist a
topological space that is countably paracompact, is submetrizable, and is not realcompact? -/
def Curated100Frontier7771 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyParacompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7772: Space: rigid, sequentially discrete, not weakly locally compact. Does there exist a
topological space that is rigid, is sequentially discrete, and is not weakly locally compact? -/
def Curated100Frontier7772 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-7773: Space: completely metrizable, fixed-point property, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is completely metrizable, has the
fixed-point property, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7773 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7774: Space: rigid, sequentially discrete, not pseudocompact. Does there exist a
topological space that is rigid, is sequentially discrete, and is not pseudocompact? -/
def Curated100Frontier7774 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-7775: Space: admits a topological group structure, first countable, not countably
metacompact. Does there exist a topological space that admits a topological group structure, is
first countable, and is not countably metacompact? -/
def Curated100Frontier7775 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FirstCountableTopology X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7776: Space: has a dispersion point, Noetherian, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has a dispersion point, is
Noetherian, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7776 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7777: Space: rigid, sequentially discrete, not has a countable dispersion set. Does there
exist a topological space that is rigid, is sequentially discrete, and has no countable
dispersion set? -/
def Curated100Frontier7777 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-7778: Space: homogeneous, totally separated, not realcompact. Does there exist a
topological space that is homogeneous, is totally separated, and is not realcompact? -/
def Curated100Frontier7778 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

end TopologyByExample.OpenProblems.FrontierMined

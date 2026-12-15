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
# Curated-100 size ≤ 3 frontier problems (shard 07)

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

/-- TBE-OP-10035: Space: unique sequential limits, weight at most $\mathfrak{c}$, not well-filtered.
Does there exist a topological space that has unique sequential limits, has weight at most
$\mathfrak{c}$, and is not well-filtered? -/
def Curated100Frontier10035 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10036: Space: fixed-point property, not aspherical, not hereditarily separable. Does
there exist a topological space that has the fixed-point property, is not aspherical, and is not
hereditarily separable? -/
def Curated100Frontier10036 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-10037: Space: fixed-point property, not aspherical, not σ-compact. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not σ-compact? -/
def Curated100Frontier10037 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-10038: Space: sequentially discrete, weakly locally compact, not Baire. Does there exist
a topological space that is sequentially discrete, is weakly locally compact, and is not a Baire
space? -/
def Curated100Frontier10038 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10039: Space: hereditarily paracompact, rigid, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hereditarily paracompact, is
rigid, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10039 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10040: Space: simply connected, unique sequential limits, not coherent. Does there exist
a topological space that is simply connected, has unique sequential limits, and is not coherent? -/
def Curated100Frontier10040 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10041: Space: hereditarily paracompact, not coherent, not has a nontrivial convergent
sequence. Does there exist a topological space that is hereditarily paracompact, is not
coherent, and has no nontrivial convergent sequence? -/
def Curated100Frontier10041 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10042: Space: finite, fixed-point property, not contractible. Does there exist a
topological space that is finite, has the fixed-point property, and is not contractible? -/
def Curated100Frontier10042 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Finite X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(ContractibleSpace X)

/-- TBE-OP-10043: Space: homogeneous, ultraconnected, not countable tightness. Does there exist a
topological space that is homogeneous, is ultraconnected, and does not have countable tightness? -/
def Curated100Frontier10043 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10044: Space: Fréchet–Urysohn, realcompact, not countably metacompact. Does there exist a
topological space that is Fréchet–Urysohn, is realcompact, and is not countably metacompact? -/
def Curated100Frontier10044 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FrechetUrysohnSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10045: Space: realcompact, sequentially discrete, not countably metacompact. Does there
exist a topological space that is realcompact, is sequentially discrete, and is not countably
metacompact? -/
def Curated100Frontier10045 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10046: Space: has a dispersion point, realcompact, not Fréchet–Urysohn. Does there exist
a topological space that has a dispersion point, is realcompact, and is not Fréchet–Urysohn? -/
def Curated100Frontier10046 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-10047: Space: homogeneous, ultraconnected, not Fréchet–Urysohn. Does there exist a
topological space that is homogeneous, is ultraconnected, and is not Fréchet–Urysohn? -/
def Curated100Frontier10047 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-10048: Space: hereditarily paracompact, not has a nontrivial convergent sequence, not
well-filtered. Does there exist a topological space that is hereditarily paracompact, has no
nontrivial convergent sequence, and is not well-filtered? -/
def Curated100Frontier10048 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10049: Space: ultraconnected, not has a nontrivial convergent sequence, not weight at
most $\mathfrak{c}$. Does there exist a topological space that is ultraconnected, has no
nontrivial convergent sequence, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10049 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10050: Space: rigid, strongly connected, not path connected. Does there exist a
topological space that is rigid, is strongly connected, and is not path connected? -/
def Curated100Frontier10050 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-10051: Space: admits a topological group structure, arc connected, contains a copy of
$\beta\mathbb{N}$. Does there exist a topological space that admits a topological group
structure, is arc connected, and contains a copy of $\beta\mathbb{N}$? -/
def Curated100Frontier10051 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X

/-- TBE-OP-10052: Space: admits a topological group structure, not anticompact, not has a nontrivial
convergent sequence. Does there exist a topological space that admits a topological group
structure, is not anticompact, and has no nontrivial convergent sequence? -/
def Curated100Frontier10052 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬(TopologyByExample.AnticompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10053: Space: admits a topological group structure, not has a nontrivial convergent
sequence, not second category. Does there exist a topological space that admits a topological
group structure, has no nontrivial convergent sequence, and is not of second category? -/
def Curated100Frontier10053 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10054: Space: admits a topological group structure, simply connected, not metacompact.
Does there exist a topological space that admits a topological group structure, is simply
connected, and is not metacompact? -/
def Curated100Frontier10054 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10055: Space: Alexandrov, paracompact, not locally relatively compact. Does there exist a
topological space that is Alexandrov, is paracompact, and is not locally relatively compact? -/
def Curated100Frontier10055 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    ParacompactSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-10056: Space: anticompact, realcompact, not totally separated. Does there exist a
topological space that is anticompact, is realcompact, and is not totally separated? -/
def Curated100Frontier10056 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-10057: Space: anticompact, realcompact, not zero-dimensional. Does there exist a
topological space that is anticompact, is realcompact, and is not zero-dimensional? -/
def Curated100Frontier10057 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-10058: Space: anticompact, simply connected, not strongly connected. Does there exist a
topological space that is anticompact, is simply connected, and is not strongly connected? -/
def Curated100Frontier10058 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-10059: Space: anticompact, completely normal, not Baire. Does there exist a topological
space that is anticompact, is completely normal, and is not a Baire space? -/
def Curated100Frontier10059 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    CompletelyNormalSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10060: Space: anticompact, simply connected, not Baire. Does there exist a topological
space that is anticompact, is simply connected, and is not a Baire space? -/
def Curated100Frontier10060 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10061: Space: anticompact, simply connected, not locally path connected. Does there exist
a topological space that is anticompact, is simply connected, and is not locally path connected? -/
def Curated100Frontier10061 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-10062: Space: anticompact, simply connected, not separable. Does there exist a
topological space that is anticompact, is simply connected, and is not separable? -/
def Curated100Frontier10062 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10063: Space: arc connected, realcompact, not countably metacompact. Does there exist a
topological space that is arc connected, is realcompact, and is not countably metacompact? -/
def Curated100Frontier10063 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10064: Space: arc connected, rigid, not hereditarily Lindelöf. Does there exist a
topological space that is arc connected, is rigid, and is not hereditarily Lindelöf? -/
def Curated100Frontier10064 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-10065: Space: arc connected, rigid, not paracompact. Does there exist a topological space
that is arc connected, is rigid, and is not paracompact? -/
def Curated100Frontier10065 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-10066: Space: biconnected, cardinality equal to $\mathfrak{c}$, not fixed-point property.
Does there exist a topological space that is biconnected, has cardinality equal to
$\mathfrak{c}$, and does not have the fixed-point property? -/
def Curated100Frontier10066 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-10067: Space: biconnected, contains a copy of $\beta\mathbb{N}$, not has a dispersion
point. Does there exist a topological space that is biconnected, contains a copy of
$\beta\mathbb{N}$, and has no dispersion point? -/
def Curated100Frontier10067 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    ¬(TopologyByExample.HasDispersionPoint X)

/-- TBE-OP-10068: Space: biconnected, realcompact, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is biconnected, is realcompact, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10068 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10069: Space: biconnected, homogeneous, not countable tightness. Does there exist a
topological space that is biconnected, is homogeneous, and does not have countable tightness? -/
def Curated100Frontier10069 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10070: Space: biconnected, realcompact, not countable tightness. Does there exist a
topological space that is biconnected, is realcompact, and does not have countable tightness? -/
def Curated100Frontier10070 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10071: Space: biconnected, not locally connected, not sober. Does there exist a
topological space that is biconnected, is not locally connected, and is not sober? -/
def Curated100Frontier10071 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(LocallyConnectedSpace X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10072: Space: cardinality equal to $\mathfrak{c}$, hereditarily separable, not has a
nontrivial convergent sequence. Does there exist a topological space that has cardinality equal
to $\mathfrak{c}$, is hereditarily separable, and has no nontrivial convergent sequence? -/
def Curated100Frontier10072 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10073: Space: cardinality less than $\mathfrak{c}$, rigid, not weakly locally compact.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is rigid,
and is not weakly locally compact? -/
def Curated100Frontier10073 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10074: Space: cardinality less than $\mathfrak{c}$, submetrizable, not totally
disconnected. Does there exist a topological space that has cardinality less than
$\mathfrak{c}$, is submetrizable, and is not totally disconnected? -/
def Curated100Frontier10074 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TotallyDisconnectedSpace X)

/-- TBE-OP-10075: Space: contains a copy of $\beta\mathbb{N}$, KC square, strongly connected. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, has a KC square, and
is strongly connected? -/
def Curated100Frontier10075 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.KCSquare X ∧
    TopologyByExample.StronglyConnectedSpace X

/-- TBE-OP-10076: Space: contains a copy of $\beta\mathbb{N}$, homogeneous, not has a nontrivial
convergent sequence. Does there exist a topological space that contains a copy of
$\beta\mathbb{N}$, is homogeneous, and has no nontrivial convergent sequence? -/
def Curated100Frontier10076 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10077: Space: contractible, homogeneous, not countably paracompact. Does there exist a
topological space that is contractible, is homogeneous, and is not countably paracompact? -/
def Curated100Frontier10077 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10078: Space: contractible, not has a nontrivial convergent sequence, not locally path
connected. Does there exist a topological space that is contractible, has no nontrivial
convergent sequence, and is not locally path connected? -/
def Curated100Frontier10078 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-10079: Space: contractible, not has a nontrivial convergent sequence, not separable. Does
there exist a topological space that is contractible, has no nontrivial convergent sequence, and
is not separable? -/
def Curated100Frontier10079 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10080: Space: contractible, not has a nontrivial convergent sequence, not strongly
connected. Does there exist a topological space that is contractible, has no nontrivial
convergent sequence, and is not strongly connected? -/
def Curated100Frontier10080 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-10081: Space: core-compact, P-space, not radial. Does there exist a topological space
that is core-compact, is a P-space, and is not radial? -/
def Curated100Frontier10081 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10082: Space: core-compact, unique sequential limits, not weakly locally compact. Does
there exist a topological space that is core-compact, has unique sequential limits, and is not
weakly locally compact? -/
def Curated100Frontier10082 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10083: Space: core-compact, sequentially discrete, not locally relatively compact. Does
there exist a topological space that is core-compact, is sequentially discrete, and is not
locally relatively compact? -/
def Curated100Frontier10083 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-10084: Space: countable chain condition, linearly orderable, not separable. Does there
exist a topological space that satisfies the countable chain condition, is linearly orderable,
and is not separable? -/
def Curated100Frontier10084 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10085: Space: countable dense homogeneous, separable, not hereditarily separable. Does
there exist a topological space that is countable dense homogeneous, is separable, and is not
hereditarily separable? -/
def Curated100Frontier10085 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-10086: Space: CW-complex, simply connected, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is a CW-complex, is simply connected, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier10086 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10087: Space: fixed-point property, Hausdorff, not functionally Hausdorff. Does there
exist a topological space that has the fixed-point property, is Hausdorff, and is not
functionally Hausdorff? -/
def Curated100Frontier10087 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T2Space X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-10088: Space: fixed-point property, Hausdorff, not semiregular. Does there exist a
topological space that has the fixed-point property, is Hausdorff, and is not semiregular? -/
def Curated100Frontier10088 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T2Space X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-10089: Space: fixed-point property, not σ-locally compact, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not σ-locally
compact, and does not have a torsion-free fundamental group? -/
def Curated100Frontier10089 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10090: Space: has a countable dispersion set, Noetherian, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has a countable dispersion set, is
Noetherian, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10090 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10091: Space: has a dispersion point, P-space, not path connected. Does there exist a
topological space that has a dispersion point, is a P-space, and is not path connected? -/
def Curated100Frontier10091 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-10092: Space: has a dispersion point, realcompact, not separable. Does there exist a
topological space that has a dispersion point, is realcompact, and is not separable? -/
def Curated100Frontier10092 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10093: Space: has a dispersion point, realcompact, not sequential. Does there exist a
topological space that has a dispersion point, is realcompact, and is not sequential? -/
def Curated100Frontier10093 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-10094: Space: hereditarily Lindelöf, sequentially discrete, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is hereditarily Lindelöf, is
sequentially discrete, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10094 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10095: Space: hereditarily paracompact, sequentially discrete, not totally disconnected.
Does there exist a topological space that is hereditarily paracompact, is sequentially discrete,
and is not totally disconnected? -/
def Curated100Frontier10095 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TotallyDisconnectedSpace X)

/-- TBE-OP-10096: Space: hereditarily paracompact, pseudocompact, not locally relatively compact.
Does there exist a topological space that is hereditarily paracompact, is pseudocompact, and is
not locally relatively compact? -/
def Curated100Frontier10096 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-10097: Space: hereditarily separable, sequentially discrete, not metacompact. Does there
exist a topological space that is hereditarily separable, is sequentially discrete, and is not
metacompact? -/
def Curated100Frontier10097 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10098: Space: homogeneous, unique sequential limits, not well-filtered. Does there exist
a topological space that is homogeneous, has unique sequential limits, and is not well-filtered? -/
def Curated100Frontier10098 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10099: Space: hyperconnected, KC, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is hyperconnected, is KC, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10099 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10100: Space: hyperconnected, locally injectively path connected, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is hyperconnected, is locally injectively
path connected, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10101: Space: hyperconnected, totally path disconnected, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is hyperconnected, is totally path
disconnected, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10101 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10102: Space: KC, locally path connected, not sober. Does there exist a topological space
that is KC, is locally path connected, and is not sober? -/
def Curated100Frontier10102 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    LocallyPathConnectedSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10103: Space: KC square, path connected, not sober. Does there exist a topological space
that has a KC square, is path connected, and is not sober? -/
def Curated100Frontier10103 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10104: Space: Lindelöf, submetrizable, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is Lindelöf, is submetrizable, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10104 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LindelofSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10105: Space: linearly orderable, simply connected, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is linearly orderable, is simply connected, and does
not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10105 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10106: Space: linearly orderable, realcompact, not paracompact. Does there exist a
topological space that is linearly orderable, is realcompact, and is not paracompact? -/
def Curated100Frontier10106 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-10107: Space: locally arc connected, rigid, not paracompact. Does there exist a
topological space that is locally arc connected, is rigid, and is not paracompact? -/
def Curated100Frontier10107 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-10108: Space: locally injectively path connected, unique sequential limits, not sober.
Does there exist a topological space that is locally injectively path connected, has unique
sequential limits, and is not sober? -/
def Curated100Frontier10108 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10109: Space: Noetherian, sober, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is Noetherian, is sober, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10109 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10110: Space: path connected, unique sequential limits, not well-filtered. Does there
exist a topological space that is path connected, has unique sequential limits, and is not
well-filtered? -/
def Curated100Frontier10110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PathPreconnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10111: Space: rigid, not second category, not σ-locally compact. Does there exist a
topological space that is rigid, is not of second category, and is not σ-locally compact? -/
def Curated100Frontier10111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-10112: Space: rigid, not second category, not strongly connected. Does there exist a
topological space that is rigid, is not of second category, and is not strongly connected? -/
def Curated100Frontier10112 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-10113: Space: rigid, well-filtered, not sober. Does there exist a topological space that
is rigid, is well-filtered, and is not sober? -/
def Curated100Frontier10113 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WellFilteredSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10114: Space: semiregular, unique sequential limits, not sober. Does there exist a
topological space that is semiregular, has unique sequential limits, and is not sober? -/
def Curated100Frontier10114 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10115: Space: strongly connected, Hausdorff, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is strongly connected, is Hausdorff, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier10115 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.StronglyConnectedSpace X ∧
    T2Space X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10116: Space: sequentially discrete, submetrizable, not anticompact. Does there exist a
topological space that is sequentially discrete, is submetrizable, and is not anticompact? -/
def Curated100Frontier10116 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-10117: Space: fixed-point property, not aspherical, not σ-locally compact. Does there
exist a topological space that has the fixed-point property, is not aspherical, and is not
σ-locally compact? -/
def Curated100Frontier10117 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-10118: Space: contractible, not Baire, not has a nontrivial convergent sequence. Does
there exist a topological space that is contractible, is not a Baire space, and has no
nontrivial convergent sequence? -/
def Curated100Frontier10118 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10119: Space: has a dispersion point, submetrizable, not Baire. Does there exist a
topological space that has a dispersion point, is submetrizable, and is not a Baire space? -/
def Curated100Frontier10119 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10120: Space: pseudocompact, totally separated, not Baire. Does there exist a topological
space that is pseudocompact, is totally separated, and is not a Baire space? -/
def Curated100Frontier10120 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10121: Space: rigid, not Baire, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is rigid, is not a Baire space, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10121 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10122: Space: rigid, not Baire, not countably paracompact. Does there exist a topological
space that is rigid, is not a Baire space, and is not countably paracompact? -/
def Curated100Frontier10122 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10123: Space: rigid, not Baire, not metacompact. Does there exist a topological space
that is rigid, is not a Baire space, and is not metacompact? -/
def Curated100Frontier10123 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10124: Space: unique sequential limits, not cardinality at most $2^{\mathfrak{c}}$, not
countable dense homogeneous. Does there exist a topological space that has unique sequential
limits, does not have cardinality at most $2^{\mathfrak{c}}$, and is not countable dense
homogeneous? -/
def Curated100Frontier10124 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-10125: Space: hereditarily separable, not cardinality at most $2^{\mathfrak{c}}$, not has
a nontrivial convergent sequence. Does there exist a topological space that is hereditarily
separable, does not have cardinality at most $2^{\mathfrak{c}}$, and has no nontrivial
convergent sequence? -/
def Curated100Frontier10125 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10126: Space: rigid, not coherent, not core-compact. Does there exist a topological space
that is rigid, is not coherent, and is not core-compact? -/
def Curated100Frontier10126 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-10127: Space: rigid, not coherent, not hereditarily Lindelöf. Does there exist a
topological space that is rigid, is not coherent, and is not hereditarily Lindelöf? -/
def Curated100Frontier10127 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-10128: Space: completely regular, hereditarily paracompact, not completely normal. Does
there exist a topological space that is completely regular, is hereditarily paracompact, and is
not completely normal? -/
def Curated100Frontier10128 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-10129: Space: contractible, submetrizable, not completely regular. Does there exist a
topological space that is contractible, is submetrizable, and is not completely regular? -/
def Curated100Frontier10129 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-10130: Space: homogeneous, totally separated, not completely regular. Does there exist a
topological space that is homogeneous, is totally separated, and is not completely regular? -/
def Curated100Frontier10130 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-10131: Space: simply connected, not countable chain condition, not has a nontrivial
convergent sequence. Does there exist a topological space that is simply connected, does not
satisfy the countable chain condition, and has no nontrivial convergent sequence? -/
def Curated100Frontier10131 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10132: Space: fully normal, submetrizable, not countable tightness. Does there exist a
topological space that is fully normal, is submetrizable, and does not have countable tightness? -/
def Curated100Frontier10132 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10133: Space: has a dispersion point, hereditarily Lindelöf, not countable tightness.
Does there exist a topological space that has a dispersion point, is hereditarily Lindelöf, and
does not have countable tightness? -/
def Curated100Frontier10133 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10134: Space: hereditarily separable, totally separated, not countably metacompact. Does
there exist a topological space that is hereditarily separable, is totally separated, and is not
countably metacompact? -/
def Curated100Frontier10134 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10135: Space: rigid, not $d$-space, not hereditarily Lindelöf. Does there exist a
topological space that is rigid, is not a $d$-space, and is not hereditarily Lindelöf? -/
def Curated100Frontier10135 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.DSpace X) ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-10136: Space: linearly orderable, metrizable, not has a countable dispersion set. Does
there exist a topological space that is linearly orderable, is metrizable, and has no countable
dispersion set? -/
def Curated100Frontier10136 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-10137: Space: rigid, not has a countable dispersion set, not has a nontrivial convergent
sequence. Does there exist a topological space that is rigid, has no countable dispersion set,
and has no nontrivial convergent sequence? -/
def Curated100Frontier10137 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10138: Space: simply connected, not has a nontrivial convergent sequence, not locally
connected. Does there exist a topological space that is simply connected, has no nontrivial
convergent sequence, and is not locally connected? -/
def Curated100Frontier10138 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-10139: Space: simply connected, not has a nontrivial convergent sequence, not second
category. Does there exist a topological space that is simply connected, has no nontrivial
convergent sequence, and is not of second category? -/
def Curated100Frontier10139 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10140: Space: rigid, scattered, not hereditarily separable. Does there exist a
topological space that is rigid, is scattered, and is not hereditarily separable? -/
def Curated100Frontier10140 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-10141: Space: rigid, not Lindelöf, not sequential. Does there exist a topological space
that is rigid, is not Lindelöf, and is not sequential? -/
def Curated100Frontier10141 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-10142: Space: P-space, rigid, not locally compact. Does there exist a topological space
that is a P-space, is rigid, and is not locally compact? -/
def Curated100Frontier10142 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10143: Space: rigid, not locally compact, not second category. Does there exist a
topological space that is rigid, is not locally compact, and is not of second category? -/
def Curated100Frontier10143 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyCompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10144: Space: simply connected, submetrizable, not regular. Does there exist a
topological space that is simply connected, is submetrizable, and is not regular? -/
def Curated100Frontier10144 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-10145: Space: cardinality less than $\mathfrak{c}$, not torsion-free fundamental group.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$ and does not
have a torsion-free fundamental group? -/
def Curated100Frontier10145 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10146: Space: hyperconnected, not torsion-free fundamental group. Does there exist a
topological space that is hyperconnected and does not have a torsion-free fundamental group? -/
def Curated100Frontier10146 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10147: Space: P-space, not torsion-free fundamental group. Does there exist a topological
space that is a P-space and does not have a torsion-free fundamental group? -/
def Curated100Frontier10147 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10148: Space: strongly connected, not torsion-free fundamental group. Does there exist a
topological space that is strongly connected and does not have a torsion-free fundamental group? -/
def Curated100Frontier10148 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10149: Space: cardinality less than $\mathfrak{c}$, not abelian fundamental group. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$ and does not have
an abelian fundamental group? -/
def Curated100Frontier10149 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10150: Space: hyperconnected, not abelian fundamental group. Does there exist a
topological space that is hyperconnected and does not have an abelian fundamental group? -/
def Curated100Frontier10150 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10151: Space: P-space, not abelian fundamental group. Does there exist a topological
space that is a P-space and does not have an abelian fundamental group? -/
def Curated100Frontier10151 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10152: Space: strongly connected, not abelian fundamental group. Does there exist a
topological space that is strongly connected and does not have an abelian fundamental group? -/
def Curated100Frontier10152 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10153: Space: not abelian fundamental group, not has a nontrivial convergent sequence.
Does there exist a topological space that does not have an abelian fundamental group and has no
nontrivial convergent sequence? -/
def Curated100Frontier10153 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10154: Space: cardinality less than $\mathfrak{c}$, not aspherical. Does there exist a
topological space that has cardinality less than $\mathfrak{c}$ and is not aspherical? -/
def Curated100Frontier10154 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-10155: Space: hyperconnected, not aspherical. Does there exist a topological space that
is hyperconnected and is not aspherical? -/
def Curated100Frontier10155 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-10156: Space: P-space, not aspherical. Does there exist a topological space that is a
P-space and is not aspherical? -/
def Curated100Frontier10156 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-10157: Space: strongly connected, not aspherical. Does there exist a topological space
that is strongly connected and is not aspherical? -/
def Curated100Frontier10157 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-10158: Space: not aspherical, not has a nontrivial convergent sequence. Does there exist
a topological space that is not aspherical and has no nontrivial convergent sequence? -/
def Curated100Frontier10158 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10159: Space: not has a nontrivial convergent sequence, not torsion-free fundamental
group. Does there exist a topological space that has no nontrivial convergent sequence and does
not have a torsion-free fundamental group? -/
def Curated100Frontier10159 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10160: Space: anticompact, regular, not completely regular. Does there exist a
topological space that is anticompact, is regular, and is not completely regular? -/
def Curated100Frontier10160 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    RegularSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-10161: Space: cardinality less than $\mathfrak{c}$, countably compact, not sequentially
compact. Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is
countably compact, and is not sequentially compact? -/
def Curated100Frontier10161 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    CountablyCompactSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-10162: Space: completely normal, hyperconnected, not locally compact. Does there exist a
topological space that is completely normal, is hyperconnected, and is not locally compact? -/
def Curated100Frontier10162 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    PreirreducibleSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10163: Space: completely normal, locally relatively compact, not countably paracompact.
Does there exist a topological space that is completely normal, is locally relatively compact,
and is not countably paracompact? -/
def Curated100Frontier10163 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10164: Space: completely regular, pseudocompact, not countably metacompact. Does there
exist a topological space that is completely regular, is pseudocompact, and is not countably
metacompact? -/
def Curated100Frontier10164 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10165: Space: countably paracompact, has a σ-locally finite base, not metacompact. Does
there exist a topological space that is countably paracompact, has a σ-locally finite base, and
is not metacompact? -/
def Curated100Frontier10165 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyParacompactSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10166: Space: extremally disconnected, locally relatively compact, not paracompact. Does
there exist a topological space that is extremally disconnected, is locally relatively compact,
and is not paracompact? -/
def Curated100Frontier10166 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-10167: Space: extremally disconnected, totally disconnected, not unique sequential
limits. Does there exist a topological space that is extremally disconnected, is totally
disconnected, and does not have unique sequential limits? -/
def Curated100Frontier10167 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.UniqueSequentialLimitsSpace X)

/-- TBE-OP-10168: Space: has a countable dispersion set, locally injectively path connected, not T₀.
Does there exist a topological space that has a countable dispersion set, is locally injectively
path connected, and is not T₀? -/
def Curated100Frontier10168 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    ¬(T0Space X)

/-- TBE-OP-10169: Space: has a countable dispersion set, ultraconnected, not Lindelöf. Does there
exist a topological space that has a countable dispersion set, is ultraconnected, and is not
Lindelöf? -/
def Curated100Frontier10169 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-10170: Space: hyperconnected, metacompact, not Lindelöf. Does there exist a topological
space that is hyperconnected, is metacompact, and is not Lindelöf? -/
def Curated100Frontier10170 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.MetacompactSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-10171: Space: limit point compact, scattered, not pseudocompact. Does there exist a
topological space that is limit point compact, is scattered, and is not pseudocompact? -/
def Curated100Frontier10171 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10172: Space: locally relatively compact, strongly connected, not paracompact. Does there
exist a topological space that is locally relatively compact, is strongly connected, and is not
paracompact? -/
def Curated100Frontier10172 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-10173: Space: has a dispersion point, semiregular, not coherent. Does there exist a
topological space that has a dispersion point, is semiregular, and is not coherent? -/
def Curated100Frontier10173 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10174: Space: normal, semiregular, not coherent. Does there exist a topological space
that is normal, is semiregular, and is not coherent? -/
def Curated100Frontier10174 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10175: Space: functionally Hausdorff, pseudocompact, not countably metacompact. Does
there exist a topological space that is functionally Hausdorff, is pseudocompact, and is not
countably metacompact? -/
def Curated100Frontier10175 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10176: Space: pseudocompact, totally separated, not countably metacompact. Does there
exist a topological space that is pseudocompact, is totally separated, and is not countably
metacompact? -/
def Curated100Frontier10176 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10177: Space: locally relatively compact, sequentially discrete, not countably
paracompact. Does there exist a topological space that is locally relatively compact, is
sequentially discrete, and is not countably paracompact? -/
def Curated100Frontier10177 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10178: Space: regular, sequentially discrete, not functionally Hausdorff. Does there
exist a topological space that is regular, is sequentially discrete, and is not functionally
Hausdorff? -/
def Curated100Frontier10178 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-10179: Space: perfectly normal, sequentially discrete, not metacompact. Does there exist
a topological space that is perfectly normal, is sequentially discrete, and is not metacompact? -/
def Curated100Frontier10179 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10180: Space: Alexandrov, not aspherical. Does there exist a topological space that is
Alexandrov and is not aspherical? -/
def Curated100Frontier10180 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-10181: Space: Alexandrov, not torsion-free fundamental group. Does there exist a
topological space that is Alexandrov and does not have a torsion-free fundamental group? -/
def Curated100Frontier10181 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10182: Space: anticompact, not aspherical. Does there exist a topological space that is
anticompact and is not aspherical? -/
def Curated100Frontier10182 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-10183: Space: anticompact, not torsion-free fundamental group. Does there exist a
topological space that is anticompact and does not have a torsion-free fundamental group? -/
def Curated100Frontier10183 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10184: Space: Alexandrov, not abelian fundamental group. Does there exist a topological
space that is Alexandrov and does not have an abelian fundamental group? -/
def Curated100Frontier10184 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10185: Space: anticompact, not abelian fundamental group. Does there exist a topological
space that is anticompact and does not have an abelian fundamental group? -/
def Curated100Frontier10185 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10186: Space: biconnected, not abelian fundamental group. Does there exist a topological
space that is biconnected and does not have an abelian fundamental group? -/
def Curated100Frontier10186 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10187: Space: countable, not abelian fundamental group. Does there exist a topological
space that is countable and does not have an abelian fundamental group? -/
def Curated100Frontier10187 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10188: Space: linearly orderable, not countably metacompact. Does there exist a
topological space that is linearly orderable and is not countably metacompact? -/
def Curated100Frontier10188 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10189: Space: admits a topological group structure, connected, contains a copy of
$\beta\mathbb{N}$. Does there exist a topological space that admits a topological group
structure, is connected, and contains a copy of $\beta\mathbb{N}$? -/
def Curated100Frontier10189 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    PreconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X

/-- TBE-OP-10190: Space: admits a topological group structure, P-space, not radial. Does there exist
a topological space that admits a topological group structure, is a P-space, and is not radial? -/
def Curated100Frontier10190 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10191: Space: admits a topological group structure, metacompact, not countably
paracompact. Does there exist a topological space that admits a topological group structure, is
metacompact, and is not countably paracompact? -/
def Curated100Frontier10191 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.MetacompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10192: Space: admits a topological group structure, not countably paracompact, not has a
nontrivial convergent sequence. Does there exist a topological space that admits a topological
group structure, is not countably paracompact, and has no nontrivial convergent sequence? -/
def Curated100Frontier10192 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10193: Space: admits a topological group structure, not has a nontrivial convergent
sequence, not zero-dimensional. Does there exist a topological space that admits a topological
group structure, has no nontrivial convergent sequence, and is not zero-dimensional? -/
def Curated100Frontier10193 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-10194: Space: Alexandrov, Noetherian, not weight at most $\mathfrak{c}$. Does there exist
a topological space that is Alexandrov, is Noetherian, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10194 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10195: Space: anticompact, hereditarily paracompact, not Baire. Does there exist a
topological space that is anticompact, is hereditarily paracompact, and is not a Baire space? -/
def Curated100Frontier10195 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10196: Space: arc connected, rigid, not countable chain condition. Does there exist a
topological space that is arc connected, is rigid, and does not satisfy the countable chain
condition? -/
def Curated100Frontier10196 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-10197: Space: arc connected, rigid, not countably metacompact. Does there exist a
topological space that is arc connected, is rigid, and is not countably metacompact? -/
def Curated100Frontier10197 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10198: Space: arc connected, rigid, not fully T₄. Does there exist a topological space
that is arc connected, is rigid, and is not fully T₄? -/
def Curated100Frontier10198 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-10199: Space: arc connected, rigid, not hereditarily paracompact. Does there exist a
topological space that is arc connected, is rigid, and is not hereditarily paracompact? -/
def Curated100Frontier10199 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-10200: Space: biconnected, countable dense homogeneous, not sober. Does there exist a
topological space that is biconnected, is countable dense homogeneous, and is not sober? -/
def Curated100Frontier10200 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10201: Space: biconnected, not countable chain condition, not sober. Does there exist a
topological space that is biconnected, does not satisfy the countable chain condition, and is
not sober? -/
def Curated100Frontier10201 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10202: Space: biconnected, hereditarily Lindelöf, not countable tightness. Does there
exist a topological space that is biconnected, is hereditarily Lindelöf, and does not have
countable tightness? -/
def Curated100Frontier10202 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10203: Space: cardinality at most $2^{\mathfrak{c}}$, P-space, not radial. Does there
exist a topological space that has cardinality at most $2^{\mathfrak{c}}$, is a P-space, and is
not radial? -/
def Curated100Frontier10203 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10204: Space: cardinality at most $2^{\mathfrak{c}}$, rigid, not coherent. Does there
exist a topological space that has cardinality at most $2^{\mathfrak{c}}$, is rigid, and is not
coherent? -/
def Curated100Frontier10204 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10205: Space: cardinality equal to $\mathfrak{c}$, fixed-point property, sequentially
discrete. Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, has
the fixed-point property, and is sequentially discrete? -/
def Curated100Frontier10205 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-10206: Space: cardinality equal to $\mathfrak{c}$, realcompact, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is realcompact, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10206 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10207: Space: cardinality equal to $\mathfrak{c}$, rigid, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is rigid, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10207 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10208: Space: compact, sequentially discrete, not countable dense homogeneous. Does there
exist a topological space that is compact, is sequentially discrete, and is not countable dense
homogeneous? -/
def Curated100Frontier10208 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-10209: Space: completely normal, not has a nontrivial convergent sequence, not
well-filtered. Does there exist a topological space that is completely normal, has no nontrivial
convergent sequence, and is not well-filtered? -/
def Curated100Frontier10209 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10210: Space: contains a copy of $\beta\mathbb{N}$, sequentially compact, T₁. Does there
exist a topological space that contains a copy of $\beta\mathbb{N}$, is sequentially compact,
and is T₁? -/
def Curated100Frontier10210 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    SeqCompactSpace X ∧
    T1Space X

/-- TBE-OP-10211: Space: contains a copy of $\beta\mathbb{N}$, strongly connected, Urysohn. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is strongly
connected, and is Urysohn? -/
def Curated100Frontier10211 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    T25Space X

/-- TBE-OP-10212: Space: core-compact, countably paracompact, not weakly locally compact. Does there
exist a topological space that is core-compact, is countably paracompact, and is not weakly
locally compact? -/
def Curated100Frontier10212 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.CountablyParacompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10213: Space: core-compact, fully T₄, not weakly locally compact. Does there exist a
topological space that is core-compact, is fully T₄, and is not weakly locally compact? -/
def Curated100Frontier10213 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.FullyT4Space X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10214: Space: core-compact, hereditarily paracompact, not weakly locally compact. Does
there exist a topological space that is core-compact, is hereditarily paracompact, and is not
weakly locally compact? -/
def Curated100Frontier10214 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10215: Space: countably paracompact, KC square, not sober. Does there exist a topological
space that is countably paracompact, has a KC square, and is not sober? -/
def Curated100Frontier10215 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyParacompactSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10216: Space: first countable, hereditarily Lindelöf, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is first countable, is hereditarily Lindelöf, and does
not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10216 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FirstCountableTopology X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10217: Space: fixed-point property, perfectly normal, not Fréchet–Urysohn. Does there
exist a topological space that has the fixed-point property, is perfectly normal, and is not
Fréchet–Urysohn? -/
def Curated100Frontier10217 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    PerfectlyNormalSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-10218: Space: fixed-point property, not has a nontrivial convergent sequence, not
separable. Does there exist a topological space that has the fixed-point property, has no
nontrivial convergent sequence, and is not separable? -/
def Curated100Frontier10218 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10219: Space: fixed-point property, not has a nontrivial convergent sequence, not
strongly connected. Does there exist a topological space that has the fixed-point property, has
no nontrivial convergent sequence, and is not strongly connected? -/
def Curated100Frontier10219 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-10220: Space: fixed-point property, not limit point compact, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not limit
point compact, and does not have a torsion-free fundamental group? -/
def Curated100Frontier10220 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10221: Space: fixed-point property, semiregular, not normal. Does there exist a
topological space that has the fixed-point property, is semiregular, and is not normal? -/
def Curated100Frontier10221 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-10222: Space: fixed-point property, scattered, not pseudocompact. Does there exist a
topological space that has the fixed-point property, is scattered, and is not pseudocompact? -/
def Curated100Frontier10222 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10223: Space: fixed-point property, not pseudocompact, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not
pseudocompact, and does not have a torsion-free fundamental group? -/
def Curated100Frontier10223 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.PseudocompactSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10224: Space: fixed-point property, submetrizable, not radial. Does there exist a
topological space that has the fixed-point property, is submetrizable, and is not radial? -/
def Curated100Frontier10224 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10225: Space: fixed-point property, not sequentially compact, not torsion-free
fundamental group. Does there exist a topological space that has the fixed-point property, is
not sequentially compact, and does not have a torsion-free fundamental group? -/
def Curated100Frontier10225 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(SeqCompactSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10226: Space: hereditarily paracompact, unique sequential limits, not sober. Does there
exist a topological space that is hereditarily paracompact, has unique sequential limits, and is
not sober? -/
def Curated100Frontier10226 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10227: Space: KC square, semiregular, not sober. Does there exist a topological space
that has a KC square, is semiregular, and is not sober? -/
def Curated100Frontier10227 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10228: Space: Noetherian, semiregular, not radial. Does there exist a topological space
that is Noetherian, is semiregular, and is not radial? -/
def Curated100Frontier10228 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10229: Space: rigid, not sober, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is rigid, is not sober, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10229 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SoberSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10230: Space: simply connected, not arc connected, not pseudocompact. Does there exist a
topological space that is simply connected, is not arc connected, and is not pseudocompact? -/
def Curated100Frontier10230 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10231: Space: fixed-point property, not aspherical, not limit point compact. Does there
exist a topological space that has the fixed-point property, is not aspherical, and is not limit
point compact? -/
def Curated100Frontier10231 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-10232: Space: fixed-point property, not aspherical, not pseudocompact. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not
pseudocompact? -/
def Curated100Frontier10232 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10233: Space: fixed-point property, not aspherical, not sequentially compact. Does there
exist a topological space that has the fixed-point property, is not aspherical, and is not
sequentially compact? -/
def Curated100Frontier10233 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-10234: Space: fixed-point property, not aspherical, not countable chain condition. Does
there exist a topological space that has the fixed-point property, is not aspherical, and does
not satisfy the countable chain condition? -/
def Curated100Frontier10234 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-10235: Space: biconnected, submetrizable, not Baire. Does there exist a topological space
that is biconnected, is submetrizable, and is not a Baire space? -/
def Curated100Frontier10235 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10236: Space: hereditarily paracompact, sequentially discrete, not Baire. Does there
exist a topological space that is hereditarily paracompact, is sequentially discrete, and is not
a Baire space? -/
def Curated100Frontier10236 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10237: Space: P-space, Urysohn, not Baire. Does there exist a topological space that is a
P-space, is Urysohn, and is not a Baire space? -/
def Curated100Frontier10237 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    T25Space X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10238: Space: rigid, not Baire, not completely normal. Does there exist a topological
space that is rigid, is not a Baire space, and is not completely normal? -/
def Curated100Frontier10238 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-10239: Space: connected, linearly orderable, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is connected, is linearly orderable, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10239 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreconnectedSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10240: Space: first countable, realcompact, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is first countable, is realcompact, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10240 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FirstCountableTopology X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10241: Space: realcompact, submetrizable, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is realcompact, is submetrizable, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10241 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10242: Space: totally disconnected, not cardinality at most $2^{\mathfrak{c}}$, not
countable dense homogeneous. Does there exist a topological space that is totally disconnected,
does not have cardinality at most $2^{\mathfrak{c}}$, and is not countable dense homogeneous? -/
def Curated100Frontier10242 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TotallyDisconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-10243: Space: rigid, not cardinality at most $2^{\mathfrak{c}}$, not $d$-space. Does
there exist a topological space that is rigid, does not have cardinality at most
$2^{\mathfrak{c}}$, and is not a $d$-space? -/
def Curated100Frontier10243 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-10244: Space: hereditarily Lindelöf, unique sequential limits, not coherent. Does there
exist a topological space that is hereditarily Lindelöf, has unique sequential limits, and is
not coherent? -/
def Curated100Frontier10244 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10245: Space: rigid, not connected, not second category. Does there exist a topological
space that is rigid, is not connected, and is not of second category? -/
def Curated100Frontier10245 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(PreconnectedSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10246: Space: finite, simply connected, not contractible. Does there exist a topological
space that is finite, is simply connected, and is not contractible? -/
def Curated100Frontier10246 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Finite X ∧
    SimplyConnectedSpace X ∧
    ¬(ContractibleSpace X)

/-- TBE-OP-10247: Space: fixed-point property, not countable chain condition, not torsion-free
fundamental group. Does there exist a topological space that has the fixed-point property, does
not satisfy the countable chain condition, and does not have a torsion-free fundamental group? -/
def Curated100Frontier10247 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10248: Space: rigid, not countable chain condition, not $d$-space. Does there exist a
topological space that is rigid, does not satisfy the countable chain condition, and is not a
$d$-space? -/
def Curated100Frontier10248 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-10249: Space: submetrizable, not countable dense homogeneous, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is submetrizable, is not countable
dense homogeneous, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10249 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10250: Space: has a countable dispersion set, hereditarily Lindelöf, not countable
tightness. Does there exist a topological space that has a countable dispersion set, is
hereditarily Lindelöf, and does not have countable tightness? -/
def Curated100Frontier10250 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10251: Space: first countable, realcompact, not countably metacompact. Does there exist a
topological space that is first countable, is realcompact, and is not countably metacompact? -/
def Curated100Frontier10251 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FirstCountableTopology X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10252: Space: hereditarily separable, sequentially discrete, not countably metacompact.
Does there exist a topological space that is hereditarily separable, is sequentially discrete,
and is not countably metacompact? -/
def Curated100Frontier10252 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10253: Space: locally arc connected, rigid, not countably metacompact. Does there exist a
topological space that is locally arc connected, is rigid, and is not countably metacompact? -/
def Curated100Frontier10253 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10254: Space: submetrizable, zero-dimensional, not countably metacompact. Does there
exist a topological space that is submetrizable, is zero-dimensional, and is not countably
metacompact? -/
def Curated100Frontier10254 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SubmetrizableSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10255: Space: rigid, not $d$-space, not Lindelöf. Does there exist a topological space
that is rigid, is not a $d$-space, and is not Lindelöf? -/
def Curated100Frontier10255 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.DSpace X) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-10256: Space: homogeneous, ultraconnected, not first countable. Does there exist a
topological space that is homogeneous, is ultraconnected, and is not first countable? -/
def Curated100Frontier10256 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-10257: Space: locally arc connected, rigid, not fully T₄. Does there exist a topological
space that is locally arc connected, is rigid, and is not fully T₄? -/
def Curated100Frontier10257 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-10258: Space: hereditarily Lindelöf, not has a nontrivial convergent sequence, not weight
at most $\mathfrak{c}$. Does there exist a topological space that is hereditarily Lindelöf, has
no nontrivial convergent sequence, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10258 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10259: Space: perfectly normal, not has a nontrivial convergent sequence, not
zero-dimensional. Does there exist a topological space that is perfectly normal, has no
nontrivial convergent sequence, and is not zero-dimensional? -/
def Curated100Frontier10259 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-10260: Space: locally arc connected, rigid, not hereditarily paracompact. Does there
exist a topological space that is locally arc connected, is rigid, and is not hereditarily
paracompact? -/
def Curated100Frontier10260 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-10261: Space: hyperconnected, T₁, not homogeneous. Does there exist a topological space
that is hyperconnected, is T₁, and is not homogeneous? -/
def Curated100Frontier10261 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.HomogeneousSpace X)

/-- TBE-OP-10262: Space: rigid, not limit point compact, not second category. Does there exist a
topological space that is rigid, is not limit point compact, and is not of second category? -/
def Curated100Frontier10262 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10263: Space: admits a topological group structure, anticompact, not metacompact. Does
there exist a topological space that admits a topological group structure, is anticompact, and
is not metacompact? -/
def Curated100Frontier10263 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.AnticompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10264: Space: admits a topological group structure, cardinality equal to $\mathfrak{c}$,
not countably metacompact. Does there exist a topological space that admits a topological group
structure, has cardinality equal to $\mathfrak{c}$, and is not countably metacompact? -/
def Curated100Frontier10264 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10265: Space: admits a topological group structure, cardinality equal to $\mathfrak{c}$,
not countably paracompact. Does there exist a topological space that admits a topological group
structure, has cardinality equal to $\mathfrak{c}$, and is not countably paracompact? -/
def Curated100Frontier10265 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10266: Space: admits a topological group structure, countably compact, not normal. Does
there exist a topological space that admits a topological group structure, is countably compact,
and is not normal? -/
def Curated100Frontier10266 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    CountablyCompactSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-10267: Space: admits a topological group structure, metacompact, not normal. Does there
exist a topological space that admits a topological group structure, is metacompact, and is not
normal? -/
def Curated100Frontier10267 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.MetacompactSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-10268: Space: admits a topological group structure, metacompact, not paracompact. Does
there exist a topological space that admits a topological group structure, is metacompact, and
is not paracompact? -/
def Curated100Frontier10268 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.MetacompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-10269: Space: admits a topological group structure, sequentially discrete, not
zero-dimensional. Does there exist a topological space that admits a topological group
structure, is sequentially discrete, and is not zero-dimensional? -/
def Curated100Frontier10269 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-10270: Space: admits a topological group structure, sequentially discrete, not
anticompact. Does there exist a topological space that admits a topological group structure, is
sequentially discrete, and is not anticompact? -/
def Curated100Frontier10270 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-10271: Space: admits a topological group structure, P-space, not Baire. Does there exist
a topological space that admits a topological group structure, is a P-space, and is not a Baire
space? -/
def Curated100Frontier10271 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10272: Space: admits a topological group structure, P-space, not metacompact. Does there
exist a topological space that admits a topological group structure, is a P-space, and is not
metacompact? -/
def Curated100Frontier10272 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10273: Space: admits a topological group structure, submetrizable, not metacompact. Does
there exist a topological space that admits a topological group structure, is submetrizable, and
is not metacompact? -/
def Curated100Frontier10273 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10274: Space: Alexandrov, biconnected, not coherent. Does there exist a topological space
that is Alexandrov, is biconnected, and is not coherent? -/
def Curated100Frontier10274 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10275: Space: Alexandrov, fixed-point property, not simply connected. Does there exist a
topological space that is Alexandrov, has the fixed-point property, and is not simply connected? -/
def Curated100Frontier10275 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(SimplyConnectedSpace X)

/-- TBE-OP-10276: Space: Alexandrov, locally relatively compact, not metacompact. Does there exist a
topological space that is Alexandrov, is locally relatively compact, and is not metacompact? -/
def Curated100Frontier10276 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10277: Space: Alexandrov, fixed-point property, not contractible. Does there exist a
topological space that is Alexandrov, has the fixed-point property, and is not contractible? -/
def Curated100Frontier10277 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(ContractibleSpace X)

/-- TBE-OP-10278: Space: Alexandrov, semiregular, not paracompact. Does there exist a topological
space that is Alexandrov, is semiregular, and is not paracompact? -/
def Curated100Frontier10278 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-10279: Space: anticompact, hereditarily Lindelöf, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is anticompact, is hereditarily Lindelöf, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier10279 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10280: Space: anticompact, realcompact, not countably metacompact. Does there exist a
topological space that is anticompact, is realcompact, and is not countably metacompact? -/
def Curated100Frontier10280 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10281: Space: injectively path connected, KC, not sober. Does there exist a topological
space that is injectively path connected, is KC, and is not sober? -/
def Curated100Frontier10281 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10282: Space: arc connected, rigid, not separable. Does there exist a topological space
that is arc connected, is rigid, and is not separable? -/
def Curated100Frontier10282 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10283: Space: arc connected, submetrizable, not countable tightness. Does there exist a
topological space that is arc connected, is submetrizable, and does not have countable
tightness? -/
def Curated100Frontier10283 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10284: Space: arc connected, rigid, not countably paracompact. Does there exist a
topological space that is arc connected, is rigid, and is not countably paracompact? -/
def Curated100Frontier10284 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10285: Space: arc connected, rigid, not metacompact. Does there exist a topological space
that is arc connected, is rigid, and is not metacompact? -/
def Curated100Frontier10285 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10286: Space: injectively path connected, unique sequential limits, not sober. Does there
exist a topological space that is injectively path connected, has unique sequential limits, and is
not sober? -/
def Curated100Frontier10286 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10287: Space: biconnected, core-compact, not pseudocompact. Does there exist a
topological space that is biconnected, is core-compact, and is not pseudocompact? -/
def Curated100Frontier10287 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10288: Space: biconnected, fully normal, not submetrizable. Does there exist a
topological space that is biconnected, is fully normal, and is not submetrizable? -/
def Curated100Frontier10288 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-10289: Space: biconnected, hereditarily separable, not Lindelöf. Does there exist a
topological space that is biconnected, is hereditarily separable, and is not Lindelöf? -/
def Curated100Frontier10289 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-10290: Space: biconnected, homogeneous, not metacompact. Does there exist a topological
space that is biconnected, is homogeneous, and is not metacompact? -/
def Curated100Frontier10290 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10291: Space: biconnected, homogeneous, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is biconnected, is homogeneous, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10291 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10292: Space: biconnected, realcompact, not submetrizable. Does there exist a topological
space that is biconnected, is realcompact, and is not submetrizable? -/
def Curated100Frontier10292 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-10293: Space: biconnected, homogeneous, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is biconnected, is homogeneous, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10293 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10294: Space: biconnected, realcompact, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is biconnected, is realcompact, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10294 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10295: Space: biconnected, P-space, not coherent. Does there exist a topological space
that is biconnected, is a P-space, and is not coherent? -/
def Curated100Frontier10295 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10296: Space: biconnected, realcompact, not countable chain condition. Does there exist a
topological space that is biconnected, is realcompact, and does not satisfy the countable chain
condition? -/
def Curated100Frontier10296 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-10297: Space: biconnected, realcompact, not radial. Does there exist a topological space
that is biconnected, is realcompact, and is not radial? -/
def Curated100Frontier10297 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10298: Space: biconnected, not sober, not strongly connected. Does there exist a
topological space that is biconnected, is not sober, and is not strongly connected? -/
def Curated100Frontier10298 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.SoberSpace X) ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-10299: Space: cardinality less than $\mathfrak{c}$, rigid, not coherent. Does there exist
a topological space that has cardinality less than $\mathfrak{c}$, is rigid, and is not
coherent? -/
def Curated100Frontier10299 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10300: Space: cardinality less than $\mathfrak{c}$, rigid, not locally path connected.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is rigid,
and is not locally path connected? -/
def Curated100Frontier10300 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-10301: Space: compact, hereditarily paracompact, not sequentially compact. Does there
exist a topological space that is compact, is hereditarily paracompact, and is not sequentially
compact? -/
def Curated100Frontier10301 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-10302: Space: completely normal, fixed-point property, not countably metacompact. Does
there exist a topological space that is completely normal, has the fixed-point property, and is
not countably metacompact? -/
def Curated100Frontier10302 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10303: Space: contains a copy of $\beta\mathbb{N}$, homogeneous, sequentially discrete.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is homogeneous,
and is sequentially discrete? -/
def Curated100Frontier10303 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-10304: Space: contains a copy of $\beta\mathbb{N}$, sequentially discrete, strongly
connected. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
sequentially discrete, and is strongly connected? -/
def Curated100Frontier10304 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    TopologyByExample.StronglyConnectedSpace X

/-- TBE-OP-10305: Space: contains a copy of $\beta\mathbb{N}$, strongly connected, totally path
disconnected. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
strongly connected, and is totally path disconnected? -/
def Curated100Frontier10305 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X

/-- TBE-OP-10306: Space: contractible, homogeneous, not metacompact. Does there exist a topological
space that is contractible, is homogeneous, and is not metacompact? -/
def Curated100Frontier10306 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10307: Space: contractible, submetrizable, not realcompact. Does there exist a
topological space that is contractible, is submetrizable, and is not realcompact? -/
def Curated100Frontier10307 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-10308: Space: core-compact, fully T₄, not locally relatively compact. Does there exist a
topological space that is core-compact, is fully T₄, and is not locally relatively compact? -/
def Curated100Frontier10308 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.FullyT4Space X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-10309: Space: core-compact, hereditarily paracompact, not locally relatively compact.
Does there exist a topological space that is core-compact, is hereditarily paracompact, and is
not locally relatively compact? -/
def Curated100Frontier10309 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-10310: Space: core-compact, sequentially discrete, not countably metacompact. Does there
exist a topological space that is core-compact, is sequentially discrete, and is not countably
metacompact? -/
def Curated100Frontier10310 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10311: Space: core-compact, P-space, not locally connected. Does there exist a
topological space that is core-compact, is a P-space, and is not locally connected? -/
def Curated100Frontier10311 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-10312: Space: countably paracompact, submetrizable, not regular. Does there exist a
topological space that is countably paracompact, is submetrizable, and is not regular? -/
def Curated100Frontier10312 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyParacompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-10313: Space: CW-complex, fixed-point property, not Fréchet–Urysohn. Does there exist a
topological space that is a CW-complex, has the fixed-point property, and is not
Fréchet–Urysohn? -/
def Curated100Frontier10313 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-10314: Space: CW-complex, has a countable dispersion set, not Fréchet–Urysohn. Does there
exist a topological space that is a CW-complex, has a countable dispersion set, and is not
Fréchet–Urysohn? -/
def Curated100Frontier10314 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-10315: Space: fixed-point property, P-space, not simply connected. Does there exist a
topological space that has the fixed-point property, is a P-space, and is not simply connected? -/
def Curated100Frontier10315 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.PSpace X ∧
    ¬(SimplyConnectedSpace X)

/-- TBE-OP-10316: Space: fixed-point property, scattered, not strongly connected. Does there exist a
topological space that has the fixed-point property, is scattered, and is not strongly
connected? -/
def Curated100Frontier10316 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-10317: Space: fixed-point property, not hereditarily Lindelöf, not torsion-free
fundamental group. Does there exist a topological space that has the fixed-point property, is
not hereditarily Lindelöf, and does not have a torsion-free fundamental group? -/
def Curated100Frontier10317 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(HereditarilyLindelofSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10318: Space: fixed-point property, not locally arc connected, not torsion-free
fundamental group. Does there exist a topological space that has the fixed-point property, is
not locally arc connected, and does not have a torsion-free fundamental group? -/
def Curated100Frontier10318 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.LocallyArcConnectedSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10319: Space: fixed-point property, not locally relatively compact, not torsion-free
fundamental group. Does there exist a topological space that has the fixed-point property, is
not locally relatively compact, and does not have a torsion-free fundamental group? -/
def Curated100Frontier10319 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10320: Space: fully normal, has a dispersion point, not submetrizable. Does there exist a
topological space that is fully normal, has a dispersion point, and is not submetrizable? -/
def Curated100Frontier10320 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-10321: Space: has a countable dispersion set, hereditarily separable, not Lindelöf. Does
there exist a topological space that has a countable dispersion set, is hereditarily separable,
and is not Lindelöf? -/
def Curated100Frontier10321 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-10322: Space: has a countable dispersion set, locally arc connected, not radial. Does
there exist a topological space that has a countable dispersion set, is locally arc connected,
and is not radial? -/
def Curated100Frontier10322 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10323: Space: has a dispersion point, realcompact, not submetrizable. Does there exist a
topological space that has a dispersion point, is realcompact, and is not submetrizable? -/
def Curated100Frontier10323 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-10324: Space: has a dispersion point, realcompact, not radial. Does there exist a
topological space that has a dispersion point, is realcompact, and is not radial? -/
def Curated100Frontier10324 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10325: Space: has a dispersion point, submetrizable, not realcompact. Does there exist a
topological space that has a dispersion point, is submetrizable, and is not realcompact? -/
def Curated100Frontier10325 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-10326: Space: hereditarily paracompact, unique sequential limits, not well-filtered. Does
there exist a topological space that is hereditarily paracompact, has unique sequential limits,
and is not well-filtered? -/
def Curated100Frontier10326 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10327: Space: hereditarily paracompact, pseudocompact, not limit point compact. Does
there exist a topological space that is hereditarily paracompact, is pseudocompact, and is not
limit point compact? -/
def Curated100Frontier10327 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.PseudocompactSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-10328: Space: hereditarily paracompact, weakly locally compact, not locally relatively
compact. Does there exist a topological space that is hereditarily paracompact, is weakly
locally compact, and is not locally relatively compact? -/
def Curated100Frontier10328 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-10329: Space: homogeneous, Noetherian, not radial. Does there exist a topological space
that is homogeneous, is Noetherian, and is not radial? -/
def Curated100Frontier10329 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10330: Space: homogeneous, Noetherian, not sequential. Does there exist a topological
space that is homogeneous, is Noetherian, and is not sequential? -/
def Curated100Frontier10330 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-10331: Space: homogeneous, ultraconnected, not hyperconnected. Does there exist a
topological space that is homogeneous, is ultraconnected, and is not hyperconnected? -/
def Curated100Frontier10331 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(PreirreducibleSpace X)

/-- TBE-OP-10332: Space: homogeneous, locally relatively compact, not locally compact. Does there
exist a topological space that is homogeneous, is locally relatively compact, and is not locally
compact? -/
def Curated100Frontier10332 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10333: Space: homogeneous, σ-locally compact, not locally compact. Does there exist a
topological space that is homogeneous, is σ-locally compact, and is not locally compact? -/
def Curated100Frontier10333 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10334: Space: homogeneous, ultraconnected, not locally path connected. Does there exist a
topological space that is homogeneous, is ultraconnected, and is not locally path connected? -/
def Curated100Frontier10334 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-10335: Space: homogeneous, perfectly normal, not metacompact. Does there exist a
topological space that is homogeneous, is perfectly normal, and is not metacompact? -/
def Curated100Frontier10335 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10336: Space: homogeneous, totally disconnected, not semiregular. Does there exist a
topological space that is homogeneous, is totally disconnected, and is not semiregular? -/
def Curated100Frontier10336 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-10337: Space: limit point compact, sober, not pseudocompact. Does there exist a
topological space that is limit point compact, is sober, and is not pseudocompact? -/
def Curated100Frontier10337 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧
    TopologyByExample.SoberSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10338: Space: locally arc connected, rigid, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is locally arc connected, is rigid, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier10338 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10339: Space: locally arc connected, rigid, not metacompact. Does there exist a
topological space that is locally arc connected, is rigid, and is not metacompact? -/
def Curated100Frontier10339 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10340: Space: Noetherian, rigid, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is Noetherian, is rigid, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10340 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10341: Space: P-space, σ-compact, not σ-locally compact. Does there exist a topological
space that is a P-space, is σ-compact, and is not σ-locally compact? -/
def Curated100Frontier10341 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    SigmaCompactSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-10342: Space: P-space, Urysohn, not totally disconnected. Does there exist a topological
space that is a P-space, is Urysohn, and is not totally disconnected? -/
def Curated100Frontier10342 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    T25Space X ∧
    ¬(TotallyDisconnectedSpace X)

/-- TBE-OP-10343: Space: P-space, Urysohn, not totally separated. Does there exist a topological
space that is a P-space, is Urysohn, and is not totally separated? -/
def Curated100Frontier10343 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    T25Space X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-10344: Space: rigid, σ-compact, not σ-locally compact. Does there exist a topological
space that is rigid, is σ-compact, and is not σ-locally compact? -/
def Curated100Frontier10344 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    SigmaCompactSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-10345: Space: rigid, not weight at most $\mathfrak{c}$, not well-filtered. Does there
exist a topological space that is rigid, does not have weight at most $\mathfrak{c}$, and is not
well-filtered? -/
def Curated100Frontier10345 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10346: Space: semiregular, totally path disconnected, not sober. Does there exist a
topological space that is semiregular, is totally path disconnected, and is not sober? -/
def Curated100Frontier10346 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10347: Space: sequentially discrete, strongly connected, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is sequentially discrete, is strongly
connected, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10347 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10348: Space: strongly connected, Urysohn, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is strongly connected, is Urysohn, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier10348 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.StronglyConnectedSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10349: Space: fixed-point property, not aspherical, not hereditarily Lindelöf. Does there
exist a topological space that has the fixed-point property, is not aspherical, and is not
hereditarily Lindelöf? -/
def Curated100Frontier10349 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-10350: Space: fixed-point property, not aspherical, not locally arc connected. Does there
exist a topological space that has the fixed-point property, is not aspherical, and is not
locally arc connected? -/
def Curated100Frontier10350 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.LocallyArcConnectedSpace X)

/-- TBE-OP-10351: Space: fixed-point property, not aspherical, not locally relatively compact. Does
there exist a topological space that has the fixed-point property, is not aspherical, and is not
locally relatively compact? -/
def Curated100Frontier10351 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-10352: Space: fixed-point property, not aspherical, not Baire. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not a Baire
space? -/
def Curated100Frontier10352 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(BaireSpace X)

/-- TBE-OP-10353: Space: core-compact, semiregular, not Baire. Does there exist a topological space
that is core-compact, is semiregular, and is not a Baire space? -/
def Curated100Frontier10353 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10354: Space: core-compact, unique sequential limits, not Baire. Does there exist a
topological space that is core-compact, has unique sequential limits, and is not a Baire space? -/
def Curated100Frontier10354 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10355: Space: core-compact, not Baire, not has a nontrivial convergent sequence. Does
there exist a topological space that is core-compact, is not a Baire space, and has no
nontrivial convergent sequence? -/
def Curated100Frontier10355 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10356: Space: fixed-point property, not Baire, not torsion-free fundamental group. Does
there exist a topological space that has the fixed-point property, is not a Baire space, and
does not have a torsion-free fundamental group? -/
def Curated100Frontier10356 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10357: Space: locally relatively compact, sequentially discrete, not Baire. Does there
exist a topological space that is locally relatively compact, is sequentially discrete, and is
not a Baire space? -/
def Curated100Frontier10357 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10358: Space: sequentially compact, totally disconnected, not Baire. Does there exist a
topological space that is sequentially compact, is totally disconnected, and is not a Baire
space? -/
def Curated100Frontier10358 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SeqCompactSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10359: Space: sequentially discrete, σ-locally compact, not Baire. Does there exist a
topological space that is sequentially discrete, is σ-locally compact, and is not a Baire space? -/
def Curated100Frontier10359 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(BaireSpace X)

/-- TBE-OP-10360: Space: sequentially discrete, submetrizable, not Baire. Does there exist a
topological space that is sequentially discrete, is submetrizable, and is not a Baire space? -/
def Curated100Frontier10360 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10361: Space: rigid, not Baire, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is rigid, is not a Baire space, and does not have cardinality at
most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10361 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10362: Space: locally compact, not Baire, not has a nontrivial convergent sequence. Does
there exist a topological space that is locally compact, is not a Baire space, and has no
nontrivial convergent sequence? -/
def Curated100Frontier10362 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10363: Space: locally relatively compact, not Baire, not has a nontrivial convergent
sequence. Does there exist a topological space that is locally relatively compact, is not a
Baire space, and has no nontrivial convergent sequence? -/
def Curated100Frontier10363 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10364: Space: σ-locally compact, not Baire, not has a nontrivial convergent sequence.
Does there exist a topological space that is σ-locally compact, is not a Baire space, and has no
nontrivial convergent sequence? -/
def Curated100Frontier10364 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10365: Space: rigid, not Baire, not Lindelöf. Does there exist a topological space that
is rigid, is not a Baire space, and is not Lindelöf? -/
def Curated100Frontier10365 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-10366: Space: Lindelöf, linearly orderable, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is Lindelöf, is linearly orderable, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10366 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LindelofSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10367: Space: linearly orderable, σ-locally compact, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is linearly orderable, is
σ-locally compact, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10367 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10368: Space: rigid, not cardinality at most $2^{\mathfrak{c}}$, not well-filtered. Does
there exist a topological space that is rigid, does not have cardinality at most
$2^{\mathfrak{c}}$, and is not well-filtered? -/
def Curated100Frontier10368 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10369: Space: rigid, not cardinality less than $\mathfrak{c}$, not second category. Does
there exist a topological space that is rigid, does not have cardinality less than
$\mathfrak{c}$, and is not of second category? -/
def Curated100Frontier10369 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10370: Space: rigid, not coherent, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is rigid, is not coherent, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10370 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10371: Space: semiregular, simply connected, not coherent. Does there exist a topological
space that is semiregular, is simply connected, and is not coherent? -/
def Curated100Frontier10371 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10372: Space: rigid, not coherent, not has a countable dispersion set. Does there exist a
topological space that is rigid, is not coherent, and has no countable dispersion set? -/
def Curated100Frontier10372 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-10373: Space: weight at most $\mathfrak{c}$, not coherent, not has a nontrivial
convergent sequence. Does there exist a topological space that has weight at most
$\mathfrak{c}$, is not coherent, and has no nontrivial convergent sequence? -/
def Curated100Frontier10373 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10374: Space: homogeneous, locally relatively compact, not core-compact. Does there exist
a topological space that is homogeneous, is locally relatively compact, and is not core-compact? -/
def Curated100Frontier10374 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-10375: Space: homogeneous, σ-locally compact, not core-compact. Does there exist a
topological space that is homogeneous, is σ-locally compact, and is not core-compact? -/
def Curated100Frontier10375 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-10376: Space: homogeneous, weakly locally compact, not core-compact. Does there exist a
topological space that is homogeneous, is weakly locally compact, and is not core-compact? -/
def Curated100Frontier10376 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-10377: Space: rigid, not core-compact, not second category. Does there exist a
topological space that is rigid, is not core-compact, and is not of second category? -/
def Curated100Frontier10377 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10378: Space: rigid, not countable chain condition, not well-filtered. Does there exist a
topological space that is rigid, does not satisfy the countable chain condition, and is not
well-filtered? -/
def Curated100Frontier10378 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10379: Space: has a countable dispersion set, Noetherian, not countable tightness. Does
there exist a topological space that has a countable dispersion set, is Noetherian, and does not
have countable tightness? -/
def Curated100Frontier10379 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10380: Space: hereditarily Lindelöf, totally disconnected, not countable tightness. Does
there exist a topological space that is hereditarily Lindelöf, is totally disconnected, and does
not have countable tightness? -/
def Curated100Frontier10380 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10381: Space: fixed-point property, semiregular, not countably metacompact. Does there
exist a topological space that has the fixed-point property, is semiregular, and is not
countably metacompact? -/
def Curated100Frontier10381 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10382: Space: homogeneous, simply connected, not countably metacompact. Does there exist
a topological space that is homogeneous, is simply connected, and is not countably metacompact? -/
def Curated100Frontier10382 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10383: Space: normal, realcompact, not countably metacompact. Does there exist a
topological space that is normal, is realcompact, and is not countably metacompact? -/
def Curated100Frontier10383 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10384: Space: realcompact, simply connected, not countably metacompact. Does there exist
a topological space that is realcompact, is simply connected, and is not countably metacompact? -/
def Curated100Frontier10384 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10385: Space: locally arc connected, rigid, not countably paracompact. Does there exist a
topological space that is locally arc connected, is rigid, and is not countably paracompact? -/
def Curated100Frontier10385 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10386: Space: P-space, realcompact, not countably paracompact. Does there exist a
topological space that is a P-space, is realcompact, and is not countably paracompact? -/
def Curated100Frontier10386 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10387: Space: homogeneous, Noetherian, not Fréchet–Urysohn. Does there exist a
topological space that is homogeneous, is Noetherian, and is not Fréchet–Urysohn? -/
def Curated100Frontier10387 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-10388: Space: normal, not has a nontrivial convergent sequence, not well-filtered. Does
there exist a topological space that is normal, has no nontrivial convergent sequence, and is
not well-filtered? -/
def Curated100Frontier10388 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10389: Space: weight at most $\mathfrak{c}$, not has a nontrivial convergent sequence,
not well-filtered. Does there exist a topological space that has weight at most $\mathfrak{c}$,
has no nontrivial convergent sequence, and is not well-filtered? -/
def Curated100Frontier10389 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10390: Space: homogeneous, ultraconnected, not hereditarily Lindelöf. Does there exist a
topological space that is homogeneous, is ultraconnected, and is not hereditarily Lindelöf? -/
def Curated100Frontier10390 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-10391: Space: hyperconnected, unique sequential limits, not homogeneous. Does there exist
a topological space that is hyperconnected, has unique sequential limits, and is not
homogeneous? -/
def Curated100Frontier10391 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.HomogeneousSpace X)

/-- TBE-OP-10392: Space: rigid, not Lindelöf, not well-filtered. Does there exist a topological
space that is rigid, is not Lindelöf, and is not well-filtered? -/
def Curated100Frontier10392 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10393: Space: P-space, rigid, not locally path connected. Does there exist a topological
space that is a P-space, is rigid, and is not locally path connected? -/
def Curated100Frontier10393 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-10394: Space: P-space, realcompact, not metacompact. Does there exist a topological space
that is a P-space, is realcompact, and is not metacompact? -/
def Curated100Frontier10394 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10395: Space: anticompact, Lindelöf, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is anticompact, is Lindelöf, and does not have cardinality
at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10395 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    LindelofSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10396: Space: arc connected, has a countable dispersion set, not separable. Does there
exist a topological space that is arc connected, has a countable dispersion set, and is not
separable? -/
def Curated100Frontier10396 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10397: Space: injectively path connected, KC square, not Hausdorff. Does there exist a
topological space that is injectively path connected, has a KC square, and is not Hausdorff? -/
def Curated100Frontier10397 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(T2Space X)

/-- TBE-OP-10398: Space: biconnected, locally relatively compact, not metacompact. Does there exist
a topological space that is biconnected, is locally relatively compact, and is not metacompact? -/
def Curated100Frontier10398 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10399: Space: biconnected, locally relatively compact, not pseudocompact. Does there
exist a topological space that is biconnected, is locally relatively compact, and is not
pseudocompact? -/
def Curated100Frontier10399 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10400: Space: biconnected, sequentially discrete, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is biconnected, is sequentially
discrete, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10400 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10401: Space: biconnected, semiregular, not coherent. Does there exist a topological
space that is biconnected, is semiregular, and is not coherent? -/
def Curated100Frontier10401 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10402: Space: biconnected, locally relatively compact, not countably paracompact. Does
there exist a topological space that is biconnected, is locally relatively compact, and is not
countably paracompact? -/
def Curated100Frontier10402 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10403: Space: cardinality less than $\mathfrak{c}$, locally relatively compact, not
metacompact. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
is locally relatively compact, and is not metacompact? -/
def Curated100Frontier10403 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10404: Space: compact, countable tightness, not sequentially compact. Does there exist a
topological space that is compact, has countable tightness, and is not sequentially compact? -/
def Curated100Frontier10404 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    TopologyByExample.CountablyTightSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-10405: Space: has a countable dispersion set, ultraconnected, not σ-compact. Does there
exist a topological space that has a countable dispersion set, is ultraconnected, and is not
σ-compact? -/
def Curated100Frontier10405 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-10406: Space: has a dispersion point, σ-compact, not pseudocompact. Does there exist a
topological space that has a dispersion point, is σ-compact, and is not pseudocompact? -/
def Curated100Frontier10406 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    SigmaCompactSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10407: Space: locally compact, unique sequential limits, not locally relatively compact.
Does there exist a topological space that is locally compact, has unique sequential limits, and
is not locally relatively compact? -/
def Curated100Frontier10407 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-10408: Space: locally relatively compact, has a σ-locally finite base, not metacompact.
Does there exist a topological space that is locally relatively compact, has a σ-locally finite
base, and is not metacompact? -/
def Curated100Frontier10408 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10409: Space: hyperconnected, unique sequential limits, not coherent. Does there exist a
topological space that is hyperconnected, has unique sequential limits, and is not coherent? -/
def Curated100Frontier10409 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10410: Space: locally compact, semiregular, not coherent. Does there exist a topological
space that is locally compact, is semiregular, and is not coherent? -/
def Curated100Frontier10410 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10411: Space: semiregular, strongly connected, not coherent. Does there exist a
topological space that is semiregular, is strongly connected, and is not coherent? -/
def Curated100Frontier10411 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10412: Space: regular, sequentially discrete, not completely regular. Does there exist a
topological space that is regular, is sequentially discrete, and is not completely regular? -/
def Curated100Frontier10412 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-10413: Space: locally relatively compact, normal, not countably paracompact. Does there
exist a topological space that is locally relatively compact, is normal, and is not countably
paracompact? -/
def Curated100Frontier10413 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    NormalSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10414: Space: biconnected, not has a countable dispersion set. Does there exist a
topological space that is biconnected and has no countable dispersion set? -/
def Curated100Frontier10414 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-10415: Space: completely normal, not coherent. Does there exist a topological space that
is completely normal and is not coherent? -/
def Curated100Frontier10415 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10416: Space: admits a topological group structure, anticompact, not zero-dimensional.
Does there exist a topological space that admits a topological group structure, is anticompact,
and is not zero-dimensional? -/
def Curated100Frontier10416 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.AnticompactSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-10417: Space: admits a topological group structure, cardinality equal to $\mathfrak{c}$,
not weight at most $\mathfrak{c}$. Does there exist a topological space that admits a
topological group structure, has cardinality equal to $\mathfrak{c}$, and does not have weight
at most $\mathfrak{c}$? -/
def Curated100Frontier10417 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10418: Space: admits a topological group structure, P-space, not second category. Does
there exist a topological space that admits a topological group structure, is a P-space, and is
not of second category? -/
def Curated100Frontier10418 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10419: Space: admits a topological group structure, not has a nontrivial convergent
sequence, not radial. Does there exist a topological space that admits a topological group
structure, has no nontrivial convergent sequence, and is not radial? -/
def Curated100Frontier10419 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10420: Space: admits a topological group structure, pseudocompact, not limit point
compact. Does there exist a topological space that admits a topological group structure, is
pseudocompact, and is not limit point compact? -/
def Curated100Frontier10420 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PseudocompactSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-10421: Space: admits a topological group structure, submetrizable, not normal. Does there
exist a topological space that admits a topological group structure, is submetrizable, and is
not normal? -/
def Curated100Frontier10421 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-10422: Space: Alexandrov, semiregular, not hereditarily paracompact. Does there exist a
topological space that is Alexandrov, is semiregular, and is not hereditarily paracompact? -/
def Curated100Frontier10422 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-10423: Space: injectively path connected, has a countable dispersion set, not
hereditarily separable. Does there exist a topological space that is injectively path connected, has
a countable dispersion set, and is not hereditarily separable? -/
def Curated100Frontier10423 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-10424: Space: injectively path connected, unique sequential limits, not well-filtered.
Does there exist a topological space that is injectively path connected, has unique sequential
limits, and is not well-filtered? -/
def Curated100Frontier10424 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10425: Space: biconnected, not pseudocompact, not sober. Does there exist a topological
space that is biconnected, is not pseudocompact, and is not sober? -/
def Curated100Frontier10425 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10426: Space: cardinality at most $2^{\mathfrak{c}}$, hereditarily Lindelöf, not weight
at most $\mathfrak{c}$. Does there exist a topological space that has cardinality at most
$2^{\mathfrak{c}}$, is hereditarily Lindelöf, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10426 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10427: Space: cardinality equal to $\mathfrak{c}$, rigid, not coherent. Does there exist
a topological space that has cardinality equal to $\mathfrak{c}$, is rigid, and is not coherent? -/
def Curated100Frontier10427 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10428: Space: completely metrizable, linearly orderable, not has a countable dispersion
set. Does there exist a topological space that is completely metrizable, is linearly orderable,
and has no countable dispersion set? -/
def Curated100Frontier10428 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-10429: Space: contains a copy of $\beta\mathbb{N}$, has a countable dispersion set,
locally arc connected. Does there exist a topological space that contains a copy of
$\beta\mathbb{N}$, has a countable dispersion set, and is locally arc connected? -/
def Curated100Frontier10429 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyArcConnectedSpace X

/-- TBE-OP-10430: Space: contractible, realcompact, not countably metacompact. Does there exist a
topological space that is contractible, is realcompact, and is not countably metacompact? -/
def Curated100Frontier10430 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10431: Space: contractible, locally relatively compact, not countably paracompact. Does
there exist a topological space that is contractible, is locally relatively compact, and is not
countably paracompact? -/
def Curated100Frontier10431 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10432: Space: countable chain condition, submetrizable, not weight at most
$\mathfrak{c}$. Does there exist a topological space that satisfies the countable chain
condition, is submetrizable, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10432 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10433: Space: countably paracompact, submetrizable, not semiregular. Does there exist a
topological space that is countably paracompact, is submetrizable, and is not semiregular? -/
def Curated100Frontier10433 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyParacompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-10434: Space: $d$-space, limit point compact, not pseudocompact. Does there exist a
topological space that is a $d$-space, is limit point compact, and is not pseudocompact? -/
def Curated100Frontier10434 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DSpace X ∧
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10435: Space: fixed-point property, Hausdorff, not Urysohn. Does there exist a
topological space that has the fixed-point property, is Hausdorff, and is not Urysohn? -/
def Curated100Frontier10435 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T2Space X ∧
    ¬(T25Space X)

/-- TBE-OP-10436: Space: fixed-point property, sequentially discrete, not has a countable dispersion
set. Does there exist a topological space that has the fixed-point property, is sequentially
discrete, and has no countable dispersion set? -/
def Curated100Frontier10436 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-10437: Space: fixed-point property, sequentially discrete, not locally connected. Does
there exist a topological space that has the fixed-point property, is sequentially discrete, and
is not locally connected? -/
def Curated100Frontier10437 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-10438: Space: fixed-point property, perfectly normal, not metacompact. Does there exist a
topological space that has the fixed-point property, is perfectly normal, and is not
metacompact? -/
def Curated100Frontier10438 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10439: Space: fixed-point property, not path connected, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not path
connected, and does not have a torsion-free fundamental group? -/
def Curated100Frontier10439 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10440: Space: fixed-point property, not second category, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not of second
category, and does not have a torsion-free fundamental group? -/
def Curated100Frontier10440 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10441: Space: hereditarily Lindelöf, P-space, not radial. Does there exist a topological
space that is hereditarily Lindelöf, is a P-space, and is not radial? -/
def Curated100Frontier10441 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10442: Space: hereditarily paracompact, σ-locally compact, not locally relatively
compact. Does there exist a topological space that is hereditarily paracompact, is σ-locally
compact, and is not locally relatively compact? -/
def Curated100Frontier10442 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-10443: Space: linearly orderable, totally disconnected, not zero-dimensional. Does there
exist a topological space that is linearly orderable, is totally disconnected, and is not
zero-dimensional? -/
def Curated100Frontier10443 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TotallyDisconnectedSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-10444: Space: linearly orderable, perfectly normal, not metacompact. Does there exist a
topological space that is linearly orderable, is perfectly normal, and is not metacompact? -/
def Curated100Frontier10444 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10445: Space: P-space, rigid, not weakly locally compact. Does there exist a topological
space that is a P-space, is rigid, and is not weakly locally compact? -/
def Curated100Frontier10445 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10446: Space: P-space, Urysohn, not radial. Does there exist a topological space that is
a P-space, is Urysohn, and is not radial? -/
def Curated100Frontier10446 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10447: Space: σ-compact, submetrizable, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is σ-compact, is submetrizable, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10447 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SigmaCompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10448: Space: extremally disconnected, submetrizable, not anticompact. Does there exist a
topological space that is extremally disconnected, is submetrizable, and is not anticompact? -/
def Curated100Frontier10448 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-10449: Space: fixed-point property, not aspherical, not path connected. Does there exist
a topological space that has the fixed-point property, is not aspherical, and is not path
connected? -/
def Curated100Frontier10449 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-10450: Space: fixed-point property, not aspherical, not second category. Does there exist
a topological space that has the fixed-point property, is not aspherical, and is not of second
category? -/
def Curated100Frontier10450 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10451: Space: extremally disconnected, perfectly normal, not Baire. Does there exist a
topological space that is extremally disconnected, is perfectly normal, and is not a Baire
space? -/
def Curated100Frontier10451 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    PerfectlyNormalSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10452: Space: Noetherian, totally path disconnected, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is Noetherian, is totally path
disconnected, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10452 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10453: Space: rigid, not cardinality equal to $\mathfrak{c}$, not coherent. Does there
exist a topological space that is rigid, does not have cardinality equal to $\mathfrak{c}$, and
is not coherent? -/
def Curated100Frontier10453 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X = Cardinal.continuum) ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10454: Space: contractible, semiregular, not coherent. Does there exist a topological
space that is contractible, is semiregular, and is not coherent? -/
def Curated100Frontier10454 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10455: Space: hereditarily paracompact, rigid, not coherent. Does there exist a
topological space that is hereditarily paracompact, is rigid, and is not coherent? -/
def Curated100Frontier10455 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10456: Space: hereditarily separable, unique sequential limits, not coherent. Does there
exist a topological space that is hereditarily separable, has unique sequential limits, and is
not coherent? -/
def Curated100Frontier10456 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10457: Space: unique sequential limits, weight at most $\mathfrak{c}$, not coherent. Does
there exist a topological space that has unique sequential limits, has weight at most
$\mathfrak{c}$, and is not coherent? -/
def Curated100Frontier10457 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10458: Space: P-space, not coherent, not has a nontrivial convergent sequence. Does there
exist a topological space that is a P-space, is not coherent, and has no nontrivial convergent
sequence? -/
def Curated100Frontier10458 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10459: Space: fixed-point property, Noetherian, not contractible. Does there exist a
topological space that has the fixed-point property, is Noetherian, and is not contractible? -/
def Curated100Frontier10459 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(ContractibleSpace X)

/-- TBE-OP-10460: Space: P-space, rigid, not core-compact. Does there exist a topological space that
is a P-space, is rigid, and is not core-compact? -/
def Curated100Frontier10460 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-10461: Space: σ-compact, submetrizable, not countable chain condition. Does there exist a
topological space that is σ-compact, is submetrizable, and does not satisfy the countable chain
condition? -/
def Curated100Frontier10461 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SigmaCompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-10462: Space: sequentially discrete, weakly locally compact, not countable dense
homogeneous. Does there exist a topological space that is sequentially discrete, is weakly
locally compact, and is not countable dense homogeneous? -/
def Curated100Frontier10462 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-10463: Space: hereditarily Lindelöf, submetrizable, not countable tightness. Does there
exist a topological space that is hereditarily Lindelöf, is submetrizable, and does not have
countable tightness? -/
def Curated100Frontier10463 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10464: Space: realcompact, submetrizable, not countably metacompact. Does there exist a
topological space that is realcompact, is submetrizable, and is not countably metacompact? -/
def Curated100Frontier10464 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10465: Space: submetrizable, totally disconnected, not countably metacompact. Does there
exist a topological space that is submetrizable, is totally disconnected, and is not countably
metacompact? -/
def Curated100Frontier10465 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SubmetrizableSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10466: Space: fixed-point property, semiregular, not $d$-space. Does there exist a
topological space that has the fixed-point property, is semiregular, and is not a $d$-space? -/
def Curated100Frontier10466 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-10467: Space: rigid, semiregular, not $d$-space. Does there exist a topological space
that is rigid, is semiregular, and is not a $d$-space? -/
def Curated100Frontier10467 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-10468: Space: hereditarily separable, sequentially discrete, not has a countable
dispersion set. Does there exist a topological space that is hereditarily separable, is
sequentially discrete, and has no countable dispersion set? -/
def Curated100Frontier10468 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-10469: Space: linearly orderable, not has a countable dispersion set, not second
category. Does there exist a topological space that is linearly orderable, has no countable
dispersion set, and is not of second category? -/
def Curated100Frontier10469 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.HasCountableDispersionSet X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10470: Space: P-space, not has a nontrivial convergent sequence, not well-filtered. Does
there exist a topological space that is a P-space, has no nontrivial convergent sequence, and is
not well-filtered? -/
def Curated100Frontier10470 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10471: Space: homogeneous, ultraconnected, not hereditarily separable. Does there exist a
topological space that is homogeneous, is ultraconnected, and is not hereditarily separable? -/
def Curated100Frontier10471 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-10472: Space: hyperconnected, sequentially discrete, not homogeneous. Does there exist a
topological space that is hyperconnected, is sequentially discrete, and is not homogeneous? -/
def Curated100Frontier10472 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.HomogeneousSpace X)

/-- TBE-OP-10473: Space: P-space, rigid, not locally connected. Does there exist a topological space
that is a P-space, is rigid, and is not locally connected? -/
def Curated100Frontier10473 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-10474: Space: admits a topological group structure, sequentially discrete, not totally
separated. Does there exist a topological space that admits a topological group structure, is
sequentially discrete, and is not totally separated? -/
def Curated100Frontier10474 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-10475: Space: cardinality equal to $\mathfrak{c}$, has a dispersion point, not weight at
most $\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, has a dispersion point, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10475 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10476: Space: completely normal, separable, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is completely normal, is separable, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier10476 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10477: Space: contractible, locally relatively compact, not σ-compact. Does there exist a
topological space that is contractible, is locally relatively compact, and is not σ-compact? -/
def Curated100Frontier10477 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-10478: Space: core-compact, paracompact, not weakly locally compact. Does there exist a
topological space that is core-compact, is paracompact, and is not weakly locally compact? -/
def Curated100Frontier10478 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    ParacompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10479: Space: countably compact, KC square, not sober. Does there exist a topological
space that is countably compact, has a KC square, and is not sober? -/
def Curated100Frontier10479 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10480: Space: fixed-point property, homogeneous, not unique sequential limits. Does there
exist a topological space that has the fixed-point property, is homogeneous, and does not have
unique sequential limits? -/
def Curated100Frontier10480 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.UniqueSequentialLimitsSpace X)

/-- TBE-OP-10481: Space: fixed-point property, homogeneous, not well-filtered. Does there exist a
topological space that has the fixed-point property, is homogeneous, and is not well-filtered? -/
def Curated100Frontier10481 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10482: Space: fixed-point property, not locally compact, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not locally
compact, and does not have a torsion-free fundamental group? -/
def Curated100Frontier10482 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(LocallyCompactSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10483: Space: fixed-point property, not locally path connected, not torsion-free
fundamental group. Does there exist a topological space that has the fixed-point property, is
not locally path connected, and does not have a torsion-free fundamental group? -/
def Curated100Frontier10483 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(LocallyPathConnectedSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10484: Space: fixed-point property, scattered, not path connected. Does there exist a
topological space that has the fixed-point property, is scattered, and is not path connected? -/
def Curated100Frontier10484 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-10485: Space: homogeneous, ultraconnected, not sequential. Does there exist a topological
space that is homogeneous, is ultraconnected, and is not sequential? -/
def Curated100Frontier10485 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-10486: Space: linearly orderable, metacompact, not paracompact. Does there exist a
topological space that is linearly orderable, is metacompact, and is not paracompact? -/
def Curated100Frontier10486 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.MetacompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-10487: Space: locally relatively compact, rigid, not σ-compact. Does there exist a
topological space that is locally relatively compact, is rigid, and is not σ-compact? -/
def Curated100Frontier10487 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-10488: Space: Noetherian, radial, not sequential. Does there exist a topological space
that is Noetherian, is radial, and is not sequential? -/
def Curated100Frontier10488 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.RadialSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-10489: Space: perfectly normal, radial, not sequential. Does there exist a topological
space that is perfectly normal, is radial, and is not sequential? -/
def Curated100Frontier10489 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RadialSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-10490: Space: radial, unique sequential limits, not well-filtered. Does there exist a
topological space that is radial, has unique sequential limits, and is not well-filtered? -/
def Curated100Frontier10490 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10491: Space: fixed-point property, not aspherical, not locally compact. Does there exist
a topological space that has the fixed-point property, is not aspherical, and is not locally
compact? -/
def Curated100Frontier10491 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10492: Space: fixed-point property, not aspherical, not locally path connected. Does
there exist a topological space that has the fixed-point property, is not aspherical, and is not
locally path connected? -/
def Curated100Frontier10492 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-10493: Space: locally compact, semiregular, not Baire. Does there exist a topological
space that is locally compact, is semiregular, and is not a Baire space? -/
def Curated100Frontier10493 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10494: Space: hereditarily paracompact, not Baire, not has a nontrivial convergent
sequence. Does there exist a topological space that is hereditarily paracompact, is not a Baire
space, and has no nontrivial convergent sequence? -/
def Curated100Frontier10494 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10495: Space: linearly orderable, σ-compact, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is linearly orderable, is σ-compact, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10495 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    SigmaCompactSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10496: Space: hereditarily separable, rigid, not coherent. Does there exist a topological
space that is hereditarily separable, is rigid, and is not coherent? -/
def Curated100Frontier10496 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10497: Space: homogeneous, unique sequential limits, not coherent. Does there exist a
topological space that is homogeneous, has unique sequential limits, and is not coherent? -/
def Curated100Frontier10497 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10498: Space: finite, semiregular, not completely normal. Does there exist a topological
space that is finite, is semiregular, and is not completely normal? -/
def Curated100Frontier10498 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Finite X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-10499: Space: rigid, not completely normal, not countable chain condition. Does there
exist a topological space that is rigid, is not completely normal, and does not satisfy the
countable chain condition? -/
def Curated100Frontier10499 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyNormalSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-10500: Space: countably paracompact, submetrizable, not completely regular. Does there
exist a topological space that is countably paracompact, is submetrizable, and is not completely
regular? -/
def Curated100Frontier10500 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyParacompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-10501: Space: realcompact, sequential, not countably metacompact. Does there exist a
topological space that is realcompact, is sequential, and is not countably metacompact? -/
def Curated100Frontier10501 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    SequentialSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10502: Space: semiregular, T₀, not $d$-space. Does there exist a topological space that
is semiregular, is T₀, and is not a $d$-space? -/
def Curated100Frontier10502 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    T0Space X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-10503: Space: hereditarily paracompact, separable, not hereditarily Lindelöf. Does there
exist a topological space that is hereditarily paracompact, is separable, and is not
hereditarily Lindelöf? -/
def Curated100Frontier10503 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-10504: Space: Noetherian, semiregular, not hereditarily separable. Does there exist a
topological space that is Noetherian, is semiregular, and is not hereditarily separable? -/
def Curated100Frontier10504 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-10505: Space: rigid, scattered, not locally compact. Does there exist a topological space
that is rigid, is scattered, and is not locally compact? -/
def Curated100Frontier10505 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10506: Space: extremally disconnected, not torsion-free fundamental group. Does there
exist a topological space that is extremally disconnected and does not have a torsion-free
fundamental group? -/
def Curated100Frontier10506 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10507: Space: Noetherian, not torsion-free fundamental group. Does there exist a
topological space that is Noetherian and does not have a torsion-free fundamental group? -/
def Curated100Frontier10507 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10508: Space: extremally disconnected, not abelian fundamental group. Does there exist a
topological space that is extremally disconnected and does not have an abelian fundamental
group? -/
def Curated100Frontier10508 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10509: Space: Noetherian, not abelian fundamental group. Does there exist a topological
space that is Noetherian and does not have an abelian fundamental group? -/
def Curated100Frontier10509 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10510: Space: extremally disconnected, not aspherical. Does there exist a topological
space that is extremally disconnected and is not aspherical? -/
def Curated100Frontier10510 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-10511: Space: Noetherian, not aspherical. Does there exist a topological space that is
Noetherian and is not aspherical? -/
def Curated100Frontier10511 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-10512: Space: ultraconnected, not aspherical. Does there exist a topological space that
is ultraconnected and is not aspherical? -/
def Curated100Frontier10512 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-10513: Space: anticompact, countably compact, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is anticompact, is countably compact, and does not
have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10513 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    CountablyCompactSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10514: Space: anticompact, perfectly normal, not metacompact. Does there exist a
topological space that is anticompact, is perfectly normal, and is not metacompact? -/
def Curated100Frontier10514 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10515: Space: injectively path connected, has a countable dispersion set, not Lindelöf.
Does there exist a topological space that is injectively path connected, has a countable dispersion
set, and is not Lindelöf? -/
def Curated100Frontier10515 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-10516: Space: injectively path connected, unique sequential limits, not coherent. Does
there exist a topological space that is injectively path connected, has unique sequential limits,
and is not coherent? -/
def Curated100Frontier10516 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10517: Space: biconnected, cardinality equal to $\mathfrak{c}$, sequentially discrete.
Does there exist a topological space that is biconnected, has cardinality equal to
$\mathfrak{c}$, and is sequentially discrete? -/
def Curated100Frontier10517 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-10518: Space: cardinality less than $\mathfrak{c}$, sequentially discrete, not
metacompact. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
is sequentially discrete, and is not metacompact? -/
def Curated100Frontier10518 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10519: Space: connected, scattered, not pseudocompact. Does there exist a topological
space that is connected, is scattered, and is not pseudocompact? -/
def Curated100Frontier10519 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreconnectedSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10520: Space: countable chain condition, metacompact, not Lindelöf. Does there exist a
topological space that satisfies the countable chain condition, is metacompact, and is not
Lindelöf? -/
def Curated100Frontier10520 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    TopologyByExample.MetacompactSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-10521: Space: countable tightness, sequentially discrete, not countably metacompact. Does
there exist a topological space that has countable tightness, is sequentially discrete, and is
not countably metacompact? -/
def Curated100Frontier10521 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10522: Space: countable tightness, sequentially discrete, not has a countable dispersion
set. Does there exist a topological space that has countable tightness, is sequentially
discrete, and has no countable dispersion set? -/
def Curated100Frontier10522 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-10523: Space: countably metacompact, has a σ-locally finite base, not metacompact. Does
there exist a topological space that is countably metacompact, has a σ-locally finite base, and
is not metacompact? -/
def Curated100Frontier10523 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyMetacompactSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10524: Space: countably paracompact, has a σ-locally finite base, not paracompact. Does
there exist a topological space that is countably paracompact, has a σ-locally finite base, and
is not paracompact? -/
def Curated100Frontier10524 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyParacompactSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-10525: Space: extremally disconnected, locally relatively compact, not metacompact. Does
there exist a topological space that is extremally disconnected, is locally relatively compact,
and is not metacompact? -/
def Curated100Frontier10525 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10526: Space: extremally disconnected, not locally connected, not second category. Does
there exist a topological space that is extremally disconnected, is not locally connected, and
is not of second category? -/
def Curated100Frontier10526 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    ¬(LocallyConnectedSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10527: Space: hyperconnected, metacompact, not σ-compact. Does there exist a topological
space that is hyperconnected, is metacompact, and is not σ-compact? -/
def Curated100Frontier10527 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.MetacompactSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-10528: Space: locally relatively compact, strongly connected, not metacompact. Does there
exist a topological space that is locally relatively compact, is strongly connected, and is not
metacompact? -/
def Curated100Frontier10528 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10529: Space: fully T₄, semiregular, not coherent. Does there exist a topological space
that is fully T₄, is semiregular, and is not coherent? -/
def Curated100Frontier10529 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10530: Space: semiregular, unique sequential limits, not coherent. Does there exist a
topological space that is semiregular, has unique sequential limits, and is not coherent? -/
def Curated100Frontier10530 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10531: Space: pseudocompact, totally disconnected, not countably metacompact. Does there
exist a topological space that is pseudocompact, is totally disconnected, and is not countably
metacompact? -/
def Curated100Frontier10531 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10532: Space: pseudocompact, zero-dimensional, not countably metacompact. Does there
exist a topological space that is pseudocompact, is zero-dimensional, and is not countably
metacompact? -/
def Curated100Frontier10532 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10533: Space: extremally disconnected, locally relatively compact, not countably
paracompact. Does there exist a topological space that is extremally disconnected, is locally
relatively compact, and is not countably paracompact? -/
def Curated100Frontier10533 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10534: Space: locally relatively compact, strongly connected, not countably paracompact.
Does there exist a topological space that is locally relatively compact, is strongly connected,
and is not countably paracompact? -/
def Curated100Frontier10534 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10535: Space: semiregular, σ-locally compact, not locally relatively compact. Does there
exist a topological space that is semiregular, is σ-locally compact, and is not locally
relatively compact? -/
def Curated100Frontier10535 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-10536: Space: σ-locally compact, unique sequential limits, not locally relatively
compact. Does there exist a topological space that is σ-locally compact, has unique sequential
limits, and is not locally relatively compact? -/
def Curated100Frontier10536 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-10537: Space: admits a topological group structure, hereditarily paracompact, not
completely normal. Does there exist a topological space that admits a topological group
structure, is hereditarily paracompact, and is not completely normal? -/
def Curated100Frontier10537 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-10538: Space: admits a topological group structure, simply connected, not countable
tightness. Does there exist a topological space that admits a topological group structure, is
simply connected, and does not have countable tightness? -/
def Curated100Frontier10538 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10539: Space: admits a topological group structure, pseudocompact, not countably
metacompact. Does there exist a topological space that admits a topological group structure, is
pseudocompact, and is not countably metacompact? -/
def Curated100Frontier10539 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10540: Space: admits a topological group structure, sequentially discrete, not countably
metacompact. Does there exist a topological space that admits a topological group structure, is
sequentially discrete, and is not countably metacompact? -/
def Curated100Frontier10540 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10541: Space: admits a topological group structure, pseudocompact, not normal. Does there
exist a topological space that admits a topological group structure, is pseudocompact, and is
not normal? -/
def Curated100Frontier10541 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-10542: Space: admits a topological group structure, sequentially discrete, not normal.
Does there exist a topological space that admits a topological group structure, is sequentially
discrete, and is not normal? -/
def Curated100Frontier10542 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-10543: Space: Alexandrov, semiregular, not Baire. Does there exist a topological space
that is Alexandrov, is semiregular, and is not a Baire space? -/
def Curated100Frontier10543 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10544: Space: Alexandrov, semiregular, not locally relatively compact. Does there exist a
topological space that is Alexandrov, is semiregular, and is not locally relatively compact? -/
def Curated100Frontier10544 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-10545: Space: anticompact, fixed-point property, not pseudocompact. Does there exist a
topological space that is anticompact, has the fixed-point property, and is not pseudocompact? -/
def Curated100Frontier10545 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10546: Space: anticompact, Lindelöf, not weight at most $\mathfrak{c}$. Does there exist
a topological space that is anticompact, is Lindelöf, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10546 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    LindelofSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10547: Space: anticompact, countably compact, not Baire. Does there exist a topological
space that is anticompact, is countably compact, and is not a Baire space? -/
def Curated100Frontier10547 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    CountablyCompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10548: Space: anticompact, realcompact, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is anticompact, is realcompact, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10548 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10549: Space: anticompact, fixed-point property, not countable chain condition. Does
there exist a topological space that is anticompact, has the fixed-point property, and does not
satisfy the countable chain condition? -/
def Curated100Frontier10549 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-10550: Space: anticompact, locally relatively compact, not hereditarily paracompact. Does
there exist a topological space that is anticompact, is locally relatively compact, and is not
hereditarily paracompact? -/
def Curated100Frontier10550 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-10551: Space: injectively path connected, has a countable dispersion set, not
hereditarily Lindelöf. Does there exist a topological space that is injectively path connected, has
a countable dispersion set, and is not hereditarily Lindelöf? -/
def Curated100Frontier10551 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-10552: Space: arc connected, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is arc connected, is rigid, and does not have cardinality
at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10552 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10553: Space: injectively path connected, P-space, not Fréchet–Urysohn. Does there exist
a topological space that is injectively path connected, is a P-space, and is not Fréchet–Urysohn? -/
def Curated100Frontier10553 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-10554: Space: arc connected, rigid, not Lindelöf. Does there exist a topological space
that is arc connected, is rigid, and is not Lindelöf? -/
def Curated100Frontier10554 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-10555: Space: arc connected, P-space, not locally arc connected. Does there exist a
topological space that is arc connected, is a P-space, and is not locally arc connected? -/
def Curated100Frontier10555 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.LocallyArcConnectedSpace X)

/-- TBE-OP-10556: Space: biconnected, cardinality equal to $\mathfrak{c}$, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is biconnected, has cardinality equal
to $\mathfrak{c}$, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10556 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10557: Space: biconnected, contains a copy of $\beta\mathbb{N}$, not sober. Does there
exist a topological space that is biconnected, contains a copy of $\beta\mathbb{N}$, and is not
sober? -/
def Curated100Frontier10557 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10558: Space: biconnected, P-space, not path connected. Does there exist a topological
space that is biconnected, is a P-space, and is not path connected? -/
def Curated100Frontier10558 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-10559: Space: biconnected, sequentially discrete, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is biconnected, is sequentially discrete, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier10559 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10560: Space: cardinality equal to $\mathfrak{c}$, completely normal, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is completely normal, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10560 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    CompletelyNormalSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10561: Space: cardinality equal to $\mathfrak{c}$, countable tightness, not weight at
most $\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, has countable tightness, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10561 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.CountablyTightSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10562: Space: cardinality equal to $\mathfrak{c}$, Fréchet–Urysohn, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is Fréchet–Urysohn, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10562 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    FrechetUrysohnSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10563: Space: cardinality equal to $\mathfrak{c}$, has a countable dispersion set, not
weight at most $\mathfrak{c}$. Does there exist a topological space that has cardinality equal
to $\mathfrak{c}$, has a countable dispersion set, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10563 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10564: Space: cardinality equal to $\mathfrak{c}$, totally path disconnected, not weight
at most $\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is totally path disconnected, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10564 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10565: Space: cardinality equal to $\mathfrak{c}$, zero-dimensional, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is zero-dimensional, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10565 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10566: Space: cardinality less than $\mathfrak{c}$, P-space, not σ-locally compact. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is a P-space, and
is not σ-locally compact? -/
def Curated100Frontier10566 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.PSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-10567: Space: cardinality less than $\mathfrak{c}$, rigid, not σ-locally compact. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is rigid, and is
not σ-locally compact? -/
def Curated100Frontier10567 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-10568: Space: compact, hereditarily separable, not sequentially compact. Does there exist
a topological space that is compact, is hereditarily separable, and is not sequentially compact? -/
def Curated100Frontier10568 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-10569: Space: contains a copy of $\beta\mathbb{N}$, KC square, sequentially compact. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, has a KC square, and
is sequentially compact? -/
def Curated100Frontier10569 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.KCSquare X ∧
    SeqCompactSpace X

/-- TBE-OP-10570: Space: contains a copy of $\beta\mathbb{N}$, locally connected, totally path
disconnected. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
locally connected, and is totally path disconnected? -/
def Curated100Frontier10570 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    LocallyConnectedSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X

/-- TBE-OP-10571: Space: contains a copy of $\beta\mathbb{N}$, regular, sequentially compact. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is regular, and is
sequentially compact? -/
def Curated100Frontier10571 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    RegularSpace X ∧
    SeqCompactSpace X

/-- TBE-OP-10572: Space: contractible, metrizable, not second category. Does there exist a
topological space that is contractible, is metrizable, and is not of second category? -/
def Curated100Frontier10572 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10573: Space: contractible, submetrizable, not countable tightness. Does there exist a
topological space that is contractible, is submetrizable, and does not have countable tightness? -/
def Curated100Frontier10573 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10574: Space: contractible, linearly orderable, not has a countable dispersion set. Does
there exist a topological space that is contractible, is linearly orderable, and has no
countable dispersion set? -/
def Curated100Frontier10574 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-10575: Space: core-compact, normal, not weakly locally compact. Does there exist a
topological space that is core-compact, is normal, and is not weakly locally compact? -/
def Curated100Frontier10575 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    NormalSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10576: Space: core-compact, P-space, not weakly locally compact. Does there exist a
topological space that is core-compact, is a P-space, and is not weakly locally compact? -/
def Curated100Frontier10576 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10577: Space: core-compact, semiregular, not weakly locally compact. Does there exist a
topological space that is core-compact, is semiregular, and is not weakly locally compact? -/
def Curated100Frontier10577 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10578: Space: core-compact, sequentially discrete, not countably paracompact. Does there
exist a topological space that is core-compact, is sequentially discrete, and is not countably
paracompact? -/
def Curated100Frontier10578 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10579: Space: core-compact, semiregular, not locally relatively compact. Does there exist
a topological space that is core-compact, is semiregular, and is not locally relatively compact? -/
def Curated100Frontier10579 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-10580: Space: countable, fixed-point property, not $d$-space. Does there exist a
topological space that is countable, has the fixed-point property, and is not a $d$-space? -/
def Curated100Frontier10580 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-10581: Space: countable, rigid, not P-space. Does there exist a topological space that is
countable, is rigid, and is not a P-space? -/
def Curated100Frontier10581 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-10582: Space: countable chain condition, hereditarily paracompact, not hereditarily
Lindelöf. Does there exist a topological space that satisfies the countable chain condition, is
hereditarily paracompact, and is not hereditarily Lindelöf? -/
def Curated100Frontier10582 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-10583: Space: countably paracompact, submetrizable, not normal. Does there exist a
topological space that is countably paracompact, is submetrizable, and is not normal? -/
def Curated100Frontier10583 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyParacompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-10584: Space: extremally disconnected, rigid, not locally path connected. Does there
exist a topological space that is extremally disconnected, is rigid, and is not locally path
connected? -/
def Curated100Frontier10584 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-10585: Space: fixed-point property, limit point compact, not pseudocompact. Does there
exist a topological space that has the fixed-point property, is limit point compact, and is not
pseudocompact? -/
def Curated100Frontier10585 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10586: Space: fixed-point property, T₁, not well-filtered. Does there exist a topological
space that has the fixed-point property, is T₁, and is not well-filtered? -/
def Curated100Frontier10586 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T1Space X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10587: Space: fixed-point property, totally path disconnected, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has the fixed-point property, is
totally path disconnected, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10587 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10588: Space: fixed-point property, sequentially discrete, not homogeneous. Does there
exist a topological space that has the fixed-point property, is sequentially discrete, and is
not homogeneous? -/
def Curated100Frontier10588 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.HomogeneousSpace X)

/-- TBE-OP-10589: Space: fixed-point property, not Lindelöf, not second category. Does there exist a
topological space that has the fixed-point property, is not Lindelöf, and is not of second
category? -/
def Curated100Frontier10589 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(LindelofSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10590: Space: fixed-point property, not locally connected, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not locally
connected, and does not have a torsion-free fundamental group? -/
def Curated100Frontier10590 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(LocallyConnectedSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10591: Space: fixed-point property, not metacompact, not pseudocompact. Does there exist
a topological space that has the fixed-point property, is not metacompact, and is not
pseudocompact? -/
def Curated100Frontier10591 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.MetacompactSpace X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10592: Space: fixed-point property, submetrizable, not realcompact. Does there exist a
topological space that has the fixed-point property, is submetrizable, and is not realcompact? -/
def Curated100Frontier10592 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-10593: Space: fixed-point property, not semiregular, not strongly connected. Does there
exist a topological space that has the fixed-point property, is not semiregular, and is not
strongly connected? -/
def Curated100Frontier10593 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.SemiregularSpace X) ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-10594: Space: functionally Hausdorff, has a σ-locally finite base, not submetrizable.
Does there exist a topological space that is functionally Hausdorff, has a σ-locally finite
base, and is not submetrizable? -/
def Curated100Frontier10594 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-10595: Space: has a countable dispersion set, locally arc connected, not sober. Does
there exist a topological space that has a countable dispersion set, is locally arc connected,
and is not sober? -/
def Curated100Frontier10595 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10596: Space: hereditarily Lindelöf, P-space, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is hereditarily Lindelöf, is a P-space, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier10596 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10597: Space: hereditarily Lindelöf, rigid, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is hereditarily Lindelöf, is rigid, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier10597 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10598: Space: homogeneous, hyperconnected, not Lindelöf. Does there exist a topological
space that is homogeneous, is hyperconnected, and is not Lindelöf? -/
def Curated100Frontier10598 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    PreirreducibleSpace X ∧
    ¬(LindelofSpace X)

/-! ### Follow-ups with arcs as embeddings -/

/-- TBE-OP-11160: Space: arc connected, has a countable dispersion set, not hereditarily separable
(with arcs). Does there exist a topological space that is arc connected, has a countable dispersion
set, and is not hereditarily separable, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11160 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-11161: Space: arc connected, has a countable dispersion set, not Lindelöf (with arcs).
Does there exist a topological space that is arc connected, has a countable dispersion set, and is
not Lindelöf, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11161 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-11162: Space: arc connected, has a countable dispersion set, not hereditarily Lindelöf
(with arcs). Does there exist a topological space that is arc connected, has a countable dispersion
set, and is not hereditarily Lindelöf, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11162 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-11170: Space: hyperconnected, locally arc connected, not weight at most $\mathfrak{c}$
(with arcs). Does there exist a topological space that is hyperconnected, is locally arc connected,
and does not have weight at most $\mathfrak{c}$, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11170 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11175: Space: arc connected, unique sequential limits, not well-filtered (with arcs).
Does there exist a topological space that is arc connected, has unique sequential limits, and is not
well-filtered, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11175 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-11186: Space: arc connected, KC, not sober (with arcs). Does there exist a topological
space that is arc connected, is KC, and is not sober, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11186 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-11187: Space: arc connected, unique sequential limits, not sober (with arcs). Does there
exist a topological space that is arc connected, has unique sequential limits, and is not sober,
where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11187 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-11188: Space: arc connected, KC square, not Hausdorff (with arcs). Does there exist a
topological space that is arc connected, has a KC square, and is not Hausdorff, where arcs are
embeddings of [0, 1]? -/
def Curated100Frontier11188 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(T2Space X)
/-- TBE-OP-11196: Space: locally arc connected, unique sequential limits, not sober (with arcs).
Does there exist a topological space that is locally arc connected, has unique sequential limits,
and is not sober, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11196 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-11197: Space: arc connected, unique sequential limits, not coherent (with arcs). Does
there exist a topological space that is arc connected, has unique sequential limits, and is not
coherent, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11197 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

end TopologyByExample.OpenProblems.FrontierMined

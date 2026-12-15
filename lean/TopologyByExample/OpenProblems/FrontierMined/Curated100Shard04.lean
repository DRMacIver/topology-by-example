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
# Curated-100 size ≤ 3 frontier problems (shard 04)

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

/-- TBE-OP-8343: Space: has a dispersion point, Noetherian, not hereditarily separable. Does there
exist a topological space that has a dispersion point, is Noetherian, and is not hereditarily
separable? -/
def Curated100Frontier8343 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-8344: Space: has a dispersion point, submetrizable, not metrizable. Does there exist a
topological space that has a dispersion point, is submetrizable, and is not metrizable? -/
def Curated100Frontier8344 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-8345: Space: rigid, submetrizable, not hereditarily Lindelöf. Does there exist a
topological space that is rigid, is submetrizable, and is not hereditarily Lindelöf? -/
def Curated100Frontier8345 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-8346: Space: pseudocompact, submetrizable, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is pseudocompact, is submetrizable, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier8346 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8347: Space: fixed-point property, unique sequential limits, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has the fixed-point property, has
unique sequential limits, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8347 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8348: Space: rigid, not coherent, not second countable. Does there exist a topological
space that is rigid, is not coherent, and is not second countable? -/
def Curated100Frontier8348 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-8349: Space: rigid, not coherent, not simply connected. Does there exist a topological
space that is rigid, is not coherent, and is not simply connected? -/
def Curated100Frontier8349 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(SimplyConnectedSpace X)

/-- TBE-OP-8350: Space: pseudocompact, submetrizable, not metacompact. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not metacompact? -/
def Curated100Frontier8350 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8351: Space: admits a topological group structure, normal, not paracompact. Does there
exist a topological space that admits a topological group structure, is normal, and is not
paracompact? -/
def Curated100Frontier8351 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    NormalSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-8352: Space: anticompact, rigid, not separable. Does there exist a topological space that
is anticompact, is rigid, and is not separable? -/
def Curated100Frontier8352 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8353: Space: anticompact, linearly orderable, not Baire. Does there exist a topological
space that is anticompact, is linearly orderable, and is not a Baire space? -/
def Curated100Frontier8353 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(BaireSpace X)

/-- TBE-OP-8354: Space: biconnected, rigid, not pseudocompact. Does there exist a topological space
that is biconnected, is rigid, and is not pseudocompact? -/
def Curated100Frontier8354 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-8355: Space: contains a copy of $\beta\mathbb{N}$, rigid, not has a nontrivial convergent
sequence. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
rigid, and has no nontrivial convergent sequence? -/
def Curated100Frontier8355 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8356: Space: countable, P-space, not locally path connected. Does there exist a
topological space that is countable, is a P-space, and is not locally path connected? -/
def Curated100Frontier8356 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-8357: Space: countable dense homogeneous, separable, not hereditarily paracompact. Does
there exist a topological space that is countable dense homogeneous, is separable, and is not
hereditarily paracompact? -/
def Curated100Frontier8357 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8358: Space: fixed-point property, Urysohn, not normal. Does there exist a topological
space that has the fixed-point property, is Urysohn, and is not normal? -/
def Curated100Frontier8358 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T25Space X ∧
    ¬(NormalSpace X)

/-- TBE-OP-8359: Space: fixed-point property, not T₁, not torsion-free fundamental group. Does there
exist a topological space that has the fixed-point property, is not T₁, and does not have a
torsion-free fundamental group? -/
def Curated100Frontier8359 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(T1Space X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8360: Space: fixed-point property, not torsion-free fundamental group, not well-filtered.
Does there exist a topological space that has the fixed-point property, does not have a
torsion-free fundamental group, and is not well-filtered? -/
def Curated100Frontier8360 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8361: Space: hereditarily paracompact, sequentially discrete, not totally separated. Does
there exist a topological space that is hereditarily paracompact, is sequentially discrete, and
is not totally separated? -/
def Curated100Frontier8361 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-8362: Space: locally arc connected, rigid, not has a σ-locally finite base. Does there
exist a topological space that is locally arc connected, is rigid, and has no σ-locally finite
base? -/
def Curated100Frontier8362 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-8363: Space: fixed-point property, not aspherical, not T₁. Does there exist a topological
space that has the fixed-point property, is not aspherical, and is not T₁? -/
def Curated100Frontier8363 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(T1Space X)

/-- TBE-OP-8364: Space: fixed-point property, not aspherical, not well-filtered. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not
well-filtered? -/
def Curated100Frontier8364 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8365: Space: radial, sequentially discrete, not coherent. Does there exist a topological
space that is radial, is sequentially discrete, and is not coherent? -/
def Curated100Frontier8365 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8366: Space: P-space, realcompact, not countable dense homogeneous. Does there exist a
topological space that is a P-space, is realcompact, and is not countable dense homogeneous? -/
def Curated100Frontier8366 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-8367: Space: pseudocompact, submetrizable, not countably paracompact. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not countably paracompact? -/
def Curated100Frontier8367 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8368: Space: hereditarily paracompact, rigid, not first countable. Does there exist a
topological space that is hereditarily paracompact, is rigid, and is not first countable? -/
def Curated100Frontier8368 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8369: Space: biconnected, has a nontrivial convergent sequence, not fixed-point property.
Does there exist a topological space that is biconnected, has a nontrivial convergent sequence,
and does not have the fixed-point property? -/
def Curated100Frontier8369 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HasNontrivialConvergentSequence X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-8370: Space: fixed-point property, not torsion-free fundamental group, not unique
sequential limits. Does there exist a topological space that has the fixed-point property, does
not have a torsion-free fundamental group, and does not have unique sequential limits? -/
def Curated100Frontier8370 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X) ∧
    ¬(TopologyByExample.UniqueSequentialLimitsSpace X)

/-- TBE-OP-8371: Space: linearly orderable, rigid, not totally disconnected. Does there exist a
topological space that is linearly orderable, is rigid, and is not totally disconnected? -/
def Curated100Frontier8371 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TotallyDisconnectedSpace X)

/-- TBE-OP-8372: Space: fixed-point property, not aspherical, not unique sequential limits. Does
there exist a topological space that has the fixed-point property, is not aspherical, and does
not have unique sequential limits? -/
def Curated100Frontier8372 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.UniqueSequentialLimitsSpace X)

/-- TBE-OP-8373: Space: fixed-point property, KC, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that has the fixed-point property, is KC, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8373 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.KCSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8374: Space: rigid, not has a nontrivial convergent sequence, not well-filtered. Does
there exist a topological space that is rigid, has no nontrivial convergent sequence, and is not
well-filtered? -/
def Curated100Frontier8374 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8375: Space: anticompact, linearly orderable, not totally separated. Does there exist a
topological space that is anticompact, is linearly orderable, and is not totally separated? -/
def Curated100Frontier8375 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-8376: Space: countable tightness, P-space, not locally compact. Does there exist a
topological space that has countable tightness, is a P-space, and is not locally compact? -/
def Curated100Frontier8376 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-8377: Space: fixed-point property, fully normal, not second category. Does there exist a
topological space that has the fixed-point property, is fully normal, and is not of second
category? -/
def Curated100Frontier8377 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8378: Space: fixed-point property, perfectly normal, not second category. Does there
exist a topological space that has the fixed-point property, is perfectly normal, and is not of
second category? -/
def Curated100Frontier8378 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    PerfectlyNormalSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8379: Space: KC square, locally relatively compact, not sober. Does there exist a
topological space that has a KC square, is locally relatively compact, and is not sober? -/
def Curated100Frontier8379 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-8380: Space: fixed-point property, regular, not Baire. Does there exist a topological
space that has the fixed-point property, is regular, and is not a Baire space? -/
def Curated100Frontier8380 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    RegularSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8381: Space: KC square, locally relatively compact, not Baire. Does there exist a
topological space that has a KC square, is locally relatively compact, and is not a Baire space? -/
def Curated100Frontier8381 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8382: Space: rigid, not Baire, not first countable. Does there exist a topological space
that is rigid, is not a Baire space, and is not first countable? -/
def Curated100Frontier8382 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8383: Space: hereditarily paracompact, pseudocompact, not compact. Does there exist a
topological space that is hereditarily paracompact, is pseudocompact, and is not compact? -/
def Curated100Frontier8383 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(CompactSpace X)

/-- TBE-OP-8384: Space: fixed-point property, submetrizable, not completely regular. Does there
exist a topological space that has the fixed-point property, is submetrizable, and is not
completely regular? -/
def Curated100Frontier8384 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-8385: Space: linearly orderable, sequentially discrete, not has a countable dispersion
set. Does there exist a topological space that is linearly orderable, is sequentially discrete,
and has no countable dispersion set? -/
def Curated100Frontier8385 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-8386: Space: admits a topological group structure, countable tightness, not metacompact.
Does there exist a topological space that admits a topological group structure, has countable
tightness, and is not metacompact? -/
def Curated100Frontier8386 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.CountablyTightSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8387: Space: fixed-point property, not sober, not torsion-free fundamental group. Does
there exist a topological space that has the fixed-point property, is not sober, and does not
have a torsion-free fundamental group? -/
def Curated100Frontier8387 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.SoberSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8388: Space: linearly orderable, rigid, not sequentially discrete. Does there exist a
topological space that is linearly orderable, is rigid, and is not sequentially discrete? -/
def Curated100Frontier8388 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SequentiallyDiscreteSpace X)

/-- TBE-OP-8389: Space: linearly orderable, rigid, not locally arc connected. Does there exist a
topological space that is linearly orderable, is rigid, and is not locally arc connected? -/
def Curated100Frontier8389 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.LocallyArcConnectedSpace X)

/-- TBE-OP-8390: Space: rigid, not second category, not second countable. Does there exist a
topological space that is rigid, is not of second category, and is not second countable? -/
def Curated100Frontier8390 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-8391: Space: rigid, not sequential, not sober. Does there exist a topological space that
is rigid, is not sequential, and is not sober? -/
def Curated100Frontier8391 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-8392: Space: fixed-point property, not aspherical, not sober. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not sober? -/
def Curated100Frontier8392 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-8393: Space: countably compact, totally separated, not Baire. Does there exist a
topological space that is countably compact, is totally separated, and is not a Baire space? -/
def Curated100Frontier8393 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8394: Space: fully normal, rigid, not Baire. Does there exist a topological space that is
fully normal, is rigid, and is not a Baire space? -/
def Curated100Frontier8394 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8395: Space: perfectly normal, rigid, not Baire. Does there exist a topological space
that is perfectly normal, is rigid, and is not a Baire space? -/
def Curated100Frontier8395 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8396: Space: functionally Hausdorff, hereditarily Lindelöf, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is functionally Hausdorff, is
hereditarily Lindelöf, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8396 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    HereditarilyLindelofSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8397: Space: rigid, has a σ-locally finite base, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is rigid, has a σ-locally finite
base, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8397 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8398: Space: locally compact, P-space, not first countable. Does there exist a
topological space that is locally compact, is a P-space, and is not first countable? -/
def Curated100Frontier8398 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8399: Space: rigid, sequential, not first countable. Does there exist a topological space
that is rigid, is sequential, and is not first countable? -/
def Curated100Frontier8399 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    SequentialSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8400: Space: admits a topological group structure, sequentially compact, not countable
chain condition. Does there exist a topological space that admits a topological group structure,
is sequentially compact, and does not satisfy the countable chain condition? -/
def Curated100Frontier8400 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SeqCompactSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8401: Space: anticompact, rigid, not hereditarily separable. Does there exist a
topological space that is anticompact, is rigid, and is not hereditarily separable? -/
def Curated100Frontier8401 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-8402: Space: anticompact, ultraconnected, not hereditarily separable. Does there exist a
topological space that is anticompact, is ultraconnected, and is not hereditarily separable? -/
def Curated100Frontier8402 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-8403: Space: biconnected, rigid, not strongly connected. Does there exist a topological
space that is biconnected, is rigid, and is not strongly connected? -/
def Curated100Frontier8403 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-8404: Space: biconnected, rigid, not countable chain condition. Does there exist a
topological space that is biconnected, is rigid, and does not satisfy the countable chain
condition? -/
def Curated100Frontier8404 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8405: Space: completely normal, rigid, not Fréchet–Urysohn. Does there exist a
topological space that is completely normal, is rigid, and is not Fréchet–Urysohn? -/
def Curated100Frontier8405 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8406: Space: countable dense homogeneous, separable, not paracompact. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not paracompact? -/
def Curated100Frontier8406 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-8407: Space: hereditarily separable, regular, not countably metacompact. Does there exist
a topological space that is hereditarily separable, is regular, and is not countably
metacompact? -/
def Curated100Frontier8407 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    RegularSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8408: Space: rigid, not Fréchet–Urysohn, not well-filtered. Does there exist a
topological space that is rigid, is not Fréchet–Urysohn, and is not well-filtered? -/
def Curated100Frontier8408 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8409: Space: rigid, not has a nontrivial convergent sequence, not hereditarily separable.
Does there exist a topological space that is rigid, has no nontrivial convergent sequence, and
is not hereditarily separable? -/
def Curated100Frontier8409 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-8410: Space: admits a topological group structure, completely normal, not fully T₄. Does
there exist a topological space that admits a topological group structure, is completely normal,
and is not fully T₄? -/
def Curated100Frontier8410 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    CompletelyNormalSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-8411: Space: admits a topological group structure, hereditarily separable, not perfectly
normal. Does there exist a topological space that admits a topological group structure, is
hereditarily separable, and is not perfectly normal? -/
def Curated100Frontier8411 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-8412: Space: admits a topological group structure, sequential, not countably paracompact.
Does there exist a topological space that admits a topological group structure, is sequential,
and is not countably paracompact? -/
def Curated100Frontier8412 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SequentialSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8413: Space: cardinality less than $\mathfrak{c}$, T₁, not countably metacompact. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is T₁, and is not
countably metacompact? -/
def Curated100Frontier8413 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    T1Space X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8414: Space: contains a copy of $\beta\mathbb{N}$, has a dispersion point, T₁. Does there
exist a topological space that contains a copy of $\beta\mathbb{N}$, has a dispersion point, and
is T₁? -/
def Curated100Frontier8414 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasDispersionPoint X ∧
    T1Space X

/-- TBE-OP-8415: Space: contains a copy of $\beta\mathbb{N}$, hyperconnected, unique sequential
limits. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
hyperconnected, and has unique sequential limits? -/
def Curated100Frontier8415 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    PreirreducibleSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X

/-- TBE-OP-8416: Space: contractible, linearly orderable, not metrizable. Does there exist a
topological space that is contractible, is linearly orderable, and is not metrizable? -/
def Curated100Frontier8416 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-8417: Space: countable dense homogeneous, hereditarily separable, not fully T₄. Does
there exist a topological space that is countable dense homogeneous, is hereditarily separable,
and is not fully T₄? -/
def Curated100Frontier8417 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-8418: Space: countable tightness, rigid, not Fréchet–Urysohn. Does there exist a
topological space that has countable tightness, is rigid, and is not Fréchet–Urysohn? -/
def Curated100Frontier8418 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8419: Space: has a countable dispersion set, rigid, not separable. Does there exist a
topological space that has a countable dispersion set, is rigid, and is not separable? -/
def Curated100Frontier8419 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8420: Space: has a countable dispersion set, rigid, not Lindelöf. Does there exist a
topological space that has a countable dispersion set, is rigid, and is not Lindelöf? -/
def Curated100Frontier8420 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8421: Space: has a countable dispersion set, rigid, not radial. Does there exist a
topological space that has a countable dispersion set, is rigid, and is not radial? -/
def Curated100Frontier8421 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-8422: Space: hereditarily Lindelöf, Hausdorff, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is hereditarily Lindelöf, is Hausdorff, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier8422 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    T2Space X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8423: Space: rigid, has a σ-locally finite base, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is rigid, has a σ-locally finite base, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier8423 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8424: Space: hereditarily separable, sequentially discrete, not anticompact. Does there
exist a topological space that is hereditarily separable, is sequentially discrete, and is not
anticompact? -/
def Curated100Frontier8424 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-8425: Space: rigid, not Baire, not Fréchet–Urysohn. Does there exist a topological space
that is rigid, is not a Baire space, and is not Fréchet–Urysohn? -/
def Curated100Frontier8425 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8426: Space: hereditarily Lindelöf, Urysohn, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is hereditarily Lindelöf, is Urysohn, and does not
have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8426 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    T25Space X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8427: Space: hyperconnected, KC square, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is hyperconnected, has a KC square, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8427 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8428: Space: hyperconnected, sequentially discrete, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hyperconnected, is sequentially
discrete, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8428 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8429: Space: rigid, not coherent, not limit point compact. Does there exist a topological
space that is rigid, is not coherent, and is not limit point compact? -/
def Curated100Frontier8429 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-8430: Space: perfectly normal, rigid, not first countable. Does there exist a topological
space that is perfectly normal, is rigid, and is not first countable? -/
def Curated100Frontier8430 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8431: Space: rigid, totally path disconnected, not Lindelöf. Does there exist a
topological space that is rigid, is totally path disconnected, and is not Lindelöf? -/
def Curated100Frontier8431 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8432: Space: paracompact, weakly locally compact, not locally relatively compact. Does
there exist a topological space that is paracompact, is weakly locally compact, and is not
locally relatively compact? -/
def Curated100Frontier8432 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ParacompactSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-8433: Space: admits a topological group structure, locally compact, not metacompact. Does
there exist a topological space that admits a topological group structure, is locally compact,
and is not metacompact? -/
def Curated100Frontier8433 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    LocallyCompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8434: Space: biconnected, has a σ-locally finite base, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is biconnected, has a σ-locally finite base, and does
not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8434 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8435: Space: completely regular, fixed-point property, not second category. Does there
exist a topological space that is completely regular, has the fixed-point property, and is not
of second category? -/
def Curated100Frontier8435 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8436: Space: contains a copy of $\beta\mathbb{N}$, has a dispersion point, Hausdorff.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, has a dispersion
point, and is Hausdorff? -/
def Curated100Frontier8436 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasDispersionPoint X ∧
    T2Space X

/-- TBE-OP-8437: Space: Corson compact, countable chain condition, not perfectly normal. Does there
exist a topological space that is Corson compact, satisfies the countable chain condition, and
is not perfectly normal? -/
def Curated100Frontier8437 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-8438: Space: countable chain condition, perfectly normal, not countable tightness. Does
there exist a topological space that satisfies the countable chain condition, is perfectly
normal, and does not have countable tightness? -/
def Curated100Frontier8438 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8439: Space: countable dense homogeneous, hereditarily separable, not metacompact. Does
there exist a topological space that is countable dense homogeneous, is hereditarily separable,
and is not metacompact? -/
def Curated100Frontier8439 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8440: Space: fixed-point property, linearly orderable, not locally compact. Does there
exist a topological space that has the fixed-point property, is linearly orderable, and is not
locally compact? -/
def Curated100Frontier8440 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-8441: Space: has a dispersion point, realcompact, not paracompact. Does there exist a
topological space that has a dispersion point, is realcompact, and is not paracompact? -/
def Curated100Frontier8441 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-8442: Space: hereditarily Lindelöf, sequentially discrete, not KC square. Does there
exist a topological space that is hereditarily Lindelöf, is sequentially discrete, and does not
have a KC square? -/
def Curated100Frontier8442 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-8443: Space: hereditarily separable, regular, not normal. Does there exist a topological
space that is hereditarily separable, is regular, and is not normal? -/
def Curated100Frontier8443 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    RegularSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-8444: Space: linearly orderable, sequentially discrete, not zero-dimensional. Does there
exist a topological space that is linearly orderable, is sequentially discrete, and is not
zero-dimensional? -/
def Curated100Frontier8444 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-8445: Space: linearly orderable, rigid, not path connected. Does there exist a
topological space that is linearly orderable, is rigid, and is not path connected? -/
def Curated100Frontier8445 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-8446: Space: linearly orderable, rigid, not anticompact. Does there exist a topological
space that is linearly orderable, is rigid, and is not anticompact? -/
def Curated100Frontier8446 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-8447: Space: linearly orderable, locally connected, not Baire. Does there exist a
topological space that is linearly orderable, is locally connected, and is not a Baire space? -/
def Curated100Frontier8447 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    LocallyConnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8448: Space: linearly orderable, sequentially discrete, not Baire. Does there exist a
topological space that is linearly orderable, is sequentially discrete, and is not a Baire
space? -/
def Curated100Frontier8448 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8449: Space: fixed-point property, functionally Hausdorff, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has the fixed-point property, is
functionally Hausdorff, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8449 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8450: Space: rigid, totally path disconnected, not countable chain condition. Does there
exist a topological space that is rigid, is totally path disconnected, and does not satisfy the
countable chain condition? -/
def Curated100Frontier8450 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8451: Space: rigid, not countable chain condition, not countable tightness. Does there
exist a topological space that is rigid, does not satisfy the countable chain condition, and
does not have countable tightness? -/
def Curated100Frontier8451 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8452: Space: P-space, totally disconnected, not countable dense homogeneous. Does there
exist a topological space that is a P-space, is totally disconnected, and is not countable dense
homogeneous? -/
def Curated100Frontier8452 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-8453: Space: locally compact, sequentially discrete, not countably metacompact. Does
there exist a topological space that is locally compact, is sequentially discrete, and is not
countably metacompact? -/
def Curated100Frontier8453 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8454: Space: radial, sequentially discrete, not KC. Does there exist a topological space
that is radial, is sequentially discrete, and is not KC? -/
def Curated100Frontier8454 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-8455: Space: biconnected, completely regular, contains a copy of $\beta\mathbb{N}$. Does
there exist a topological space that is biconnected, is completely regular, and contains a copy
of $\beta\mathbb{N}$? -/
def Curated100Frontier8455 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    CompletelyRegularSpace X ∧
    TopologyByExample.ContainsBetaNat X

/-- TBE-OP-8456: Space: contains a copy of $\beta\mathbb{N}$, has a dispersion point, unique
sequential limits. Does there exist a topological space that contains a copy of
$\beta\mathbb{N}$, has a dispersion point, and has unique sequential limits? -/
def Curated100Frontier8456 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X

/-- TBE-OP-8457: Space: contains a copy of $\beta\mathbb{N}$, hyperconnected, T₁. Does there exist a
topological space that contains a copy of $\beta\mathbb{N}$, is hyperconnected, and is T₁? -/
def Curated100Frontier8457 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    PreirreducibleSpace X ∧
    T1Space X

/-- TBE-OP-8458: Space: hereditarily Lindelöf, Urysohn, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is hereditarily Lindelöf, is Urysohn, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier8458 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8459: Space: radial, sequentially discrete, not anticompact. Does there exist a
topological space that is radial, is sequentially discrete, and is not anticompact? -/
def Curated100Frontier8459 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-8460: Space: rigid, not anticompact, not has a nontrivial convergent sequence. Does there
exist a topological space that is rigid, is not anticompact, and has no nontrivial convergent
sequence? -/
def Curated100Frontier8460 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8461: Space: fixed-point property, regular, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that has the fixed-point property, is regular, and does not
have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8461 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    RegularSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8462: Space: hereditarily Lindelöf, Hausdorff, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hereditarily Lindelöf, is
Hausdorff, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8462 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    T2Space X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8463: Space: contains a copy of $\beta\mathbb{N}$, has a dispersion point, KC square.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, has a dispersion
point, and has a KC square? -/
def Curated100Frontier8463 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.KCSquare X

/-- TBE-OP-8464: Space: Corson compact, fixed-point property, not perfectly normal. Does there exist
a topological space that is Corson compact, has the fixed-point property, and is not perfectly
normal? -/
def Curated100Frontier8464 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-8465: Space: countable dense homogeneous, hereditarily separable, not paracompact. Does
there exist a topological space that is countable dense homogeneous, is hereditarily separable,
and is not paracompact? -/
def Curated100Frontier8465 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-8466: Space: has a dispersion point, submetrizable, not paracompact. Does there exist a
topological space that has a dispersion point, is submetrizable, and is not paracompact? -/
def Curated100Frontier8466 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-8467: Space: hereditarily Lindelöf, sequentially discrete, not KC. Does there exist a
topological space that is hereditarily Lindelöf, is sequentially discrete, and is not KC? -/
def Curated100Frontier8467 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-8468: Space: hereditarily separable, sequentially discrete, not KC square. Does there
exist a topological space that is hereditarily separable, is sequentially discrete, and does not
have a KC square? -/
def Curated100Frontier8468 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-8469: Space: linearly orderable, sequentially discrete, not totally separated. Does there
exist a topological space that is linearly orderable, is sequentially discrete, and is not
totally separated? -/
def Curated100Frontier8469 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-8470: Space: connected, linearly orderable, not Baire. Does there exist a topological
space that is connected, is linearly orderable, and is not a Baire space? -/
def Curated100Frontier8470 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreconnectedSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(BaireSpace X)

/-- TBE-OP-8471: Space: completely regular, fixed-point property, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is completely regular, has the
fixed-point property, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8471 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8472: Space: rigid, totally path disconnected, not metacompact. Does there exist a
topological space that is rigid, is totally path disconnected, and is not metacompact? -/
def Curated100Frontier8472 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8473: Space: cardinality less than $\mathfrak{c}$, functionally Hausdorff, not totally
path disconnected. Does there exist a topological space that has cardinality less than
$\mathfrak{c}$, is functionally Hausdorff, and is not totally path disconnected? -/
def Curated100Frontier8473 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-8474: Space: has a dispersion point, not second category, not strongly connected. Does
there exist a topological space that has a dispersion point, is not of second category, and is
not strongly connected? -/
def Curated100Frontier8474 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-8475: Space: hyperconnected, KC, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is hyperconnected, is KC, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier8475 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8476: Space: separable, totally path disconnected, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is separable, is totally path
disconnected, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8476 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8477: Space: semiregular, σ-locally compact, not countably metacompact. Does there exist
a topological space that is semiregular, is σ-locally compact, and is not countably metacompact? -/
def Curated100Frontier8477 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8478: Space: cardinality less than $\mathfrak{c}$, KC, not countably metacompact. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is KC, and is not
countably metacompact? -/
def Curated100Frontier8478 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8479: Space: cardinality less than $\mathfrak{c}$, functionally Hausdorff, not countably
metacompact. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
is functionally Hausdorff, and is not countably metacompact? -/
def Curated100Frontier8479 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8480: Space: cardinality less than $\mathfrak{c}$, KC square, not countably metacompact.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, has a KC
square, and is not countably metacompact? -/
def Curated100Frontier8480 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8481: Space: functionally Hausdorff, has a dispersion point, not second category. Does
there exist a topological space that is functionally Hausdorff, has a dispersion point, and is
not of second category? -/
def Curated100Frontier8481 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8482: Space: locally compact, totally path disconnected, not countably metacompact. Does
there exist a topological space that is locally compact, is totally path disconnected, and is
not countably metacompact? -/
def Curated100Frontier8482 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8483: Space: σ-locally compact, unique sequential limits, not countably metacompact. Does
there exist a topological space that is σ-locally compact, has unique sequential limits, and is
not countably metacompact? -/
def Curated100Frontier8483 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8484: Space: scattered, sequentially discrete, not KC square. Does there exist a
topological space that is scattered, is sequentially discrete, and does not have a KC square? -/
def Curated100Frontier8484 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ScatteredSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-8485: Space: cardinality equal to $\mathfrak{c}$, sequentially discrete, σ-compact. Does
there exist a topological space that has cardinality equal to $\mathfrak{c}$, is sequentially
discrete, and is σ-compact? -/
def Curated100Frontier8485 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    SigmaCompactSpace X

/-- TBE-OP-8486: Space: cardinality less than $\mathfrak{c}$, Hausdorff, not countably metacompact.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is
Hausdorff, and is not countably metacompact? -/
def Curated100Frontier8486 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    T2Space X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8487: Space: cardinality less than $\mathfrak{c}$, Urysohn, not countably metacompact.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is Urysohn,
and is not countably metacompact? -/
def Curated100Frontier8487 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    T25Space X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8488: Space: completely regular, has a dispersion point, not second category. Does there
exist a topological space that is completely regular, has a dispersion point, and is not of
second category? -/
def Curated100Frontier8488 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8489: Space: Lindelöf, totally separated, not metacompact. Does there exist a topological
space that is Lindelöf, is totally separated, and is not metacompact? -/
def Curated100Frontier8489 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LindelofSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8490: Space: scattered, sequentially discrete, not anticompact. Does there exist a
topological space that is scattered, is sequentially discrete, and is not anticompact? -/
def Curated100Frontier8490 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ScatteredSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-8491: Space: connected, sequentially discrete, not coherent. Does there exist a
topological space that is connected, is sequentially discrete, and is not coherent? -/
def Curated100Frontier8491 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreconnectedSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8492: Space: locally compact, totally disconnected, not countably metacompact. Does there
exist a topological space that is locally compact, is totally disconnected, and is not countably
metacompact? -/
def Curated100Frontier8492 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8493: Space: semiregular, σ-compact, not countably metacompact. Does there exist a
topological space that is semiregular, is σ-compact, and is not countably metacompact? -/
def Curated100Frontier8493 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    SigmaCompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8494: Space: σ-compact, totally disconnected, not countably metacompact. Does there exist
a topological space that is σ-compact, is totally disconnected, and is not countably
metacompact? -/
def Curated100Frontier8494 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SigmaCompactSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8495: Space: σ-locally compact, totally path disconnected, not countably metacompact.
Does there exist a topological space that is σ-locally compact, is totally path disconnected,
and is not countably metacompact? -/
def Curated100Frontier8495 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8496: Space: anticompact, ultraconnected, not P-space. Does there exist a topological
space that is anticompact, is ultraconnected, and is not a P-space? -/
def Curated100Frontier8496 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-8497: Space: anticompact, ultraconnected, not radial. Does there exist a topological
space that is anticompact, is ultraconnected, and is not radial? -/
def Curated100Frontier8497 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-8498: Space: cardinality equal to $\mathfrak{c}$, has a dispersion point, Noetherian.
Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, has a
dispersion point, and is Noetherian? -/
def Curated100Frontier8498 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.NoetherianSpace X

/-- TBE-OP-8499: Space: hereditarily Lindelöf, unique sequential limits, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is hereditarily Lindelöf, has unique
sequential limits, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8499 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8500: Space: CW-complex, rigid, not countable dense homogeneous. Does there exist a
topological space that is a CW-complex, is rigid, and is not countable dense homogeneous? -/
def Curated100Frontier8500 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-8501: Space: admits a topological group structure, contains a copy of $\beta\mathbb{N}$,
sequentially compact. Does there exist a topological space that admits a topological group
structure, contains a copy of $\beta\mathbb{N}$, and is sequentially compact? -/
def Curated100Frontier8501 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.ContainsBetaNat X ∧
    SeqCompactSpace X

/-- TBE-OP-8502: Space: admits a topological group structure, contractible, not countably
metacompact. Does there exist a topological space that admits a topological group structure, is
contractible, and is not countably metacompact? -/
def Curated100Frontier8502 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ContractibleSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8503: Space: CW-complex, rigid, not has a countable dispersion set. Does there exist a
topological space that is a CW-complex, is rigid, and has no countable dispersion set? -/
def Curated100Frontier8503 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-8504: Space: fixed-point property, metrizable, not second category. Does there exist a
topological space that has the fixed-point property, is metrizable, and is not of second
category? -/
def Curated100Frontier8504 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8505: Space: hereditarily paracompact, KC square, not semiregular. Does there exist a
topological space that is hereditarily paracompact, has a KC square, and is not semiregular? -/
def Curated100Frontier8505 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-8506: Space: fixed-point property, not Baire, not strongly connected. Does there exist a
topological space that has the fixed-point property, is not a Baire space, and is not strongly
connected? -/
def Curated100Frontier8506 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-8507: Space: P-space, realcompact, not Baire. Does there exist a topological space that
is a P-space, is realcompact, and is not a Baire space? -/
def Curated100Frontier8507 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8508: Space: pseudocompact, submetrizable, not countable chain condition. Does there
exist a topological space that is pseudocompact, is submetrizable, and does not satisfy the
countable chain condition? -/
def Curated100Frontier8508 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8509: Space: pseudocompact, submetrizable, not countably metacompact. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not countably metacompact? -/
def Curated100Frontier8509 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8510: Space: rigid, not $d$-space, not has a nontrivial convergent sequence. Does there
exist a topological space that is rigid, is not a $d$-space, and has no nontrivial convergent
sequence? -/
def Curated100Frontier8510 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.DSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8511: Space: admits a topological group structure, cardinality less than $\mathfrak{c}$,
not second countable. Does there exist a topological space that admits a topological group
structure, has cardinality less than $\mathfrak{c}$, and is not second countable? -/
def Curated100Frontier8511 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-8512: Space: contains a copy of $\beta\mathbb{N}$, rigid, not $d$-space. Does there exist
a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not a $d$-space? -/
def Curated100Frontier8512 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-8513: Space: countable dense homogeneous, second countable, not semiregular. Does there
exist a topological space that is countable dense homogeneous, is second countable, and is not
semiregular? -/
def Curated100Frontier8513 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-8514: Space: fixed-point property, hereditarily separable, not Lindelöf. Does there exist
a topological space that has the fixed-point property, is hereditarily separable, and is not
Lindelöf? -/
def Curated100Frontier8514 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8515: Space: linearly orderable, P-space, not metacompact. Does there exist a topological
space that is linearly orderable, is a P-space, and is not metacompact? -/
def Curated100Frontier8515 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8516: Space: has a σ-locally finite base, ultraconnected, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has a σ-locally finite base, is
ultraconnected, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8516 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8517: Space: rigid, not Alexandrov, not coherent. Does there exist a topological space
that is rigid, is not Alexandrov, and is not coherent? -/
def Curated100Frontier8517 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(AlexandrovDiscrete X) ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8518: Space: fixed-point property, not aspherical, not $d$-space. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not a $d$-space? -/
def Curated100Frontier8518 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-8519: Space: extremally disconnected, realcompact, not Baire. Does there exist a
topological space that is extremally disconnected, is realcompact, and is not a Baire space? -/
def Curated100Frontier8519 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8520: Space: sequentially compact, totally separated, not Baire. Does there exist a
topological space that is sequentially compact, is totally separated, and is not a Baire space? -/
def Curated100Frontier8520 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SeqCompactSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8521: Space: fixed-point property, T₁, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that has the fixed-point property, is T₁, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8521 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T1Space X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8522: Space: has a countable dispersion set, Noetherian, not countable. Does there exist
a topological space that has a countable dispersion set, is Noetherian, and is not countable? -/
def Curated100Frontier8522 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(Countable X)

/-- TBE-OP-8523: Space: has a dispersion point, realcompact, not countably metacompact. Does there
exist a topological space that has a dispersion point, is realcompact, and is not countably
metacompact? -/
def Curated100Frontier8523 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8524: Space: fixed-point property, not $d$-space, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, is not a $d$-space, and
does not have a torsion-free fundamental group? -/
def Curated100Frontier8524 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.DSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8525: Space: linearly orderable, rigid, not has a countable dispersion set. Does there
exist a topological space that is linearly orderable, is rigid, and has no countable dispersion
set? -/
def Curated100Frontier8525 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-8526: Space: arc connected, homogeneous, not locally arc connected. Does there exist a
topological space that is arc connected, is homogeneous, and is not locally arc connected? -/
def Curated100Frontier8526 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.LocallyArcConnectedSpace X)

/-- TBE-OP-8527: Space: completely normal, countable chain condition, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is completely normal, satisfies the
countable chain condition, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8527 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8528: Space: contains a copy of $\beta\mathbb{N}$, rigid, not Lindelöf. Does there exist
a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not Lindelöf? -/
def Curated100Frontier8528 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8529: Space: contractible, submetrizable, not semiregular. Does there exist a topological
space that is contractible, is submetrizable, and is not semiregular? -/
def Curated100Frontier8529 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-8530: Space: countable dense homogeneous, hereditarily separable, not Lindelöf. Does
there exist a topological space that is countable dense homogeneous, is hereditarily separable,
and is not Lindelöf? -/
def Curated100Frontier8530 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8531: Space: CW-complex, fixed-point property, not second category. Does there exist a
topological space that is a CW-complex, has the fixed-point property, and is not of second
category? -/
def Curated100Frontier8531 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8532: Space: fixed-point property, submetrizable, not metrizable. Does there exist a
topological space that has the fixed-point property, is submetrizable, and is not metrizable? -/
def Curated100Frontier8532 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-8533: Space: hereditarily paracompact, pseudocompact, not sequentially compact. Does
there exist a topological space that is hereditarily paracompact, is pseudocompact, and is not
sequentially compact? -/
def Curated100Frontier8533 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-8534: Space: CW-complex, fixed-point property, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is a CW-complex, has the
fixed-point property, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8534 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8535: Space: rigid, not coherent, not contractible. Does there exist a topological space
that is rigid, is not coherent, and is not contractible? -/
def Curated100Frontier8535 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(ContractibleSpace X)

/-- TBE-OP-8536: Space: rigid, not coherent, not countable. Does there exist a topological space
that is rigid, is not coherent, and is not countable? -/
def Curated100Frontier8536 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(Countable X)

/-- TBE-OP-8537: Space: countable, P-space, not core-compact. Does there exist a topological space
that is countable, is a P-space, and is not core-compact? -/
def Curated100Frontier8537 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-8538: Space: rigid, not first countable, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is rigid, is not first countable, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier8538 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8539: Space: rigid, submetrizable, not metrizable. Does there exist a topological space
that is rigid, is submetrizable, and is not metrizable? -/
def Curated100Frontier8539 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-8540: Space: admits a topological group structure, sequentially compact, not countable
tightness. Does there exist a topological space that admits a topological group structure, is
sequentially compact, and does not have countable tightness? -/
def Curated100Frontier8540 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SeqCompactSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8541: Space: admits a topological group structure, Fréchet–Urysohn, not first countable.
Does there exist a topological space that admits a topological group structure, is
Fréchet–Urysohn, and is not first countable? -/
def Curated100Frontier8541 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FrechetUrysohnSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8542: Space: biconnected, homogeneous, not hereditarily Lindelöf. Does there exist a
topological space that is biconnected, is homogeneous, and is not hereditarily Lindelöf? -/
def Curated100Frontier8542 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-8543: Space: extremally disconnected, linearly orderable, not scattered. Does there exist
a topological space that is extremally disconnected, is linearly orderable, and is not
scattered? -/
def Curated100Frontier8543 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.ScatteredSpace X)

/-- TBE-OP-8544: Space: perfectly normal, σ-locally compact, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is perfectly normal, is σ-locally compact, and does not
have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8544 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8545: Space: sequentially discrete, totally separated, not Baire. Does there exist a
topological space that is sequentially discrete, is totally separated, and is not a Baire space? -/
def Curated100Frontier8545 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8546: Space: fixed-point property, Hausdorff, not completely regular. Does there exist a
topological space that has the fixed-point property, is Hausdorff, and is not completely
regular? -/
def Curated100Frontier8546 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T2Space X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-8547: Space: anticompact, linearly orderable, not metacompact. Does there exist a
topological space that is anticompact, is linearly orderable, and is not metacompact? -/
def Curated100Frontier8547 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8548: Space: anticompact, rigid, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is anticompact, is rigid, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier8548 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8549: Space: biconnected, realcompact, not Lindelöf. Does there exist a topological space
that is biconnected, is realcompact, and is not Lindelöf? -/
def Curated100Frontier8549 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8550: Space: biconnected, submetrizable, not perfectly normal. Does there exist a
topological space that is biconnected, is submetrizable, and is not perfectly normal? -/
def Curated100Frontier8550 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-8551: Space: coherent, contains a copy of $\beta\mathbb{N}$, rigid. Does there exist a
topological space that is coherent, contains a copy of $\beta\mathbb{N}$, and is rigid? -/
def Curated100Frontier8551 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoherentSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-8552: Space: completely regular, fixed-point property, not countably metacompact. Does
there exist a topological space that is completely regular, has the fixed-point property, and is
not countably metacompact? -/
def Curated100Frontier8552 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8553: Space: paracompact, not Baire, not has a nontrivial convergent sequence. Does there
exist a topological space that is paracompact, is not a Baire space, and has no nontrivial
convergent sequence? -/
def Curated100Frontier8553 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ParacompactSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8554: Space: hereditarily separable, T₀, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is hereditarily separable, is T₀, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8554 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    T0Space X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8555: Space: rigid, not coherent, not has a nontrivial convergent sequence. Does there
exist a topological space that is rigid, is not coherent, and has no nontrivial convergent
sequence? -/
def Curated100Frontier8555 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8556: Space: rigid, not countable tightness, not second category. Does there exist a
topological space that is rigid, does not have countable tightness, and is not of second
category? -/
def Curated100Frontier8556 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8557: Space: has a dispersion point, realcompact, not countably paracompact. Does there
exist a topological space that has a dispersion point, is realcompact, and is not countably
paracompact? -/
def Curated100Frontier8557 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8558: Space: hereditarily Lindelöf, rigid, not first countable. Does there exist a
topological space that is hereditarily Lindelöf, is rigid, and is not first countable? -/
def Curated100Frontier8558 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8559: Space: rigid, not first countable, not well-filtered. Does there exist a
topological space that is rigid, is not first countable, and is not well-filtered? -/
def Curated100Frontier8559 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8560: Space: admits a topological group structure, contractible, not countably
paracompact. Does there exist a topological space that admits a topological group structure, is
contractible, and is not countably paracompact? -/
def Curated100Frontier8560 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ContractibleSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8561: Space: arc connected, rigid, not second countable. Does there exist a topological
space that is arc connected, is rigid, and is not second countable? -/
def Curated100Frontier8561 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-8562: Space: completely normal, hereditarily Lindelöf, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is completely normal, is hereditarily Lindelöf, and
does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8562 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8563: Space: contains a copy of $\beta\mathbb{N}$, hyperconnected, KC. Does there exist a
topological space that contains a copy of $\beta\mathbb{N}$, is hyperconnected, and is KC? -/
def Curated100Frontier8563 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    PreirreducibleSpace X ∧
    TopologyByExample.KCSpace X

/-- TBE-OP-8564: Space: hereditarily paracompact, sequentially discrete, not sober. Does there exist
a topological space that is hereditarily paracompact, is sequentially discrete, and is not
sober? -/
def Curated100Frontier8564 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-8565: Space: countably compact, KC square, not Baire. Does there exist a topological
space that is countably compact, has a KC square, and is not a Baire space? -/
def Curated100Frontier8565 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8566: Space: fully normal, hereditarily Lindelöf, not countable tightness. Does there
exist a topological space that is fully normal, is hereditarily Lindelöf, and does not have
countable tightness? -/
def Curated100Frontier8566 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8567: Space: rigid, not Fréchet–Urysohn, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is rigid, is not Fréchet–Urysohn, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier8567 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8568: Space: anticompact, ultraconnected, not hereditarily Lindelöf. Does there exist a
topological space that is anticompact, is ultraconnected, and is not hereditarily Lindelöf? -/
def Curated100Frontier8568 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-8569: Space: fixed-point property, submetrizable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has the fixed-point property, is
submetrizable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8569 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8570: Space: has a dispersion point, submetrizable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has a dispersion point, is
submetrizable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8570 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8571: Space: fixed-point property, ultraconnected, not countably compact. Does there
exist a topological space that has the fixed-point property, is ultraconnected, and is not
countably compact? -/
def Curated100Frontier8571 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-8572: Space: locally arc connected, rigid, not first countable. Does there exist a
topological space that is locally arc connected, is rigid, and is not first countable? -/
def Curated100Frontier8572 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8573: Space: admits a topological group structure, sequential, not normal. Does there
exist a topological space that admits a topological group structure, is sequential, and is not
normal? -/
def Curated100Frontier8573 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SequentialSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-8574: Space: fixed-point property, not submetrizable, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, is not submetrizable,
and does not have a torsion-free fundamental group? -/
def Curated100Frontier8574 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.SubmetrizableSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8575: Space: hereditarily Lindelöf, locally relatively compact, not metacompact. Does
there exist a topological space that is hereditarily Lindelöf, is locally relatively compact,
and is not metacompact? -/
def Curated100Frontier8575 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8576: Space: perfectly normal, σ-compact, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is perfectly normal, is σ-compact, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier8576 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    SigmaCompactSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8577: Space: rigid, T₁, not unique sequential limits. Does there exist a topological
space that is rigid, is T₁, and does not have unique sequential limits? -/
def Curated100Frontier8577 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.UniqueSequentialLimitsSpace X)

/-- TBE-OP-8578: Space: fixed-point property, not aspherical, not submetrizable. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not
submetrizable? -/
def Curated100Frontier8578 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-8579: Space: fixed-point property, not aspherical, not compact. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not compact? -/
def Curated100Frontier8579 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(CompactSpace X)

/-- TBE-OP-8580: Space: rigid, not Baire, not has a nontrivial convergent sequence. Does there exist
a topological space that is rigid, is not a Baire space, and has no nontrivial convergent
sequence? -/
def Curated100Frontier8580 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8581: Space: fixed-point property, hereditarily separable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has the fixed-point property, is
hereditarily separable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8581 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8582: Space: countable dense homogeneous, separable, not coherent. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not coherent? -/
def Curated100Frontier8582 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8583: Space: fixed-point property, not compact, not torsion-free fundamental group. Does
there exist a topological space that has the fixed-point property, is not compact, and does not
have a torsion-free fundamental group? -/
def Curated100Frontier8583 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(CompactSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8584: Space: rigid, not countable chain condition, not first countable. Does there exist
a topological space that is rigid, does not satisfy the countable chain condition, and is not
first countable? -/
def Curated100Frontier8584 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8585: Space: admits a topological group structure, compact, not countable chain
condition. Does there exist a topological space that admits a topological group structure, is
compact, and does not satisfy the countable chain condition? -/
def Curated100Frontier8585 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    CompactSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8586: Space: admits a topological group structure, linearly orderable, not paracompact.
Does there exist a topological space that admits a topological group structure, is linearly
orderable, and is not paracompact? -/
def Curated100Frontier8586 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-8587: Space: admits a topological group structure, locally compact, not normal. Does
there exist a topological space that admits a topological group structure, is locally compact,
and is not normal? -/
def Curated100Frontier8587 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    LocallyCompactSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-8588: Space: anticompact, linearly orderable, not zero-dimensional. Does there exist a
topological space that is anticompact, is linearly orderable, and is not zero-dimensional? -/
def Curated100Frontier8588 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-8589: Space: cardinality less than $\mathfrak{c}$, rigid, not radial. Does there exist a
topological space that has cardinality less than $\mathfrak{c}$, is rigid, and is not radial? -/
def Curated100Frontier8589 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-8590: Space: has a dispersion point, submetrizable, not hereditarily paracompact. Does
there exist a topological space that has a dispersion point, is submetrizable, and is not
hereditarily paracompact? -/
def Curated100Frontier8590 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8591: Space: countably compact, Hausdorff, not Baire. Does there exist a topological
space that is countably compact, is Hausdorff, and is not a Baire space? -/
def Curated100Frontier8591 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    T2Space X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8592: Space: $d$-space, hereditarily separable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is a $d$-space, is hereditarily
separable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8592 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8593: Space: fixed-point property, Urysohn, not completely regular. Does there exist a
topological space that has the fixed-point property, is Urysohn, and is not completely regular? -/
def Curated100Frontier8593 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T25Space X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-8594: Space: admits a topological group structure, first countable, not perfectly normal.
Does there exist a topological space that admits a topological group structure, is first
countable, and is not perfectly normal? -/
def Curated100Frontier8594 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FirstCountableTopology X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-8595: Space: admits a topological group structure, perfectly normal, not fully T₄. Does
there exist a topological space that admits a topological group structure, is perfectly normal,
and is not fully T₄? -/
def Curated100Frontier8595 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-8596: Space: admits a topological group structure, hereditarily separable, not
hereditarily Lindelöf. Does there exist a topological space that admits a topological group
structure, is hereditarily separable, and is not hereditarily Lindelöf? -/
def Curated100Frontier8596 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-8597: Space: anticompact, completely regular, not Baire. Does there exist a topological
space that is anticompact, is completely regular, and is not a Baire space? -/
def Curated100Frontier8597 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    CompletelyRegularSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8598: Space: anticompact, locally relatively compact, not countably paracompact. Does
there exist a topological space that is anticompact, is locally relatively compact, and is not
countably paracompact? -/
def Curated100Frontier8598 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8599: Space: biconnected, submetrizable, not regular. Does there exist a topological
space that is biconnected, is submetrizable, and is not regular? -/
def Curated100Frontier8599 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-8600: Space: countable dense homogeneous, hereditarily separable, not hereditarily
paracompact. Does there exist a topological space that is countable dense homogeneous, is
hereditarily separable, and is not hereditarily paracompact? -/
def Curated100Frontier8600 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8601: Space: countable tightness, P-space, not Fréchet–Urysohn. Does there exist a
topological space that has countable tightness, is a P-space, and is not Fréchet–Urysohn? -/
def Curated100Frontier8601 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8602: Space: fixed-point property, submetrizable, not normal. Does there exist a
topological space that has the fixed-point property, is submetrizable, and is not normal? -/
def Curated100Frontier8602 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-8603: Space: fixed-point property, Urysohn, not second category. Does there exist a
topological space that has the fixed-point property, is Urysohn, and is not of second category? -/
def Curated100Frontier8603 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T25Space X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8604: Space: KC square, path connected, not Hausdorff. Does there exist a topological
space that has a KC square, is path connected, and is not Hausdorff? -/
def Curated100Frontier8604 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-8605: Space: linearly orderable, sequentially discrete, not metacompact. Does there exist
a topological space that is linearly orderable, is sequentially discrete, and is not
metacompact? -/
def Curated100Frontier8605 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8606: Space: fixed-point property, perfectly normal, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has the fixed-point property, is
perfectly normal, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8606 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    PerfectlyNormalSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8607: Space: rigid, not cardinality less than $\mathfrak{c}$, not has a nontrivial
convergent sequence. Does there exist a topological space that is rigid, does not have
cardinality less than $\mathfrak{c}$, and has no nontrivial convergent sequence? -/
def Curated100Frontier8607 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8608: Space: rigid, submetrizable, not completely normal. Does there exist a topological
space that is rigid, is submetrizable, and is not completely normal? -/
def Curated100Frontier8608 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-8609: Space: perfectly normal, σ-compact, not countable tightness. Does there exist a
topological space that is perfectly normal, is σ-compact, and does not have countable tightness? -/
def Curated100Frontier8609 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    SigmaCompactSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8610: Space: hereditarily Lindelöf, rigid, not Fréchet–Urysohn. Does there exist a
topological space that is hereditarily Lindelöf, is rigid, and is not Fréchet–Urysohn? -/
def Curated100Frontier8610 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8611: Space: rigid, not has a nontrivial convergent sequence, not hereditarily Lindelöf.
Does there exist a topological space that is rigid, has no nontrivial convergent sequence, and
is not hereditarily Lindelöf? -/
def Curated100Frontier8611 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-8612: Space: hereditarily separable, zero-dimensional, not hereditarily Lindelöf. Does
there exist a topological space that is hereditarily separable, is zero-dimensional, and is not
hereditarily Lindelöf? -/
def Curated100Frontier8612 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-8613: Space: semiregular, not well-filtered. Does there exist a topological space that is
semiregular and is not well-filtered? -/
def Curated100Frontier8613 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8614: Space: admits a topological group structure, countable tightness, not countably
metacompact. Does there exist a topological space that admits a topological group structure, has
countable tightness, and is not countably metacompact? -/
def Curated100Frontier8614 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.CountablyTightSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8615: Space: admits a topological group structure, countable tightness, not countably
paracompact. Does there exist a topological space that admits a topological group structure, has
countable tightness, and is not countably paracompact? -/
def Curated100Frontier8615 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.CountablyTightSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8616: Space: biconnected, rigid, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is biconnected, is rigid, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier8616 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8617: Space: biconnected, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is biconnected, is rigid, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier8617 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8618: Space: biconnected, submetrizable, not completely regular. Does there exist a
topological space that is biconnected, is submetrizable, and is not completely regular? -/
def Curated100Frontier8618 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-8619: Space: biconnected, rigid, not radial. Does there exist a topological space that is
biconnected, is rigid, and is not radial? -/
def Curated100Frontier8619 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-8620: Space: cardinality less than $\mathfrak{c}$, functionally Hausdorff, not totally
separated. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
is functionally Hausdorff, and is not totally separated? -/
def Curated100Frontier8620 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-8621: Space: cardinality less than $\mathfrak{c}$, rigid, not first countable. Does there
exist a topological space that has cardinality less than $\mathfrak{c}$, is rigid, and is not
first countable? -/
def Curated100Frontier8621 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8622: Space: cardinality less than $\mathfrak{c}$, semiregular, not metacompact. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is semiregular,
and is not metacompact? -/
def Curated100Frontier8622 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8623: Space: contains a copy of $\beta\mathbb{N}$, has a countable dispersion set, rigid.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, has a countable
dispersion set, and is rigid? -/
def Curated100Frontier8623 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-8624: Space: contractible, linearly orderable, not perfectly normal. Does there exist a
topological space that is contractible, is linearly orderable, and is not perfectly normal? -/
def Curated100Frontier8624 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-8625: Space: fixed-point property, submetrizable, not fully normal. Does there exist a
topological space that has the fixed-point property, is submetrizable, and is not fully normal? -/
def Curated100Frontier8625 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-8626: Space: hereditarily separable, zero-dimensional, not perfectly normal. Does there
exist a topological space that is hereditarily separable, is zero-dimensional, and is not
perfectly normal? -/
def Curated100Frontier8626 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-8627: Space: rigid, totally path disconnected, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is rigid, is totally path disconnected, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier8627 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8628: Space: rigid, not sequential, not well-filtered. Does there exist a topological
space that is rigid, is not sequential, and is not well-filtered? -/
def Curated100Frontier8628 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8629: Space: biconnected, sequentially discrete, not anticompact. Does there exist a
topological space that is biconnected, is sequentially discrete, and is not anticompact? -/
def Curated100Frontier8629 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-8630: Space: fixed-point property, fully normal, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has the fixed-point property, is
fully normal, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8630 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8631: Space: strongly connected, unique sequential limits, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is strongly connected, has unique
sequential limits, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8631 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.StronglyConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8632: Space: connected, semiregular, not coherent. Does there exist a topological space
that is connected, is semiregular, and is not coherent? -/
def Curated100Frontier8632 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreconnectedSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8633: Space: hyperconnected, sequentially discrete, not coherent. Does there exist a
topological space that is hyperconnected, is sequentially discrete, and is not coherent? -/
def Curated100Frontier8633 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8634: Space: semiregular, sequentially discrete, not coherent. Does there exist a
topological space that is semiregular, is sequentially discrete, and is not coherent? -/
def Curated100Frontier8634 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8635: Space: rigid, not countable chain condition, not Fréchet–Urysohn. Does there exist
a topological space that is rigid, does not satisfy the countable chain condition, and is not
Fréchet–Urysohn? -/
def Curated100Frontier8635 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8636: Space: P-space, Urysohn, not countable dense homogeneous. Does there exist a
topological space that is a P-space, is Urysohn, and is not countable dense homogeneous? -/
def Curated100Frontier8636 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-8637: Space: has a countable dispersion set, rigid, not countable tightness. Does there
exist a topological space that has a countable dispersion set, is rigid, and does not have
countable tightness? -/
def Curated100Frontier8637 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8638: Space: rigid, not countable tightness, not has a nontrivial convergent sequence.
Does there exist a topological space that is rigid, does not have countable tightness, and has
no nontrivial convergent sequence? -/
def Curated100Frontier8638 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8639: Space: rigid, not has a nontrivial convergent sequence, not P-space. Does there
exist a topological space that is rigid, has no nontrivial convergent sequence, and is not a
P-space? -/
def Curated100Frontier8639 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-8640: Space: rigid, totally path disconnected, not radial. Does there exist a topological
space that is rigid, is totally path disconnected, and is not radial? -/
def Curated100Frontier8640 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-8641: Space: biconnected, not well-filtered. Does there exist a topological space that is
biconnected and is not well-filtered? -/
def Curated100Frontier8641 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8642: Space: finite, not torsion-free fundamental group. Does there exist a topological
space that is finite and does not have a torsion-free fundamental group? -/
def Curated100Frontier8642 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Finite X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8643: Space: finite, not aspherical. Does there exist a topological space that is finite
and is not aspherical? -/
def Curated100Frontier8643 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Finite X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-8644: Space: admits a topological group structure, hereditarily separable, not
hereditarily paracompact. Does there exist a topological space that admits a topological group
structure, is hereditarily separable, and is not hereditarily paracompact? -/
def Curated100Frontier8644 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8645: Space: biconnected, contains a copy of $\beta\mathbb{N}$, functionally Hausdorff.
Does there exist a topological space that is biconnected, contains a copy of $\beta\mathbb{N}$,
and is functionally Hausdorff? -/
def Curated100Frontier8645 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.FunctionallyHausdorffSpace X

/-- TBE-OP-8646: Space: biconnected, contains a copy of $\beta\mathbb{N}$, regular. Does there exist
a topological space that is biconnected, contains a copy of $\beta\mathbb{N}$, and is regular? -/
def Curated100Frontier8646 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    RegularSpace X

/-- TBE-OP-8647: Space: biconnected, Noetherian, not cardinality less than $\mathfrak{c}$. Does
there exist a topological space that is biconnected, is Noetherian, and does not have
cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier8647 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-8648: Space: cardinality less than $\mathfrak{c}$, rigid, not Fréchet–Urysohn. Does there
exist a topological space that has cardinality less than $\mathfrak{c}$, is rigid, and is not
Fréchet–Urysohn? -/
def Curated100Frontier8648 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8649: Space: contains a copy of $\beta\mathbb{N}$, has a dispersion point, KC. Does there
exist a topological space that contains a copy of $\beta\mathbb{N}$, has a dispersion point, and
is KC? -/
def Curated100Frontier8649 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.KCSpace X

/-- TBE-OP-8650: Space: countable dense homogeneous, hereditarily separable, not second countable.
Does there exist a topological space that is countable dense homogeneous, is hereditarily
separable, and is not second countable? -/
def Curated100Frontier8650 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-8651: Space: fixed-point property, functionally Hausdorff, not second category. Does
there exist a topological space that has the fixed-point property, is functionally Hausdorff,
and is not of second category? -/
def Curated100Frontier8651 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8652: Space: functionally Hausdorff, hereditarily Lindelöf, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is functionally Hausdorff, is
hereditarily Lindelöf, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8652 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8653: Space: hereditarily Lindelöf, locally relatively compact, not paracompact. Does
there exist a topological space that is hereditarily Lindelöf, is locally relatively compact,
and is not paracompact? -/
def Curated100Frontier8653 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-8654: Space: countably compact, functionally Hausdorff, not Baire. Does there exist a
topological space that is countably compact, is functionally Hausdorff, and is not a Baire
space? -/
def Curated100Frontier8654 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8655: Space: countably compact, Urysohn, not Baire. Does there exist a topological space
that is countably compact, is Urysohn, and is not a Baire space? -/
def Curated100Frontier8655 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    T25Space X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8656: Space: rigid, not coherent, not countably compact. Does there exist a topological
space that is rigid, is not coherent, and is not countably compact? -/
def Curated100Frontier8656 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-8657: Space: rigid, not countable chain condition, not sequential. Does there exist a
topological space that is rigid, does not satisfy the countable chain condition, and is not
sequential? -/
def Curated100Frontier8657 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8658: Space: rigid, not countable chain condition, not paracompact. Does there exist a
topological space that is rigid, does not satisfy the countable chain condition, and is not
paracompact? -/
def Curated100Frontier8658 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-8659: Space: P-space, Hausdorff, not countable dense homogeneous. Does there exist a
topological space that is a P-space, is Hausdorff, and is not countable dense homogeneous? -/
def Curated100Frontier8659 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    T2Space X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-8660: Space: hereditarily separable, rigid, not Fréchet–Urysohn. Does there exist a
topological space that is hereditarily separable, is rigid, and is not Fréchet–Urysohn? -/
def Curated100Frontier8660 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8661: Space: perfectly normal, rigid, not Fréchet–Urysohn. Does there exist a topological
space that is perfectly normal, is rigid, and is not Fréchet–Urysohn? -/
def Curated100Frontier8661 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8662: Space: radial, sequentially discrete, not KC square. Does there exist a topological
space that is radial, is sequentially discrete, and does not have a KC square? -/
def Curated100Frontier8662 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-8663: Space: rigid, not radial, not separable. Does there exist a topological space that
is rigid, is not radial, and is not separable? -/
def Curated100Frontier8663 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8664: Space: anticompact, path connected, not separable. Does there exist a topological
space that is anticompact, is path connected, and is not separable? -/
def Curated100Frontier8664 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8665: Space: anticompact, path connected, not locally path connected. Does there exist a
topological space that is anticompact, is path connected, and is not locally path connected? -/
def Curated100Frontier8665 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-8666: Space: biconnected, limit point compact, not countably compact. Does there exist a
topological space that is biconnected, is limit point compact, and is not countably compact? -/
def Curated100Frontier8666 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-8667: Space: biconnected, Noetherian, not Fréchet–Urysohn. Does there exist a topological
space that is biconnected, is Noetherian, and is not Fréchet–Urysohn? -/
def Curated100Frontier8667 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8668: Space: biconnected, submetrizable, not normal. Does there exist a topological space
that is biconnected, is submetrizable, and is not normal? -/
def Curated100Frontier8668 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-8669: Space: cardinality less than $\mathfrak{c}$, semiregular, not countably
metacompact. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
is semiregular, and is not countably metacompact? -/
def Curated100Frontier8669 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8670: Space: countable, functionally Hausdorff, not totally disconnected. Does there
exist a topological space that is countable, is functionally Hausdorff, and is not totally
disconnected? -/
def Curated100Frontier8670 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(TotallyDisconnectedSpace X)

/-- TBE-OP-8671: Space: countable, ultraconnected, not weakly locally compact. Does there exist a
topological space that is countable, is ultraconnected, and is not weakly locally compact? -/
def Curated100Frontier8671 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-8672: Space: extremally disconnected, functionally Hausdorff, not Baire. Does there exist
a topological space that is extremally disconnected, is functionally Hausdorff, and is not a
Baire space? -/
def Curated100Frontier8672 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8673: Space: σ-compact, unique sequential limits, not countably metacompact. Does there
exist a topological space that is σ-compact, has unique sequential limits, and is not countably
metacompact? -/
def Curated100Frontier8673 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SigmaCompactSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8674: Space: totally disconnected, weakly locally compact, not countably metacompact.
Does there exist a topological space that is totally disconnected, is weakly locally compact,
and is not countably metacompact? -/
def Curated100Frontier8674 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TotallyDisconnectedSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8675: Space: cardinality less than $\mathfrak{c}$, unique sequential limits, not totally
path disconnected. Does there exist a topological space that has cardinality less than
$\mathfrak{c}$, has unique sequential limits, and is not totally path disconnected? -/
def Curated100Frontier8675 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-8676: Space: strongly connected, Hausdorff, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is strongly connected, is Hausdorff, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8676 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.StronglyConnectedSpace X ∧
    T2Space X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8677: Space: biconnected, locally relatively compact, not σ-compact. Does there exist a
topological space that is biconnected, is locally relatively compact, and is not σ-compact? -/
def Curated100Frontier8677 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-8678: Space: biconnected, sequentially discrete, not KC square. Does there exist a
topological space that is biconnected, is sequentially discrete, and does not have a KC square? -/
def Curated100Frontier8678 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-8679: Space: cardinality less than $\mathfrak{c}$, KC, not totally path disconnected.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is KC, and
is not totally path disconnected? -/
def Curated100Frontier8679 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-8680: Space: cardinality less than $\mathfrak{c}$, Urysohn, not totally path
disconnected. Does there exist a topological space that has cardinality less than
$\mathfrak{c}$, is Urysohn, and is not totally path disconnected? -/
def Curated100Frontier8680 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    T25Space X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-8681: Space: has a dispersion point, locally relatively compact, not σ-compact. Does
there exist a topological space that has a dispersion point, is locally relatively compact, and
is not σ-compact? -/
def Curated100Frontier8681 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-8682: Space: locally compact, paracompact, not locally relatively compact. Does there
exist a topological space that is locally compact, is paracompact, and is not locally relatively
compact? -/
def Curated100Frontier8682 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    ParacompactSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-8683: Space: KC, separable, not cardinality at most $2^{\mathfrak{c}}$. Does there exist
a topological space that is KC, is separable, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier8683 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8684: Space: KC, strongly connected, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is KC, is strongly connected, and does not have cardinality
at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8684 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8685: Space: locally injectively path connected, unique sequential limits, not KC.
Does there exist a topological space that is locally injectively path connected, has unique
sequential limits, and is not KC? -/
def Curated100Frontier8685 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-8686: Space: locally path connected, unique sequential limits, not KC. Does there exist a
topological space that is locally path connected, has unique sequential limits, and is not KC? -/
def Curated100Frontier8686 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-8687: Space: biconnected, sequentially discrete, not KC. Does there exist a topological
space that is biconnected, is sequentially discrete, and is not KC? -/
def Curated100Frontier8687 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-8688: Space: cardinality less than $\mathfrak{c}$, completely regular, not countably
metacompact. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
is completely regular, and is not countably metacompact? -/
def Curated100Frontier8688 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    CompletelyRegularSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8689: Space: cardinality less than $\mathfrak{c}$, KC square, not totally path
disconnected. Does there exist a topological space that has cardinality less than
$\mathfrak{c}$, has a KC square, and is not totally path disconnected? -/
def Curated100Frontier8689 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-8690: Space: cardinality less than $\mathfrak{c}$, Hausdorff, not totally path
disconnected. Does there exist a topological space that has cardinality less than
$\mathfrak{c}$, is Hausdorff, and is not totally path disconnected? -/
def Curated100Frontier8690 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    T2Space X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-8691: Space: has a dispersion point, not pseudocompact, not second category. Does there
exist a topological space that has a dispersion point, is not pseudocompact, and is not of
second category? -/
def Curated100Frontier8691 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.PseudocompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8692: Space: KC, locally arc connected, not Hausdorff. Does there exist a topological
space that is KC, is locally arc connected, and is not Hausdorff? -/
def Curated100Frontier8692 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-8693: Space: completely normal, sequentially discrete, not anticompact. Does there exist
a topological space that is completely normal, is sequentially discrete, and is not anticompact? -/
def Curated100Frontier8693 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-8694: Space: hyperconnected, unique sequential limits, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hyperconnected, has unique
sequential limits, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8694 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8695: Space: KC square, strongly connected, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that has a KC square, is strongly connected, and does not
have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8695 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8696: Space: sequentially discrete, σ-locally compact, not countably paracompact. Does
there exist a topological space that is sequentially discrete, is σ-locally compact, and is not
countably paracompact? -/
def Curated100Frontier8696 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8697: Space: locally injectively path connected, unique sequential limits, not KC
square. Does there exist a topological space that is locally injectively path connected, has
unique sequential limits, and does not have a KC square? -/
def Curated100Frontier8697 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-8698: Space: admits a topological group structure, cardinality less than $\mathfrak{c}$,
not countably metacompact. Does there exist a topological space that admits a topological group
structure, has cardinality less than $\mathfrak{c}$, and is not countably metacompact? -/
def Curated100Frontier8698 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8699: Space: cardinality less than $\mathfrak{c}$, realcompact, not countably
metacompact. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
is realcompact, and is not countably metacompact? -/
def Curated100Frontier8699 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8700: Space: contains a copy of $\beta\mathbb{N}$, extremally disconnected, not second
category. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
extremally disconnected, and is not of second category? -/
def Curated100Frontier8700 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    ExtremallyDisconnected X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8701: Space: contains a copy of $\beta\mathbb{N}$, fixed-point property, not torsion-free
fundamental group. Does there exist a topological space that contains a copy of
$\beta\mathbb{N}$, has the fixed-point property, and does not have a torsion-free fundamental
group? -/
def Curated100Frontier8701 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8702: Space: contains a copy of $\beta\mathbb{N}$, hyperconnected, sequentially discrete.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
hyperconnected, and is sequentially discrete? -/
def Curated100Frontier8702 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    PreirreducibleSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-8703: Space: hereditarily paracompact, sequentially discrete, not zero-dimensional. Does
there exist a topological space that is hereditarily paracompact, is sequentially discrete, and
is not zero-dimensional? -/
def Curated100Frontier8703 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-8704: Space: contains a copy of $\beta\mathbb{N}$, fixed-point property, not aspherical.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, has the
fixed-point property, and is not aspherical? -/
def Curated100Frontier8704 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-8705: Space: fully normal, P-space, not countable dense homogeneous. Does there exist a
topological space that is fully normal, is a P-space, and is not countable dense homogeneous? -/
def Curated100Frontier8705 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-8706: Space: fixed-point property, submetrizable, not countably metacompact. Does there
exist a topological space that has the fixed-point property, is submetrizable, and is not
countably metacompact? -/
def Curated100Frontier8706 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8707: Space: admits a topological group structure, contractible, not locally connected.
Does there exist a topological space that admits a topological group structure, is contractible,
and is not locally connected? -/
def Curated100Frontier8707 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ContractibleSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-8708: Space: biconnected, Noetherian, not separable. Does there exist a topological space
that is biconnected, is Noetherian, and is not separable? -/
def Curated100Frontier8708 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8709: Space: has a dispersion point, realcompact, not normal. Does there exist a
topological space that has a dispersion point, is realcompact, and is not normal? -/
def Curated100Frontier8709 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-8710: Space: linearly orderable, rigid, not submetrizable. Does there exist a topological
space that is linearly orderable, is rigid, and is not submetrizable? -/
def Curated100Frontier8710 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-8711: Space: has a dispersion point, not Baire, not strongly connected. Does there exist
a topological space that has a dispersion point, is not a Baire space, and is not strongly
connected? -/
def Curated100Frontier8711 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-8712: Space: metrizable, rigid, not Baire. Does there exist a topological space that is
metrizable, is rigid, and is not a Baire space? -/
def Curated100Frontier8712 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.MetrizableSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8713: Space: hereditarily separable, sequentially discrete, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hereditarily separable, is
sequentially discrete, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8713 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8714: Space: rigid, scattered, not coherent. Does there exist a topological space that is
rigid, is scattered, and is not coherent? -/
def Curated100Frontier8714 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8715: Space: rigid, not coherent, not fixed-point property. Does there exist a
topological space that is rigid, is not coherent, and does not have the fixed-point property? -/
def Curated100Frontier8715 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-8716: Space: rigid, not countable chain condition, not countably metacompact. Does there
exist a topological space that is rigid, does not satisfy the countable chain condition, and is
not countably metacompact? -/
def Curated100Frontier8716 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8717: Space: has a dispersion point, submetrizable, not countably metacompact. Does there
exist a topological space that has a dispersion point, is submetrizable, and is not countably
metacompact? -/
def Curated100Frontier8717 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8718: Space: has a dispersion point, scattered, not fixed-point property. Does there
exist a topological space that has a dispersion point, is scattered, and does not have the
fixed-point property? -/
def Curated100Frontier8718 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-8719: Space: anticompact, hereditarily Lindelöf, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is anticompact, is hereditarily
Lindelöf, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8719 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    HereditarilyLindelofSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8720: Space: injectively path connected, hereditarily Lindelöf, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is injectively path connected, is
hereditarily Lindelöf, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8720 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8721: Space: compact, not contains a copy of $\beta\mathbb{N}$, not sequentially compact.
Does there exist a topological space that is compact, does not contain a copy of
$\beta\mathbb{N}$, and is not sequentially compact? -/
def Curated100Frontier8721 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-8722: Space: contains a copy of $\beta\mathbb{N}$, hyperconnected, KC square. Does there
exist a topological space that contains a copy of $\beta\mathbb{N}$, is hyperconnected, and has
a KC square? -/
def Curated100Frontier8722 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    PreirreducibleSpace X ∧
    TopologyByExample.KCSquare X

/-- TBE-OP-8723: Space: contractible, linearly orderable, not metacompact. Does there exist a
topological space that is contractible, is linearly orderable, and is not metacompact? -/
def Curated100Frontier8723 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8724: Space: extremally disconnected, linearly orderable, not submetrizable. Does there
exist a topological space that is extremally disconnected, is linearly orderable, and is not
submetrizable? -/
def Curated100Frontier8724 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-8725: Space: has a dispersion point, hereditarily paracompact, not Lindelöf. Does there
exist a topological space that has a dispersion point, is hereditarily paracompact, and is not
Lindelöf? -/
def Curated100Frontier8725 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8726: Space: hereditarily separable, sequentially discrete, not Lindelöf. Does there
exist a topological space that is hereditarily separable, is sequentially discrete, and is not
Lindelöf? -/
def Curated100Frontier8726 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8727: Space: hereditarily separable, submetrizable, not Lindelöf. Does there exist a
topological space that is hereditarily separable, is submetrizable, and is not Lindelöf? -/
def Curated100Frontier8727 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8728: Space: linearly orderable, rigid, not locally connected. Does there exist a
topological space that is linearly orderable, is rigid, and is not locally connected? -/
def Curated100Frontier8728 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-8729: Space: fixed-point property, not aspherical, not coherent. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not coherent? -/
def Curated100Frontier8729 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8730: Space: contains a copy of $\beta\mathbb{N}$, rigid, not coherent. Does there exist
a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not coherent? -/
def Curated100Frontier8730 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8731: Space: fixed-point property, not coherent, not torsion-free fundamental group. Does
there exist a topological space that has the fixed-point property, is not coherent, and does not
have a torsion-free fundamental group? -/
def Curated100Frontier8731 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8732: Space: rigid, not coherent, not contains a copy of $\beta\mathbb{N}$. Does there
exist a topological space that is rigid, is not coherent, and does not contain a copy of
$\beta\mathbb{N}$? -/
def Curated100Frontier8732 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.ContainsBetaNat X)

/-- TBE-OP-8733: Space: rigid, not countable chain condition, not second category. Does there exist
a topological space that is rigid, does not satisfy the countable chain condition, and is not of
second category? -/
def Curated100Frontier8733 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8734: Space: rigid, scattered, not countable tightness. Does there exist a topological
space that is rigid, is scattered, and does not have countable tightness? -/
def Curated100Frontier8734 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8735: Space: admits a topological group structure, not contains a copy of
$\beta\mathbb{N}$, not countably metacompact. Does there exist a topological space that admits a
topological group structure, does not contain a copy of $\beta\mathbb{N}$, and is not countably
metacompact? -/
def Curated100Frontier8735 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8736: Space: admits a topological group structure, simply connected, not locally
connected. Does there exist a topological space that admits a topological group structure, is
simply connected, and is not locally connected? -/
def Curated100Frontier8736 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SimplyConnectedSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-8737: Space: contains a copy of $\beta\mathbb{N}$, hyperconnected, totally path
disconnected. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
hyperconnected, and is totally path disconnected? -/
def Curated100Frontier8737 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    PreirreducibleSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X

/-- TBE-OP-8738: Space: contains a copy of $\beta\mathbb{N}$, rigid, not well-filtered. Does there
exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not
well-filtered? -/
def Curated100Frontier8738 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8739: Space: contractible, unique sequential limits, not Hausdorff. Does there exist a
topological space that is contractible, has unique sequential limits, and is not Hausdorff? -/
def Curated100Frontier8739 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-8740: Space: countable chain condition, perfectly normal, not weight at most
$\mathfrak{c}$. Does there exist a topological space that satisfies the countable chain
condition, is perfectly normal, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8740 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8741: Space: countable dense homogeneous, hereditarily separable, not semiregular. Does
there exist a topological space that is countable dense homogeneous, is hereditarily separable,
and is not semiregular? -/
def Curated100Frontier8741 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-8742: Space: has a dispersion point, realcompact, not hereditarily Lindelöf. Does there
exist a topological space that has a dispersion point, is realcompact, and is not hereditarily
Lindelöf? -/
def Curated100Frontier8742 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-8743: Space: has a dispersion point, realcompact, not metacompact. Does there exist a
topological space that has a dispersion point, is realcompact, and is not metacompact? -/
def Curated100Frontier8743 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8744: Space: hereditarily Lindelöf, totally separated, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is hereditarily Lindelöf, is totally separated, and
does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8744 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8745: Space: hereditarily separable, totally disconnected, not Lindelöf. Does there exist
a topological space that is hereditarily separable, is totally disconnected, and is not
Lindelöf? -/
def Curated100Frontier8745 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8746: Space: homogeneous, sequentially discrete, not well-filtered. Does there exist a
topological space that is homogeneous, is sequentially discrete, and is not well-filtered? -/
def Curated100Frontier8746 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8747: Space: KC, simply connected, not Hausdorff. Does there exist a topological space
that is KC, is simply connected, and is not Hausdorff? -/
def Curated100Frontier8747 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-8748: Space: rigid, scattered, not separable. Does there exist a topological space that
is rigid, is scattered, and is not separable? -/
def Curated100Frontier8748 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8749: Space: has a σ-locally finite base, strongly connected, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has a σ-locally finite base, is
strongly connected, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8749 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8750: Space: countable, rigid, not Alexandrov. Does there exist a topological space that
is countable, is rigid, and is not Alexandrov? -/
def Curated100Frontier8750 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(AlexandrovDiscrete X)

/-- TBE-OP-8751: Space: homogeneous, sequentially discrete, not anticompact. Does there exist a
topological space that is homogeneous, is sequentially discrete, and is not anticompact? -/
def Curated100Frontier8751 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-8752: Space: fixed-point property, not aspherical, not countably paracompact. Does there
exist a topological space that has the fixed-point property, is not aspherical, and is not
countably paracompact? -/
def Curated100Frontier8752 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8753: Space: fixed-point property, not Baire, not pseudocompact. Does there exist a
topological space that has the fixed-point property, is not a Baire space, and is not
pseudocompact? -/
def Curated100Frontier8753 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-8754: Space: functionally Hausdorff, has a dispersion point, not Baire. Does there exist
a topological space that is functionally Hausdorff, has a dispersion point, and is not a Baire
space? -/
def Curated100Frontier8754 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8755: Space: countable dense homogeneous, separable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is countable dense homogeneous, is
separable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8755 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8756: Space: fixed-point property, not countably paracompact, not torsion-free
fundamental group. Does there exist a topological space that has the fixed-point property, is
not countably paracompact, and does not have a torsion-free fundamental group? -/
def Curated100Frontier8756 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8757: Space: has a dispersion point, submetrizable, not countably paracompact. Does there
exist a topological space that has a dispersion point, is submetrizable, and is not countably
paracompact? -/
def Curated100Frontier8757 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8758: Space: admits a topological group structure, completely normal, not countably
metacompact. Does there exist a topological space that admits a topological group structure, is
completely normal, and is not countably metacompact? -/
def Curated100Frontier8758 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    CompletelyNormalSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8759: Space: admits a topological group structure, extremally disconnected, not Baire.
Does there exist a topological space that admits a topological group structure, is extremally
disconnected, and is not a Baire space? -/
def Curated100Frontier8759 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8760: Space: biconnected, contains a copy of $\beta\mathbb{N}$, fully normal. Does there
exist a topological space that is biconnected, contains a copy of $\beta\mathbb{N}$, and is
fully normal? -/
def Curated100Frontier8760 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X)

/-- TBE-OP-8761: Space: biconnected, Noetherian, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is biconnected, is Noetherian, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8761 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8762: Space: biconnected, Noetherian, not countable tightness. Does there exist a
topological space that is biconnected, is Noetherian, and does not have countable tightness? -/
def Curated100Frontier8762 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8763: Space: core-compact, sequentially discrete, not weakly locally compact. Does there
exist a topological space that is core-compact, is sequentially discrete, and is not weakly
locally compact? -/
def Curated100Frontier8763 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-8764: Space: Corson compact, fixed-point property, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is Corson compact, has the fixed-point property, and
does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8764 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8765: Space: countable, rigid, not σ-locally compact. Does there exist a topological
space that is countable, is rigid, and is not σ-locally compact? -/
def Curated100Frontier8765 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-8766: Space: fixed-point property, functionally Hausdorff, not semiregular. Does there
exist a topological space that has the fixed-point property, is functionally Hausdorff, and is
not semiregular? -/
def Curated100Frontier8766 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-8767: Space: hereditarily separable, P-space, not locally connected. Does there exist a
topological space that is hereditarily separable, is a P-space, and is not locally connected? -/
def Curated100Frontier8767 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-8768: Space: homogeneous, not limit point compact, not T₁. Does there exist a topological
space that is homogeneous, is not limit point compact, and is not T₁? -/
def Curated100Frontier8768 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) ∧
    ¬(T1Space X)

/-- TBE-OP-8769: Space: linearly orderable, not metrizable, not second category. Does there exist a
topological space that is linearly orderable, is not metrizable, and is not of second category? -/
def Curated100Frontier8769 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologicalSpace.MetrizableSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8770: Space: countably paracompact, sequentially discrete, not Baire. Does there exist a
topological space that is countably paracompact, is sequentially discrete, and is not a Baire
space? -/
def Curated100Frontier8770 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8771: Space: functionally Hausdorff, sequentially compact, not Baire. Does there exist a
topological space that is functionally Hausdorff, is sequentially compact, and is not a Baire
space? -/
def Curated100Frontier8771 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    SeqCompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8772: Space: hereditarily Lindelöf, totally disconnected, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hereditarily Lindelöf, is
totally disconnected, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8772 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8773: Space: rigid, semiregular, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is rigid, is semiregular, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier8773 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8774: Space: homogeneous, sequentially discrete, not coherent. Does there exist a
topological space that is homogeneous, is sequentially discrete, and is not coherent? -/
def Curated100Frontier8774 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8775: Space: rigid, not compact, not second category. Does there exist a topological
space that is rigid, is not compact, and is not of second category? -/
def Curated100Frontier8775 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(CompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8776: Space: rigid, not completely normal, not separable. Does there exist a topological
space that is rigid, is not completely normal, and is not separable? -/
def Curated100Frontier8776 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyNormalSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8777: Space: homogeneous, totally disconnected, not completely regular. Does there exist
a topological space that is homogeneous, is totally disconnected, and is not completely regular? -/
def Curated100Frontier8777 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-8778: Space: linearly orderable, rigid, not connected. Does there exist a topological
space that is linearly orderable, is rigid, and is not connected? -/
def Curated100Frontier8778 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(PreconnectedSpace X)

/-- TBE-OP-8779: Space: hereditarily separable, totally separated, not hereditarily Lindelöf. Does
there exist a topological space that is hereditarily separable, is totally separated, and is not
hereditarily Lindelöf? -/
def Curated100Frontier8779 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-8780: Space: locally arc connected, rigid, not hereditarily separable. Does there exist a
topological space that is locally arc connected, is rigid, and is not hereditarily separable? -/
def Curated100Frontier8780 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-8781: Space: admits a topological group structure, simply connected, not completely
normal. Does there exist a topological space that admits a topological group structure, is
simply connected, and is not completely normal? -/
def Curated100Frontier8781 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SimplyConnectedSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-8782: Space: admits a topological group structure, simply connected, not fully T₄. Does
there exist a topological space that admits a topological group structure, is simply connected,
and is not fully T₄? -/
def Curated100Frontier8782 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-8783: Space: anticompact, has a dispersion point, not Baire. Does there exist a
topological space that is anticompact, has a dispersion point, and is not a Baire space? -/
def Curated100Frontier8783 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8784: Space: anticompact, regular, not Baire. Does there exist a topological space that
is anticompact, is regular, and is not a Baire space? -/
def Curated100Frontier8784 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    RegularSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8785: Space: anticompact, rigid, not cardinality less than $\mathfrak{c}$. Does there
exist a topological space that is anticompact, is rigid, and does not have cardinality less than
$\mathfrak{c}$? -/
def Curated100Frontier8785 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-8786: Space: anticompact, rigid, not hereditarily Lindelöf. Does there exist a
topological space that is anticompact, is rigid, and is not hereditarily Lindelöf? -/
def Curated100Frontier8786 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-8787: Space: arc connected, CW-complex, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is arc connected, is a CW-complex, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier8787 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.CWComplexSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8788: Space: biconnected, submetrizable, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is biconnected, is submetrizable, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier8788 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8789: Space: biconnected, homogeneous, not hereditarily separable. Does there exist a
topological space that is biconnected, is homogeneous, and is not hereditarily separable? -/
def Curated100Frontier8789 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-8790: Space: biconnected, realcompact, not perfectly normal. Does there exist a
topological space that is biconnected, is realcompact, and is not perfectly normal? -/
def Curated100Frontier8790 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-8791: Space: biconnected, submetrizable, not semiregular. Does there exist a topological
space that is biconnected, is submetrizable, and is not semiregular? -/
def Curated100Frontier8791 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-8792: Space: biconnected, submetrizable, not has a σ-locally finite base. Does there
exist a topological space that is biconnected, is submetrizable, and has no σ-locally finite
base? -/
def Curated100Frontier8792 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-8793: Space: cardinality equal to $\mathfrak{c}$, functionally Hausdorff, not weight at
most $\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is functionally Hausdorff, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8793 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8794: Space: cardinality less than $\mathfrak{c}$, rigid, not second countable. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is rigid, and is
not second countable? -/
def Curated100Frontier8794 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-8795: Space: cardinality less than $\mathfrak{c}$, rigid, not sequential. Does there
exist a topological space that has cardinality less than $\mathfrak{c}$, is rigid, and is not
sequential? -/
def Curated100Frontier8795 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8796: Space: contains a copy of $\beta\mathbb{N}$, rigid, not locally path connected.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is
not locally path connected? -/
def Curated100Frontier8796 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-8797: Space: contractible, functionally Hausdorff, not semiregular. Does there exist a
topological space that is contractible, is functionally Hausdorff, and is not semiregular? -/
def Curated100Frontier8797 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-8798: Space: core-compact, P-space, not Fréchet–Urysohn. Does there exist a topological
space that is core-compact, is a P-space, and is not Fréchet–Urysohn? -/
def Curated100Frontier8798 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8799: Space: countable, unique sequential limits, not well-filtered. Does there exist a
topological space that is countable, has unique sequential limits, and is not well-filtered? -/
def Curated100Frontier8799 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8800: Space: countable dense homogeneous, hereditarily separable, not normal. Does there
exist a topological space that is countable dense homogeneous, is hereditarily separable, and is
not normal? -/
def Curated100Frontier8800 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-8801: Space: countable dense homogeneous, hereditarily separable, not Fréchet–Urysohn.
Does there exist a topological space that is countable dense homogeneous, is hereditarily
separable, and is not Fréchet–Urysohn? -/
def Curated100Frontier8801 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8802: Space: fixed-point property, submetrizable, not hereditarily paracompact. Does
there exist a topological space that has the fixed-point property, is submetrizable, and is not
hereditarily paracompact? -/
def Curated100Frontier8802 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8803: Space: fixed-point property, Hausdorff, not second category. Does there exist a
topological space that has the fixed-point property, is Hausdorff, and is not of second
category? -/
def Curated100Frontier8803 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T2Space X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8804: Space: has a dispersion point, submetrizable, not metacompact. Does there exist a
topological space that has a dispersion point, is submetrizable, and is not metacompact? -/
def Curated100Frontier8804 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8805: Space: has a dispersion point, submetrizable, not sequential. Does there exist a
topological space that has a dispersion point, is submetrizable, and is not sequential? -/
def Curated100Frontier8805 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8806: Space: hereditarily paracompact, KC, not sober. Does there exist a topological
space that is hereditarily paracompact, is KC, and is not sober? -/
def Curated100Frontier8806 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-8807: Space: hereditarily paracompact, strongly connected, not σ-compact. Does there
exist a topological space that is hereditarily paracompact, is strongly connected, and is not
σ-compact? -/
def Curated100Frontier8807 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-8808: Space: hereditarily separable, rigid, not sequential. Does there exist a
topological space that is hereditarily separable, is rigid, and is not sequential? -/
def Curated100Frontier8808 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8809: Space: KC, simply connected, not semiregular. Does there exist a topological space
that is KC, is simply connected, and is not semiregular? -/
def Curated100Frontier8809 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-8810: Space: linearly orderable, submetrizable, not metrizable. Does there exist a
topological space that is linearly orderable, is submetrizable, and is not metrizable? -/
def Curated100Frontier8810 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-8811: Space: Noetherian, P-space, not sequential. Does there exist a topological space
that is Noetherian, is a P-space, and is not sequential? -/
def Curated100Frontier8811 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8812: Space: Noetherian, rigid, not sequential. Does there exist a topological space that
is Noetherian, is rigid, and is not sequential? -/
def Curated100Frontier8812 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8813: Space: perfectly normal, rigid, not sequential. Does there exist a topological
space that is perfectly normal, is rigid, and is not sequential? -/
def Curated100Frontier8813 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8814: Space: perfectly normal, rigid, not radial. Does there exist a topological space
that is perfectly normal, is rigid, and is not radial? -/
def Curated100Frontier8814 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-8815: Space: linearly orderable, sequentially discrete, not anticompact. Does there exist
a topological space that is linearly orderable, is sequentially discrete, and is not
anticompact? -/
def Curated100Frontier8815 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-8816: Space: contains a copy of $\beta\mathbb{N}$, rigid, not Baire. Does there exist a
topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not a Baire space? -/
def Curated100Frontier8816 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8817: Space: rigid, submetrizable, not Baire. Does there exist a topological space that
is rigid, is submetrizable, and is not a Baire space? -/
def Curated100Frontier8817 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8818: Space: contains a copy of $\beta\mathbb{N}$, rigid, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that contains a copy of
$\beta\mathbb{N}$, is rigid, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8818 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8819: Space: discrete, realcompact, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is discrete, is realcompact, and does not have cardinality
at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8819 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    DiscreteTopology X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8820: Space: hereditarily Lindelöf, unique sequential limits, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hereditarily Lindelöf, has
unique sequential limits, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8820 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8821: Space: countably compact, homogeneous, not countable chain condition. Does there
exist a topological space that is countably compact, is homogeneous, and does not satisfy the
countable chain condition? -/
def Curated100Frontier8821 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8822: Space: homogeneous, σ-compact, not countable chain condition. Does there exist a
topological space that is homogeneous, is σ-compact, and does not satisfy the countable chain
condition? -/
def Curated100Frontier8822 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SigmaCompactSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8823: Space: rigid, not countable chain condition, not countably paracompact. Does there
exist a topological space that is rigid, does not satisfy the countable chain condition, and is
not countably paracompact? -/
def Curated100Frontier8823 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8824: Space: rigid, not countable chain condition, not metacompact. Does there exist a
topological space that is rigid, does not satisfy the countable chain condition, and is not
metacompact? -/
def Curated100Frontier8824 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8825: Space: rigid, not countable tightness, not $d$-space. Does there exist a
topological space that is rigid, does not have countable tightness, and is not a $d$-space? -/
def Curated100Frontier8825 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-8826: Space: fixed-point property, regular, not countably metacompact. Does there exist a
topological space that has the fixed-point property, is regular, and is not countably
metacompact? -/
def Curated100Frontier8826 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    RegularSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8827: Space: regular, submetrizable, not countably metacompact. Does there exist a
topological space that is regular, is submetrizable, and is not countably metacompact? -/
def Curated100Frontier8827 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8828: Space: rigid, not countably metacompact, not separable. Does there exist a
topological space that is rigid, is not countably metacompact, and is not separable? -/
def Curated100Frontier8828 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8829: Space: fixed-point property, realcompact, not countably paracompact. Does there
exist a topological space that has the fixed-point property, is realcompact, and is not
countably paracompact? -/
def Curated100Frontier8829 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8830: Space: fixed-point property, Urysohn, not countably paracompact. Does there exist a
topological space that has the fixed-point property, is Urysohn, and is not countably
paracompact? -/
def Curated100Frontier8830 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T25Space X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8831: Space: rigid, not countably paracompact, not second category. Does there exist a
topological space that is rigid, is not countably paracompact, and is not of second category? -/
def Curated100Frontier8831 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8832: Space: radial, rigid, not first countable. Does there exist a topological space
that is radial, is rigid, and is not first countable? -/
def Curated100Frontier8832 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8833: Space: rigid, weight at most $\mathfrak{c}$, not first countable. Does there exist
a topological space that is rigid, has weight at most $\mathfrak{c}$, and is not first
countable? -/
def Curated100Frontier8833 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8834: Space: hereditarily separable, not has a nontrivial convergent sequence, not
σ-compact. Does there exist a topological space that is hereditarily separable, has no
nontrivial convergent sequence, and is not σ-compact? -/
def Curated100Frontier8834 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-8835: Space: rigid, submetrizable, not hereditarily paracompact. Does there exist a
topological space that is rigid, is submetrizable, and is not hereditarily paracompact? -/
def Curated100Frontier8835 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8836: Space: rigid, semiregular, not metacompact. Does there exist a topological space
that is rigid, is semiregular, and is not metacompact? -/
def Curated100Frontier8836 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8837: Space: admits a topological group structure, sequentially compact, not radial. Does
there exist a topological space that admits a topological group structure, is sequentially
compact, and is not radial? -/
def Curated100Frontier8837 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SeqCompactSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-8838: Space: admits a topological group structure, sequentially compact, not sequential.
Does there exist a topological space that admits a topological group structure, is sequentially
compact, and is not sequential? -/
def Curated100Frontier8838 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SeqCompactSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8839: Space: injectively path connected, contains a copy of $\beta\mathbb{N}$, extremally
disconnected. Does there exist a topological space that is injectively path connected, contains a
copy of $\beta\mathbb{N}$, and is extremally disconnected? -/
def Curated100Frontier8839 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    ExtremallyDisconnected X

/-- TBE-OP-8840: Space: cardinality at most $2^{\mathfrak{c}}$, rigid, not sequential. Does there
exist a topological space that has cardinality at most $2^{\mathfrak{c}}$, is rigid, and is not
sequential? -/
def Curated100Frontier8840 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8841: Space: completely regular, submetrizable, not countably metacompact. Does there
exist a topological space that is completely regular, is submetrizable, and is not countably
metacompact? -/
def Curated100Frontier8841 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8842: Space: Corson compact, fixed-point property, not countable chain condition. Does
there exist a topological space that is Corson compact, has the fixed-point property, and does
not satisfy the countable chain condition? -/
def Curated100Frontier8842 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8843: Space: Corson compact, fixed-point property, not first countable. Does there exist
a topological space that is Corson compact, has the fixed-point property, and is not first
countable? -/
def Curated100Frontier8843 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8844: Space: homogeneous, not limit point compact, not T₀. Does there exist a topological
space that is homogeneous, is not limit point compact, and is not T₀? -/
def Curated100Frontier8844 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) ∧
    ¬(T0Space X)

/-- TBE-OP-8845: Space: rigid, not second category, not sequential. Does there exist a topological
space that is rigid, is not of second category, and is not sequential? -/
def Curated100Frontier8845 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8846: Space: rigid, not sequential, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is rigid, is not sequential, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier8846 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8847: Space: rigid, not Baire, not hereditarily separable. Does there exist a topological
space that is rigid, is not a Baire space, and is not hereditarily separable? -/
def Curated100Frontier8847 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-8848: Space: hereditarily Lindelöf, sober, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is hereditarily Lindelöf, is sober, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8848 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8849: Space: rigid, not countable chain condition, not hereditarily paracompact. Does
there exist a topological space that is rigid, does not satisfy the countable chain condition,
and is not hereditarily paracompact? -/
def Curated100Frontier8849 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8850: Space: P-space, rigid, not first countable. Does there exist a topological space
that is a P-space, is rigid, and is not first countable? -/
def Curated100Frontier8850 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8851: Space: admits a topological group structure, arc connected, not locally connected.
Does there exist a topological space that admits a topological group structure, is arc
connected, and is not locally connected? -/
def Curated100Frontier8851 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.ArcConnectedSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-8852: Space: biconnected, Noetherian, not weight at most $\mathfrak{c}$. Does there exist
a topological space that is biconnected, is Noetherian, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier8852 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8853: Space: biconnected, submetrizable, not completely normal. Does there exist a
topological space that is biconnected, is submetrizable, and is not completely normal? -/
def Curated100Frontier8853 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-8854: Space: biconnected, submetrizable, not first countable. Does there exist a
topological space that is biconnected, is submetrizable, and is not first countable? -/
def Curated100Frontier8854 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8855: Space: contains a copy of $\beta\mathbb{N}$, rigid, semiregular. Does there exist a
topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is semiregular? -/
def Curated100Frontier8855 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X

/-- TBE-OP-8856: Space: countable dense homogeneous, separable, not first countable. Does there
exist a topological space that is countable dense homogeneous, is separable, and is not first
countable? -/
def Curated100Frontier8856 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8857: Space: fixed-point property, not paracompact, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, is not paracompact, and
does not have a torsion-free fundamental group? -/
def Curated100Frontier8857 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(ParacompactSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8858: Space: has a dispersion point, realcompact, not hereditarily paracompact. Does
there exist a topological space that has a dispersion point, is realcompact, and is not
hereditarily paracompact? -/
def Curated100Frontier8858 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8859: Space: linearly orderable, not second category, not sequential. Does there exist a
topological space that is linearly orderable, is not of second category, and is not sequential? -/
def Curated100Frontier8859 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8860: Space: linearly orderable, submetrizable, not sequential. Does there exist a
topological space that is linearly orderable, is submetrizable, and is not sequential? -/
def Curated100Frontier8860 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8861: Space: fixed-point property, not aspherical, not paracompact. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not paracompact? -/
def Curated100Frontier8861 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-8862: Space: completely regular, extremally disconnected, not Baire. Does there exist a
topological space that is completely regular, is extremally disconnected, and is not a Baire
space? -/
def Curated100Frontier8862 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    ExtremallyDisconnected X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8863: Space: fixed-point property, functionally Hausdorff, not countably metacompact.
Does there exist a topological space that has the fixed-point property, is functionally
Hausdorff, and is not countably metacompact? -/
def Curated100Frontier8863 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8864: Space: has a dispersion point, submetrizable, not Fréchet–Urysohn. Does there exist
a topological space that has a dispersion point, is submetrizable, and is not Fréchet–Urysohn? -/
def Curated100Frontier8864 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8865: Space: hereditarily paracompact, rigid, not Fréchet–Urysohn. Does there exist a
topological space that is hereditarily paracompact, is rigid, and is not Fréchet–Urysohn? -/
def Curated100Frontier8865 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8866: Space: admits a topological group structure, sequentially compact, not
Fréchet–Urysohn. Does there exist a topological space that admits a topological group structure,
is sequentially compact, and is not Fréchet–Urysohn? -/
def Curated100Frontier8866 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SeqCompactSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8867: Space: arc connected, homogeneous, not locally connected. Does there exist a
topological space that is arc connected, is homogeneous, and is not locally connected? -/
def Curated100Frontier8867 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-8868: Space: biconnected, Noetherian, not sequential. Does there exist a topological
space that is biconnected, is Noetherian, and is not sequential? -/
def Curated100Frontier8868 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8869: Space: biconnected, Noetherian, not hereditarily separable. Does there exist a
topological space that is biconnected, is Noetherian, and is not hereditarily separable? -/
def Curated100Frontier8869 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-8870: Space: biconnected, rigid, not path connected. Does there exist a topological space
that is biconnected, is rigid, and is not path connected? -/
def Curated100Frontier8870 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-8871: Space: biconnected, weakly locally compact, not pseudocompact. Does there exist a
topological space that is biconnected, is weakly locally compact, and is not pseudocompact? -/
def Curated100Frontier8871 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-8872: Space: completely normal, sequentially discrete, not metacompact. Does there exist
a topological space that is completely normal, is sequentially discrete, and is not metacompact? -/
def Curated100Frontier8872 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8873: Space: contains a copy of $\beta\mathbb{N}$, rigid, not core-compact. Does there
exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not
core-compact? -/
def Curated100Frontier8873 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-8874: Space: contains a copy of $\beta\mathbb{N}$, rigid, not locally connected. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not
locally connected? -/
def Curated100Frontier8874 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-8875: Space: contractible, linearly orderable, not hereditarily paracompact. Does there
exist a topological space that is contractible, is linearly orderable, and is not hereditarily
paracompact? -/
def Curated100Frontier8875 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8876: Space: countable dense homogeneous, separable, not countably metacompact. Does
there exist a topological space that is countable dense homogeneous, is separable, and is not
countably metacompact? -/
def Curated100Frontier8876 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8877: Space: countably compact, perfectly normal, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is countably compact, is perfectly normal, and does not
have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8877 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8878: Space: fixed-point property, functionally Hausdorff, not regular. Does there exist
a topological space that has the fixed-point property, is functionally Hausdorff, and is not
regular? -/
def Curated100Frontier8878 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-8879: Space: hereditarily paracompact, strongly connected, not σ-locally compact. Does
there exist a topological space that is hereditarily paracompact, is strongly connected, and is
not σ-locally compact? -/
def Curated100Frontier8879 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-8880: Space: homogeneous, totally disconnected, not KC. Does there exist a topological
space that is homogeneous, is totally disconnected, and is not KC? -/
def Curated100Frontier8880 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-8881: Space: path connected, unique sequential limits, not injectively path connected.
Does there exist a topological space that is path connected, has unique sequential limits, and is
not arc connected? -/
def Curated100Frontier8881 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PathPreconnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.InjectivelyPathConnectedSpace X)

/-- TBE-OP-8882: Space: paracompact, sequentially discrete, not Baire. Does there exist a
topological space that is paracompact, is sequentially discrete, and is not a Baire space? -/
def Curated100Frontier8882 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8883: Space: rigid, not Baire, not sequential. Does there exist a topological space that
is rigid, is not a Baire space, and is not sequential? -/
def Curated100Frontier8883 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8884: Space: has a dispersion point, hereditarily Lindelöf, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has a dispersion point, is
hereditarily Lindelöf, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8884 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    HereditarilyLindelofSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8885: Space: hereditarily Lindelöf, KC, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is hereditarily Lindelöf, is KC, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8885 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8886: Space: rigid, totally path disconnected, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is rigid, is totally path
disconnected, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8886 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8887: Space: strongly connected, Urysohn, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is strongly connected, is Urysohn, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8887 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.StronglyConnectedSpace X ∧
    T25Space X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8888: Space: locally injectively path connected, unique sequential limits, not coherent.
Does there exist a topological space that is locally injectively path connected, has unique
sequential limits, and is not coherent? -/
def Curated100Frontier8888 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8889: Space: rigid, not coherent, not weakly locally compact. Does there exist a
topological space that is rigid, is not coherent, and is not weakly locally compact? -/
def Curated100Frontier8889 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-8890: Space: rigid, not coherent, not first countable. Does there exist a topological
space that is rigid, is not coherent, and is not first countable? -/
def Curated100Frontier8890 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8891: Space: sequentially discrete, weakly locally compact, not countably paracompact.
Does there exist a topological space that is sequentially discrete, is weakly locally compact,
and is not countably paracompact? -/
def Curated100Frontier8891 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8892: Space: rigid, not $d$-space, not sequential. Does there exist a topological space
that is rigid, is not a $d$-space, and is not sequential? -/
def Curated100Frontier8892 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.DSpace X) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8893: Space: Noetherian, P-space, not Fréchet–Urysohn. Does there exist a topological
space that is Noetherian, is a P-space, and is not Fréchet–Urysohn? -/
def Curated100Frontier8893 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8894: Space: rigid, sequential, not Fréchet–Urysohn. Does there exist a topological space
that is rigid, is sequential, and is not Fréchet–Urysohn? -/
def Curated100Frontier8894 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    SequentialSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8895: Space: rigid, not Fréchet–Urysohn, not second category. Does there exist a
topological space that is rigid, is not Fréchet–Urysohn, and is not of second category? -/
def Curated100Frontier8895 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8896: Space: ultraconnected, not has a nontrivial convergent sequence, not hereditarily
separable. Does there exist a topological space that is ultraconnected, has no nontrivial
convergent sequence, and is not hereditarily separable? -/
def Curated100Frontier8896 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-8897: Space: semiregular, ultraconnected, not Lindelöf. Does there exist a topological
space that is semiregular, is ultraconnected, and is not Lindelöf? -/
def Curated100Frontier8897 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8898: Space: P-space, separable, not locally connected. Does there exist a topological
space that is a P-space, is separable, and is not locally connected? -/
def Curated100Frontier8898 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-8899: Space: finite, not abelian fundamental group. Does there exist a topological space
that is finite and does not have an abelian fundamental group? -/
def Curated100Frontier8899 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Finite X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-8900: Space: admits a topological group structure, arc connected, not locally path
connected. Does there exist a topological space that admits a topological group structure, is
arc connected, and is not locally path connected? -/
def Curated100Frontier8900 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.ArcConnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-8901: Space: admits a topological group structure, extremally disconnected, not fully T₄.
Does there exist a topological space that admits a topological group structure, is extremally
disconnected, and is not fully T₄? -/
def Curated100Frontier8901 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-8902: Space: admits a topological group structure, extremally disconnected, not
hereditarily paracompact. Does there exist a topological space that admits a topological group
structure, is extremally disconnected, and is not hereditarily paracompact? -/
def Curated100Frontier8902 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8903: Space: admits a topological group structure, extremally disconnected, not locally
compact. Does there exist a topological space that admits a topological group structure, is
extremally disconnected, and is not locally compact? -/
def Curated100Frontier8903 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-8904: Space: admits a topological group structure, sequential, not metacompact. Does
there exist a topological space that admits a topological group structure, is sequential, and is
not metacompact? -/
def Curated100Frontier8904 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SequentialSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8905: Space: anticompact, hereditarily separable, not σ-compact. Does there exist a
topological space that is anticompact, is hereditarily separable, and is not σ-compact? -/
def Curated100Frontier8905 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-8906: Space: biconnected, submetrizable, not Fréchet–Urysohn. Does there exist a
topological space that is biconnected, is submetrizable, and is not Fréchet–Urysohn? -/
def Curated100Frontier8906 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-! ### Follow-ups with arcs as embeddings -/

/-- TBE-OP-11212: Space: arc connected, contains a copy of $\beta\mathbb{N}$, extremally
disconnected (with arcs). Does there exist a topological space that is arc connected, contains a
copy of $\beta\mathbb{N}$, and is extremally disconnected, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11212 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    ExtremallyDisconnected X

/-- TBE-OP-11219: Space: arc connected, hereditarily Lindelöf, not weight at most $\mathfrak{c}$
(with arcs). Does there exist a topological space that is arc connected, is hereditarily Lindelöf,
and does not have weight at most $\mathfrak{c}$, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11219 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11223: Space: path connected, unique sequential limits, not arc connected (with arcs).
Does there exist a topological space that is path connected, has unique sequential limits, and is
not arc connected, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11223 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PathPreconnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X)

/-- TBE-OP-11227: Space: locally arc connected, unique sequential limits, not coherent (with arcs).
Does there exist a topological space that is locally arc connected, has unique sequential limits,
and is not coherent, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11227 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-11239: Space: locally arc connected, unique sequential limits, not KC (with arcs).
Does there exist a topological space that is locally arc connected, has unique sequential limits,
and is not KC, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11239 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-11240: Space: locally arc connected, unique sequential limits, not KC square (with
arcs). Does there exist a topological space that is locally arc connected, has unique sequential
limits, and does not have a KC square, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11240 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.KCSquare X)

end TopologyByExample.OpenProblems.FrontierMined

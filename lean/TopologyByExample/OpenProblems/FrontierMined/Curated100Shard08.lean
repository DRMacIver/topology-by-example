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
# Curated-100 size ≤ 3 frontier problems (shard 08)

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

/-- TBE-OP-10599: Space: homogeneous, Noetherian, not separable. Does there exist a topological
space that is homogeneous, is Noetherian, and is not separable? -/
def Curated100Frontier10599 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10600: Space: homogeneous, ultraconnected, not Lindelöf. Does there exist a topological
space that is homogeneous, is ultraconnected, and is not Lindelöf? -/
def Curated100Frontier10600 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-10601: Space: KC square, sequentially compact, not sober. Does there exist a topological
space that has a KC square, is sequentially compact, and is not sober? -/
def Curated100Frontier10601 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    SeqCompactSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10602: Space: limit point compact, rigid, not weakly locally compact. Does there exist a
topological space that is limit point compact, is rigid, and is not weakly locally compact? -/
def Curated100Frontier10602 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10603: Space: linearly orderable, scattered, not totally separated. Does there exist a
topological space that is linearly orderable, is scattered, and is not totally separated? -/
def Curated100Frontier10603 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-10604: Space: linearly orderable, realcompact, not metacompact. Does there exist a
topological space that is linearly orderable, is realcompact, and is not metacompact? -/
def Curated100Frontier10604 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10605: Space: Noetherian, semiregular, not separable. Does there exist a topological
space that is Noetherian, is semiregular, and is not separable? -/
def Curated100Frontier10605 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10606: Space: Noetherian, semiregular, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is Noetherian, is semiregular, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10606 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10607: Space: P-space, weight at most $\mathfrak{c}$, not radial. Does there exist a
topological space that is a P-space, has weight at most $\mathfrak{c}$, and is not radial? -/
def Curated100Frontier10607 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10608: Space: perfectly normal, rigid, not submetrizable. Does there exist a topological
space that is perfectly normal, is rigid, and is not submetrizable? -/
def Curated100Frontier10608 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-10609: Space: rigid, scattered, not weakly locally compact. Does there exist a
topological space that is rigid, is scattered, and is not weakly locally compact? -/
def Curated100Frontier10609 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10610: Space: second countable, totally separated, not submetrizable. Does there exist a
topological space that is second countable, is totally separated, and is not submetrizable? -/
def Curated100Frontier10610 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SecondCountableTopology X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-10611: Space: fixed-point property, not aspherical, not locally connected. Does there
exist a topological space that has the fixed-point property, is not aspherical, and is not
locally connected? -/
def Curated100Frontier10611 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-10612: Space: fixed-point property, not aspherical, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has the fixed-point property, is
not aspherical, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10612 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10613: Space: fixed-point property, not aspherical, not core-compact. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not core-compact? -/
def Curated100Frontier10613 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-10614: Space: completely regular, pseudocompact, not Baire. Does there exist a
topological space that is completely regular, is pseudocompact, and is not a Baire space? -/
def Curated100Frontier10614 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10615: Space: fixed-point property, not Baire, not metacompact. Does there exist a
topological space that has the fixed-point property, is not a Baire space, and is not
metacompact? -/
def Curated100Frontier10615 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10616: Space: fixed-point property, not Baire, not σ-compact. Does there exist a
topological space that has the fixed-point property, is not a Baire space, and is not σ-compact? -/
def Curated100Frontier10616 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(BaireSpace X) ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-10617: Space: metrizable, simply connected, not Baire. Does there exist a topological
space that is metrizable, is simply connected, and is not a Baire space? -/
def Curated100Frontier10617 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.MetrizableSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10618: Space: Noetherian, semiregular, not Baire. Does there exist a topological space
that is Noetherian, is semiregular, and is not a Baire space? -/
def Curated100Frontier10618 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10619: Space: totally disconnected, weakly locally compact, not Baire. Does there exist a
topological space that is totally disconnected, is weakly locally compact, and is not a Baire
space? -/
def Curated100Frontier10619 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TotallyDisconnectedSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10620: Space: fixed-point property, not Baire, not $d$-space. Does there exist a
topological space that has the fixed-point property, is not a Baire space, and is not a
$d$-space? -/
def Curated100Frontier10620 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-10621: Space: fixed-point property, not cardinality at most $2^{\mathfrak{c}}$, not
torsion-free fundamental group. Does there exist a topological space that has the fixed-point
property, does not have cardinality at most $2^{\mathfrak{c}}$, and does not have a torsion-free
fundamental group? -/
def Curated100Frontier10621 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10622: Space: has a countable dispersion set, hereditarily separable, not cardinality at
most $2^{\mathfrak{c}}$. Does there exist a topological space that has a countable dispersion
set, is hereditarily separable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10622 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10623: Space: fixed-point property, T₁, not coherent. Does there exist a topological
space that has the fixed-point property, is T₁, and is not coherent? -/
def Curated100Frontier10623 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T1Space X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10624: Space: has a countable dispersion set, rigid, not coherent. Does there exist a
topological space that has a countable dispersion set, is rigid, and is not coherent? -/
def Curated100Frontier10624 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10625: Space: locally arc connected, rigid, not coherent. Does there exist a topological
space that is locally arc connected, is rigid, and is not coherent? -/
def Curated100Frontier10625 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10626: Space: rigid, semiregular, not coherent. Does there exist a topological space that
is rigid, is semiregular, and is not coherent? -/
def Curated100Frontier10626 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10627: Space: rigid, not coherent, not $d$-space. Does there exist a topological space
that is rigid, is not coherent, and is not a $d$-space? -/
def Curated100Frontier10627 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-10628: Space: hereditarily paracompact, zero-dimensional, not completely normal. Does
there exist a topological space that is hereditarily paracompact, is zero-dimensional, and is
not completely normal? -/
def Curated100Frontier10628 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-10629: Space: homogeneous, semiregular, not completely regular. Does there exist a
topological space that is homogeneous, is semiregular, and is not completely regular? -/
def Curated100Frontier10629 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-10630: Space: regular, not completely regular, not has a nontrivial convergent sequence.
Does there exist a topological space that is regular, is not completely regular, and has no
nontrivial convergent sequence? -/
def Curated100Frontier10630 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(CompletelyRegularSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10631: Space: fixed-point property, not core-compact, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, is not core-compact, and
does not have a torsion-free fundamental group? -/
def Curated100Frontier10631 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CoreCompactSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10632: Space: rigid, not countable chain condition, not semiregular. Does there exist a
topological space that is rigid, does not satisfy the countable chain condition, and is not
semiregular? -/
def Curated100Frontier10632 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-10633: Space: linearly orderable, not countable dense homogeneous, not submetrizable.
Does there exist a topological space that is linearly orderable, is not countable dense
homogeneous, and is not submetrizable? -/
def Curated100Frontier10633 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-10634: Space: hereditarily paracompact, submetrizable, not countable tightness. Does
there exist a topological space that is hereditarily paracompact, is submetrizable, and does not
have countable tightness? -/
def Curated100Frontier10634 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10635: Space: fixed-point property, not countably metacompact, not second category. Does
there exist a topological space that has the fixed-point property, is not countably metacompact,
and is not of second category? -/
def Curated100Frontier10635 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10636: Space: fixed-point property, not countably paracompact, not pseudocompact. Does
there exist a topological space that has the fixed-point property, is not countably paracompact,
and is not pseudocompact? -/
def Curated100Frontier10636 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10637: Space: locally injectively path connected, P-space, not Fréchet–Urysohn. Does
there exist a topological space that is locally injectively path connected, is a P-space, and is not
Fréchet–Urysohn? -/
def Curated100Frontier10637 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-10638: Space: hereditarily paracompact, sequentially discrete, not has a countable
dispersion set. Does there exist a topological space that is hereditarily paracompact, is
sequentially discrete, and has no countable dispersion set? -/
def Curated100Frontier10638 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-10639: Space: linearly orderable, submetrizable, not has a countable dispersion set. Does
there exist a topological space that is linearly orderable, is submetrizable, and has no
countable dispersion set? -/
def Curated100Frontier10639 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-10640: Space: hereditarily paracompact, hereditarily separable, not hereditarily
Lindelöf. Does there exist a topological space that is hereditarily paracompact, is hereditarily
separable, and is not hereditarily Lindelöf? -/
def Curated100Frontier10640 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-10641: Space: σ-compact, submetrizable, not hereditarily separable. Does there exist a
topological space that is σ-compact, is submetrizable, and is not hereditarily separable? -/
def Curated100Frontier10641 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SigmaCompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-10642: Space: hyperconnected, KC square, not homogeneous. Does there exist a topological
space that is hyperconnected, has a KC square, and is not homogeneous? -/
def Curated100Frontier10642 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.HomogeneousSpace X)

/-- TBE-OP-10643: Space: admits a topological group structure, contains a copy of $\beta\mathbb{N}$,
locally arc connected. Does there exist a topological space that admits a topological group
structure, contains a copy of $\beta\mathbb{N}$, and is locally arc connected? -/
def Curated100Frontier10643 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.LocallyArcConnectedSpace X

/-- TBE-OP-10644: Space: admits a topological group structure, countably paracompact, not normal.
Does there exist a topological space that admits a topological group structure, is countably
paracompact, and is not normal? -/
def Curated100Frontier10644 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.CountablyParacompactSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-10645: Space: admits a topological group structure, sequentially discrete, not completely
normal. Does there exist a topological space that admits a topological group structure, is
sequentially discrete, and is not completely normal? -/
def Curated100Frontier10645 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-10646: Space: admits a topological group structure, not countably metacompact, not has a
nontrivial convergent sequence. Does there exist a topological space that admits a topological
group structure, is not countably metacompact, and has no nontrivial convergent sequence? -/
def Curated100Frontier10646 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10647: Space: admits a topological group structure, not has a nontrivial convergent
sequence, not normal. Does there exist a topological space that admits a topological group
structure, has no nontrivial convergent sequence, and is not normal? -/
def Curated100Frontier10647 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(NormalSpace X)

/-- TBE-OP-10648: Space: Alexandrov, $d$-space, not scattered. Does there exist a topological space
that is Alexandrov, is a $d$-space, and is not scattered? -/
def Curated100Frontier10648 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.DSpace X ∧
    ¬(TopologyByExample.ScatteredSpace X)

/-- TBE-OP-10649: Space: Alexandrov, hereditarily Lindelöf, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is Alexandrov, is hereditarily Lindelöf, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier10649 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10650: Space: Alexandrov, semiregular, not countably paracompact. Does there exist a
topological space that is Alexandrov, is semiregular, and is not countably paracompact? -/
def Curated100Frontier10650 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10651: Space: Alexandrov, semiregular, not metacompact. Does there exist a topological
space that is Alexandrov, is semiregular, and is not metacompact? -/
def Curated100Frontier10651 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10652: Space: anticompact, rigid, not scattered. Does there exist a topological space
that is anticompact, is rigid, and is not scattered? -/
def Curated100Frontier10652 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.ScatteredSpace X)

/-- TBE-OP-10653: Space: anticompact, radial, not Baire. Does there exist a topological space that
is anticompact, is radial, and is not a Baire space? -/
def Curated100Frontier10653 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RadialSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10654: Space: injectively path connected, Noetherian, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is injectively path connected, is Noetherian, and does not
have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10654 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10655: Space: arc connected, rigid, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is arc connected, is rigid, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10655 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10656: Space: biconnected, cardinality equal to $\mathfrak{c}$, homogeneous. Does there
exist a topological space that is biconnected, has cardinality equal to $\mathfrak{c}$, and is
homogeneous? -/
def Curated100Frontier10656 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.HomogeneousSpace X

/-- TBE-OP-10657: Space: biconnected, homogeneous, not countably metacompact. Does there exist a
topological space that is biconnected, is homogeneous, and is not countably metacompact? -/
def Curated100Frontier10657 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10658: Space: cardinality equal to $\mathfrak{c}$, has a countable dispersion set,
Noetherian. Does there exist a topological space that has cardinality equal to $\mathfrak{c}$,
has a countable dispersion set, and is Noetherian? -/
def Curated100Frontier10658 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologicalSpace.NoetherianSpace X

/-- TBE-OP-10659: Space: cardinality equal to $\mathfrak{c}$, hereditarily Lindelöf, not weight at
most $\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is hereditarily Lindelöf, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10659 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10660: Space: cardinality equal to $\mathfrak{c}$, sequential, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is sequential, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10660 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    SequentialSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10661: Space: cardinality less than $\mathfrak{c}$, rigid, not core-compact. Does there
exist a topological space that has cardinality less than $\mathfrak{c}$, is rigid, and is not
core-compact? -/
def Curated100Frontier10661 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-10662: Space: cardinality less than $\mathfrak{c}$, rigid, not locally connected. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is rigid, and is
not locally connected? -/
def Curated100Frontier10662 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-10663: Space: compact, hereditarily Lindelöf, not sequentially compact. Does there exist
a topological space that is compact, is hereditarily Lindelöf, and is not sequentially compact? -/
def Curated100Frontier10663 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    HereditarilyLindelofSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-10664: Space: completely regular, contains a copy of $\beta\mathbb{N}$, sequentially
compact. Does there exist a topological space that is completely regular, contains a copy of
$\beta\mathbb{N}$, and is sequentially compact? -/
def Curated100Frontier10664 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    SeqCompactSpace X

/-- TBE-OP-10665: Space: contains a copy of $\beta\mathbb{N}$, homogeneous, strongly connected. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is homogeneous, and
is strongly connected? -/
def Curated100Frontier10665 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.StronglyConnectedSpace X

/-- TBE-OP-10666: Space: contains a copy of $\beta\mathbb{N}$, KC, sequentially compact. Does there
exist a topological space that contains a copy of $\beta\mathbb{N}$, is KC, and is sequentially
compact? -/
def Curated100Frontier10666 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.KCSpace X ∧
    SeqCompactSpace X

/-- TBE-OP-10667: Space: contains a copy of $\beta\mathbb{N}$, sequentially compact, unique
sequential limits. Does there exist a topological space that contains a copy of
$\beta\mathbb{N}$, is sequentially compact, and has unique sequential limits? -/
def Curated100Frontier10667 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    SeqCompactSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X

/-- TBE-OP-10668: Space: core-compact, P-space, not locally compact. Does there exist a topological
space that is core-compact, is a P-space, and is not locally compact? -/
def Curated100Frontier10668 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10669: Space: dyadic, fixed-point property, not separable. Does there exist a topological
space that is dyadic, has the fixed-point property, and is not separable? -/
def Curated100Frontier10669 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DyadicSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10670: Space: fixed-point property, Noetherian, not simply connected. Does there exist a
topological space that has the fixed-point property, is Noetherian, and is not simply connected? -/
def Curated100Frontier10670 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(SimplyConnectedSpace X)

/-- TBE-OP-10671: Space: fixed-point property, perfectly normal, not radial. Does there exist a
topological space that has the fixed-point property, is perfectly normal, and is not radial? -/
def Curated100Frontier10671 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10672: Space: fixed-point property, unique sequential limits, not well-filtered. Does
there exist a topological space that has the fixed-point property, has unique sequential limits,
and is not well-filtered? -/
def Curated100Frontier10672 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10673: Space: fixed-point property, not has a nontrivial convergent sequence, not
pseudocompact. Does there exist a topological space that has the fixed-point property, has no
nontrivial convergent sequence, and is not pseudocompact? -/
def Curated100Frontier10673 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10674: Space: fixed-point property, not separable, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, is not separable, and
does not have a torsion-free fundamental group? -/
def Curated100Frontier10674 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10675: Space: homogeneous, strongly connected, not Lindelöf. Does there exist a
topological space that is homogeneous, is strongly connected, and is not Lindelöf? -/
def Curated100Frontier10675 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-10676: Space: homogeneous, ultraconnected, not radial. Does there exist a topological
space that is homogeneous, is ultraconnected, and is not radial? -/
def Curated100Frontier10676 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10677: Space: locally relatively compact, P-space, not metacompact. Does there exist a
topological space that is locally relatively compact, is a P-space, and is not metacompact? -/
def Curated100Frontier10677 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10678: Space: P-space, not anticompact, not has a nontrivial convergent sequence. Does
there exist a topological space that is a P-space, is not anticompact, and has no nontrivial
convergent sequence? -/
def Curated100Frontier10678 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10679: Space: perfectly normal, not anticompact, not has a nontrivial convergent
sequence. Does there exist a topological space that is perfectly normal, is not anticompact, and
has no nontrivial convergent sequence? -/
def Curated100Frontier10679 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10680: Space: contractible, not arc connected, not pseudocompact. Does there exist a
topological space that is contractible, is not arc connected, and is not pseudocompact? -/
def Curated100Frontier10680 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10681: Space: fixed-point property, not aspherical, not separable. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not separable? -/
def Curated100Frontier10681 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10682: Space: biconnected, core-compact, not Baire. Does there exist a topological space
that is biconnected, is core-compact, and is not a Baire space? -/
def Curated100Frontier10682 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10683: Space: biconnected, locally compact, not Baire. Does there exist a topological
space that is biconnected, is locally compact, and is not a Baire space? -/
def Curated100Frontier10683 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    LocallyCompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10684: Space: biconnected, metrizable, not Baire. Does there exist a topological space
that is biconnected, is metrizable, and is not a Baire space? -/
def Curated100Frontier10684 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10685: Space: locally compact, unique sequential limits, not Baire. Does there exist a
topological space that is locally compact, has unique sequential limits, and is not a Baire
space? -/
def Curated100Frontier10685 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10686: Space: rigid, not Baire, not normal. Does there exist a topological space that is
rigid, is not a Baire space, and is not normal? -/
def Curated100Frontier10686 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(NormalSpace X)

/-- TBE-OP-10687: Space: Corson compact, locally arc connected, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is Corson compact, is locally arc
connected, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10687 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10688: Space: CW-complex, realcompact, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is a CW-complex, is realcompact, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10688 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10689: Space: fixed-point property, totally path disconnected, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has the fixed-point property, is
totally path disconnected, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10689 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10690: Space: locally arc connected, rigid, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is locally arc connected, is rigid, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10690 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10691: Space: P-space, realcompact, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is a P-space, is realcompact, and does not have cardinality
at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10691 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10692: Space: rigid, not cardinality at most $2^{\mathfrak{c}}$, not sober. Does there
exist a topological space that is rigid, does not have cardinality at most $2^{\mathfrak{c}}$,
and is not sober? -/
def Curated100Frontier10692 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10693: Space: hereditarily Lindelöf, rigid, not coherent. Does there exist a topological
space that is hereditarily Lindelöf, is rigid, and is not coherent? -/
def Curated100Frontier10693 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10694: Space: rigid, weight at most $\mathfrak{c}$, not coherent. Does there exist a
topological space that is rigid, has weight at most $\mathfrak{c}$, and is not coherent? -/
def Curated100Frontier10694 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10695: Space: rigid, not coherent, not sober. Does there exist a topological space that
is rigid, is not coherent, and is not sober? -/
def Curated100Frontier10695 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10696: Space: rigid, not coherent, not well-filtered. Does there exist a topological
space that is rigid, is not coherent, and is not well-filtered? -/
def Curated100Frontier10696 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10697: Space: normal, not coherent, not has a nontrivial convergent sequence. Does there
exist a topological space that is normal, is not coherent, and has no nontrivial convergent
sequence? -/
def Curated100Frontier10697 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10698: Space: rigid, not completely normal, not second category. Does there exist a
topological space that is rigid, is not completely normal, and is not of second category? -/
def Curated100Frontier10698 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyNormalSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10699: Space: fixed-point property, not countable chain condition, not has a nontrivial
convergent sequence. Does there exist a topological space that has the fixed-point property,
does not satisfy the countable chain condition, and has no nontrivial convergent sequence? -/
def Curated100Frontier10699 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10700: Space: homogeneous, strongly connected, not countable chain condition. Does there
exist a topological space that is homogeneous, is strongly connected, and does not satisfy the
countable chain condition? -/
def Curated100Frontier10700 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-10701: Space: rigid, not countable chain condition, not sober. Does there exist a
topological space that is rigid, does not satisfy the countable chain condition, and is not
sober? -/
def Curated100Frontier10701 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10702: Space: countably compact, sequentially discrete, not countable dense homogeneous.
Does there exist a topological space that is countably compact, is sequentially discrete, and is
not countable dense homogeneous? -/
def Curated100Frontier10702 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-10703: Space: locally arc connected, submetrizable, not countable tightness. Does there
exist a topological space that is locally arc connected, is submetrizable, and does not have
countable tightness? -/
def Curated100Frontier10703 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10704: Space: simply connected, submetrizable, not countable tightness. Does there exist
a topological space that is simply connected, is submetrizable, and does not have countable
tightness? -/
def Curated100Frontier10704 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10705: Space: fixed-point property, not countably metacompact, not pseudocompact. Does
there exist a topological space that has the fixed-point property, is not countably metacompact,
and is not pseudocompact? -/
def Curated100Frontier10705 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10706: Space: locally arc connected, realcompact, not countably metacompact. Does there
exist a topological space that is locally arc connected, is realcompact, and is not countably
metacompact? -/
def Curated100Frontier10706 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10707: Space: radial, realcompact, not countably metacompact. Does there exist a
topological space that is radial, is realcompact, and is not countably metacompact? -/
def Curated100Frontier10707 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10708: Space: submetrizable, totally separated, not countably metacompact. Does there
exist a topological space that is submetrizable, is totally separated, and is not countably
metacompact? -/
def Curated100Frontier10708 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SubmetrizableSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10709: Space: locally relatively compact, P-space, not countably paracompact. Does there
exist a topological space that is locally relatively compact, is a P-space, and is not countably
paracompact? -/
def Curated100Frontier10709 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10710: Space: locally relatively compact, simply connected, not countably paracompact.
Does there exist a topological space that is locally relatively compact, is simply connected,
and is not countably paracompact? -/
def Curated100Frontier10710 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10711: Space: rigid, not $d$-space, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is rigid, is not a $d$-space, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10711 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.DSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10712: Space: T₀, not $d$-space, not has a nontrivial convergent sequence. Does there
exist a topological space that is T₀, is not a $d$-space, and has no nontrivial convergent
sequence? -/
def Curated100Frontier10712 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧
    ¬(TopologyByExample.DSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10713: Space: homogeneous, hyperconnected, not hereditarily Lindelöf. Does there exist a
topological space that is homogeneous, is hyperconnected, and is not hereditarily Lindelöf? -/
def Curated100Frontier10713 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    PreirreducibleSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-10714: Space: homogeneous, Noetherian, not hereditarily separable. Does there exist a
topological space that is homogeneous, is Noetherian, and is not hereditarily separable? -/
def Curated100Frontier10714 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-10715: Space: hyperconnected, KC, not homogeneous. Does there exist a topological space
that is hyperconnected, is KC, and is not homogeneous? -/
def Curated100Frontier10715 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.HomogeneousSpace X)

/-- TBE-OP-10716: Space: rigid, not Lindelöf, not sober. Does there exist a topological space that
is rigid, is not Lindelöf, and is not sober? -/
def Curated100Frontier10716 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10717: Space: rigid, not Lindelöf, not radial. Does there exist a topological space that
is rigid, is not Lindelöf, and is not radial? -/
def Curated100Frontier10717 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X) ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10718: Space: rigid, not locally path connected, not second category. Does there exist a
topological space that is rigid, is not locally path connected, and is not of second category? -/
def Curated100Frontier10718 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyPathConnectedSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10719: Space: rigid, not locally relatively compact, not second category. Does there
exist a topological space that is rigid, is not locally relatively compact, and is not of second
category? -/
def Curated100Frontier10719 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10720: Space: admits a topological group structure, contains a copy of $\beta\mathbb{N}$,
locally connected. Does there exist a topological space that admits a topological group
structure, contains a copy of $\beta\mathbb{N}$, and is locally connected? -/
def Curated100Frontier10720 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.ContainsBetaNat X ∧
    LocallyConnectedSpace X

/-- TBE-OP-10721: Space: anticompact, submetrizable, not Baire. Does there exist a topological space
that is anticompact, is submetrizable, and is not a Baire space? -/
def Curated100Frontier10721 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10722: Space: arc connected, rigid, not sober. Does there exist a topological space that
is arc connected, is rigid, and is not sober? -/
def Curated100Frontier10722 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10723: Space: arc connected, rigid, not completely normal. Does there exist a topological
space that is arc connected, is rigid, and is not completely normal? -/
def Curated100Frontier10723 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-10724: Space: injectively path connected, P-space, not countable tightness. Does there
exist a topological space that is injectively path connected, is a P-space, and does not have
countable tightness? -/
def Curated100Frontier10724 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10725: Space: arc connected, rigid, not $d$-space. Does there exist a topological space
that is arc connected, is rigid, and is not a $d$-space? -/
def Curated100Frontier10725 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-10726: Space: injectively path connected, P-space, not locally connected. Does there
exist a topological space that is injectively path connected, is a P-space, and is not locally
connected? -/
def Curated100Frontier10726 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-10727: Space: biconnected, core-compact, not weakly locally compact. Does there exist a
topological space that is biconnected, is core-compact, and is not weakly locally compact? -/
def Curated100Frontier10727 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10728: Space: cardinality at most $2^{\mathfrak{c}}$, rigid, not countable chain
condition. Does there exist a topological space that has cardinality at most $2^{\mathfrak{c}}$,
is rigid, and does not satisfy the countable chain condition? -/
def Curated100Frontier10728 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-10729: Space: cardinality equal to $\mathfrak{c}$, core-compact, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is core-compact, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10729 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.CoreCompactSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10730: Space: cardinality equal to $\mathfrak{c}$, hereditarily paracompact, not weight
at most $\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is hereditarily paracompact, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10730 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10731: Space: cardinality equal to $\mathfrak{c}$, radial, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is radial, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10731 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RadialSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10732: Space: cardinality equal to $\mathfrak{c}$, rigid, not second category. Does there
exist a topological space that has cardinality equal to $\mathfrak{c}$, is rigid, and is not of
second category? -/
def Curated100Frontier10732 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10733: Space: cardinality equal to $\mathfrak{c}$, sequentially discrete, not weight at
most $\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is sequentially discrete, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10733 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10734: Space: cardinality equal to $\mathfrak{c}$, not has a nontrivial convergent
sequence, not weight at most $\mathfrak{c}$. Does there exist a topological space that has
cardinality equal to $\mathfrak{c}$, has no nontrivial convergent sequence, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier10734 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10735: Space: compact, P-space, not sequentially compact. Does there exist a topological
space that is compact, is a P-space, and is not sequentially compact? -/
def Curated100Frontier10735 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-10736: Space: compact, radial, not sequentially compact. Does there exist a topological
space that is compact, is radial, and is not sequentially compact? -/
def Curated100Frontier10736 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    TopologyByExample.RadialSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-10737: Space: completely normal, core-compact, not radial. Does there exist a topological
space that is completely normal, is core-compact, and is not radial? -/
def Curated100Frontier10737 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10738: Space: completely normal, core-compact, not weakly locally compact. Does there
exist a topological space that is completely normal, is core-compact, and is not weakly locally
compact? -/
def Curated100Frontier10738 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10739: Space: completely normal, Noetherian, not radial. Does there exist a topological
space that is completely normal, is Noetherian, and is not radial? -/
def Curated100Frontier10739 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10740: Space: completely normal, Noetherian, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is completely normal, is Noetherian, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier10740 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10741: Space: contains a copy of $\beta\mathbb{N}$, extremally disconnected, homogeneous.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is extremally
disconnected, and is homogeneous? -/
def Curated100Frontier10741 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    ExtremallyDisconnected X ∧
    TopologyByExample.HomogeneousSpace X

/-- TBE-OP-10742: Space: contains a copy of $\beta\mathbb{N}$, sequentially compact, totally
disconnected. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
sequentially compact, and is totally disconnected? -/
def Curated100Frontier10742 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    SeqCompactSpace X ∧
    TotallyDisconnectedSpace X

/-- TBE-OP-10743: Space: contains a copy of $\beta\mathbb{N}$, sequentially compact,
zero-dimensional. Does there exist a topological space that contains a copy of
$\beta\mathbb{N}$, is sequentially compact, and is zero-dimensional? -/
def Curated100Frontier10743 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    SeqCompactSpace X ∧
    ZeroDimensionalSpace X

/-- TBE-OP-10744: Space: contractible, locally relatively compact, not paracompact. Does there exist
a topological space that is contractible, is locally relatively compact, and is not paracompact? -/
def Curated100Frontier10744 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-10745: Space: core-compact, Lindelöf, not σ-compact. Does there exist a topological space
that is core-compact, is Lindelöf, and is not σ-compact? -/
def Curated100Frontier10745 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    LindelofSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-10746: Space: core-compact, second countable, not σ-compact. Does there exist a
topological space that is core-compact, is second countable, and is not σ-compact? -/
def Curated100Frontier10746 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    SecondCountableTopology X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-10747: Space: core-compact, sequentially compact, not weakly locally compact. Does there
exist a topological space that is core-compact, is sequentially compact, and is not weakly
locally compact? -/
def Curated100Frontier10747 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    SeqCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10748: Space: core-compact, ultraconnected, not weakly locally compact. Does there exist
a topological space that is core-compact, is ultraconnected, and is not weakly locally compact? -/
def Curated100Frontier10748 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10749: Space: extremally disconnected, P-space, not locally connected. Does there exist a
topological space that is extremally disconnected, is a P-space, and is not locally connected? -/
def Curated100Frontier10749 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-10750: Space: fixed-point property, Noetherian, not path connected. Does there exist a
topological space that has the fixed-point property, is Noetherian, and is not path connected? -/
def Curated100Frontier10750 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-10751: Space: fixed-point property, P-space, not path connected. Does there exist a
topological space that has the fixed-point property, is a P-space, and is not path connected? -/
def Curated100Frontier10751 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-10752: Space: fixed-point property, not has a nontrivial convergent sequence, not locally
connected. Does there exist a topological space that has the fixed-point property, has no
nontrivial convergent sequence, and is not locally connected? -/
def Curated100Frontier10752 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-10753: Space: fully T₄, homogeneous, not semiregular. Does there exist a topological
space that is fully T₄, is homogeneous, and is not semiregular? -/
def Curated100Frontier10753 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-10754: Space: fully T₄, homogeneous, not well-filtered. Does there exist a topological
space that is fully T₄, is homogeneous, and is not well-filtered? -/
def Curated100Frontier10754 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10755: Space: fully T₄, not has a nontrivial convergent sequence, not well-filtered. Does
there exist a topological space that is fully T₄, has no nontrivial convergent sequence, and is
not well-filtered? -/
def Curated100Frontier10755 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10756: Space: has a countable dispersion set, Noetherian, not separable. Does there exist
a topological space that has a countable dispersion set, is Noetherian, and is not separable? -/
def Curated100Frontier10756 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10757: Space: hereditarily Lindelöf, submetrizable, not hereditarily separable. Does
there exist a topological space that is hereditarily Lindelöf, is submetrizable, and is not
hereditarily separable? -/
def Curated100Frontier10757 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-10758: Space: homogeneous, KC, not KC square. Does there exist a topological space that
is homogeneous, is KC, and does not have a KC square? -/
def Curated100Frontier10758 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-10759: Space: linearly orderable, not second category, not submetrizable. Does there
exist a topological space that is linearly orderable, is not of second category, and is not
submetrizable? -/
def Curated100Frontier10759 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-10760: Space: locally arc connected, rigid, not sober. Does there exist a topological
space that is locally arc connected, is rigid, and is not sober? -/
def Curated100Frontier10760 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10761: Space: locally injectively path connected, P-space, not locally compact. Does
there exist a topological space that is locally injectively path connected, is a P-space, and is not
locally compact? -/
def Curated100Frontier10761 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10762: Space: locally arc connected, rigid, not normal. Does there exist a topological
space that is locally arc connected, is rigid, and is not normal? -/
def Curated100Frontier10762 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-10763: Space: locally relatively compact, rigid, not paracompact. Does there exist a
topological space that is locally relatively compact, is rigid, and is not paracompact? -/
def Curated100Frontier10763 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-10764: Space: Noetherian, well-filtered, not radial. Does there exist a topological space
that is Noetherian, is well-filtered, and is not radial? -/
def Curated100Frontier10764 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.WellFilteredSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10765: Space: rigid, sequentially compact, not weakly locally compact. Does there exist a
topological space that is rigid, is sequentially compact, and is not weakly locally compact? -/
def Curated100Frontier10765 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    SeqCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10766: Space: countable dense homogeneous, second countable, not abelian fundamental
group. Does there exist a topological space that is countable dense homogeneous, is second
countable, and does not have an abelian fundamental group? -/
def Curated100Frontier10766 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10767: Space: countable dense homogeneous, separable, not abelian fundamental group. Does
there exist a topological space that is countable dense homogeneous, is separable, and does not
have an abelian fundamental group? -/
def Curated100Frontier10767 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10768: Space: fixed-point property, not aspherical, not cardinality equal to
$\mathfrak{c}$. Does there exist a topological space that has the fixed-point property, is not
aspherical, and does not have cardinality equal to $\mathfrak{c}$? -/
def Curated100Frontier10768 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(Cardinal.mk X = Cardinal.continuum)

/-- TBE-OP-10769: Space: biconnected, realcompact, not Baire. Does there exist a topological space
that is biconnected, is realcompact, and is not a Baire space? -/
def Curated100Frontier10769 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10770: Space: locally path connected, not Baire, not has a nontrivial convergent
sequence. Does there exist a topological space that is locally path connected, is not a Baire
space, and has no nontrivial convergent sequence? -/
def Curated100Frontier10770 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyPathConnectedSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10771: Space: Corson compact, locally connected, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is Corson compact, is locally
connected, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10771 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    LocallyConnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10772: Space: hereditarily separable, rigid, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is hereditarily separable, is rigid, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10772 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10773: Space: fixed-point property, not cardinality equal to $\mathfrak{c}$, not
torsion-free fundamental group. Does there exist a topological space that has the fixed-point
property, does not have cardinality equal to $\mathfrak{c}$, and does not have a torsion-free
fundamental group? -/
def Curated100Frontier10773 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(Cardinal.mk X = Cardinal.continuum) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10774: Space: hereditarily separable, scattered, not cardinality less than
$\mathfrak{c}$. Does there exist a topological space that is hereditarily separable, is
scattered, and does not have cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier10774 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-10775: Space: Noetherian, rigid, not cardinality less than $\mathfrak{c}$. Does there
exist a topological space that is Noetherian, is rigid, and does not have cardinality less than
$\mathfrak{c}$? -/
def Curated100Frontier10775 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-10776: Space: Noetherian, totally path disconnected, not cardinality less than
$\mathfrak{c}$. Does there exist a topological space that is Noetherian, is totally path
disconnected, and does not have cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier10776 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-10777: Space: rigid, scattered, not cardinality less than $\mathfrak{c}$. Does there
exist a topological space that is rigid, is scattered, and does not have cardinality less than
$\mathfrak{c}$? -/
def Curated100Frontier10777 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-10778: Space: core-compact, rigid, not coherent. Does there exist a topological space
that is core-compact, is rigid, and is not coherent? -/
def Curated100Frontier10778 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10779: Space: core-compact, semiregular, not coherent. Does there exist a topological
space that is core-compact, is semiregular, and is not coherent? -/
def Curated100Frontier10779 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10780: Space: fixed-point property, homogeneous, not coherent. Does there exist a
topological space that has the fixed-point property, is homogeneous, and is not coherent? -/
def Curated100Frontier10780 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10781: Space: fully T₄, homogeneous, not coherent. Does there exist a topological space
that is fully T₄, is homogeneous, and is not coherent? -/
def Curated100Frontier10781 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10782: Space: fully T₄, not coherent, not has a nontrivial convergent sequence. Does
there exist a topological space that is fully T₄, is not coherent, and has no nontrivial
convergent sequence? -/
def Curated100Frontier10782 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10783: Space: homogeneous, semiregular, not coherent. Does there exist a topological
space that is homogeneous, is semiregular, and is not coherent? -/
def Curated100Frontier10783 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10784: Space: locally arc connected, rigid, not completely normal. Does there exist a
topological space that is locally arc connected, is rigid, and is not completely normal? -/
def Curated100Frontier10784 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-10785: Space: P-space, simply connected, not contractible. Does there exist a topological
space that is a P-space, is simply connected, and is not contractible? -/
def Curated100Frontier10785 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(ContractibleSpace X)

/-- TBE-OP-10786: Space: simply connected, not contractible, not has a nontrivial convergent
sequence. Does there exist a topological space that is simply connected, is not contractible,
and has no nontrivial convergent sequence? -/
def Curated100Frontier10786 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    ¬(ContractibleSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10787: Space: locally compact, sequentially discrete, not countable dense homogeneous.
Does there exist a topological space that is locally compact, is sequentially discrete, and is
not countable dense homogeneous? -/
def Curated100Frontier10787 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-10788: Space: sequentially discrete, not countable dense homogeneous, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is sequentially discrete, is not
countable dense homogeneous, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10788 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10789: Space: fixed-point property, perfectly normal, not countable tightness. Does there
exist a topological space that has the fixed-point property, is perfectly normal, and does not
have countable tightness? -/
def Curated100Frontier10789 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10790: Space: homogeneous, perfectly normal, not countable tightness. Does there exist a
topological space that is homogeneous, is perfectly normal, and does not have countable
tightness? -/
def Curated100Frontier10790 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10791: Space: locally injectively path connected, P-space, not countable tightness. Does
there exist a topological space that is locally injectively path connected, is a P-space, and does
not have countable tightness? -/
def Curated100Frontier10791 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10792: Space: locally connected, submetrizable, not countable tightness. Does there exist
a topological space that is locally connected, is submetrizable, and does not have countable
tightness? -/
def Curated100Frontier10792 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyConnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10793: Space: perfectly normal, weight at most $\mathfrak{c}$, not countable tightness.
Does there exist a topological space that is perfectly normal, has weight at most
$\mathfrak{c}$, and does not have countable tightness? -/
def Curated100Frontier10793 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10794: Space: extremally disconnected, realcompact, not countably metacompact. Does there
exist a topological space that is extremally disconnected, is realcompact, and is not countably
metacompact? -/
def Curated100Frontier10794 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10795: Space: extremally disconnected, submetrizable, not countably metacompact. Does
there exist a topological space that is extremally disconnected, is submetrizable, and is not
countably metacompact? -/
def Curated100Frontier10795 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10796: Space: locally connected, realcompact, not countably metacompact. Does there exist
a topological space that is locally connected, is realcompact, and is not countably metacompact? -/
def Curated100Frontier10796 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyConnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10797: Space: radial, zero-dimensional, not countably metacompact. Does there exist a
topological space that is radial, is zero-dimensional, and is not countably metacompact? -/
def Curated100Frontier10797 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10798: Space: metacompact, rigid, not countably paracompact. Does there exist a
topological space that is metacompact, is rigid, and is not countably paracompact? -/
def Curated100Frontier10798 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.MetacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10799: Space: locally relatively compact, not countably paracompact, not has a nontrivial
convergent sequence. Does there exist a topological space that is locally relatively compact, is
not countably paracompact, and has no nontrivial convergent sequence? -/
def Curated100Frontier10799 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10800: Space: fixed-point property, hereditarily separable, not $d$-space. Does there
exist a topological space that has the fixed-point property, is hereditarily separable, and is
not a $d$-space? -/
def Curated100Frontier10800 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-10801: Space: fixed-point property, second countable, not $d$-space. Does there exist a
topological space that has the fixed-point property, is second countable, and is not a
$d$-space? -/
def Curated100Frontier10801 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    SecondCountableTopology X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-10802: Space: fixed-point property, not $d$-space, not has a nontrivial convergent
sequence. Does there exist a topological space that has the fixed-point property, is not a
$d$-space, and has no nontrivial convergent sequence? -/
def Curated100Frontier10802 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.DSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10803: Space: fixed-point property, not $d$-space, not rigid. Does there exist a
topological space that has the fixed-point property, is not a $d$-space, and is not rigid? -/
def Curated100Frontier10803 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.DSpace X) ∧
    ¬(TopologyByExample.RigidSpace X)

/-- TBE-OP-10804: Space: locally arc connected, rigid, not $d$-space. Does there exist a topological
space that is locally arc connected, is rigid, and is not a $d$-space? -/
def Curated100Frontier10804 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-10805: Space: perfectly normal, not has a nontrivial convergent sequence, not
metacompact. Does there exist a topological space that is perfectly normal, has no nontrivial
convergent sequence, and is not metacompact? -/
def Curated100Frontier10805 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10806: Space: rigid, not has a nontrivial convergent sequence, not pseudocompact. Does
there exist a topological space that is rigid, has no nontrivial convergent sequence, and is not
pseudocompact? -/
def Curated100Frontier10806 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10807: Space: rigid, scattered, not locally connected. Does there exist a topological
space that is rigid, is scattered, and is not locally connected? -/
def Curated100Frontier10807 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-10808: Space: admits a topological group structure, anticompact, not completely normal.
Does there exist a topological space that admits a topological group structure, is anticompact,
and is not completely normal? -/
def Curated100Frontier10808 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.AnticompactSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-10809: Space: admits a topological group structure, cardinality equal to $\mathfrak{c}$,
not normal. Does there exist a topological space that admits a topological group structure, has
cardinality equal to $\mathfrak{c}$, and is not normal? -/
def Curated100Frontier10809 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    ¬(NormalSpace X)

/-- TBE-OP-10810: Space: admits a topological group structure, contractible, not countable
tightness. Does there exist a topological space that admits a topological group structure, is
contractible, and does not have countable tightness? -/
def Curated100Frontier10810 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ContractibleSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10811: Space: admits a topological group structure, countably metacompact, not countably
paracompact. Does there exist a topological space that admits a topological group structure, is
countably metacompact, and is not countably paracompact? -/
def Curated100Frontier10811 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.CountablyMetacompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10812: Space: admits a topological group structure, perfectly normal, not countable
tightness. Does there exist a topological space that admits a topological group structure, is
perfectly normal, and does not have countable tightness? -/
def Curated100Frontier10812 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10813: Space: admits a topological group structure, sequentially discrete, not countably
paracompact. Does there exist a topological space that admits a topological group structure, is
sequentially discrete, and is not countably paracompact? -/
def Curated100Frontier10813 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10814: Space: admits a topological group structure, sequentially discrete, not radial.
Does there exist a topological space that admits a topological group structure, is sequentially
discrete, and is not radial? -/
def Curated100Frontier10814 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10815: Space: Alexandrov, simply connected, not contractible. Does there exist a
topological space that is Alexandrov, is simply connected, and is not contractible? -/
def Curated100Frontier10815 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    SimplyConnectedSpace X ∧
    ¬(ContractibleSpace X)

/-- TBE-OP-10816: Space: anticompact, fixed-point property, not separable. Does there exist a
topological space that is anticompact, has the fixed-point property, and is not separable? -/
def Curated100Frontier10816 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10817: Space: anticompact, fixed-point property, not strongly connected. Does there exist
a topological space that is anticompact, has the fixed-point property, and is not strongly
connected? -/
def Curated100Frontier10817 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-10818: Space: anticompact, simply connected, not contractible. Does there exist a
topological space that is anticompact, is simply connected, and is not contractible? -/
def Curated100Frontier10818 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(ContractibleSpace X)

/-- TBE-OP-10819: Space: injectively path connected, has a countable dispersion set, not radial.
Does there exist a topological space that is injectively path connected, has a countable dispersion
set, and is not radial? -/
def Curated100Frontier10819 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10820: Space: injectively path connected, P-space, not sequential. Does there exist a
topological space that is injectively path connected, is a P-space, and is not sequential? -/
def Curated100Frontier10820 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-10821: Space: arc connected, rigid, not well-filtered. Does there exist a topological
space that is arc connected, is rigid, and is not well-filtered? -/
def Curated100Frontier10821 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10822: Space: injectively path connected, P-space, not locally path connected. Does there
exist a topological space that is injectively path connected, is a P-space, and is not locally path
connected? -/
def Curated100Frontier10822 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-10823: Space: Baire, CW-complex, not Fréchet–Urysohn. Does there exist a topological
space that is a Baire space, is a CW-complex, and is not Fréchet–Urysohn? -/
def Curated100Frontier10823 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    BaireSpace X ∧
    TopologyByExample.CWComplexSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-10824: Space: biconnected, core-compact, not locally compact. Does there exist a
topological space that is biconnected, is core-compact, and is not locally compact? -/
def Curated100Frontier10824 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10825: Space: biconnected, has a nontrivial convergent sequence, homogeneous. Does there
exist a topological space that is biconnected, has a nontrivial convergent sequence, and is
homogeneous? -/
def Curated100Frontier10825 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HasNontrivialConvergentSequence X ∧
    TopologyByExample.HomogeneousSpace X

/-- TBE-OP-10826: Space: cardinality at most $2^{\mathfrak{c}}$, dyadic, not separable. Does there
exist a topological space that has cardinality at most $2^{\mathfrak{c}}$, is dyadic, and is not
separable? -/
def Curated100Frontier10826 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum ∧
    TopologyByExample.DyadicSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10827: Space: cardinality at most $2^{\mathfrak{c}}$, Noetherian, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality at most
$2^{\mathfrak{c}}$, is Noetherian, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10827 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10828: Space: cardinality equal to $\mathfrak{c}$, locally compact, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is locally compact, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10828 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    LocallyCompactSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10829: Space: cardinality equal to $\mathfrak{c}$, realcompact, not countably
metacompact. Does there exist a topological space that has cardinality equal to $\mathfrak{c}$,
is realcompact, and is not countably metacompact? -/
def Curated100Frontier10829 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10830: Space: cardinality less than $\mathfrak{c}$, Corson compact, not completely
normal. Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is
Corson compact, and is not completely normal? -/
def Curated100Frontier10830 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.CorsonCompactSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-10831: Space: cardinality less than $\mathfrak{c}$, rigid, not P-space. Does there exist
a topological space that has cardinality less than $\mathfrak{c}$, is rigid, and is not a
P-space? -/
def Curated100Frontier10831 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-10832: Space: completely metrizable, scattered, not linearly orderable. Does there exist
a topological space that is completely metrizable, is scattered, and is not linearly orderable? -/
def Curated100Frontier10832 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder))

/-- TBE-OP-10833: Space: completely normal, locally compact, not radial. Does there exist a
topological space that is completely normal, is locally compact, and is not radial? -/
def Curated100Frontier10833 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    LocallyCompactSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10834: Space: contains a copy of $\beta\mathbb{N}$, locally connected, sequentially
discrete. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
locally connected, and is sequentially discrete? -/
def Curated100Frontier10834 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    LocallyConnectedSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-10835: Space: contains a copy of $\beta\mathbb{N}$, sequentially compact, totally path
disconnected. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
sequentially compact, and is totally path disconnected? -/
def Curated100Frontier10835 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    SeqCompactSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X

/-- TBE-OP-10836: Space: core-compact, countably compact, not weakly locally compact. Does there
exist a topological space that is core-compact, is countably compact, and is not weakly locally
compact? -/
def Curated100Frontier10836 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    CountablyCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10837: Space: core-compact, hereditarily Lindelöf, not σ-compact. Does there exist a
topological space that is core-compact, is hereditarily Lindelöf, and is not σ-compact? -/
def Curated100Frontier10837 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    HereditarilyLindelofSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-10838: Space: core-compact, semiregular, not locally compact. Does there exist a
topological space that is core-compact, is semiregular, and is not locally compact? -/
def Curated100Frontier10838 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10839: Space: Corson compact, locally connected, not locally path connected. Does there
exist a topological space that is Corson compact, is locally connected, and is not locally path
connected? -/
def Curated100Frontier10839 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    LocallyConnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-10840: Space: countably compact, rigid, not weakly locally compact. Does there exist a
topological space that is countably compact, is rigid, and is not weakly locally compact? -/
def Curated100Frontier10840 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10841: Space: CW-complex, hereditarily separable, not Fréchet–Urysohn. Does there exist a
topological space that is a CW-complex, is hereditarily separable, and is not Fréchet–Urysohn? -/
def Curated100Frontier10841 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-10842: Space: CW-complex, submetrizable, not Fréchet–Urysohn. Does there exist a
topological space that is a CW-complex, is submetrizable, and is not Fréchet–Urysohn? -/
def Curated100Frontier10842 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-10843: Space: dyadic, locally connected, not locally path connected. Does there exist a
topological space that is dyadic, is locally connected, and is not locally path connected? -/
def Curated100Frontier10843 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DyadicSpace X ∧
    LocallyConnectedSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-10844: Space: first countable, Noetherian, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is first countable, is Noetherian, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier10844 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FirstCountableTopology X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10845: Space: fixed-point property, perfectly normal, not sequential. Does there exist a
topological space that has the fixed-point property, is perfectly normal, and is not sequential? -/
def Curated100Frontier10845 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    PerfectlyNormalSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-10846: Space: fixed-point property, rigid, not second category. Does there exist a
topological space that has the fixed-point property, is rigid, and is not of second category? -/
def Curated100Frontier10846 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10847: Space: fixed-point property, semiregular, not sober. Does there exist a
topological space that has the fixed-point property, is semiregular, and is not sober? -/
def Curated100Frontier10847 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10848: Space: fixed-point property, totally path disconnected, not well-filtered. Does
there exist a topological space that has the fixed-point property, is totally path disconnected,
and is not well-filtered? -/
def Curated100Frontier10848 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10849: Space: fixed-point property, not metacompact, not second category. Does there
exist a topological space that has the fixed-point property, is not metacompact, and is not of
second category? -/
def Curated100Frontier10849 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.MetacompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10850: Space: fixed-point property, not second category, not σ-compact. Does there exist
a topological space that has the fixed-point property, is not of second category, and is not
σ-compact? -/
def Curated100Frontier10850 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-10851: Space: fixed-point property, not torsion-free fundamental group, not weight at
most $\mathfrak{c}$. Does there exist a topological space that has the fixed-point property,
does not have a torsion-free fundamental group, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10851 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10852: Space: functionally Hausdorff, second countable, not submetrizable. Does there
exist a topological space that is functionally Hausdorff, is second countable, and is not
submetrizable? -/
def Curated100Frontier10852 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    SecondCountableTopology X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-10853: Space: hereditarily Lindelöf, P-space, not locally connected. Does there exist a
topological space that is hereditarily Lindelöf, is a P-space, and is not locally connected? -/
def Curated100Frontier10853 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-10854: Space: homogeneous, separable, not weight at most $\mathfrak{c}$. Does there exist
a topological space that is homogeneous, is separable, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10854 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10855: Space: homogeneous, semiregular, not regular. Does there exist a topological space
that is homogeneous, is semiregular, and is not regular? -/
def Curated100Frontier10855 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-10856: Space: homogeneous, ultraconnected, not separable. Does there exist a topological
space that is homogeneous, is ultraconnected, and is not separable? -/
def Curated100Frontier10856 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10857: Space: hyperconnected, rigid, not locally path connected. Does there exist a
topological space that is hyperconnected, is rigid, and is not locally path connected? -/
def Curated100Frontier10857 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-10858: Space: KC square, paracompact, not sober. Does there exist a topological space
that has a KC square, is paracompact, and is not sober? -/
def Curated100Frontier10858 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    ParacompactSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10859: Space: linearly orderable, scattered, not zero-dimensional. Does there exist a
topological space that is linearly orderable, is scattered, and is not zero-dimensional? -/
def Curated100Frontier10859 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-10860: Space: linearly orderable, totally disconnected, not totally separated. Does there
exist a topological space that is linearly orderable, is totally disconnected, and is not
totally separated? -/
def Curated100Frontier10860 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TotallyDisconnectedSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-10861: Space: locally injectively path connected, P-space, not sequential. Does there
exist a topological space that is locally injectively path connected, is a P-space, and is not
sequential? -/
def Curated100Frontier10861 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-10862: Space: locally arc connected, rigid, not well-filtered. Does there exist a
topological space that is locally arc connected, is rigid, and is not well-filtered? -/
def Curated100Frontier10862 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10863: Space: metrizable, simply connected, not second category. Does there exist a
topological space that is metrizable, is simply connected, and is not of second category? -/
def Curated100Frontier10863 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.MetrizableSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10864: Space: Noetherian, P-space, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is Noetherian, is a P-space, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10864 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10865: Space: Noetherian, totally path disconnected, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is Noetherian, is totally path disconnected, and does
not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10865 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10866: Space: Noetherian, sober, not radial. Does there exist a topological space that is
Noetherian, is sober, and is not radial? -/
def Curated100Frontier10866 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10867: Space: rigid, semiregular, not sober. Does there exist a topological space that is
rigid, is semiregular, and is not sober? -/
def Curated100Frontier10867 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10868: Space: semiregular, separable, not weight at most $\mathfrak{c}$. Does there exist
a topological space that is semiregular, is separable, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10868 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10869: Space: has a σ-locally finite base, totally separated, not submetrizable. Does
there exist a topological space that has a σ-locally finite base, is totally separated, and is
not submetrizable? -/
def Curated100Frontier10869 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-10870: Space: countable dense homogeneous, hereditarily separable, not abelian
fundamental group. Does there exist a topological space that is countable dense homogeneous, is
hereditarily separable, and does not have an abelian fundamental group? -/
def Curated100Frontier10870 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10871: Space: fixed-point property, not arc connected, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not arc
connected, and does not have a torsion-free fundamental group? -/
def Curated100Frontier10871 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.ArcConnectedSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10872: Space: fixed-point property, not arc connected, not aspherical. Does there exist a
topological space that has the fixed-point property, is not arc connected, and is not
aspherical? -/
def Curated100Frontier10872 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.ArcConnectedSpace X) ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-10873: Space: fixed-point property, not aspherical, not weight at most $\mathfrak{c}$.
Does there exist a topological space that has the fixed-point property, is not aspherical, and
does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10873 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10874: Space: contractible, metrizable, not Baire. Does there exist a topological space
that is contractible, is metrizable, and is not a Baire space? -/
def Curated100Frontier10874 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10875: Space: CW-complex, Fréchet–Urysohn, not Baire. Does there exist a topological
space that is a CW-complex, is Fréchet–Urysohn, and is not a Baire space? -/
def Curated100Frontier10875 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    FrechetUrysohnSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10876: Space: fixed-point property, not Baire, not Lindelöf. Does there exist a
topological space that has the fixed-point property, is not a Baire space, and is not Lindelöf? -/
def Curated100Frontier10876 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(BaireSpace X) ∧
    ¬(LindelofSpace X)

/-- TBE-OP-10877: Space: locally relatively compact, totally disconnected, not Baire. Does there
exist a topological space that is locally relatively compact, is totally disconnected, and is
not a Baire space? -/
def Curated100Frontier10877 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10878: Space: σ-locally compact, totally disconnected, not Baire. Does there exist a
topological space that is σ-locally compact, is totally disconnected, and is not a Baire space? -/
def Curated100Frontier10878 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    TotallyDisconnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10879: Space: rigid, not Baire, not coherent. Does there exist a topological space that
is rigid, is not a Baire space, and is not coherent? -/
def Curated100Frontier10879 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10880: Space: fixed-point property, not Baire, not countably metacompact. Does there
exist a topological space that has the fixed-point property, is not a Baire space, and is not
countably metacompact? -/
def Curated100Frontier10880 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10881: Space: hereditarily Lindelöf, rigid, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is hereditarily Lindelöf, is rigid, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10881 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10882: Space: fixed-point property, totally path disconnected, not coherent. Does there
exist a topological space that has the fixed-point property, is totally path disconnected, and
is not coherent? -/
def Curated100Frontier10882 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10883: Space: fixed-point property, unique sequential limits, not coherent. Does there
exist a topological space that has the fixed-point property, has unique sequential limits, and
is not coherent? -/
def Curated100Frontier10883 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10884: Space: P-space, rigid, not coherent. Does there exist a topological space that is
a P-space, is rigid, and is not coherent? -/
def Curated100Frontier10884 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10885: Space: semiregular, not coherent, not has a nontrivial convergent sequence. Does
there exist a topological space that is semiregular, is not coherent, and has no nontrivial
convergent sequence? -/
def Curated100Frontier10885 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-10886: Space: locally relatively compact, sequentially discrete, not countable dense
homogeneous. Does there exist a topological space that is locally relatively compact, is
sequentially discrete, and is not countable dense homogeneous? -/
def Curated100Frontier10886 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-10887: Space: sequentially discrete, σ-locally compact, not countable dense homogeneous.
Does there exist a topological space that is sequentially discrete, is σ-locally compact, and is
not countable dense homogeneous? -/
def Curated100Frontier10887 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-10888: Space: fixed-point property, totally path disconnected, not countably metacompact.
Does there exist a topological space that has the fixed-point property, is totally path
disconnected, and is not countably metacompact? -/
def Curated100Frontier10888 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10889: Space: fixed-point property, not $d$-space, not second category. Does there exist
a topological space that has the fixed-point property, is not a $d$-space, and is not of second
category? -/
def Curated100Frontier10889 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.DSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10890: Space: has a countable dispersion set, locally injectively path connected, not
$d$-space. Does there exist a topological space that has a countable dispersion set, is locally
injectively path connected, and is not a $d$-space? -/
def Curated100Frontier10890 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-10891: Space: Noetherian, sequential, not Fréchet–Urysohn. Does there exist a topological
space that is Noetherian, is sequential, and is not Fréchet–Urysohn? -/
def Curated100Frontier10891 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    SequentialSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-10892: Space: hyperconnected, totally path disconnected, not homogeneous. Does there
exist a topological space that is hyperconnected, is totally path disconnected, and is not
homogeneous? -/
def Curated100Frontier10892 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.HomogeneousSpace X)

/-- TBE-OP-10893: Space: rigid, scattered, not locally path connected. Does there exist a
topological space that is rigid, is scattered, and is not locally path connected? -/
def Curated100Frontier10893 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-10894: Space: rigid, not P-space, not second category. Does there exist a topological
space that is rigid, is not a P-space, and is not of second category? -/
def Curated100Frontier10894 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10895: Space: rigid, not path connected, not second category. Does there exist a
topological space that is rigid, is not path connected, and is not of second category? -/
def Curated100Frontier10895 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-10896: Space: σ-compact, submetrizable, not separable. Does there exist a topological
space that is σ-compact, is submetrizable, and is not separable? -/
def Curated100Frontier10896 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SigmaCompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10897: Space: aspherical, not torsion-free fundamental group. Does there exist a
topological space that is aspherical and does not have a torsion-free fundamental group? -/
def Curated100Frontier10897 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AsphericalSpace X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10898: Space: cardinality less than $\mathfrak{c}$, not weight at most $\mathfrak{c}$.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$ and does not
have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10898 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10899: Space: rigid, not torsion-free fundamental group. Does there exist a topological
space that is rigid and does not have a torsion-free fundamental group? -/
def Curated100Frontier10899 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10900: Space: scattered, not torsion-free fundamental group. Does there exist a
topological space that is scattered and does not have a torsion-free fundamental group? -/
def Curated100Frontier10900 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10901: Space: fixed-point property, not abelian fundamental group. Does there exist a
topological space that has the fixed-point property and does not have an abelian fundamental
group? -/
def Curated100Frontier10901 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10902: Space: homogeneous, not abelian fundamental group. Does there exist a topological
space that is homogeneous and does not have an abelian fundamental group? -/
def Curated100Frontier10902 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10903: Space: rigid, not abelian fundamental group. Does there exist a topological space
that is rigid and does not have an abelian fundamental group? -/
def Curated100Frontier10903 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10904: Space: scattered, not abelian fundamental group. Does there exist a topological
space that is scattered and does not have an abelian fundamental group? -/
def Curated100Frontier10904 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10905: Space: zero-dimensional, not abelian fundamental group. Does there exist a
topological space that is zero-dimensional and does not have an abelian fundamental group? -/
def Curated100Frontier10905 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-10906: Space: rigid, not aspherical. Does there exist a topological space that is rigid
and is not aspherical? -/
def Curated100Frontier10906 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-10907: Space: scattered, not aspherical. Does there exist a topological space that is
scattered and is not aspherical? -/
def Curated100Frontier10907 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-10908: Space: zero-dimensional, not aspherical. Does there exist a topological space that
is zero-dimensional and is not aspherical? -/
def Curated100Frontier10908 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-10909: Space: zero-dimensional, not torsion-free fundamental group. Does there exist a
topological space that is zero-dimensional and does not have a torsion-free fundamental group? -/
def Curated100Frontier10909 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-10910: Space: admits a topological group structure, anticompact, not P-space. Does there
exist a topological space that admits a topological group structure, is anticompact, and is not
a P-space? -/
def Curated100Frontier10910 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.AnticompactSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-10911: Space: admits a topological group structure, anticompact, not radial. Does there
exist a topological space that admits a topological group structure, is anticompact, and is not
radial? -/
def Curated100Frontier10911 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.AnticompactSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10912: Space: admits a topological group structure, totally disconnected, not totally
separated. Does there exist a topological space that admits a topological group structure, is
totally disconnected, and is not totally separated? -/
def Curated100Frontier10912 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-10913: Space: admits a topological group structure, second category, not Baire. Does
there exist a topological space that admits a topological group structure, is of second
category, and is not a Baire space? -/
def Curated100Frontier10913 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬ IsMeagre (Set.univ : Set X) ∧
    ¬(BaireSpace X)

/-- TBE-OP-10914: Space: admits a topological group structure, P-space, not completely normal. Does
there exist a topological space that admits a topological group structure, is a P-space, and is
not completely normal? -/
def Curated100Frontier10914 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-10915: Space: admits a topological group structure, CW-complex, not countable dense
homogeneous. Does there exist a topological space that admits a topological group structure, is
a CW-complex, and is not countable dense homogeneous? -/
def Curated100Frontier10915 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.CWComplexSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-10916: Space: Alexandrov, injectively path connected, not limit point compact. Does there
exist a topological space that is Alexandrov, is injectively path connected, and is not limit point
compact? -/
def Curated100Frontier10916 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-10917: Space: Alexandrov, injectively path connected, not locally injectively path
connected. Does there exist a topological space that is Alexandrov, is injectively path connected,
and is not locally injectively path connected? -/
def Curated100Frontier10917 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X)

/-- TBE-OP-10918: Space: Alexandrov, injectively path connected, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is Alexandrov, is injectively path connected, and does not
have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10918 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10919: Space: Alexandrov, cardinality equal to $\mathfrak{c}$, rigid. Does there exist a
topological space that is Alexandrov, has cardinality equal to $\mathfrak{c}$, and is rigid? -/
def Curated100Frontier10919 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-10920: Space: Alexandrov, hereditarily paracompact, not coherent. Does there exist a
topological space that is Alexandrov, is hereditarily paracompact, and is not coherent? -/
def Curated100Frontier10920 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10921: Space: Alexandrov, homogeneous, not extremally disconnected. Does there exist a
topological space that is Alexandrov, is homogeneous, and is not extremally disconnected? -/
def Curated100Frontier10921 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(ExtremallyDisconnected X)

/-- TBE-OP-10922: Space: Alexandrov, rigid, not limit point compact. Does there exist a topological
space that is Alexandrov, is rigid, and is not limit point compact? -/
def Curated100Frontier10922 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-10923: Space: Alexandrov, rigid, not pseudocompact. Does there exist a topological space
that is Alexandrov, is rigid, and is not pseudocompact? -/
def Curated100Frontier10923 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10924: Space: anticompact, cardinality equal to $\mathfrak{c}$, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is anticompact, has cardinality equal
to $\mathfrak{c}$, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10924 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10925: Space: anticompact, countably compact, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is anticompact, is countably compact, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier10925 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    CountablyCompactSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10926: Space: anticompact, fixed-point property, not locally connected. Does there exist
a topological space that is anticompact, has the fixed-point property, and is not locally
connected? -/
def Curated100Frontier10926 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-10927: Space: anticompact, locally path connected, not Baire. Does there exist a
topological space that is anticompact, is locally path connected, and is not a Baire space? -/
def Curated100Frontier10927 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    LocallyPathConnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-10928: Space: anticompact, weight at most $\mathfrak{c}$, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is anticompact, has weight at most
$\mathfrak{c}$, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier10928 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-10929: Space: anticompact, rigid, not limit point compact. Does there exist a topological
space that is anticompact, is rigid, and is not limit point compact? -/
def Curated100Frontier10929 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-10930: Space: anticompact, rigid, not pseudocompact. Does there exist a topological space
that is anticompact, is rigid, and is not pseudocompact? -/
def Curated100Frontier10930 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10931: Space: injectively path connected, core-compact, not weakly locally compact. Does
there exist a topological space that is injectively path connected, is core-compact, and is not
weakly locally compact? -/
def Curated100Frontier10931 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10932: Space: injectively path connected, P-space, not radial. Does there exist a
topological space that is injectively path connected, is a P-space, and is not radial? -/
def Curated100Frontier10932 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10933: Space: injectively path connected, P-space, not weakly locally compact. Does there
exist a topological space that is injectively path connected, is a P-space, and is not weakly
locally compact? -/
def Curated100Frontier10933 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10934: Space: injectively path connected, P-space, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is injectively path connected, is a P-space, and does not
have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10934 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10935: Space: injectively path connected, fixed-point property, not countably
metacompact. Does there exist a topological space that is injectively path connected, has the
fixed-point property, and is not countably metacompact? -/
def Curated100Frontier10935 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10936: Space: injectively path connected, fixed-point property, not countably
paracompact. Does there exist a topological space that is injectively path connected, has the
fixed-point property, and is not countably paracompact? -/
def Curated100Frontier10936 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10937: Space: injectively path connected, P-space, not limit point compact. Does there
exist a topological space that is injectively path connected, is a P-space, and is not limit point
compact? -/
def Curated100Frontier10937 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-10938: Space: arc connected, Noetherian, not locally arc connected. Does there exist a
topological space that is arc connected, is Noetherian, and is not locally arc connected? -/
def Curated100Frontier10938 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.LocallyArcConnectedSpace X)

/-- TBE-OP-10939: Space: injectively path connected, Noetherian, not locally path connected. Does
there exist a topological space that is injectively path connected, is Noetherian, and is not
locally path connected? -/
def Curated100Frontier10939 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-10940: Space: biconnected, not cardinality at most $2^{\mathfrak{c}}$, not sober. Does
there exist a topological space that is biconnected, does not have cardinality at most
$2^{\mathfrak{c}}$, and is not sober? -/
def Curated100Frontier10940 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10941: Space: biconnected, homogeneous, not coherent. Does there exist a topological
space that is biconnected, is homogeneous, and is not coherent? -/
def Curated100Frontier10941 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10942: Space: biconnected, not sober, not weight at most $\mathfrak{c}$. Does there exist
a topological space that is biconnected, is not sober, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier10942 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.SoberSpace X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10943: Space: cardinality at most $2^{\mathfrak{c}}$, rigid, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality at most
$2^{\mathfrak{c}}$, is rigid, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10943 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10944: Space: cardinality equal to $\mathfrak{c}$, hereditarily separable, scattered.
Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, is
hereditarily separable, and is scattered? -/
def Curated100Frontier10944 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.ScatteredSpace X

/-- TBE-OP-10945: Space: cardinality equal to $\mathfrak{c}$, homogeneous, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is homogeneous, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10945 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10946: Space: cardinality equal to $\mathfrak{c}$, Noetherian, rigid. Does there exist a
topological space that has cardinality equal to $\mathfrak{c}$, is Noetherian, and is rigid? -/
def Curated100Frontier10946 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-10947: Space: cardinality equal to $\mathfrak{c}$, Noetherian, totally path disconnected.
Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, is
Noetherian, and is totally path disconnected? -/
def Curated100Frontier10947 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X

/-- TBE-OP-10948: Space: cardinality equal to $\mathfrak{c}$, P-space, rigid. Does there exist a
topological space that has cardinality equal to $\mathfrak{c}$, is a P-space, and is rigid? -/
def Curated100Frontier10948 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.PSpace X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-10949: Space: cardinality equal to $\mathfrak{c}$, rigid, scattered. Does there exist a
topological space that has cardinality equal to $\mathfrak{c}$, is rigid, and is scattered? -/
def Curated100Frontier10949 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X

/-- TBE-OP-10950: Space: cardinality equal to $\mathfrak{c}$, rigid, not countable chain condition.
Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, is rigid, and
does not satisfy the countable chain condition? -/
def Curated100Frontier10950 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-10951: Space: cardinality less than $\mathfrak{c}$, completely metrizable, not linearly
orderable. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
is completely metrizable, and is not linearly orderable? -/
def Curated100Frontier10951 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder))

/-- TBE-OP-10952: Space: cardinality less than $\mathfrak{c}$, hereditarily paracompact, not
coherent. Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is
hereditarily paracompact, and is not coherent? -/
def Curated100Frontier10952 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-10953: Space: cardinality less than $\mathfrak{c}$, realcompact, not countably
paracompact. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
is realcompact, and is not countably paracompact? -/
def Curated100Frontier10953 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10954: Space: cardinality less than $\mathfrak{c}$, fixed-point property, not $d$-space.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, has the
fixed-point property, and is not a $d$-space? -/
def Curated100Frontier10954 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-10955: Space: cardinality less than $\mathfrak{c}$, rigid, not limit point compact. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is rigid, and is
not limit point compact? -/
def Curated100Frontier10955 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-10956: Space: cardinality less than $\mathfrak{c}$, metrizable, not linearly orderable.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is
metrizable, and is not linearly orderable? -/
def Curated100Frontier10956 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologicalSpace.MetrizableSpace X ∧
    (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder))

/-- TBE-OP-10957: Space: cardinality less than $\mathfrak{c}$, rigid, not pseudocompact. Does there
exist a topological space that has cardinality less than $\mathfrak{c}$, is rigid, and is not
pseudocompact? -/
def Curated100Frontier10957 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10958: Space: completely normal, core-compact, not locally compact. Does there exist a
topological space that is completely normal, is core-compact, and is not locally compact? -/
def Curated100Frontier10958 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10959: Space: completely normal, $d$-space, not sober. Does there exist a topological
space that is completely normal, is a $d$-space, and is not sober? -/
def Curated100Frontier10959 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.DSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10960: Space: completely normal, $d$-space, not well-filtered. Does there exist a
topological space that is completely normal, is a $d$-space, and is not well-filtered? -/
def Curated100Frontier10960 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.DSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10961: Space: completely normal, hyperconnected, not core-compact. Does there exist a
topological space that is completely normal, is hyperconnected, and is not core-compact? -/
def Curated100Frontier10961 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    PreirreducibleSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-10962: Space: contains a copy of $\beta\mathbb{N}$, extremally disconnected, locally arc
connected. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is
extremally disconnected, and is locally injectively path connected? -/
def Curated100Frontier10962 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    ExtremallyDisconnected X ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X

/-- TBE-OP-10963: Space: contains a copy of $\beta\mathbb{N}$, fixed-point property, totally path
disconnected. Does there exist a topological space that contains a copy of $\beta\mathbb{N}$,
has the fixed-point property, and is totally path disconnected? -/
def Curated100Frontier10963 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X

/-- TBE-OP-10964: Space: contractible, locally relatively compact, not metacompact. Does there exist
a topological space that is contractible, is locally relatively compact, and is not metacompact? -/
def Curated100Frontier10964 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10965: Space: contractible, perfectly normal, not countable tightness. Does there exist a
topological space that is contractible, is perfectly normal, and does not have countable
tightness? -/
def Curated100Frontier10965 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-10966: Space: contractible, submetrizable, not countably metacompact. Does there exist a
topological space that is contractible, is submetrizable, and is not countably metacompact? -/
def Curated100Frontier10966 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-10967: Space: core-compact, hereditarily paracompact, not locally compact. Does there
exist a topological space that is core-compact, is hereditarily paracompact, and is not locally
compact? -/
def Curated100Frontier10967 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10968: Space: core-compact, homogeneous, not locally compact. Does there exist a
topological space that is core-compact, is homogeneous, and is not locally compact? -/
def Curated100Frontier10968 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10969: Space: core-compact, homogeneous, not weakly locally compact. Does there exist a
topological space that is core-compact, is homogeneous, and is not weakly locally compact? -/
def Curated100Frontier10969 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10970: Space: core-compact, locally injectively path connected, not locally compact. Does
there exist a topological space that is core-compact, is locally injectively path connected, and is
not locally compact? -/
def Curated100Frontier10970 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10971: Space: core-compact, locally injectively path connected, not weakly locally
compact. Does there exist a topological space that is core-compact, is locally injectively path
connected, and is not weakly locally compact? -/
def Curated100Frontier10971 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10972: Space: core-compact, rigid, not weakly locally compact. Does there exist a
topological space that is core-compact, is rigid, and is not weakly locally compact? -/
def Curated100Frontier10972 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10973: Space: core-compact, sequentially discrete, not countable dense homogeneous. Does
there exist a topological space that is core-compact, is sequentially discrete, and is not
countable dense homogeneous? -/
def Curated100Frontier10973 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-10974: Space: core-compact, rigid, not locally compact. Does there exist a topological
space that is core-compact, is rigid, and is not locally compact? -/
def Curated100Frontier10974 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-10975: Space: countable, rigid, not limit point compact. Does there exist a topological
space that is countable, is rigid, and is not limit point compact? -/
def Curated100Frontier10975 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-10976: Space: countable, rigid, not pseudocompact. Does there exist a topological space
that is countable, is rigid, and is not pseudocompact? -/
def Curated100Frontier10976 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10977: Space: countably compact, hereditarily separable, not sequentially compact. Does
there exist a topological space that is countably compact, is hereditarily separable, and is not
sequentially compact? -/
def Curated100Frontier10977 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-10978: Space: countably compact, P-space, not sequentially compact. Does there exist a
topological space that is countably compact, is a P-space, and is not sequentially compact? -/
def Curated100Frontier10978 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-10979: Space: countably compact, P-space, not weakly locally compact. Does there exist a
topological space that is countably compact, is a P-space, and is not weakly locally compact? -/
def Curated100Frontier10979 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-10980: Space: countably compact, radial, not sequentially compact. Does there exist a
topological space that is countably compact, is radial, and is not sequentially compact? -/
def Curated100Frontier10980 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.RadialSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-10981: Space: countably metacompact, rigid, not countably paracompact. Does there exist a
topological space that is countably metacompact, is rigid, and is not countably paracompact? -/
def Curated100Frontier10981 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyMetacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-10982: Space: CW-complex, linearly orderable, not has a countable dispersion set. Does
there exist a topological space that is a CW-complex, is linearly orderable, and has no
countable dispersion set? -/
def Curated100Frontier10982 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-10983: Space: $d$-space, P-space, not well-filtered. Does there exist a topological space
that is a $d$-space, is a P-space, and is not well-filtered? -/
def Curated100Frontier10983 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10984: Space: extremally disconnected, rigid, not locally connected. Does there exist a
topological space that is extremally disconnected, is rigid, and is not locally connected? -/
def Curated100Frontier10984 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-10985: Space: extremally disconnected, submetrizable, not scattered. Does there exist a
topological space that is extremally disconnected, is submetrizable, and is not scattered? -/
def Curated100Frontier10985 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.ScatteredSpace X)

/-- TBE-OP-10986: Space: fixed-point property, homogeneous, not Lindelöf. Does there exist a
topological space that has the fixed-point property, is homogeneous, and is not Lindelöf? -/
def Curated100Frontier10986 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-10987: Space: fixed-point property, homogeneous, not metacompact. Does there exist a
topological space that has the fixed-point property, is homogeneous, and is not metacompact? -/
def Curated100Frontier10987 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-10988: Space: fixed-point property, homogeneous, not separable. Does there exist a
topological space that has the fixed-point property, is homogeneous, and is not separable? -/
def Curated100Frontier10988 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10989: Space: fixed-point property, homogeneous, not σ-compact. Does there exist a
topological space that has the fixed-point property, is homogeneous, and is not σ-compact? -/
def Curated100Frontier10989 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-10990: Space: fixed-point property, homogeneous, not weight at most $\mathfrak{c}$. Does
there exist a topological space that has the fixed-point property, is homogeneous, and does not
have weight at most $\mathfrak{c}$? -/
def Curated100Frontier10990 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-10991: Space: fixed-point property, T₁, not unique sequential limits. Does there exist a
topological space that has the fixed-point property, is T₁, and does not have unique sequential
limits? -/
def Curated100Frontier10991 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T1Space X ∧
    ¬(TopologyByExample.UniqueSequentialLimitsSpace X)

/-- TBE-OP-10992: Space: fixed-point property, totally path disconnected, not unique sequential
limits. Does there exist a topological space that has the fixed-point property, is totally path
disconnected, and does not have unique sequential limits? -/
def Curated100Frontier10992 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.UniqueSequentialLimitsSpace X)

/-- TBE-OP-10993: Space: fixed-point property, not normal, not pseudocompact. Does there exist a
topological space that has the fixed-point property, is not normal, and is not pseudocompact? -/
def Curated100Frontier10993 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(NormalSpace X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-10994: Space: fixed-point property, not pseudocompact, not semiregular. Does there exist
a topological space that has the fixed-point property, is not pseudocompact, and is not
semiregular? -/
def Curated100Frontier10994 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.PseudocompactSpace X) ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-10995: Space: Fréchet–Urysohn, KC square, not sober. Does there exist a topological space
that is Fréchet–Urysohn, has a KC square, and is not sober? -/
def Curated100Frontier10995 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FrechetUrysohnSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-10996: Space: has a countable dispersion set, locally injectively path connected, not
well-filtered. Does there exist a topological space that has a countable dispersion set, is locally
arc connected, and is not well-filtered? -/
def Curated100Frontier10996 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-10997: Space: hereditarily Lindelöf, submetrizable, not separable. Does there exist a
topological space that is hereditarily Lindelöf, is submetrizable, and is not separable? -/
def Curated100Frontier10997 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-10998: Space: hereditarily paracompact, P-space, not radial. Does there exist a
topological space that is hereditarily paracompact, is a P-space, and is not radial? -/
def Curated100Frontier10998 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-10999: Space: homogeneous, P-space, not radial. Does there exist a topological space that
is homogeneous, is a P-space, and is not radial? -/
def Curated100Frontier10999 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-11000: Space: KC square, sequential, not sober. Does there exist a topological space that
has a KC square, is sequential, and is not sober? -/
def Curated100Frontier11000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    SequentialSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-11001: Space: linearly orderable, totally separated, not zero-dimensional. Does there
exist a topological space that is linearly orderable, is totally separated, and is not
zero-dimensional? -/
def Curated100Frontier11001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TotallySeparatedSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-11002: Space: linearly orderable, not second category, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is linearly orderable, is not of second category, and
does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier11002 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(¬ IsMeagre (Set.univ : Set X)) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11003: Space: locally injectively path connected, Noetherian, not radial. Does there
exist a topological space that is locally injectively path connected, is Noetherian, and is not
radial? -/
def Curated100Frontier11003 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-11004: Space: locally injectively path connected, P-space, not radial. Does there exist a
topological space that is locally injectively path connected, is a P-space, and is not radial? -/
def Curated100Frontier11004 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-11005: Space: locally injectively path connected, P-space, not weakly locally compact.
Does there exist a topological space that is locally injectively path connected, is a P-space, and
is not weakly locally compact? -/
def Curated100Frontier11005 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-11006: Space: locally relatively compact, rigid, not metacompact. Does there exist a
topological space that is locally relatively compact, is rigid, and is not metacompact? -/
def Curated100Frontier11006 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-11007: Space: metacompact, rigid, not paracompact. Does there exist a topological space
that is metacompact, is rigid, and is not paracompact? -/
def Curated100Frontier11007 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.MetacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-11008: Space: Noetherian, semiregular, not P-space. Does there exist a topological space
that is Noetherian, is semiregular, and is not a P-space? -/
def Curated100Frontier11008 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-11009: Space: Noetherian, sober, not separable. Does there exist a topological space that
is Noetherian, is sober, and is not separable? -/
def Curated100Frontier11009 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-11010: Space: Noetherian, well-filtered, not separable. Does there exist a topological
space that is Noetherian, is well-filtered, and is not separable? -/
def Curated100Frontier11010 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.WellFilteredSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-11011: Space: P-space, sequentially compact, not weakly locally compact. Does there exist
a topological space that is a P-space, is sequentially compact, and is not weakly locally
compact? -/
def Curated100Frontier11011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    SeqCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-11012: Space: P-space, ultraconnected, not weakly locally compact. Does there exist a
topological space that is a P-space, is ultraconnected, and is not weakly locally compact? -/
def Curated100Frontier11012 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-11013: Space: P-space, rigid, not pseudocompact. Does there exist a topological space
that is a P-space, is rigid, and is not pseudocompact? -/
def Curated100Frontier11013 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-11014: Space: realcompact, scattered, not totally separated. Does there exist a
topological space that is realcompact, is scattered, and is not totally separated? -/
def Curated100Frontier11014 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-11015: Space: realcompact, scattered, not zero-dimensional. Does there exist a
topological space that is realcompact, is scattered, and is not zero-dimensional? -/
def Curated100Frontier11015 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-11016: Space: rigid, ultraconnected, not weakly locally compact. Does there exist a
topological space that is rigid, is ultraconnected, and is not weakly locally compact? -/
def Curated100Frontier11016 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-11017: Space: path connected, not arc connected, not aspherical. Does there exist a
topological space that is path connected, is not arc connected, and is not aspherical? -/
def Curated100Frontier11017 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X) ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-11018: Space: simply connected, not arc connected, not aspherical. Does there exist a
topological space that is simply connected, is not arc connected, and is not aspherical? -/
def Curated100Frontier11018 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X) ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-11019: Space: fixed-point property, simply connected, not aspherical. Does there exist a
topological space that has the fixed-point property, is simply connected, and is not aspherical? -/
def Curated100Frontier11019 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-11020: Space: fixed-point property, torsion-free fundamental group, not aspherical. Does
there exist a topological space that has the fixed-point property, has a torsion-free
fundamental group, and is not aspherical? -/
def Curated100Frontier11020 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.TorsionFreeFundamentalGroupSpace X ∧
    ¬(TopologyByExample.AsphericalSpace X)

/-- TBE-OP-11021: Space: CW-complex, has a countable dispersion set, not Baire. Does there exist a
topological space that is a CW-complex, has a countable dispersion set, and is not a Baire
space? -/
def Curated100Frontier11021 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(BaireSpace X)

/-- TBE-OP-11022: Space: has a countable dispersion set, locally arc connected, not Baire. Does
there exist a topological space that has a countable dispersion set, is locally arc connected,
and is not a Baire space? -/
def Curated100Frontier11022 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-11023: Space: homogeneous, second category, not Baire. Does there exist a topological
space that is homogeneous, is of second category, and is not a Baire space? -/
def Curated100Frontier11023 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    ¬ IsMeagre (Set.univ : Set X) ∧
    ¬(BaireSpace X)

/-- TBE-OP-11024: Space: locally arc connected, rigid, not Baire. Does there exist a topological
space that is locally arc connected, is rigid, and is not a Baire space? -/
def Curated100Frontier11024 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-11025: Space: pseudocompact, zero-dimensional, not Baire. Does there exist a topological
space that is pseudocompact, is zero-dimensional, and is not a Baire space? -/
def Curated100Frontier11025 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-11026: Space: countable chain condition, submetrizable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that satisfies the countable chain
condition, is submetrizable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier11026 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-11027: Space: fixed-point property, homogeneous, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has the fixed-point property, is
homogeneous, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier11027 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-11028: Space: has a countable dispersion set, weight at most $\mathfrak{c}$, not
cardinality at most $2^{\mathfrak{c}}$. Does there exist a topological space that has a
countable dispersion set, has weight at most $\mathfrak{c}$, and does not have cardinality at
most $2^{\mathfrak{c}}$? -/
def Curated100Frontier11028 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-11029: Space: linearly orderable, not cardinality at most $2^{\mathfrak{c}}$, not second
category. Does there exist a topological space that is linearly orderable, does not have
cardinality at most $2^{\mathfrak{c}}$, and is not of second category? -/
def Curated100Frontier11029 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-11030: Space: weight at most $\mathfrak{c}$, not cardinality at most $2^{\mathfrak{c}}$,
not has a nontrivial convergent sequence. Does there exist a topological space that has weight
at most $\mathfrak{c}$, does not have cardinality at most $2^{\mathfrak{c}}$, and has no
nontrivial convergent sequence? -/
def Curated100Frontier11030 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.WeightAtMostContinuum X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-11031: Space: contractible, homogeneous, not coherent. Does there exist a topological
space that is contractible, is homogeneous, and is not coherent? -/
def Curated100Frontier11031 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-11032: Space: countable, hereditarily paracompact, not coherent. Does there exist a
topological space that is countable, is hereditarily paracompact, and is not coherent? -/
def Curated100Frontier11032 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-11033: Space: fixed-point property, semiregular, not coherent. Does there exist a
topological space that has the fixed-point property, is semiregular, and is not coherent? -/
def Curated100Frontier11033 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-11034: Space: hereditarily paracompact, P-space, not coherent. Does there exist a
topological space that is hereditarily paracompact, is a P-space, and is not coherent? -/
def Curated100Frontier11034 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-11035: Space: hereditarily paracompact, unique sequential limits, not coherent. Does
there exist a topological space that is hereditarily paracompact, has unique sequential limits,
and is not coherent? -/
def Curated100Frontier11035 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-11036: Space: homogeneous, simply connected, not coherent. Does there exist a topological
space that is homogeneous, is simply connected, and is not coherent? -/
def Curated100Frontier11036 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-11037: Space: P-space, semiregular, not coherent. Does there exist a topological space
that is a P-space, is semiregular, and is not coherent? -/
def Curated100Frontier11037 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-11038: Space: homogeneous, regular, not completely regular. Does there exist a
topological space that is homogeneous, is regular, and is not completely regular? -/
def Curated100Frontier11038 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    RegularSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-11039: Space: regular, submetrizable, not completely regular. Does there exist a
topological space that is regular, is submetrizable, and is not completely regular? -/
def Curated100Frontier11039 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-11040: Space: Noetherian, simply connected, not contractible. Does there exist a
topological space that is Noetherian, is simply connected, and is not contractible? -/
def Curated100Frontier11040 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(ContractibleSpace X)

/-- TBE-OP-11041: Space: second category, ultraconnected, not contractible. Does there exist a
topological space that is of second category, is ultraconnected, and is not contractible? -/
def Curated100Frontier11041 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬ IsMeagre (Set.univ : Set X) ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(ContractibleSpace X)

/-- TBE-OP-11042: Space: locally injectively path connected, P-space, not core-compact. Does there
exist a topological space that is locally injectively path connected, is a P-space, and is not
core-compact? -/
def Curated100Frontier11042 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-11043: Space: fixed-point property, homogeneous, not countable chain condition. Does
there exist a topological space that has the fixed-point property, is homogeneous, and does not
satisfy the countable chain condition? -/
def Curated100Frontier11043 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-11044: Space: Lindelöf, submetrizable, not countable chain condition. Does there exist a
topological space that is Lindelöf, is submetrizable, and does not satisfy the countable chain
condition? -/
def Curated100Frontier11044 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LindelofSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-11045: Space: rigid, weight at most $\mathfrak{c}$, not countable chain condition. Does
there exist a topological space that is rigid, has weight at most $\mathfrak{c}$, and does not
satisfy the countable chain condition? -/
def Curated100Frontier11045 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WeightAtMostContinuum X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-11046: Space: CW-complex, homogeneous, not countable dense homogeneous. Does there exist
a topological space that is a CW-complex, is homogeneous, and is not countable dense
homogeneous? -/
def Curated100Frontier11046 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-11047: Space: submetrizable, not countable dense homogeneous, not countable tightness.
Does there exist a topological space that is submetrizable, is not countable dense homogeneous,
and does not have countable tightness? -/
def Curated100Frontier11047 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-11048: Space: perfectly normal, simply connected, not countable tightness. Does there
exist a topological space that is perfectly normal, is simply connected, and does not have
countable tightness? -/
def Curated100Frontier11048 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-11049: Space: separable, submetrizable, not countable tightness. Does there exist a
topological space that is separable, is submetrizable, and does not have countable tightness? -/
def Curated100Frontier11049 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-11050: Space: σ-compact, submetrizable, not countable tightness. Does there exist a
topological space that is σ-compact, is submetrizable, and does not have countable tightness? -/
def Curated100Frontier11050 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SigmaCompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-11051: Space: fixed-point property, homogeneous, not countably metacompact. Does there
exist a topological space that has the fixed-point property, is homogeneous, and is not
countably metacompact? -/
def Curated100Frontier11051 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-11052: Space: fixed-point property, locally injectively path connected, not countably
metacompact. Does there exist a topological space that has the fixed-point property, is locally arc
connected, and is not countably metacompact? -/
def Curated100Frontier11052 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-11053: Space: realcompact, scattered, not countably metacompact. Does there exist a
topological space that is realcompact, is scattered, and is not countably metacompact? -/
def Curated100Frontier11053 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-11054: Space: scattered, submetrizable, not countably metacompact. Does there exist a
topological space that is scattered, is submetrizable, and is not countably metacompact? -/
def Curated100Frontier11054 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ScatteredSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-11055: Space: simply connected, submetrizable, not countably metacompact. Does there
exist a topological space that is simply connected, is submetrizable, and is not countably
metacompact? -/
def Curated100Frontier11055 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-11056: Space: fixed-point property, locally injectively path connected, not countably
paracompact. Does there exist a topological space that has the fixed-point property, is locally arc
connected, and is not countably paracompact? -/
def Curated100Frontier11056 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-11057: Space: locally relatively compact, rigid, not countably paracompact. Does there
exist a topological space that is locally relatively compact, is rigid, and is not countably
paracompact? -/
def Curated100Frontier11057 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-11058: Space: fixed-point property, has a countable dispersion set, not $d$-space. Does
there exist a topological space that has the fixed-point property, has a countable dispersion
set, and is not a $d$-space? -/
def Curated100Frontier11058 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-11059: Space: fixed-point property, has a σ-locally finite base, not $d$-space. Does
there exist a topological space that has the fixed-point property, has a σ-locally finite base,
and is not a $d$-space? -/
def Curated100Frontier11059 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-11060: Space: rigid, not has a countable dispersion set, not second category. Does there
exist a topological space that is rigid, has no countable dispersion set, and is not of second
category? -/
def Curated100Frontier11060 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-11061: Space: σ-compact, submetrizable, not hereditarily Lindelöf. Does there exist a
topological space that is σ-compact, is submetrizable, and is not hereditarily Lindelöf? -/
def Curated100Frontier11061 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SigmaCompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-11062: Space: sequentially discrete, strongly connected, not homogeneous. Does there
exist a topological space that is sequentially discrete, is strongly connected, and is not
homogeneous? -/
def Curated100Frontier11062 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.HomogeneousSpace X)

/-- TBE-OP-11063: Space: totally disconnected, not homogeneous, not second category. Does there
exist a topological space that is totally disconnected, is not homogeneous, and is not of second
category? -/
def Curated100Frontier11063 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.HomogeneousSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-11064: Space: totally separated, not homogeneous, not second category. Does there exist a
topological space that is totally separated, is not homogeneous, and is not of second category? -/
def Curated100Frontier11064 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.HomogeneousSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-11065: Space: P-space, rigid, not limit point compact. Does there exist a topological
space that is a P-space, is rigid, and is not limit point compact? -/
def Curated100Frontier11065 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-11066: Space: Noetherian, semiregular, not locally path connected. Does there exist a
topological space that is Noetherian, is semiregular, and is not locally path connected? -/
def Curated100Frontier11066 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-11067: Space: Noetherian, sober, not locally path connected. Does there exist a
topological space that is Noetherian, is sober, and is not locally path connected? -/
def Curated100Frontier11067 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-11068: Space: Noetherian, well-filtered, not locally path connected. Does there exist a
topological space that is Noetherian, is well-filtered, and is not locally path connected? -/
def Curated100Frontier11068 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.WellFilteredSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-11069: Space: rigid, scattered, not P-space. Does there exist a topological space that is
rigid, is scattered, and is not a P-space? -/
def Curated100Frontier11069 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-11070: Space: anticompact, cardinality equal to $\mathfrak{c}$, countably compact. Does
there exist a topological space that is anticompact, has cardinality equal to $\mathfrak{c}$,
and is countably compact? -/
def Curated100Frontier11070 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    CountablyCompactSpace X

/-- TBE-OP-11071: Space: anticompact, locally relatively compact, not has a σ-locally finite base.
Does there exist a topological space that is anticompact, is locally relatively compact, and has
no σ-locally finite base? -/
def Curated100Frontier11071 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-11072: Space: injectively path connected, has a countable dispersion set, not cardinality
at most $2^{\mathfrak{c}}$. Does there exist a topological space that is injectively path connected,
has a countable dispersion set, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier11072 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-11073: Space: cardinality equal to $\mathfrak{c}$, locally arc connected, not countable
tightness. Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, is
locally arc connected, and does not have countable tightness? -/
def Curated100Frontier11073 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-11074: Space: cardinality equal to $\mathfrak{c}$, perfectly normal, not countable
tightness. Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, is
perfectly normal, and does not have countable tightness? -/
def Curated100Frontier11074 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-11075: Space: cardinality less than $\mathfrak{c}$, completely metrizable, not scattered.
Does there exist a topological space that has cardinality less than $\mathfrak{c}$, is
completely metrizable, and is not scattered? -/
def Curated100Frontier11075 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    ¬(TopologyByExample.ScatteredSpace X)

/-- TBE-OP-11076: Space: coherent, totally disconnected, not unique sequential limits. Does there
exist a topological space that is coherent, is totally disconnected, and does not have unique
sequential limits? -/
def Curated100Frontier11076 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoherentSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.UniqueSequentialLimitsSpace X)

/-- TBE-OP-11077: Space: countably compact, scattered, not sequentially compact. Does there exist a
topological space that is countably compact, is scattered, and is not sequentially compact? -/
def Curated100Frontier11077 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-11078: Space: extremally disconnected, sequentially compact, not locally connected. Does
there exist a topological space that is extremally disconnected, is sequentially compact, and is
not locally connected? -/
def Curated100Frontier11078 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    SeqCompactSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-11079: Space: has a countable dispersion set, hyperconnected, not separable. Does there
exist a topological space that has a countable dispersion set, is hyperconnected, and is not
separable? -/
def Curated100Frontier11079 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    PreirreducibleSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-11080: Space: has a dispersion point, KC square, not Hausdorff. Does there exist a
topological space that has a dispersion point, has a KC square, and is not Hausdorff? -/
def Curated100Frontier11080 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.KCSquare X ∧
    ¬(T2Space X)

/-- TBE-OP-11081: Space: scattered, ultraconnected, not weakly locally compact. Does there exist a
topological space that is scattered, is ultraconnected, and is not weakly locally compact? -/
def Curated100Frontier11081 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ScatteredSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-11082: Space: hyperconnected, locally arc connected, not arc connected. Does there exist
a topological space that is hyperconnected, is locally arc connected, and is not arc connected? -/
def Curated100Frontier11082 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PreirreducibleSpace X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X)

/-- TBE-OP-11083: Space: extremally disconnected, sequentially compact, not countable chain
condition. Does there exist a topological space that is extremally disconnected, is sequentially
compact, and does not satisfy the countable chain condition? -/
def Curated100Frontier11083 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    SeqCompactSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-11084: Space: extremally disconnected, perfectly normal, not countable tightness. Does
there exist a topological space that is extremally disconnected, is perfectly normal, and does
not have countable tightness? -/
def Curated100Frontier11084 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-11085: Space: semiregular, totally separated, not regular. Does there exist a topological
space that is semiregular, is totally separated, and is not regular? -/
def Curated100Frontier11085 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-11086: Space: admits a topological group structure, sequentially discrete, not countable
dense homogeneous. Does there exist a topological space that admits a topological group
structure, is sequentially discrete, and is not countable dense homogeneous? -/
def Curated100Frontier11086 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-11087: Space: admits a topological group structure, linearly orderable, not has a
countable dispersion set. Does there exist a topological space that admits a topological group
structure, is linearly orderable, and has no countable dispersion set? -/
def Curated100Frontier11087 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-11088: Space: Alexandrov, homogeneous, not normal. Does there exist a topological space
that is Alexandrov, is homogeneous, and is not normal? -/
def Curated100Frontier11088 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    AlexandrovDiscrete X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-11089: Space: injectively path connected, has a countable dispersion set, not weight at
most $\mathfrak{c}$. Does there exist a topological space that is injectively path connected, has a
countable dispersion set, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier11089 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11090: Space: arc connected, has a countable dispersion set, not well-filtered. Does
there exist a topological space that is arc connected, has a countable dispersion set, and is
not well-filtered? -/
def Curated100Frontier11090 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-11091: Space: injectively path connected, rigid, not semiregular. Does there exist a
topological space that is injectively path connected, is rigid, and is not semiregular? -/
def Curated100Frontier11091 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-11092: Space: arc connected, has a countable dispersion set, not Baire. Does there exist
a topological space that is arc connected, has a countable dispersion set, and is not a Baire
space? -/
def Curated100Frontier11092 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(BaireSpace X)

/-- TBE-OP-11093: Space: arc connected, rigid, not Baire. Does there exist a topological space that
is arc connected, is rigid, and is not a Baire space? -/
def Curated100Frontier11093 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-11094: Space: arc connected, second category, not Baire. Does there exist a topological
space that is arc connected, is of second category, and is not a Baire space? -/
def Curated100Frontier11094 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    ¬ IsMeagre (Set.univ : Set X) ∧
    ¬(BaireSpace X)

/-- TBE-OP-11095: Space: injectively path connected, fixed-point property, not $d$-space. Does there
exist a topological space that is injectively path connected, has the fixed-point property, and is
not a $d$-space? -/
def Curated100Frontier11095 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-11096: Space: biconnected, cardinality equal to $\mathfrak{c}$, not sober. Does there
exist a topological space that is biconnected, has cardinality equal to $\mathfrak{c}$, and is
not sober? -/
def Curated100Frontier11096 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-11097: Space: biconnected, not coherent, not sober. Does there exist a topological space
that is biconnected, is not coherent, and is not sober? -/
def Curated100Frontier11097 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-11098: Space: cardinality equal to $\mathfrak{c}$, P-space, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is a P-space, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier11098 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11099: Space: cardinality equal to $\mathfrak{c}$, scattered, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is scattered, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier11099 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11100: Space: cardinality equal to $\mathfrak{c}$, sequentially discrete, not countable
dense homogeneous. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is sequentially discrete, and is not countable dense homogeneous? -/
def Curated100Frontier11100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-11101: Space: cardinality less than $\mathfrak{c}$, Corson compact, not scattered. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is Corson
compact, and is not scattered? -/
def Curated100Frontier11101 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.CorsonCompactSpace X ∧
    ¬(TopologyByExample.ScatteredSpace X)

/-- TBE-OP-11102: Space: cardinality less than $\mathfrak{c}$, realcompact, not normal. Does there
exist a topological space that has cardinality less than $\mathfrak{c}$, is realcompact, and is
not normal? -/
def Curated100Frontier11102 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-11103: Space: coherent, core-compact, not weakly locally compact. Does there exist a
topological space that is coherent, is core-compact, and is not weakly locally compact? -/
def Curated100Frontier11103 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoherentSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-11104: Space: completely normal, Corson compact, not hereditarily paracompact. Does there
exist a topological space that is completely normal, is Corson compact, and is not hereditarily
paracompact? -/
def Curated100Frontier11104 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.CorsonCompactSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-11105: Space: completely normal, hyperconnected, not radial. Does there exist a
topological space that is completely normal, is hyperconnected, and is not radial? -/
def Curated100Frontier11105 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    PreirreducibleSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-11106: Space: completely normal, P-space, not radial. Does there exist a topological
space that is completely normal, is a P-space, and is not radial? -/
def Curated100Frontier11106 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-11107: Space: completely normal, Noetherian, not locally path connected. Does there exist
a topological space that is completely normal, is Noetherian, and is not locally path connected? -/
def Curated100Frontier11107 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-11108: Space: contains a copy of $\beta\mathbb{N}$, regular, strongly connected. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is regular, and is
strongly connected? -/
def Curated100Frontier11108 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    RegularSpace X ∧
    TopologyByExample.StronglyConnectedSpace X

/-- TBE-OP-11109: Space: contractible, Corson compact, not fixed-point property. Does there exist a
topological space that is contractible, is Corson compact, and does not have the fixed-point
property? -/
def Curated100Frontier11109 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.CorsonCompactSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-11110: Space: contractible, dyadic, not fixed-point property. Does there exist a
topological space that is contractible, is dyadic, and does not have the fixed-point property? -/
def Curated100Frontier11110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    TopologyByExample.DyadicSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-11111: Space: countably paracompact, realcompact, not normal. Does there exist a
topological space that is countably paracompact, is realcompact, and is not normal? -/
def Curated100Frontier11111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyParacompactSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-11112: Space: CW-complex, not homogeneous, not second category. Does there exist a
topological space that is a CW-complex, is not homogeneous, and is not of second category? -/
def Curated100Frontier11112 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    ¬(TopologyByExample.HomogeneousSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-11113: Space: extremally disconnected, rigid, not pseudocompact. Does there exist a
topological space that is extremally disconnected, is rigid, and is not pseudocompact? -/
def Curated100Frontier11113 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-11114: Space: fixed-point property, homogeneous, not pseudocompact. Does there exist a
topological space that has the fixed-point property, is homogeneous, and is not pseudocompact? -/
def Curated100Frontier11114 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-11115: Space: fixed-point property, perfectly normal, not submetrizable. Does there exist
a topological space that has the fixed-point property, is perfectly normal, and is not
submetrizable? -/
def Curated100Frontier11115 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-11116: Space: fixed-point property, not homogeneous, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, is not homogeneous, and
does not have a torsion-free fundamental group? -/
def Curated100Frontier11116 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.HomogeneousSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-11117: Space: hereditarily paracompact, submetrizable, not perfectly normal. Does there
exist a topological space that is hereditarily paracompact, is submetrizable, and is not
perfectly normal? -/
def Curated100Frontier11117 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-11118: Space: homogeneous, hyperconnected, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is homogeneous, is hyperconnected, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier11118 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    PreirreducibleSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11119: Space: homogeneous, ultraconnected, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is homogeneous, is ultraconnected, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier11119 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11120: Space: limit point compact, rigid, not pseudocompact. Does there exist a
topological space that is limit point compact, is rigid, and is not pseudocompact? -/
def Curated100Frontier11120 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-11121: Space: linearly orderable, not realcompact, not second category. Does there exist
a topological space that is linearly orderable, is not realcompact, and is not of second
category? -/
def Curated100Frontier11121 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.RealcompactSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-11122: Space: locally arc connected, rigid, not semiregular. Does there exist a
topological space that is locally arc connected, is rigid, and is not semiregular? -/
def Curated100Frontier11122 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-11123: Space: P-space, scattered, not radial. Does there exist a topological space that
is a P-space, is scattered, and is not radial? -/
def Curated100Frontier11123 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-11124: Space: P-space, totally disconnected, not Hausdorff. Does there exist a
topological space that is a P-space, is totally disconnected, and is not Hausdorff? -/
def Curated100Frontier11124 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-11125: Space: perfectly normal, scattered, not submetrizable. Does there exist a
topological space that is perfectly normal, is scattered, and is not submetrizable? -/
def Curated100Frontier11125 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-11126: Space: perfectly normal, sequentially discrete, not submetrizable. Does there
exist a topological space that is perfectly normal, is sequentially discrete, and is not
submetrizable? -/
def Curated100Frontier11126 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-11127: Space: regular, strongly connected, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is regular, is strongly connected, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier11127 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11128: Space: path connected, not abelian fundamental group, not arc connected. Does
there exist a topological space that is path connected, does not have an abelian fundamental
group, and is not arc connected? -/
def Curated100Frontier11128 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X) ∧
    ¬(TopologyByExample.ArcConnectedSpace X)

/-- TBE-OP-11129: Space: fixed-point property, locally arc connected, not arc connected. Does there
exist a topological space that has the fixed-point property, is locally arc connected, and is
not arc connected? -/
def Curated100Frontier11129 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X)

/-- TBE-OP-11130: Space: path connected, not arc connected, not torsion-free fundamental group. Does
there exist a topological space that is path connected, is not arc connected, and does not have
a torsion-free fundamental group? -/
def Curated100Frontier11130 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PathPreconnectedSpace X ∧
    ¬(TopologyByExample.ArcConnectedSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-11131: Space: fixed-point property, not aspherical, not homogeneous. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not homogeneous? -/
def Curated100Frontier11131 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.HomogeneousSpace X)

/-- TBE-OP-11132: Space: fixed-point property, not aspherical, not countable dense homogeneous. Does
there exist a topological space that has the fixed-point property, is not aspherical, and is not
countable dense homogeneous? -/
def Curated100Frontier11132 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-11133: Space: CW-complex, hereditarily separable, not Baire. Does there exist a
topological space that is a CW-complex, is hereditarily separable, and is not a Baire space? -/
def Curated100Frontier11133 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-11134: Space: CW-complex, submetrizable, not Baire. Does there exist a topological space
that is a CW-complex, is submetrizable, and is not a Baire space? -/
def Curated100Frontier11134 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-11135: Space: extremally disconnected, hereditarily paracompact, not coherent. Does there
exist a topological space that is extremally disconnected, is hereditarily paracompact, and is
not coherent? -/
def Curated100Frontier11135 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-11136: Space: hereditarily paracompact, homogeneous, not coherent. Does there exist a
topological space that is hereditarily paracompact, is homogeneous, and is not coherent? -/
def Curated100Frontier11136 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-11137: Space: hereditarily paracompact, semiregular, not coherent. Does there exist a
topological space that is hereditarily paracompact, is semiregular, and is not coherent? -/
def Curated100Frontier11137 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-11138: Space: hereditarily paracompact, not coherent, not second category. Does there
exist a topological space that is hereditarily paracompact, is not coherent, and is not of
second category? -/
def Curated100Frontier11138 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-11139: Space: rigid, simply connected, not contractible. Does there exist a topological
space that is rigid, is simply connected, and is not contractible? -/
def Curated100Frontier11139 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(ContractibleSpace X)

/-- TBE-OP-11140: Space: scattered, simply connected, not contractible. Does there exist a
topological space that is scattered, is simply connected, and is not contractible? -/
def Curated100Frontier11140 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ScatteredSpace X ∧
    SimplyConnectedSpace X ∧
    ¬(ContractibleSpace X)

/-- TBE-OP-11141: Space: extremally disconnected, rigid, not countable chain condition. Does there
exist a topological space that is extremally disconnected, is rigid, and does not satisfy the
countable chain condition? -/
def Curated100Frontier11141 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-11142: Space: CW-complex, not countable dense homogeneous, not second category. Does
there exist a topological space that is a CW-complex, is not countable dense homogeneous, and is
not of second category? -/
def Curated100Frontier11142 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-11143: Space: fixed-point property, not countable dense homogeneous, not torsion-free
fundamental group. Does there exist a topological space that has the fixed-point property, is
not countable dense homogeneous, and does not have a torsion-free fundamental group? -/
def Curated100Frontier11143 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-11144: Space: radial, sequentially discrete, not countable dense homogeneous. Does there
exist a topological space that is radial, is sequentially discrete, and is not countable dense
homogeneous? -/
def Curated100Frontier11144 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-11145: Space: sequentially discrete, not countable dense homogeneous, not has a countable
dispersion set. Does there exist a topological space that is sequentially discrete, is not
countable dense homogeneous, and has no countable dispersion set? -/
def Curated100Frontier11145 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-11146: Space: extremally disconnected, submetrizable, not countable tightness. Does there
exist a topological space that is extremally disconnected, is submetrizable, and does not have
countable tightness? -/
def Curated100Frontier11146 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-11147: Space: fixed-point property, locally relatively compact, not countably
paracompact. Does there exist a topological space that has the fixed-point property, is locally
relatively compact, and is not countably paracompact? -/
def Curated100Frontier11147 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-11148: Space: fixed-point property, locally injectively path connected, not $d$-space.
Does there exist a topological space that has the fixed-point property, is locally injectively path
connected, and is not a $d$-space? -/
def Curated100Frontier11148 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-11149: Space: homogeneous, Noetherian, not extremally disconnected. Does there exist a
topological space that is homogeneous, is Noetherian, and is not extremally disconnected? -/
def Curated100Frontier11149 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(ExtremallyDisconnected X)

/-- TBE-OP-11150: Space: homogeneous, Urysohn, not functionally Hausdorff. Does there exist a
topological space that is homogeneous, is Urysohn, and is not functionally Hausdorff? -/
def Curated100Frontier11150 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-11151: Space: hereditarily paracompact, scattered, not has a countable dispersion set.
Does there exist a topological space that is hereditarily paracompact, is scattered, and has no
countable dispersion set? -/
def Curated100Frontier11151 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-11152: Space: zero-dimensional, not homogeneous, not second category. Does there exist a
topological space that is zero-dimensional, is not homogeneous, and is not of second category? -/
def Curated100Frontier11152 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.HomogeneousSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-11153: Space: rigid, scattered, not limit point compact. Does there exist a topological
space that is rigid, is scattered, and is not limit point compact? -/
def Curated100Frontier11153 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-11154: Space: Noetherian, rigid, not locally path connected. Does there exist a
topological space that is Noetherian, is rigid, and is not locally path connected? -/
def Curated100Frontier11154 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-11155: Space: rigid, scattered, not pseudocompact. Does there exist a topological space
that is rigid, is scattered, and is not pseudocompact? -/
def Curated100Frontier11155 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.ScatteredSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-! ### Follow-ups with arcs as embeddings -/

/-- TBE-OP-11163: Space: arc connected, has a countable dispersion set, not radial (with arcs). Does
there exist a topological space that is arc connected, has a countable dispersion set, and is not
radial, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11163 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-11164: Space: arc connected, has a countable dispersion set, not cardinality at most
$2^{\mathfrak{c}}$ (with arcs). Does there exist a topological space that is arc connected, has a
countable dispersion set, and does not have cardinality at most $2^{\mathfrak{c}}$, where arcs are
embeddings of [0, 1]? -/
def Curated100Frontier11164 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-11165: Space: arc connected, has a countable dispersion set, not weight at most
$\mathfrak{c}$ (with arcs). Does there exist a topological space that is arc connected, has a
countable dispersion set, and does not have weight at most $\mathfrak{c}$, where arcs are embeddings
of [0, 1]? -/
def Curated100Frontier11165 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11171: Space: contains a copy of $\beta\mathbb{N}$, extremally disconnected, locally arc
connected (with arcs). Does there exist a topological space that contains a copy of
$\beta\mathbb{N}$, is extremally disconnected, and is locally arc connected, where arcs are
embeddings of [0, 1]? -/
def Curated100Frontier11171 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    ExtremallyDisconnected X ∧
    TopologyByExample.LocallyArcConnectedSpace X

/-- TBE-OP-11176: Space: arc connected, core-compact, not weakly locally compact (with arcs). Does
there exist a topological space that is arc connected, is core-compact, and is not weakly locally
compact, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11176 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-11177: Space: core-compact, locally arc connected, not locally compact (with arcs). Does
there exist a topological space that is core-compact, is locally arc connected, and is not locally
compact, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11177 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-11178: Space: core-compact, locally arc connected, not weakly locally compact (with
arcs). Does there exist a topological space that is core-compact, is locally arc connected, and is
not weakly locally compact, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11178 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-11182: Space: has a countable dispersion set, locally arc connected, not $d$-space (with
arcs). Does there exist a topological space that has a countable dispersion set, is locally arc
connected, and is not a $d$-space, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11182 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.DSpace X)
/-- TBE-OP-11198: Space: arc connected, rigid, not semiregular (with arcs). Does there exist a
topological space that is arc connected, is rigid, and is not semiregular, where arcs are embeddings
of [0, 1]? -/
def Curated100Frontier11198 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-11199: Space: has a countable dispersion set, locally arc connected, not well-filtered
(with arcs). Does there exist a topological space that has a countable dispersion set, is locally
arc connected, and is not well-filtered, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11199 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)
/-- TBE-OP-11200: Space: arc connected, fixed-point property, not countably metacompact (with arcs).
Does there exist a topological space that is arc connected, has the fixed-point property, and is not
countably metacompact, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11200 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-11201: Space: arc connected, fixed-point property, not countably paracompact (with arcs).
Does there exist a topological space that is arc connected, has the fixed-point property, and is not
countably paracompact, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11201 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-11202: Space: fixed-point property, locally arc connected, not countably metacompact
(with arcs). Does there exist a topological space that has the fixed-point property, is locally arc
connected, and is not countably metacompact, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11202 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-11203: Space: fixed-point property, locally arc connected, not countably paracompact
(with arcs). Does there exist a topological space that has the fixed-point property, is locally arc
connected, and is not countably paracompact, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11203 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

end TopologyByExample.OpenProblems.FrontierMined

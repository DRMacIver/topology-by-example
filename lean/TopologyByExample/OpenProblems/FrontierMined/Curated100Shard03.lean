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
# Curated-100 size ≤ 3 frontier problems (shard 03)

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

/-- TBE-OP-7779: Space: homogeneous, sequentially compact, not separable. Does there exist a
topological space that is homogeneous, is sequentially compact, and is not separable? -/
def Curated100Frontier7779 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SeqCompactSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7780: Space: rigid, semiregular, not countable tightness. Does there exist a topological
space that is rigid, is semiregular, and does not have countable tightness? -/
def Curated100Frontier7780 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7781: Space: rigid, sequentially discrete, not locally relatively compact. Does there
exist a topological space that is rigid, is sequentially discrete, and is not locally relatively
compact? -/
def Curated100Frontier7781 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-7782: Space: admits a topological group structure, sequential, not hereditarily
paracompact. Does there exist a topological space that admits a topological group structure, is
sequential, and is not hereditarily paracompact? -/
def Curated100Frontier7782 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SequentialSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7783: Space: rigid, unique sequential limits, not well-filtered. Does there exist a
topological space that is rigid, has unique sequential limits, and is not well-filtered? -/
def Curated100Frontier7783 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-7784: Space: rigid, sequentially discrete, not biconnected. Does there exist a
topological space that is rigid, is sequentially discrete, and is not biconnected? -/
def Curated100Frontier7784 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.BiconnectedSpace X)

/-- TBE-OP-7785: Space: locally compact, rigid, not coherent. Does there exist a topological space
that is locally compact, is rigid, and is not coherent? -/
def Curated100Frontier7785 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7786: Space: cardinality equal to $\mathfrak{c}$, dyadic, not sequentially compact. Does
there exist a topological space that has cardinality equal to $\mathfrak{c}$, is dyadic, and is
not sequentially compact? -/
def Curated100Frontier7786 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.DyadicSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-7787: Space: countable dense homogeneous, second countable, not countably metacompact.
Does there exist a topological space that is countable dense homogeneous, is second countable,
and is not countably metacompact? -/
def Curated100Frontier7787 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7788: Space: KC, rigid, not sober. Does there exist a topological space that is KC, is
rigid, and is not sober? -/
def Curated100Frontier7788 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-7789: Space: fixed-point property, metrizable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has the fixed-point property, is
metrizable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7789 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7790: Space: admits a topological group structure, totally disconnected, not realcompact.
Does there exist a topological space that admits a topological group structure, is totally
disconnected, and is not realcompact? -/
def Curated100Frontier7790 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7791: Space: rigid, totally path disconnected, not well-filtered. Does there exist a
topological space that is rigid, is totally path disconnected, and is not well-filtered? -/
def Curated100Frontier7791 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-7792: Space: rigid, totally path disconnected, not submetrizable. Does there exist a
topological space that is rigid, is totally path disconnected, and is not submetrizable? -/
def Curated100Frontier7792 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-7793: Space: rigid, not Baire, not second countable. Does there exist a topological space
that is rigid, is not a Baire space, and is not second countable? -/
def Curated100Frontier7793 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7794: Space: rigid, not core-compact, not countable tightness. Does there exist a
topological space that is rigid, is not core-compact, and does not have countable tightness? -/
def Curated100Frontier7794 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X) ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7795: Space: rigid, submetrizable, not countably paracompact. Does there exist a
topological space that is rigid, is submetrizable, and is not countably paracompact? -/
def Curated100Frontier7795 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7796: Space: locally arc connected, not countably paracompact, not has a nontrivial
convergent sequence. Does there exist a topological space that is locally arc connected, is not
countably paracompact, and has no nontrivial convergent sequence? -/
def Curated100Frontier7796 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-7797: Space: hereditarily separable, unique sequential limits, not hereditarily Lindelöf.
Does there exist a topological space that is hereditarily separable, has unique sequential
limits, and is not hereditarily Lindelöf? -/
def Curated100Frontier7797 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7798: Space: rigid, submetrizable, not metacompact. Does there exist a topological space
that is rigid, is submetrizable, and is not metacompact? -/
def Curated100Frontier7798 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7799: Space: biconnected, not fixed-point property, not fully T₄. Does there exist a
topological space that is biconnected, does not have the fixed-point property, and is not fully
T₄? -/
def Curated100Frontier7799 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-7800: Space: fixed-point property, not metrizable, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, is not metrizable, and
does not have a torsion-free fundamental group? -/
def Curated100Frontier7800 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologicalSpace.MetrizableSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-7801: Space: fixed-point property, not aspherical, not metrizable. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not metrizable? -/
def Curated100Frontier7801 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-7802: Space: completely regular, not Baire, not has a nontrivial convergent sequence.
Does there exist a topological space that is completely regular, is not a Baire space, and has
no nontrivial convergent sequence? -/
def Curated100Frontier7802 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-7803: Space: locally arc connected, not has a nontrivial convergent sequence, not
metacompact. Does there exist a topological space that is locally arc connected, has no
nontrivial convergent sequence, and is not metacompact? -/
def Curated100Frontier7803 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7804: Space: admits a topological group structure, Fréchet–Urysohn, not countably
metacompact. Does there exist a topological space that admits a topological group structure, is
Fréchet–Urysohn, and is not countably metacompact? -/
def Curated100Frontier7804 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FrechetUrysohnSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7805: Space: admits a topological group structure, first countable, not countably
paracompact. Does there exist a topological space that admits a topological group structure, is
first countable, and is not countably paracompact? -/
def Curated100Frontier7805 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FirstCountableTopology X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7806: Space: has a dispersion point, Noetherian, not weight at most $\mathfrak{c}$. Does
there exist a topological space that has a dispersion point, is Noetherian, and does not have
weight at most $\mathfrak{c}$? -/
def Curated100Frontier7806 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7807: Space: has a dispersion point, rigid, not strongly connected. Does there exist a
topological space that has a dispersion point, is rigid, and is not strongly connected? -/
def Curated100Frontier7807 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-7808: Space: has a dispersion point, not Baire, not fixed-point property. Does there
exist a topological space that has a dispersion point, is not a Baire space, and does not have
the fixed-point property? -/
def Curated100Frontier7808 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7809: Space: fixed-point property, rigid, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that has the fixed-point property, is rigid, and does not
have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7809 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7810: Space: rigid, not countable tightness, not locally connected. Does there exist a
topological space that is rigid, does not have countable tightness, and is not locally
connected? -/
def Curated100Frontier7810 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-7811: Space: admits a topological group structure, countable tightness, not fully T₄.
Does there exist a topological space that admits a topological group structure, has countable
tightness, and is not fully T₄? -/
def Curated100Frontier7811 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.CountablyTightSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-7812: Space: has a countable dispersion set, rigid, not hereditarily Lindelöf. Does there
exist a topological space that has a countable dispersion set, is rigid, and is not hereditarily
Lindelöf? -/
def Curated100Frontier7812 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7813: Space: locally arc connected, not completely normal, not has a nontrivial
convergent sequence. Does there exist a topological space that is locally arc connected, is not
completely normal, and has no nontrivial convergent sequence? -/
def Curated100Frontier7813 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(CompletelyNormalSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-7814: Space: locally compact, realcompact, not countably metacompact. Does there exist a
topological space that is locally compact, is realcompact, and is not countably metacompact? -/
def Curated100Frontier7814 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7815: Space: admits a topological group structure, locally compact, not countably
metacompact. Does there exist a topological space that admits a topological group structure, is
locally compact, and is not countably metacompact? -/
def Curated100Frontier7815 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    LocallyCompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7816: Space: locally arc connected, not has a nontrivial convergent sequence, not locally
compact. Does there exist a topological space that is locally arc connected, has no nontrivial
convergent sequence, and is not locally compact? -/
def Curated100Frontier7816 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-7817: Space: hereditarily separable, KC, not hereditarily Lindelöf. Does there exist a
topological space that is hereditarily separable, is KC, and is not hereditarily Lindelöf? -/
def Curated100Frontier7817 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7818: Space: contractible, linearly orderable, not second countable. Does there exist a
topological space that is contractible, is linearly orderable, and is not second countable? -/
def Curated100Frontier7818 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7819: Space: fixed-point property, sequentially discrete, not hyperconnected. Does there
exist a topological space that has the fixed-point property, is sequentially discrete, and is
not hyperconnected? -/
def Curated100Frontier7819 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(PreirreducibleSpace X)

/-- TBE-OP-7820: Space: has a countable dispersion set, rigid, not hereditarily separable. Does
there exist a topological space that has a countable dispersion set, is rigid, and is not
hereditarily separable? -/
def Curated100Frontier7820 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7821: Space: hereditarily separable, sequentially discrete, not well-filtered. Does there
exist a topological space that is hereditarily separable, is sequentially discrete, and is not
well-filtered? -/
def Curated100Frontier7821 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-7822: Space: biconnected, rigid, not P-space. Does there exist a topological space that
is biconnected, is rigid, and is not a P-space? -/
def Curated100Frontier7822 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-7823: Space: locally arc connected, radial, not sequential. Does there exist a
topological space that is locally arc connected, is radial, and is not sequential? -/
def Curated100Frontier7823 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RadialSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-7824: Space: ultraconnected, not countable, not has a nontrivial convergent sequence.
Does there exist a topological space that is ultraconnected, is not countable, and has no
nontrivial convergent sequence? -/
def Curated100Frontier7824 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(Countable X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-7825: Space: biconnected, rigid, not locally compact. Does there exist a topological
space that is biconnected, is rigid, and is not locally compact? -/
def Curated100Frontier7825 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-7826: Space: cardinality less than $\mathfrak{c}$, sequentially discrete, not
well-filtered. Does there exist a topological space that has cardinality less than
$\mathfrak{c}$, is sequentially discrete, and is not well-filtered? -/
def Curated100Frontier7826 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-7827: Space: admits a topological group structure, extremally disconnected, not locally
connected. Does there exist a topological space that admits a topological group structure, is
extremally disconnected, and is not locally connected? -/
def Curated100Frontier7827 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ExtremallyDisconnected X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-7828: Space: biconnected, contains a copy of $\beta\mathbb{N}$, rigid. Does there exist a
topological space that is biconnected, contains a copy of $\beta\mathbb{N}$, and is rigid? -/
def Curated100Frontier7828 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-7829: Space: contains a copy of $\beta\mathbb{N}$, $d$-space, rigid. Does there exist a
topological space that contains a copy of $\beta\mathbb{N}$, is a $d$-space, and is rigid? -/
def Curated100Frontier7829 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.DSpace X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-7830: Space: Corson compact, homogeneous, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is Corson compact, is homogeneous, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier7830 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7831: Space: countable dense homogeneous, hereditarily separable, not submetrizable. Does
there exist a topological space that is countable dense homogeneous, is hereditarily separable,
and is not submetrizable? -/
def Curated100Frontier7831 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-7832: Space: pseudocompact, submetrizable, not Fréchet–Urysohn. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not Fréchet–Urysohn? -/
def Curated100Frontier7832 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-7833: Space: biconnected, rigid, not core-compact. Does there exist a topological space
that is biconnected, is rigid, and is not core-compact? -/
def Curated100Frontier7833 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-7834: Space: completely regular, hereditarily separable, not countably metacompact. Does
there exist a topological space that is completely regular, is hereditarily separable, and is
not countably metacompact? -/
def Curated100Frontier7834 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7835: Space: fully normal, hereditarily separable, not perfectly normal. Does there exist
a topological space that is fully normal, is hereditarily separable, and is not perfectly
normal? -/
def Curated100Frontier7835 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7836: Space: has a dispersion point, rigid, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that has a dispersion point, is rigid, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7836 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7837: Space: pseudocompact, submetrizable, not first countable. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not first countable? -/
def Curated100Frontier7837 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-7838: Space: rigid, not Fréchet–Urysohn, not separable. Does there exist a topological
space that is rigid, is not Fréchet–Urysohn, and is not separable? -/
def Curated100Frontier7838 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7839: Space: Corson compact, homogeneous, not countable chain condition. Does there exist
a topological space that is Corson compact, is homogeneous, and does not satisfy the countable
chain condition? -/
def Curated100Frontier7839 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7840: Space: has a dispersion point, rigid, not P-space. Does there exist a topological
space that has a dispersion point, is rigid, and is not a P-space? -/
def Curated100Frontier7840 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-7841: Space: biconnected, not fixed-point property, not separable. Does there exist a
topological space that is biconnected, does not have the fixed-point property, and is not
separable? -/
def Curated100Frontier7841 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7842: Space: countable, locally relatively compact, not metacompact. Does there exist a
topological space that is countable, is locally relatively compact, and is not metacompact? -/
def Curated100Frontier7842 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7843: Space: has a dispersion point, rigid, not path connected. Does there exist a
topological space that has a dispersion point, is rigid, and is not path connected? -/
def Curated100Frontier7843 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-7844: Space: locally relatively compact, second countable, not metacompact. Does there
exist a topological space that is locally relatively compact, is second countable, and is not
metacompact? -/
def Curated100Frontier7844 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    SecondCountableTopology X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7845: Space: countable dense homogeneous, second countable, not fully T₄. Does there
exist a topological space that is countable dense homogeneous, is second countable, and is not
fully T₄? -/
def Curated100Frontier7845 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-7846: Space: countable dense homogeneous, second countable, not hereditarily paracompact.
Does there exist a topological space that is countable dense homogeneous, is second countable,
and is not hereditarily paracompact? -/
def Curated100Frontier7846 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7847: Space: hereditarily separable, zero-dimensional, not Lindelöf. Does there exist a
topological space that is hereditarily separable, is zero-dimensional, and is not Lindelöf? -/
def Curated100Frontier7847 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7848: Space: separable, T₁, not cardinality at most $2^{\mathfrak{c}}$. Does there exist
a topological space that is separable, is T₁, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier7848 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.SeparableSpace X ∧
    T1Space X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7849: Space: biconnected, rigid, not σ-compact. Does there exist a topological space that
is biconnected, is rigid, and is not σ-compact? -/
def Curated100Frontier7849 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-7850: Space: biconnected, not fixed-point property, not metacompact. Does there exist a
topological space that is biconnected, does not have the fixed-point property, and is not
metacompact? -/
def Curated100Frontier7850 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7851: Space: biconnected, not fixed-point property, not radial. Does there exist a
topological space that is biconnected, does not have the fixed-point property, and is not
radial? -/
def Curated100Frontier7851 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-7852: Space: compact, perfectly normal, not hereditarily separable. Does there exist a
topological space that is compact, is perfectly normal, and is not hereditarily separable? -/
def Curated100Frontier7852 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7853: Space: completely normal, sequentially discrete, not zero-dimensional. Does there
exist a topological space that is completely normal, is sequentially discrete, and is not
zero-dimensional? -/
def Curated100Frontier7853 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-7854: Space: rigid, not has a nontrivial convergent sequence, not locally compact. Does
there exist a topological space that is rigid, has no nontrivial convergent sequence, and is not
locally compact? -/
def Curated100Frontier7854 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-7855: Space: contains a copy of $\beta\mathbb{N}$, rigid, well-filtered. Does there exist
a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is well-filtered? -/
def Curated100Frontier7855 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WellFilteredSpace X

/-- TBE-OP-7856: Space: has a dispersion point, rigid, not radial. Does there exist a topological
space that has a dispersion point, is rigid, and is not radial? -/
def Curated100Frontier7856 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-7857: Space: rigid, not coherent, not strongly connected. Does there exist a topological
space that is rigid, is not coherent, and is not strongly connected? -/
def Curated100Frontier7857 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-7858: Space: biconnected, rigid, not limit point compact. Does there exist a topological
space that is biconnected, is rigid, and is not limit point compact? -/
def Curated100Frontier7858 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-7859: Space: contains a copy of $\beta\mathbb{N}$, rigid, not limit point compact. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not
limit point compact? -/
def Curated100Frontier7859 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-7860: Space: contains a copy of $\beta\mathbb{N}$, rigid, not pseudocompact. Does there
exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not
pseudocompact? -/
def Curated100Frontier7860 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-7861: Space: has a dispersion point, Noetherian, not anticompact. Does there exist a
topological space that has a dispersion point, is Noetherian, and is not anticompact? -/
def Curated100Frontier7861 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-7862: Space: sequentially discrete, not coherent, not contains a copy of
$\beta\mathbb{N}$. Does there exist a topological space that is sequentially discrete, is not
coherent, and does not contain a copy of $\beta\mathbb{N}$? -/
def Curated100Frontier7862 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.ContainsBetaNat X)

/-- TBE-OP-7863: Space: rigid, not coherent, not path connected. Does there exist a topological
space that is rigid, is not coherent, and is not path connected? -/
def Curated100Frontier7863 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-7864: Space: biconnected, rigid, not weakly locally compact. Does there exist a
topological space that is biconnected, is rigid, and is not weakly locally compact? -/
def Curated100Frontier7864 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-7865: Space: biconnected, not countable chain condition, not fixed-point property. Does
there exist a topological space that is biconnected, does not satisfy the countable chain
condition, and does not have the fixed-point property? -/
def Curated100Frontier7865 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7866: Space: biconnected, not countably metacompact, not fixed-point property. Does there
exist a topological space that is biconnected, is not countably metacompact, and does not have
the fixed-point property? -/
def Curated100Frontier7866 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7867: Space: rigid, not coherent, not connected. Does there exist a topological space
that is rigid, is not coherent, and is not connected? -/
def Curated100Frontier7867 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(PreconnectedSpace X)

/-- TBE-OP-7868: Space: has a dispersion point, submetrizable, not countable chain condition. Does
there exist a topological space that has a dispersion point, is submetrizable, and does not
satisfy the countable chain condition? -/
def Curated100Frontier7868 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7869: Space: rigid, T₁, not KC. Does there exist a topological space that is rigid, is
T₁, and is not KC? -/
def Curated100Frontier7869 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-7870: Space: admits a topological group structure, countably compact, not locally
compact. Does there exist a topological space that admits a topological group structure, is
countably compact, and is not locally compact? -/
def Curated100Frontier7870 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    CountablyCompactSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-7871: Space: contains a copy of $\beta\mathbb{N}$, rigid, sober. Does there exist a
topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is sober? -/
def Curated100Frontier7871 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SoberSpace X

/-- TBE-OP-7872: Space: contains a copy of $\beta\mathbb{N}$, rigid, not countably compact. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not
countably compact? -/
def Curated100Frontier7872 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-7873: Space: Lindelöf, totally disconnected, not metacompact. Does there exist a
topological space that is Lindelöf, is totally disconnected, and is not metacompact? -/
def Curated100Frontier7873 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LindelofSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7874: Space: linearly orderable, rigid, not has a σ-locally finite base. Does there exist
a topological space that is linearly orderable, is rigid, and has no σ-locally finite base? -/
def Curated100Frontier7874 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-7875: Space: scattered, sequentially discrete, not coherent. Does there exist a
topological space that is scattered, is sequentially discrete, and is not coherent? -/
def Curated100Frontier7875 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ScatteredSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7876: Space: sequentially discrete, not contains a copy of $\beta\mathbb{N}$, not
well-filtered. Does there exist a topological space that is sequentially discrete, does not
contain a copy of $\beta\mathbb{N}$, and is not well-filtered? -/
def Curated100Frontier7876 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-7877: Space: hereditarily separable, realcompact, not hereditarily Lindelöf. Does there
exist a topological space that is hereditarily separable, is realcompact, and is not
hereditarily Lindelöf? -/
def Curated100Frontier7877 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7878: Space: anticompact, completely regular, not zero-dimensional. Does there exist a
topological space that is anticompact, is completely regular, and is not zero-dimensional? -/
def Curated100Frontier7878 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    CompletelyRegularSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-7879: Space: completely normal, sequentially discrete, not totally separated. Does there
exist a topological space that is completely normal, is sequentially discrete, and is not
totally separated? -/
def Curated100Frontier7879 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-7880: Space: countable dense homogeneous, separable, not unique sequential limits. Does
there exist a topological space that is countable dense homogeneous, is separable, and does not
have unique sequential limits? -/
def Curated100Frontier7880 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.UniqueSequentialLimitsSpace X)

/-- TBE-OP-7881: Space: fixed-point property, ultraconnected, not fully T₄. Does there exist a
topological space that has the fixed-point property, is ultraconnected, and is not fully T₄? -/
def Curated100Frontier7881 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-7882: Space: functionally Hausdorff, hereditarily separable, not Lindelöf. Does there
exist a topological space that is functionally Hausdorff, is hereditarily separable, and is not
Lindelöf? -/
def Curated100Frontier7882 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7883: Space: linearly orderable, rigid, not completely metrizable. Does there exist a
topological space that is linearly orderable, is rigid, and is not completely metrizable? -/
def Curated100Frontier7883 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.IsCompletelyMetrizableSpace X)

/-- TBE-OP-7884: Space: has a dispersion point, has a nontrivial convergent sequence, not
fixed-point property. Does there exist a topological space that has a dispersion point, has a
nontrivial convergent sequence, and does not have the fixed-point property? -/
def Curated100Frontier7884 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.HasNontrivialConvergentSequence X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7885: Space: hereditarily separable, realcompact, not hereditarily paracompact. Does
there exist a topological space that is hereditarily separable, is realcompact, and is not
hereditarily paracompact? -/
def Curated100Frontier7885 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7886: Space: anticompact, ultraconnected, not cardinality less than $\mathfrak{c}$. Does
there exist a topological space that is anticompact, is ultraconnected, and does not have
cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier7886 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-7887: Space: countable, locally relatively compact, not paracompact. Does there exist a
topological space that is countable, is locally relatively compact, and is not paracompact? -/
def Curated100Frontier7887 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-7888: Space: linearly orderable, rigid, not σ-locally compact. Does there exist a
topological space that is linearly orderable, is rigid, and is not σ-locally compact? -/
def Curated100Frontier7888 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-7889: Space: locally relatively compact, second countable, not paracompact. Does there
exist a topological space that is locally relatively compact, is second countable, and is not
paracompact? -/
def Curated100Frontier7889 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    SecondCountableTopology X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-7890: Space: fully T₄, perfectly normal, not countable tightness. Does there exist a
topological space that is fully T₄, is perfectly normal, and does not have countable tightness? -/
def Curated100Frontier7890 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7891: Space: Lindelöf, locally relatively compact, not metacompact. Does there exist a
topological space that is Lindelöf, is locally relatively compact, and is not metacompact? -/
def Curated100Frontier7891 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LindelofSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7892: Space: Lindelöf, perfectly normal, not countable tightness. Does there exist a
topological space that is Lindelöf, is perfectly normal, and does not have countable tightness? -/
def Curated100Frontier7892 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LindelofSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7893: Space: fully T₄, pseudocompact, not σ-locally compact. Does there exist a
topological space that is fully T₄, is pseudocompact, and is not σ-locally compact? -/
def Curated100Frontier7893 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    TopologyByExample.PseudocompactSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-7894: Space: admits a topological group structure, radial, not hereditarily paracompact.
Does there exist a topological space that admits a topological group structure, is radial, and
is not hereditarily paracompact? -/
def Curated100Frontier7894 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.RadialSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7895: Space: countable dense homogeneous, second countable, not coherent. Does there
exist a topological space that is countable dense homogeneous, is second countable, and is not
coherent? -/
def Curated100Frontier7895 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7896: Space: not coherent, not has a nontrivial convergent sequence, not second category.
Does there exist a topological space that is not coherent, has no nontrivial convergent
sequence, and is not of second category? -/
def Curated100Frontier7896 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-7897: Space: rigid, semiregular, not completely normal. Does there exist a topological
space that is rigid, is semiregular, and is not completely normal? -/
def Curated100Frontier7897 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7898: Space: admits a topological group structure, hereditarily separable, not normal.
Does there exist a topological space that admits a topological group structure, is hereditarily
separable, and is not normal? -/
def Curated100Frontier7898 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7899: Space: biconnected, rigid, not sober. Does there exist a topological space that is
biconnected, is rigid, and is not sober? -/
def Curated100Frontier7899 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-7900: Space: biconnected, submetrizable, not metrizable. Does there exist a topological
space that is biconnected, is submetrizable, and is not metrizable? -/
def Curated100Frontier7900 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-7901: Space: completely normal, rigid, not countable chain condition. Does there exist a
topological space that is completely normal, is rigid, and does not satisfy the countable chain
condition? -/
def Curated100Frontier7901 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7902: Space: completely normal, sequentially discrete, not realcompact. Does there exist
a topological space that is completely normal, is sequentially discrete, and is not realcompact? -/
def Curated100Frontier7902 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7903: Space: has a dispersion point, rigid, not second category. Does there exist a
topological space that has a dispersion point, is rigid, and is not of second category? -/
def Curated100Frontier7903 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-7904: Space: has a dispersion point, rigid, not pseudocompact. Does there exist a
topological space that has a dispersion point, is rigid, and is not pseudocompact? -/
def Curated100Frontier7904 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-7905: Space: hereditarily Lindelöf, well-filtered, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is hereditarily Lindelöf, is well-filtered, and does
not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7905 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.WellFilteredSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7906: Space: rigid, sequentially discrete, not connected. Does there exist a topological
space that is rigid, is sequentially discrete, and is not connected? -/
def Curated100Frontier7906 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(PreconnectedSpace X)

/-- TBE-OP-7907: Space: rigid, sequentially discrete, not core-compact. Does there exist a
topological space that is rigid, is sequentially discrete, and is not core-compact? -/
def Curated100Frontier7907 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-7908: Space: pseudocompact, submetrizable, not Corson compact. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not Corson compact? -/
def Curated100Frontier7908 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CorsonCompactSpace X)

/-- TBE-OP-7909: Space: has a dispersion point, sequentially discrete, not countable dense
homogeneous. Does there exist a topological space that has a dispersion point, is sequentially
discrete, and is not countable dense homogeneous? -/
def Curated100Frontier7909 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-7910: Space: pseudocompact, submetrizable, not dyadic. Does there exist a topological
space that is pseudocompact, is submetrizable, and is not dyadic? -/
def Curated100Frontier7910 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.DyadicSpace X)

/-- TBE-OP-7911: Space: hereditarily separable, T₁, not hereditarily Lindelöf. Does there exist a
topological space that is hereditarily separable, is T₁, and is not hereditarily Lindelöf? -/
def Curated100Frontier7911 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    T1Space X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7912: Space: rigid, sequentially discrete, not locally connected. Does there exist a
topological space that is rigid, is sequentially discrete, and is not locally connected? -/
def Curated100Frontier7912 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-7913: Space: has a dispersion point, sequentially discrete, not rigid. Does there exist a
topological space that has a dispersion point, is sequentially discrete, and is not rigid? -/
def Curated100Frontier7913 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.RigidSpace X)

/-- TBE-OP-7914: Space: rigid, not countable tightness, not locally compact. Does there exist a
topological space that is rigid, does not have countable tightness, and is not locally compact? -/
def Curated100Frontier7914 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-7915: Space: admits a topological group structure, Fréchet–Urysohn, not has a σ-locally
finite base. Does there exist a topological space that admits a topological group structure, is
Fréchet–Urysohn, and has no σ-locally finite base? -/
def Curated100Frontier7915 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FrechetUrysohnSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-7916: Space: extremally disconnected, submetrizable, not realcompact. Does there exist a
topological space that is extremally disconnected, is submetrizable, and is not realcompact? -/
def Curated100Frontier7916 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7917: Space: fixed-point property, linearly orderable, not second category. Does there
exist a topological space that has the fixed-point property, is linearly orderable, and is not
of second category? -/
def Curated100Frontier7917 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-7918: Space: linearly orderable, metacompact, not realcompact. Does there exist a
topological space that is linearly orderable, is metacompact, and is not realcompact? -/
def Curated100Frontier7918 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.MetacompactSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7919: Space: linearly orderable, rigid, not Baire. Does there exist a topological space
that is linearly orderable, is rigid, and is not a Baire space? -/
def Curated100Frontier7919 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-7920: Space: rigid, sequentially discrete, not countable dense homogeneous. Does there
exist a topological space that is rigid, is sequentially discrete, and is not countable dense
homogeneous? -/
def Curated100Frontier7920 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-7921: Space: rigid, not countable tightness, not locally path connected. Does there exist
a topological space that is rigid, does not have countable tightness, and is not locally path
connected? -/
def Curated100Frontier7921 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-7922: Space: rigid, sequentially discrete, not extremally disconnected. Does there exist
a topological space that is rigid, is sequentially discrete, and is not extremally disconnected? -/
def Curated100Frontier7922 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(ExtremallyDisconnected X)

/-- TBE-OP-7923: Space: core-compact, semiregular, not countably metacompact. Does there exist a
topological space that is core-compact, is semiregular, and is not countably metacompact? -/
def Curated100Frontier7923 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7924: Space: fixed-point property, not aspherical, not Corson compact. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not Corson
compact? -/
def Curated100Frontier7924 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.CorsonCompactSpace X)

/-- TBE-OP-7925: Space: fixed-point property, not Corson compact, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not Corson
compact, and does not have a torsion-free fundamental group? -/
def Curated100Frontier7925 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CorsonCompactSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-7926: Space: Noetherian, rigid, not countable tightness. Does there exist a topological
space that is Noetherian, is rigid, and does not have countable tightness? -/
def Curated100Frontier7926 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.NoetherianSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7927: Space: rigid, not has a nontrivial convergent sequence, not σ-locally compact. Does
there exist a topological space that is rigid, has no nontrivial convergent sequence, and is not
σ-locally compact? -/
def Curated100Frontier7927 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-7928: Space: contains a copy of $\beta\mathbb{N}$, locally arc connected, not has a
nontrivial convergent sequence. Does there exist a topological space that contains a copy of
$\beta\mathbb{N}$, is locally arc connected, and has no nontrivial convergent sequence? -/
def Curated100Frontier7928 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-7929: Space: fixed-point property, not aspherical, not completely metrizable. Does there
exist a topological space that has the fixed-point property, is not aspherical, and is not
completely metrizable? -/
def Curated100Frontier7929 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologicalSpace.IsCompletelyMetrizableSpace X)

/-- TBE-OP-7930: Space: regular, not Baire, not has a nontrivial convergent sequence. Does there
exist a topological space that is regular, is not a Baire space, and has no nontrivial
convergent sequence? -/
def Curated100Frontier7930 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-7931: Space: fixed-point property, not completely metrizable, not torsion-free
fundamental group. Does there exist a topological space that has the fixed-point property, is
not completely metrizable, and does not have a torsion-free fundamental group? -/
def Curated100Frontier7931 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-7932: Space: locally arc connected, not countably metacompact, not has a nontrivial
convergent sequence. Does there exist a topological space that is locally arc connected, is not
countably metacompact, and has no nontrivial convergent sequence? -/
def Curated100Frontier7932 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-7933: Space: rigid, totally path disconnected, not unique sequential limits. Does there
exist a topological space that is rigid, is totally path disconnected, and does not have unique
sequential limits? -/
def Curated100Frontier7933 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.UniqueSequentialLimitsSpace X)

/-- TBE-OP-7934: Space: locally arc connected, not $d$-space, not has a nontrivial convergent
sequence. Does there exist a topological space that is locally arc connected, is not a
$d$-space, and has no nontrivial convergent sequence? -/
def Curated100Frontier7934 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.DSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-7935: Space: rigid, totally path disconnected, not hereditarily Lindelöf. Does there
exist a topological space that is rigid, is totally path disconnected, and is not hereditarily
Lindelöf? -/
def Curated100Frontier7935 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7936: Space: biconnected, contains a copy of $\beta\mathbb{N}$, T₁. Does there exist a
topological space that is biconnected, contains a copy of $\beta\mathbb{N}$, and is T₁? -/
def Curated100Frontier7936 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    T1Space X

/-- TBE-OP-7937: Space: has a dispersion point, submetrizable, not second countable. Does there
exist a topological space that has a dispersion point, is submetrizable, and is not second
countable? -/
def Curated100Frontier7937 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7938: Space: locally arc connected, not countable tightness, not has a nontrivial
convergent sequence. Does there exist a topological space that is locally arc connected, does
not have countable tightness, and has no nontrivial convergent sequence? -/
def Curated100Frontier7938 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-7939: Space: hereditarily separable, zero-dimensional, not countably paracompact. Does
there exist a topological space that is hereditarily separable, is zero-dimensional, and is not
countably paracompact? -/
def Curated100Frontier7939 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7940: Space: rigid, not first countable, not separable. Does there exist a topological
space that is rigid, is not first countable, and is not separable? -/
def Curated100Frontier7940 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7941: Space: locally arc connected, not has a nontrivial convergent sequence, not locally
relatively compact. Does there exist a topological space that is locally arc connected, has no
nontrivial convergent sequence, and is not locally relatively compact? -/
def Curated100Frontier7941 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-7942: Space: locally arc connected, not has a nontrivial convergent sequence, not
P-space. Does there exist a topological space that is locally arc connected, has no nontrivial
convergent sequence, and is not a P-space? -/
def Curated100Frontier7942 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-7943: Space: locally arc connected, not has a nontrivial convergent sequence, not radial.
Does there exist a topological space that is locally arc connected, has no nontrivial convergent
sequence, and is not radial? -/
def Curated100Frontier7943 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-7944: Space: anticompact, rigid, not σ-locally compact. Does there exist a topological
space that is anticompact, is rigid, and is not σ-locally compact? -/
def Curated100Frontier7944 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-7945: Space: completely metrizable, fixed-point property, not weight at most
$\mathfrak{c}$. Does there exist a topological space that is completely metrizable, has the
fixed-point property, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7945 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7946: Space: countable tightness, rigid, not first countable. Does there exist a
topological space that has countable tightness, is rigid, and is not first countable? -/
def Curated100Frontier7946 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-7947: Space: fully normal, hereditarily Lindelöf, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is fully normal, is hereditarily
Lindelöf, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7947 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    HereditarilyLindelofSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7948: Space: $d$-space, rigid, not Baire. Does there exist a topological space that is a
$d$-space, is rigid, and is not a Baire space? -/
def Curated100Frontier7948 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-7949: Space: rigid, not hereditarily paracompact, not separable. Does there exist a
topological space that is rigid, is not hereditarily paracompact, and is not separable? -/
def Curated100Frontier7949 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7950: Space: radial, sequentially discrete, not P-space. Does there exist a topological
space that is radial, is sequentially discrete, and is not a P-space? -/
def Curated100Frontier7950 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-7951: Space: countably compact, homogeneous, not core-compact. Does there exist a
topological space that is countably compact, is homogeneous, and is not core-compact? -/
def Curated100Frontier7951 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-7952: Space: contains a copy of $\beta\mathbb{N}$, fixed-point property, rigid. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, has the fixed-point
property, and is rigid? -/
def Curated100Frontier7952 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-7953: Space: pseudocompact, submetrizable, not radial. Does there exist a topological
space that is pseudocompact, is submetrizable, and is not radial? -/
def Curated100Frontier7953 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-7954: Space: pseudocompact, submetrizable, not sequential. Does there exist a topological
space that is pseudocompact, is submetrizable, and is not sequential? -/
def Curated100Frontier7954 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-7955: Space: fixed-point property, linearly orderable, not Baire. Does there exist a
topological space that has the fixed-point property, is linearly orderable, and is not a Baire
space? -/
def Curated100Frontier7955 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(BaireSpace X)

/-- TBE-OP-7956: Space: Corson compact, homogeneous, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is Corson compact, is homogeneous, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7956 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7957: Space: countable dense homogeneous, hereditarily separable, not coherent. Does
there exist a topological space that is countable dense homogeneous, is hereditarily separable,
and is not coherent? -/
def Curated100Frontier7957 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7958: Space: hereditarily separable, not countable, not has a nontrivial convergent
sequence. Does there exist a topological space that is hereditarily separable, is not countable,
and has no nontrivial convergent sequence? -/
def Curated100Frontier7958 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(Countable X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-7959: Space: countable, P-space, not Fréchet–Urysohn. Does there exist a topological
space that is countable, is a P-space, and is not Fréchet–Urysohn? -/
def Curated100Frontier7959 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.PSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-7960: Space: countably compact, homogeneous, not weakly locally compact. Does there exist
a topological space that is countably compact, is homogeneous, and is not weakly locally
compact? -/
def Curated100Frontier7960 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-7961: Space: rigid, not coherent, not extremally disconnected. Does there exist a
topological space that is rigid, is not coherent, and is not extremally disconnected? -/
def Curated100Frontier7961 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(ExtremallyDisconnected X)

/-- TBE-OP-7962: Space: rigid, not contains a copy of $\beta\mathbb{N}$, not radial. Does there
exist a topological space that is rigid, does not contain a copy of $\beta\mathbb{N}$, and is
not radial? -/
def Curated100Frontier7962 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-7963: Space: biconnected, rigid, not cardinality less than $\mathfrak{c}$. Does there
exist a topological space that is biconnected, is rigid, and does not have cardinality less than
$\mathfrak{c}$? -/
def Curated100Frontier7963 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-7964: Space: CW-complex, rigid, not path connected. Does there exist a topological space
that is a CW-complex, is rigid, and is not path connected? -/
def Curated100Frontier7964 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-7965: Space: perfectly normal, rigid, not has a σ-locally finite base. Does there exist a
topological space that is perfectly normal, is rigid, and has no σ-locally finite base? -/
def Curated100Frontier7965 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-7966: Space: admits a topological group structure, Fréchet–Urysohn, not countably
paracompact. Does there exist a topological space that admits a topological group structure, is
Fréchet–Urysohn, and is not countably paracompact? -/
def Curated100Frontier7966 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FrechetUrysohnSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7967: Space: biconnected, contains a copy of $\beta\mathbb{N}$, unique sequential limits.
Does there exist a topological space that is biconnected, contains a copy of $\beta\mathbb{N}$,
and has unique sequential limits? -/
def Curated100Frontier7967 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X

/-- TBE-OP-7968: Space: cardinality less than $\mathfrak{c}$, P-space, not first countable. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is a P-space, and
is not first countable? -/
def Curated100Frontier7968 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.PSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-7969: Space: completely regular, sequentially discrete, not Baire. Does there exist a
topological space that is completely regular, is sequentially discrete, and is not a Baire
space? -/
def Curated100Frontier7969 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-7970: Space: hereditarily separable, sequentially discrete, not coherent. Does there
exist a topological space that is hereditarily separable, is sequentially discrete, and is not
coherent? -/
def Curated100Frontier7970 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7971: Space: rigid, not coherent, not ultraconnected. Does there exist a topological
space that is rigid, is not coherent, and is not ultraconnected? -/
def Curated100Frontier7971 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.UltraconnectedSpace X)

/-- TBE-OP-7972: Space: hereditarily separable, P-space, not first countable. Does there exist a
topological space that is hereditarily separable, is a P-space, and is not first countable? -/
def Curated100Frontier7972 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-7973: Space: admits a topological group structure, pseudocompact, not weakly locally
compact. Does there exist a topological space that admits a topological group structure, is
pseudocompact, and is not weakly locally compact? -/
def Curated100Frontier7973 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-7974: Space: admits a topological group structure, radial, not fully T₄. Does there exist
a topological space that admits a topological group structure, is radial, and is not fully T₄? -/
def Curated100Frontier7974 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.RadialSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-7975: Space: admits a topological group structure, sequentially compact, not hereditarily
separable. Does there exist a topological space that admits a topological group structure, is
sequentially compact, and is not hereditarily separable? -/
def Curated100Frontier7975 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SeqCompactSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7976: Space: completely regular, contains a copy of $\beta\mathbb{N}$, has a dispersion
point. Does there exist a topological space that is completely regular, contains a copy of
$\beta\mathbb{N}$, and has a dispersion point? -/
def Curated100Frontier7976 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasDispersionPoint X

/-- TBE-OP-7977: Space: countable dense homogeneous, separable, not has a σ-locally finite base.
Does there exist a topological space that is countable dense homogeneous, is separable, and has
no σ-locally finite base? -/
def Curated100Frontier7977 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-7978: Space: fixed-point property, metrizable, not weight at most $\mathfrak{c}$. Does
there exist a topological space that has the fixed-point property, is metrizable, and does not
have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7978 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7979: Space: hereditarily paracompact, sequentially discrete, not KC. Does there exist a
topological space that is hereditarily paracompact, is sequentially discrete, and is not KC? -/
def Curated100Frontier7979 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-7980: Space: rigid, well-filtered, not Baire. Does there exist a topological space that
is rigid, is well-filtered, and is not a Baire space? -/
def Curated100Frontier7980 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WellFilteredSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-7981: Space: pseudocompact, submetrizable, not completely regular. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not completely regular? -/
def Curated100Frontier7981 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-7982: Space: completely regular, hereditarily separable, not normal. Does there exist a
topological space that is completely regular, is hereditarily separable, and is not normal? -/
def Curated100Frontier7982 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7983: Space: has a dispersion point, submetrizable, not hereditarily separable. Does
there exist a topological space that has a dispersion point, is submetrizable, and is not
hereditarily separable? -/
def Curated100Frontier7983 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7984: Space: homogeneous, sequentially compact, not core-compact. Does there exist a
topological space that is homogeneous, is sequentially compact, and is not core-compact? -/
def Curated100Frontier7984 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SeqCompactSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-7985: Space: hereditarily separable, not has a nontrivial convergent sequence, not
well-filtered. Does there exist a topological space that is hereditarily separable, has no
nontrivial convergent sequence, and is not well-filtered? -/
def Curated100Frontier7985 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-7986: Space: biconnected, not fixed-point property, not weight at most $\mathfrak{c}$.
Does there exist a topological space that is biconnected, does not have the fixed-point
property, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7986 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7987: Space: biconnected, submetrizable, not fully normal. Does there exist a topological
space that is biconnected, is submetrizable, and is not fully normal? -/
def Curated100Frontier7987 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-7988: Space: completely regular, rigid, not realcompact. Does there exist a topological
space that is completely regular, is rigid, and is not realcompact? -/
def Curated100Frontier7988 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7989: Space: CW-complex, σ-locally compact, not has a σ-locally finite base. Does there
exist a topological space that is a CW-complex, is σ-locally compact, and has no σ-locally
finite base? -/
def Curated100Frontier7989 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-7990: Space: extremally disconnected, linearly orderable, not locally compact. Does there
exist a topological space that is extremally disconnected, is linearly orderable, and is not
locally compact? -/
def Curated100Frontier7990 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-7991: Space: fixed-point property, not perfectly normal, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not perfectly
normal, and does not have a torsion-free fundamental group? -/
def Curated100Frontier7991 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(PerfectlyNormalSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-7992: Space: has a dispersion point, submetrizable, not hereditarily Lindelöf. Does there
exist a topological space that has a dispersion point, is submetrizable, and is not hereditarily
Lindelöf? -/
def Curated100Frontier7992 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-7993: Space: rigid, totally path disconnected, not semiregular. Does there exist a
topological space that is rigid, is totally path disconnected, and is not semiregular? -/
def Curated100Frontier7993 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-7994: Space: fixed-point property, not aspherical, not perfectly normal. Does there exist
a topological space that has the fixed-point property, is not aspherical, and is not perfectly
normal? -/
def Curated100Frontier7994 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7995: Space: admits a topological group structure, sequentially compact, not separable.
Does there exist a topological space that admits a topological group structure, is sequentially
compact, and is not separable? -/
def Curated100Frontier7995 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SeqCompactSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7996: Space: cardinality equal to $\mathfrak{c}$, sequentially discrete, not
well-filtered. Does there exist a topological space that has cardinality equal to
$\mathfrak{c}$, is sequentially discrete, and is not well-filtered? -/
def Curated100Frontier7996 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-7997: Space: countable tightness, sequentially discrete, not well-filtered. Does there
exist a topological space that has countable tightness, is sequentially discrete, and is not
well-filtered? -/
def Curated100Frontier7997 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-7998: Space: extremally disconnected, linearly orderable, not hereditarily paracompact.
Does there exist a topological space that is extremally disconnected, is linearly orderable, and
is not hereditarily paracompact? -/
def Curated100Frontier7998 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7999: Space: has a dispersion point, submetrizable, not separable. Does there exist a
topological space that has a dispersion point, is submetrizable, and is not separable? -/
def Curated100Frontier7999 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8000: Space: pseudocompact, submetrizable, not has a σ-locally finite base. Does there
exist a topological space that is pseudocompact, is submetrizable, and has no σ-locally finite
base? -/
def Curated100Frontier8000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-8001: Space: pseudocompact, submetrizable, not hereditarily separable. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not hereditarily separable? -/
def Curated100Frontier8001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-8002: Space: admits a topological group structure, sequential, not fully T₄. Does there
exist a topological space that admits a topological group structure, is sequential, and is not
fully T₄? -/
def Curated100Frontier8002 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SequentialSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-8003: Space: anticompact, has a dispersion point, not countable chain condition. Does
there exist a topological space that is anticompact, has a dispersion point, and does not
satisfy the countable chain condition? -/
def Curated100Frontier8003 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8004: Space: has a dispersion point, metrizable, not second category. Does there exist a
topological space that has a dispersion point, is metrizable, and is not of second category? -/
def Curated100Frontier8004 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8005: Space: has a dispersion point, submetrizable, not Lindelöf. Does there exist a
topological space that has a dispersion point, is submetrizable, and is not Lindelöf? -/
def Curated100Frontier8005 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8006: Space: linearly orderable, rigid, not weakly locally compact. Does there exist a
topological space that is linearly orderable, is rigid, and is not weakly locally compact? -/
def Curated100Frontier8006 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-8007: Space: rigid, not separable, not sequential. Does there exist a topological space
that is rigid, is not separable, and is not sequential? -/
def Curated100Frontier8007 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8008: Space: has a dispersion point, rigid, not cardinality less than $\mathfrak{c}$.
Does there exist a topological space that has a dispersion point, is rigid, and does not have
cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier8008 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-8009: Space: hereditarily separable, not weight at most $\mathfrak{c}$. Does there exist
a topological space that is hereditarily separable and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier8009 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8010: Space: admits a topological group structure, first countable, not fully T₄. Does
there exist a topological space that admits a topological group structure, is first countable,
and is not fully T₄? -/
def Curated100Frontier8010 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FirstCountableTopology X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-8011: Space: anticompact, regular, not zero-dimensional. Does there exist a topological
space that is anticompact, is regular, and is not zero-dimensional? -/
def Curated100Frontier8011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    RegularSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-8012: Space: biconnected, not cardinality at most $2^{\mathfrak{c}}$, not fixed-point
property. Does there exist a topological space that is biconnected, does not have cardinality at
most $2^{\mathfrak{c}}$, and does not have the fixed-point property? -/
def Curated100Frontier8012 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-8013: Space: biconnected, not fixed-point property, not pseudocompact. Does there exist a
topological space that is biconnected, does not have the fixed-point property, and is not
pseudocompact? -/
def Curated100Frontier8013 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-8014: Space: countable, rigid, not second countable. Does there exist a topological space
that is countable, is rigid, and is not second countable? -/
def Curated100Frontier8014 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-8015: Space: contains a copy of $\beta\mathbb{N}$, rigid, not separable. Does there exist
a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not separable? -/
def Curated100Frontier8015 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8016: Space: fixed-point property, not KC, not torsion-free fundamental group. Does there
exist a topological space that has the fixed-point property, is not KC, and does not have a
torsion-free fundamental group? -/
def Curated100Frontier8016 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.KCSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8017: Space: functionally Hausdorff, rigid, not realcompact. Does there exist a
topological space that is functionally Hausdorff, is rigid, and is not realcompact? -/
def Curated100Frontier8017 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-8018: Space: linearly orderable, rigid, not σ-compact. Does there exist a topological
space that is linearly orderable, is rigid, and is not σ-compact? -/
def Curated100Frontier8018 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-8019: Space: rigid, unique sequential limits, not semiregular. Does there exist a
topological space that is rigid, has unique sequential limits, and is not semiregular? -/
def Curated100Frontier8019 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-8020: Space: fixed-point property, not aspherical, not KC. Does there exist a topological
space that has the fixed-point property, is not aspherical, and is not KC? -/
def Curated100Frontier8020 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-8021: Space: KC, rigid, not Baire. Does there exist a topological space that is KC, is
rigid, and is not a Baire space? -/
def Curated100Frontier8021 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8022: Space: rigid, not core-compact, not has a nontrivial convergent sequence. Does
there exist a topological space that is rigid, is not core-compact, and has no nontrivial
convergent sequence? -/
def Curated100Frontier8022 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8023: Space: rigid, T₁, not countably metacompact. Does there exist a topological space
that is rigid, is T₁, and is not countably metacompact? -/
def Curated100Frontier8023 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8024: Space: rigid, not has a nontrivial convergent sequence, not weakly locally compact.
Does there exist a topological space that is rigid, has no nontrivial convergent sequence, and
is not weakly locally compact? -/
def Curated100Frontier8024 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-8025: Space: ultraconnected, not has a nontrivial convergent sequence, not locally
compact. Does there exist a topological space that is ultraconnected, has no nontrivial
convergent sequence, and is not locally compact? -/
def Curated100Frontier8025 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-8026: Space: rigid, not paracompact, not separable. Does there exist a topological space
that is rigid, is not paracompact, and is not separable? -/
def Curated100Frontier8026 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(ParacompactSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8027: Space: biconnected, rigid, not sequential. Does there exist a topological space
that is biconnected, is rigid, and is not sequential? -/
def Curated100Frontier8027 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8028: Space: fixed-point property, not KC square, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, does not have a KC
square, and does not have a torsion-free fundamental group? -/
def Curated100Frontier8028 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.KCSquare X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8029: Space: has a dispersion point, rigid, not weight at most $\mathfrak{c}$. Does there
exist a topological space that has a dispersion point, is rigid, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier8029 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8030: Space: hereditarily separable, KC, not Lindelöf. Does there exist a topological
space that is hereditarily separable, is KC, and is not Lindelöf? -/
def Curated100Frontier8030 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8031: Space: fixed-point property, not aspherical, not KC square. Does there exist a
topological space that has the fixed-point property, is not aspherical, and does not have a KC
square? -/
def Curated100Frontier8031 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-8032: Space: KC square, rigid, not Baire. Does there exist a topological space that has a
KC square, is rigid, and is not a Baire space? -/
def Curated100Frontier8032 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8033: Space: linearly orderable, locally arc connected, not Baire. Does there exist a
topological space that is linearly orderable, is locally arc connected, and is not a Baire
space? -/
def Curated100Frontier8033 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8034: Space: anticompact, has a dispersion point, not separable. Does there exist a
topological space that is anticompact, has a dispersion point, and is not separable? -/
def Curated100Frontier8034 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8035: Space: contains a copy of $\beta\mathbb{N}$, rigid, not weakly locally compact.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is
not weakly locally compact? -/
def Curated100Frontier8035 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-8036: Space: countable dense homogeneous, separable, not well-filtered. Does there exist
a topological space that is countable dense homogeneous, is separable, and is not well-filtered? -/
def Curated100Frontier8036 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8037: Space: fixed-point property, not Hausdorff, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, is not Hausdorff, and
does not have a torsion-free fundamental group? -/
def Curated100Frontier8037 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(T2Space X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8038: Space: hereditarily separable, KC square, not Lindelöf. Does there exist a
topological space that is hereditarily separable, has a KC square, and is not Lindelöf? -/
def Curated100Frontier8038 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8039: Space: hereditarily separable, sequentially discrete, not KC. Does there exist a
topological space that is hereditarily separable, is sequentially discrete, and is not KC? -/
def Curated100Frontier8039 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-8040: Space: fixed-point property, not aspherical, not Hausdorff. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not Hausdorff? -/
def Curated100Frontier8040 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(T2Space X)

/-- TBE-OP-8041: Space: fixed-point property, not aspherical, not completely regular. Does there
exist a topological space that has the fixed-point property, is not aspherical, and is not
completely regular? -/
def Curated100Frontier8041 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-8042: Space: completely regular, rigid, not Baire. Does there exist a topological space
that is completely regular, is rigid, and is not a Baire space? -/
def Curated100Frontier8042 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8043: Space: rigid, Hausdorff, not Baire. Does there exist a topological space that is
rigid, is Hausdorff, and is not a Baire space? -/
def Curated100Frontier8043 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8044: Space: $d$-space, rigid, not coherent. Does there exist a topological space that is
a $d$-space, is rigid, and is not coherent? -/
def Curated100Frontier8044 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8045: Space: fixed-point property, not completely regular, not torsion-free fundamental
group. Does there exist a topological space that has the fixed-point property, is not completely
regular, and does not have a torsion-free fundamental group? -/
def Curated100Frontier8045 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(CompletelyRegularSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8046: Space: ultraconnected, not core-compact, not has a nontrivial convergent sequence.
Does there exist a topological space that is ultraconnected, is not core-compact, and has no
nontrivial convergent sequence? -/
def Curated100Frontier8046 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8047: Space: rigid, totally path disconnected, not countable tightness. Does there exist
a topological space that is rigid, is totally path disconnected, and does not have countable
tightness? -/
def Curated100Frontier8047 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8048: Space: ultraconnected, not has a nontrivial convergent sequence, not weakly locally
compact. Does there exist a topological space that is ultraconnected, has no nontrivial
convergent sequence, and is not weakly locally compact? -/
def Curated100Frontier8048 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-8049: Space: admits a topological group structure, Fréchet–Urysohn, not fully T₄. Does
there exist a topological space that admits a topological group structure, is Fréchet–Urysohn,
and is not fully T₄? -/
def Curated100Frontier8049 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FrechetUrysohnSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-8050: Space: anticompact, rigid, not σ-compact. Does there exist a topological space that
is anticompact, is rigid, and is not σ-compact? -/
def Curated100Frontier8050 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-8051: Space: biconnected, rigid, not countable tightness. Does there exist a topological
space that is biconnected, is rigid, and does not have countable tightness? -/
def Curated100Frontier8051 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8052: Space: biconnected, rigid, not Lindelöf. Does there exist a topological space that
is biconnected, is rigid, and is not Lindelöf? -/
def Curated100Frontier8052 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8053: Space: countable, P-space, not second countable. Does there exist a topological
space that is countable, is a P-space, and is not second countable? -/
def Curated100Frontier8053 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.PSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-8054: Space: fixed-point property, not torsion-free fundamental group, not Urysohn. Does
there exist a topological space that has the fixed-point property, does not have a torsion-free
fundamental group, and is not Urysohn? -/
def Curated100Frontier8054 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X) ∧
    ¬(T25Space X)

/-- TBE-OP-8055: Space: hereditarily separable, Hausdorff, not Lindelöf. Does there exist a
topological space that is hereditarily separable, is Hausdorff, and is not Lindelöf? -/
def Curated100Frontier8055 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    T2Space X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8056: Space: hereditarily separable, Urysohn, not Lindelöf. Does there exist a
topological space that is hereditarily separable, is Urysohn, and is not Lindelöf? -/
def Curated100Frontier8056 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    T25Space X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8057: Space: Lindelöf, perfectly normal, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is Lindelöf, is perfectly normal, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier8057 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LindelofSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8058: Space: fixed-point property, not aspherical, not Urysohn. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not Urysohn? -/
def Curated100Frontier8058 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(T25Space X)

/-- TBE-OP-8059: Space: rigid, Urysohn, not Baire. Does there exist a topological space that is
rigid, is Urysohn, and is not a Baire space? -/
def Curated100Frontier8059 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8060: Space: fixed-point property, rigid, not coherent. Does there exist a topological
space that has the fixed-point property, is rigid, and is not coherent? -/
def Curated100Frontier8060 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8061: Space: rigid, unique sequential limits, not countably metacompact. Does there exist
a topological space that is rigid, has unique sequential limits, and is not countably
metacompact? -/
def Curated100Frontier8061 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8062: Space: linearly orderable, rigid, not CW-complex. Does there exist a topological
space that is linearly orderable, is rigid, and is not a CW-complex? -/
def Curated100Frontier8062 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CWComplexSpace X)

/-- TBE-OP-8063: Space: anticompact, has a dispersion point, not strongly connected. Does there
exist a topological space that is anticompact, has a dispersion point, and is not strongly
connected? -/
def Curated100Frontier8063 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-8064: Space: cardinality equal to $\mathfrak{c}$, compact, sequentially discrete. Does
there exist a topological space that has cardinality equal to $\mathfrak{c}$, is compact, and is
sequentially discrete? -/
def Curated100Frontier8064 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    CompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-8065: Space: countable, semiregular, not countably metacompact. Does there exist a
topological space that is countable, is semiregular, and is not countably metacompact? -/
def Curated100Frontier8065 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8066: Space: KC, locally path connected, not Hausdorff. Does there exist a topological
space that is KC, is locally path connected, and is not Hausdorff? -/
def Curated100Frontier8066 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    LocallyPathConnectedSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-8067: Space: Lindelöf, semiregular, not metacompact. Does there exist a topological space
that is Lindelöf, is semiregular, and is not metacompact? -/
def Curated100Frontier8067 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LindelofSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8068: Space: separable, unique sequential limits, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is separable, has unique
sequential limits, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8068 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.SeparableSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8069: Space: semiregular, ultraconnected, not countably compact. Does there exist a
topological space that is semiregular, is ultraconnected, and is not countably compact? -/
def Curated100Frontier8069 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-8070: Space: σ-compact, totally path disconnected, not countably metacompact. Does there
exist a topological space that is σ-compact, is totally path disconnected, and is not countably
metacompact? -/
def Curated100Frontier8070 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SigmaCompactSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8071: Space: σ-locally compact, totally disconnected, not countably metacompact. Does
there exist a topological space that is σ-locally compact, is totally disconnected, and is not
countably metacompact? -/
def Curated100Frontier8071 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8072: Space: σ-locally compact, unique sequential limits, not countably paracompact. Does
there exist a topological space that is σ-locally compact, has unique sequential limits, and is
not countably paracompact? -/
def Curated100Frontier8072 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8073: Space: completely normal, sequentially discrete, not totally disconnected. Does
there exist a topological space that is completely normal, is sequentially discrete, and is not
totally disconnected? -/
def Curated100Frontier8073 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TotallyDisconnectedSpace X)

/-- TBE-OP-8074: Space: KC, σ-locally compact, not paracompact. Does there exist a topological space
that is KC, is σ-locally compact, and is not paracompact? -/
def Curated100Frontier8074 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-8075: Space: second countable, totally disconnected, not countably metacompact. Does
there exist a topological space that is second countable, is totally disconnected, and is not
countably metacompact? -/
def Curated100Frontier8075 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SecondCountableTopology X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8076: Space: semiregular, ultraconnected, not sequentially compact. Does there exist a
topological space that is semiregular, is ultraconnected, and is not sequentially compact? -/
def Curated100Frontier8076 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-8077: Space: biconnected, has a σ-locally finite base, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is biconnected, has a σ-locally
finite base, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8077 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8078: Space: anticompact, rigid, not Baire. Does there exist a topological space that is
anticompact, is rigid, and is not a Baire space? -/
def Curated100Frontier8078 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8079: Space: locally arc connected, rigid, not second countable. Does there exist a
topological space that is locally arc connected, is rigid, and is not second countable? -/
def Curated100Frontier8079 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-8080: Space: rigid, not coherent, not fully T₄. Does there exist a topological space that
is rigid, is not coherent, and is not fully T₄? -/
def Curated100Frontier8080 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-8081: Space: hereditarily separable, zero-dimensional, not countably metacompact. Does
there exist a topological space that is hereditarily separable, is zero-dimensional, and is not
countably metacompact? -/
def Curated100Frontier8081 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8082: Space: locally arc connected, not has a nontrivial convergent sequence, not
well-filtered. Does there exist a topological space that is locally arc connected, has no
nontrivial convergent sequence, and is not well-filtered? -/
def Curated100Frontier8082 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8083: Space: admits a topological group structure, linearly orderable, not realcompact.
Does there exist a topological space that admits a topological group structure, is linearly
orderable, and is not realcompact? -/
def Curated100Frontier8083 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-8084: Space: CW-complex, σ-locally compact, not hereditarily separable. Does there exist
a topological space that is a CW-complex, is σ-locally compact, and is not hereditarily
separable? -/
def Curated100Frontier8084 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-8085: Space: extremally disconnected, radial, not locally connected. Does there exist a
topological space that is extremally disconnected, is radial, and is not locally connected? -/
def Curated100Frontier8085 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.RadialSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-8086: Space: hereditarily paracompact, sequentially discrete, not well-filtered. Does
there exist a topological space that is hereditarily paracompact, is sequentially discrete, and
is not well-filtered? -/
def Curated100Frontier8086 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8087: Space: perfectly normal, rigid, not realcompact. Does there exist a topological
space that is perfectly normal, is rigid, and is not realcompact? -/
def Curated100Frontier8087 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-8088: Space: fully normal, P-space, not Baire. Does there exist a topological space that
is fully normal, is a P-space, and is not a Baire space? -/
def Curated100Frontier8088 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.PSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8089: Space: locally arc connected, not coherent, not has a nontrivial convergent
sequence. Does there exist a topological space that is locally arc connected, is not coherent,
and has no nontrivial convergent sequence? -/
def Curated100Frontier8089 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8090: Space: KC, rigid, not KC square. Does there exist a topological space that is KC,
is rigid, and does not have a KC square? -/
def Curated100Frontier8090 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-8091: Space: fixed-point property, not aspherical, not dyadic. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not dyadic? -/
def Curated100Frontier8091 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.DyadicSpace X)

/-- TBE-OP-8092: Space: fixed-point property, not dyadic, not torsion-free fundamental group. Does
there exist a topological space that has the fixed-point property, is not dyadic, and does not
have a torsion-free fundamental group? -/
def Curated100Frontier8092 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.DyadicSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8093: Space: has a dispersion point, not fixed-point property, not second category. Does
there exist a topological space that has a dispersion point, does not have the fixed-point
property, and is not of second category? -/
def Curated100Frontier8093 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8094: Space: locally arc connected, not has a nontrivial convergent sequence, not normal.
Does there exist a topological space that is locally arc connected, has no nontrivial convergent
sequence, and is not normal? -/
def Curated100Frontier8094 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(NormalSpace X)

/-- TBE-OP-8095: Space: locally arc connected, not has a nontrivial convergent sequence, not
semiregular. Does there exist a topological space that is locally arc connected, has no
nontrivial convergent sequence, and is not semiregular? -/
def Curated100Frontier8095 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-8096: Space: perfectly normal, σ-compact, not hereditarily separable. Does there exist a
topological space that is perfectly normal, is σ-compact, and is not hereditarily separable? -/
def Curated100Frontier8096 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    SigmaCompactSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-8097: Space: admits a topological group structure, first countable, not normal. Does
there exist a topological space that admits a topological group structure, is first countable,
and is not normal? -/
def Curated100Frontier8097 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FirstCountableTopology X ∧
    ¬(NormalSpace X)

/-- TBE-OP-8098: Space: anticompact, rigid, not sober. Does there exist a topological space that is
anticompact, is rigid, and is not sober? -/
def Curated100Frontier8098 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-8099: Space: extremally disconnected, linearly orderable, not metacompact. Does there
exist a topological space that is extremally disconnected, is linearly orderable, and is not
metacompact? -/
def Curated100Frontier8099 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8100: Space: rigid, not coherent, not completely normal. Does there exist a topological
space that is rigid, is not coherent, and is not completely normal? -/
def Curated100Frontier8100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-8101: Space: pseudocompact, submetrizable, not completely metrizable. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not completely metrizable? -/
def Curated100Frontier8101 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologicalSpace.IsCompletelyMetrizableSpace X)

/-- TBE-OP-8102: Space: rigid, not countable tightness, not has a countable dispersion set. Does
there exist a topological space that is rigid, does not have countable tightness, and has no
countable dispersion set? -/
def Curated100Frontier8102 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-8103: Space: locally arc connected, not has a nontrivial convergent sequence, not T₀.
Does there exist a topological space that is locally arc connected, has no nontrivial convergent
sequence, and is not T₀? -/
def Curated100Frontier8103 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(T0Space X)

/-- TBE-OP-8104: Space: locally arc connected, not has a nontrivial convergent sequence, not weakly
locally compact. Does there exist a topological space that is locally arc connected, has no
nontrivial convergent sequence, and is not weakly locally compact? -/
def Curated100Frontier8104 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-8105: Space: ultraconnected, not has a nontrivial convergent sequence, not σ-locally
compact. Does there exist a topological space that is ultraconnected, has no nontrivial
convergent sequence, and is not σ-locally compact? -/
def Curated100Frontier8105 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-8106: Space: countably compact, homogeneous, not locally compact. Does there exist a
topological space that is countably compact, is homogeneous, and is not locally compact? -/
def Curated100Frontier8106 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-8107: Space: pseudocompact, submetrizable, not sequentially compact. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not sequentially compact? -/
def Curated100Frontier8107 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-8108: Space: linearly orderable, P-space, not Baire. Does there exist a topological space
that is linearly orderable, is a P-space, and is not a Baire space? -/
def Curated100Frontier8108 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.PSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8109: Space: locally arc connected, not Baire, not has a nontrivial convergent sequence.
Does there exist a topological space that is locally arc connected, is not a Baire space, and
has no nontrivial convergent sequence? -/
def Curated100Frontier8109 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8110: Space: locally arc connected, not core-compact, not has a nontrivial convergent
sequence. Does there exist a topological space that is locally arc connected, is not
core-compact, and has no nontrivial convergent sequence? -/
def Curated100Frontier8110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8111: Space: contains a copy of $\beta\mathbb{N}$, ultraconnected, not has a nontrivial
convergent sequence. Does there exist a topological space that contains a copy of
$\beta\mathbb{N}$, is ultraconnected, and has no nontrivial convergent sequence? -/
def Curated100Frontier8111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8112: Space: fixed-point property, submetrizable, not second countable. Does there exist
a topological space that has the fixed-point property, is submetrizable, and is not second
countable? -/
def Curated100Frontier8112 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-8113: Space: has a countable dispersion set, rigid, not locally compact. Does there exist
a topological space that has a countable dispersion set, is rigid, and is not locally compact? -/
def Curated100Frontier8113 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-8114: Space: hereditarily separable, zero-dimensional, not normal. Does there exist a
topological space that is hereditarily separable, is zero-dimensional, and is not normal? -/
def Curated100Frontier8114 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-8115: Space: rigid, submetrizable, not second countable. Does there exist a topological
space that is rigid, is submetrizable, and is not second countable? -/
def Curated100Frontier8115 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-8116: Space: extremally disconnected, linearly orderable, not anticompact. Does there
exist a topological space that is extremally disconnected, is linearly orderable, and is not
anticompact? -/
def Curated100Frontier8116 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-8117: Space: fixed-point property, not aspherical, not CW-complex. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not a CW-complex? -/
def Curated100Frontier8117 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.CWComplexSpace X)

/-- TBE-OP-8118: Space: fixed-point property, rigid, not Baire. Does there exist a topological space
that has the fixed-point property, is rigid, and is not a Baire space? -/
def Curated100Frontier8118 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8119: Space: locally arc connected, not countable dense homogeneous, not has a nontrivial
convergent sequence. Does there exist a topological space that is locally arc connected, is not
countable dense homogeneous, and has no nontrivial convergent sequence? -/
def Curated100Frontier8119 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8120: Space: has a dispersion point, Noetherian, not countable tightness. Does there
exist a topological space that has a dispersion point, is Noetherian, and does not have
countable tightness? -/
def Curated100Frontier8120 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8121: Space: fixed-point property, not CW-complex, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, is not a CW-complex, and
does not have a torsion-free fundamental group? -/
def Curated100Frontier8121 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.CWComplexSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8122: Space: locally arc connected, not extremally disconnected, not has a nontrivial
convergent sequence. Does there exist a topological space that is locally arc connected, is not
extremally disconnected, and has no nontrivial convergent sequence? -/
def Curated100Frontier8122 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(ExtremallyDisconnected X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8123: Space: radial, not has a nontrivial convergent sequence, not P-space. Does there
exist a topological space that is radial, has no nontrivial convergent sequence, and is not a
P-space? -/
def Curated100Frontier8123 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-8124: Space: admits a topological group structure, Fréchet–Urysohn, not normal. Does
there exist a topological space that admits a topological group structure, is Fréchet–Urysohn,
and is not normal? -/
def Curated100Frontier8124 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FrechetUrysohnSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-8125: Space: anticompact, rigid, not locally path connected. Does there exist a
topological space that is anticompact, is rigid, and is not locally path connected? -/
def Curated100Frontier8125 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-8126: Space: cardinality less than $\mathfrak{c}$, P-space, not second countable. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is a P-space, and
is not second countable? -/
def Curated100Frontier8126 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.PSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-8127: Space: core-compact, P-space, not first countable. Does there exist a topological
space that is core-compact, is a P-space, and is not first countable? -/
def Curated100Frontier8127 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8128: Space: biconnected, not anticompact, not fixed-point property. Does there exist a
topological space that is biconnected, is not anticompact, and does not have the fixed-point
property? -/
def Curated100Frontier8128 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-8129: Space: has a dispersion point, rigid, not coherent. Does there exist a topological
space that has a dispersion point, is rigid, and is not coherent? -/
def Curated100Frontier8129 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8130: Space: unique sequential limits, not contains a copy of $\beta\mathbb{N}$, not
well-filtered. Does there exist a topological space that has unique sequential limits, does not
contain a copy of $\beta\mathbb{N}$, and is not well-filtered? -/
def Curated100Frontier8130 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8131: Space: has a countable dispersion set, rigid, not core-compact. Does there exist a
topological space that has a countable dispersion set, is rigid, and is not core-compact? -/
def Curated100Frontier8131 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X)

/-- TBE-OP-8132: Space: hereditarily paracompact, rigid, not countable chain condition. Does there
exist a topological space that is hereditarily paracompact, is rigid, and does not satisfy the
countable chain condition? -/
def Curated100Frontier8132 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8133: Space: linearly orderable, sequentially discrete, not hereditarily paracompact.
Does there exist a topological space that is linearly orderable, is sequentially discrete, and
is not hereditarily paracompact? -/
def Curated100Frontier8133 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8134: Space: biconnected, submetrizable, not hereditarily paracompact. Does there exist a
topological space that is biconnected, is submetrizable, and is not hereditarily paracompact? -/
def Curated100Frontier8134 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8135: Space: countable, P-space, not σ-locally compact. Does there exist a topological
space that is countable, is a P-space, and is not σ-locally compact? -/
def Curated100Frontier8135 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.PSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-8136: Space: regular, sequentially discrete, not Baire. Does there exist a topological
space that is regular, is sequentially discrete, and is not a Baire space? -/
def Curated100Frontier8136 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8137: Space: contains a copy of $\beta\mathbb{N}$, rigid, not sequentially compact. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not
sequentially compact? -/
def Curated100Frontier8137 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-8138: Space: hereditarily Lindelöf, sober, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is hereditarily Lindelöf, is sober, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier8138 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8139: Space: pseudocompact, submetrizable, not regular. Does there exist a topological
space that is pseudocompact, is submetrizable, and is not regular? -/
def Curated100Frontier8139 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-8140: Space: perfectly normal, σ-locally compact, not hereditarily separable. Does there
exist a topological space that is perfectly normal, is σ-locally compact, and is not
hereditarily separable? -/
def Curated100Frontier8140 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-8141: Space: admits a topological group structure, first countable, not metacompact. Does
there exist a topological space that admits a topological group structure, is first countable,
and is not metacompact? -/
def Curated100Frontier8141 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FirstCountableTopology X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8142: Space: biconnected, contains a copy of $\beta\mathbb{N}$, realcompact. Does there
exist a topological space that is biconnected, contains a copy of $\beta\mathbb{N}$, and is
realcompact? -/
def Curated100Frontier8142 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RealcompactSpace X

/-- TBE-OP-8143: Space: cardinality equal to $\mathfrak{c}$, CW-complex, rigid. Does there exist a
topological space that has cardinality equal to $\mathfrak{c}$, is a CW-complex, and is rigid? -/
def Curated100Frontier8143 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-8144: Space: completely normal, rigid, not first countable. Does there exist a
topological space that is completely normal, is rigid, and is not first countable? -/
def Curated100Frontier8144 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8145: Space: has a dispersion point, submetrizable, not regular. Does there exist a
topological space that has a dispersion point, is submetrizable, and is not regular? -/
def Curated100Frontier8145 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-8146: Space: homogeneous, sequentially compact, not locally compact. Does there exist a
topological space that is homogeneous, is sequentially compact, and is not locally compact? -/
def Curated100Frontier8146 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SeqCompactSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-8147: Space: fixed-point property, Urysohn, not Baire. Does there exist a topological
space that has the fixed-point property, is Urysohn, and is not a Baire space? -/
def Curated100Frontier8147 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T25Space X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8148: Space: coherent, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is coherent, is rigid, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier8148 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoherentSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8149: Space: rigid, not fully T₄, not separable. Does there exist a topological space
that is rigid, is not fully T₄, and is not separable? -/
def Curated100Frontier8149 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.FullyT4Space X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8150: Space: fixed-point property, not fully normal, not torsion-free fundamental group.
Does there exist a topological space that has the fixed-point property, is not fully normal, and
does not have a torsion-free fundamental group? -/
def Curated100Frontier8150 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X)) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8151: Space: fixed-point property, not aspherical, not fully normal. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not fully normal? -/
def Curated100Frontier8151 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-8152: Space: rigid, T₁, not Baire. Does there exist a topological space that is rigid, is
T₁, and is not a Baire space? -/
def Curated100Frontier8152 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8153: Space: not coherent, not contains a copy of $\beta\mathbb{N}$, not has a nontrivial
convergent sequence. Does there exist a topological space that is not coherent, does not contain
a copy of $\beta\mathbb{N}$, and has no nontrivial convergent sequence? -/
def Curated100Frontier8153 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8154: Space: countable dense homogeneous, separable, not fully T₄. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not fully T₄? -/
def Curated100Frontier8154 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-8155: Space: hereditarily separable, T₁, not Lindelöf. Does there exist a topological
space that is hereditarily separable, is T₁, and is not Lindelöf? -/
def Curated100Frontier8155 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    T1Space X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8156: Space: pseudocompact, submetrizable, not separable. Does there exist a topological
space that is pseudocompact, is submetrizable, and is not separable? -/
def Curated100Frontier8156 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8157: Space: has a dispersion point, Noetherian, not cardinality less than
$\mathfrak{c}$. Does there exist a topological space that has a dispersion point, is Noetherian,
and does not have cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier8157 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-8158: Space: has a dispersion point, submetrizable, not completely regular. Does there
exist a topological space that has a dispersion point, is submetrizable, and is not completely
regular? -/
def Curated100Frontier8158 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-8159: Space: not contains a copy of $\beta\mathbb{N}$, not has a nontrivial convergent
sequence, not well-filtered. Does there exist a topological space that does not contain a copy
of $\beta\mathbb{N}$, has no nontrivial convergent sequence, and is not well-filtered? -/
def Curated100Frontier8159 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8160: Space: biconnected, contains a copy of $\beta\mathbb{N}$, KC. Does there exist a
topological space that is biconnected, contains a copy of $\beta\mathbb{N}$, and is KC? -/
def Curated100Frontier8160 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.KCSpace X

/-- TBE-OP-8161: Space: biconnected, contains a copy of $\beta\mathbb{N}$, not fixed-point property.
Does there exist a topological space that is biconnected, contains a copy of $\beta\mathbb{N}$,
and does not have the fixed-point property? -/
def Curated100Frontier8161 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-8162: Space: CW-complex, linearly orderable, not metrizable. Does there exist a
topological space that is a CW-complex, is linearly orderable, and is not metrizable? -/
def Curated100Frontier8162 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-8163: Space: fixed-point property, submetrizable, not separable. Does there exist a
topological space that has the fixed-point property, is submetrizable, and is not separable? -/
def Curated100Frontier8163 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8164: Space: fully normal, hereditarily Lindelöf, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is fully normal, is hereditarily Lindelöf, and does not
have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8164 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8165: Space: has a countable dispersion set, rigid, not weakly locally compact. Does
there exist a topological space that has a countable dispersion set, is rigid, and is not weakly
locally compact? -/
def Curated100Frontier8165 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-8166: Space: hereditarily Lindelöf, sequentially discrete, not well-filtered. Does there
exist a topological space that is hereditarily Lindelöf, is sequentially discrete, and is not
well-filtered? -/
def Curated100Frontier8166 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8167: Space: hereditarily paracompact, sequentially discrete, not KC square. Does there
exist a topological space that is hereditarily paracompact, is sequentially discrete, and does
not have a KC square? -/
def Curated100Frontier8167 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-8168: Space: linearly orderable, sequentially discrete, not P-space. Does there exist a
topological space that is linearly orderable, is sequentially discrete, and is not a P-space? -/
def Curated100Frontier8168 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-8169: Space: has a dispersion point, Noetherian, not Fréchet–Urysohn. Does there exist a
topological space that has a dispersion point, is Noetherian, and is not Fréchet–Urysohn? -/
def Curated100Frontier8169 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8170: Space: pseudocompact, submetrizable, not hereditarily Lindelöf. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not hereditarily Lindelöf? -/
def Curated100Frontier8170 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-8171: Space: admits a topological group structure, sequential, not countably metacompact.
Does there exist a topological space that admits a topological group structure, is sequential,
and is not countably metacompact? -/
def Curated100Frontier8171 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SequentialSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8172: Space: arc connected, homogeneous, not locally path connected. Does there exist a
topological space that is arc connected, is homogeneous, and is not locally path connected? -/
def Curated100Frontier8172 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-8173: Space: biconnected, rigid, not coherent. Does there exist a topological space that
is biconnected, is rigid, and is not coherent? -/
def Curated100Frontier8173 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8174: Space: biconnected, not fixed-point property, not normal. Does there exist a
topological space that is biconnected, does not have the fixed-point property, and is not
normal? -/
def Curated100Frontier8174 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(NormalSpace X)

/-- TBE-OP-8175: Space: contains a copy of $\beta\mathbb{N}$, functionally Hausdorff, has a
dispersion point. Does there exist a topological space that contains a copy of
$\beta\mathbb{N}$, is functionally Hausdorff, and has a dispersion point? -/
def Curated100Frontier8175 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.HasDispersionPoint X

/-- TBE-OP-8176: Space: countable dense homogeneous, hereditarily separable, not countably
metacompact. Does there exist a topological space that is countable dense homogeneous, is
hereditarily separable, and is not countably metacompact? -/
def Curated100Frontier8176 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8177: Space: fixed-point property, submetrizable, not Lindelöf. Does there exist a
topological space that has the fixed-point property, is submetrizable, and is not Lindelöf? -/
def Curated100Frontier8177 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8178: Space: hereditarily Lindelöf, KC, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is hereditarily Lindelöf, is KC, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier8178 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8179: Space: fixed-point property, functionally Hausdorff, not Baire. Does there exist a
topological space that has the fixed-point property, is functionally Hausdorff, and is not a
Baire space? -/
def Curated100Frontier8179 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8180: Space: rigid, sober, not Baire. Does there exist a topological space that is rigid,
is sober, and is not a Baire space? -/
def Curated100Frontier8180 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8181: Space: rigid, unique sequential limits, not Baire. Does there exist a topological
space that is rigid, has unique sequential limits, and is not a Baire space? -/
def Curated100Frontier8181 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8182: Space: hereditarily separable, not coherent, not has a nontrivial convergent
sequence. Does there exist a topological space that is hereditarily separable, is not coherent,
and has no nontrivial convergent sequence? -/
def Curated100Frontier8182 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8183: Space: dyadic, not contains a copy of $\beta\mathbb{N}$, not sequentially compact.
Does there exist a topological space that is dyadic, does not contain a copy of
$\beta\mathbb{N}$, and is not sequentially compact? -/
def Curated100Frontier8183 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DyadicSpace X ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-8184: Space: rigid, not contains a copy of $\beta\mathbb{N}$, not countable tightness.
Does there exist a topological space that is rigid, does not contain a copy of
$\beta\mathbb{N}$, and does not have countable tightness? -/
def Curated100Frontier8184 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8185: Space: fixed-point property, sequentially discrete, not countable. Does there exist
a topological space that has the fixed-point property, is sequentially discrete, and is not
countable? -/
def Curated100Frontier8185 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Countable X)

/-- TBE-OP-8186: Space: admits a topological group structure, Fréchet–Urysohn, not metacompact. Does
there exist a topological space that admits a topological group structure, is Fréchet–Urysohn,
and is not metacompact? -/
def Curated100Frontier8186 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    FrechetUrysohnSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-8187: Space: biconnected, contains a copy of $\beta\mathbb{N}$, KC square. Does there
exist a topological space that is biconnected, contains a copy of $\beta\mathbb{N}$, and has a
KC square? -/
def Curated100Frontier8187 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.KCSquare X

/-- TBE-OP-8188: Space: countable dense homogeneous, separable, not $d$-space. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not a $d$-space? -/
def Curated100Frontier8188 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.DSpace X)

/-- TBE-OP-8189: Space: hereditarily separable, unique sequential limits, not Lindelöf. Does there
exist a topological space that is hereditarily separable, has unique sequential limits, and is
not Lindelöf? -/
def Curated100Frontier8189 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8190: Space: linearly orderable, rigid, not sequentially compact. Does there exist a
topological space that is linearly orderable, is rigid, and is not sequentially compact? -/
def Curated100Frontier8190 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-8191: Space: hereditarily Lindelöf, sequentially discrete, not coherent. Does there exist
a topological space that is hereditarily Lindelöf, is sequentially discrete, and is not
coherent? -/
def Curated100Frontier8191 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8192: Space: fixed-point property, submetrizable, not countable chain condition. Does
there exist a topological space that has the fixed-point property, is submetrizable, and does
not satisfy the countable chain condition? -/
def Curated100Frontier8192 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8193: Space: rigid, not has a nontrivial convergent sequence, not σ-compact. Does there
exist a topological space that is rigid, has no nontrivial convergent sequence, and is not
σ-compact? -/
def Curated100Frontier8193 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-8194: Space: anticompact, cardinality equal to $\mathfrak{c}$, ultraconnected. Does there
exist a topological space that is anticompact, has cardinality equal to $\mathfrak{c}$, and is
ultraconnected? -/
def Curated100Frontier8194 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.UltraconnectedSpace X

/-- TBE-OP-8195: Space: anticompact, ultraconnected, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is anticompact, is ultraconnected, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8195 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8196: Space: anticompact, ultraconnected, not Lindelöf. Does there exist a topological
space that is anticompact, is ultraconnected, and is not Lindelöf? -/
def Curated100Frontier8196 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8197: Space: biconnected, not coherent, not fixed-point property. Does there exist a
topological space that is biconnected, is not coherent, and does not have the fixed-point
property? -/
def Curated100Frontier8197 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-8198: Space: contains a copy of $\beta\mathbb{N}$, has a dispersion point, regular. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, has a dispersion
point, and is regular? -/
def Curated100Frontier8198 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasDispersionPoint X ∧
    RegularSpace X

/-- TBE-OP-8199: Space: contractible, linearly orderable, not paracompact. Does there exist a
topological space that is contractible, is linearly orderable, and is not paracompact? -/
def Curated100Frontier8199 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-8200: Space: countable, P-space, not locally compact. Does there exist a topological
space that is countable, is a P-space, and is not locally compact? -/
def Curated100Frontier8200 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-8201: Space: has a countable dispersion set, rigid, not sequential. Does there exist a
topological space that has a countable dispersion set, is rigid, and is not sequential? -/
def Curated100Frontier8201 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8202: Space: has a dispersion point, submetrizable, not normal. Does there exist a
topological space that has a dispersion point, is submetrizable, and is not normal? -/
def Curated100Frontier8202 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-8203: Space: hereditarily Lindelöf, KC square, not weight at most $\mathfrak{c}$. Does
there exist a topological space that is hereditarily Lindelöf, has a KC square, and does not
have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8203 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8204: Space: linearly orderable, P-space, not paracompact. Does there exist a topological
space that is linearly orderable, is a P-space, and is not paracompact? -/
def Curated100Frontier8204 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.PSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-8205: Space: linearly orderable, rigid, not totally separated. Does there exist a
topological space that is linearly orderable, is rigid, and is not totally separated? -/
def Curated100Frontier8205 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-8206: Space: rigid, T₁, not well-filtered. Does there exist a topological space that is
rigid, is T₁, and is not well-filtered? -/
def Curated100Frontier8206 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8207: Space: hereditarily Lindelöf, sequentially discrete, not anticompact. Does there
exist a topological space that is hereditarily Lindelöf, is sequentially discrete, and is not
anticompact? -/
def Curated100Frontier8207 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-8208: Space: hereditarily separable, not anticompact, not has a nontrivial convergent
sequence. Does there exist a topological space that is hereditarily separable, is not
anticompact, and has no nontrivial convergent sequence? -/
def Curated100Frontier8208 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8209: Space: fixed-point property, KC square, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that has the fixed-point property, has a KC square, and
does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8209 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.KCSquare X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8210: Space: rigid, sober, not coherent. Does there exist a topological space that is
rigid, is sober, and is not coherent? -/
def Curated100Frontier8210 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8211: Space: rigid, not coherent, not compact. Does there exist a topological space that
is rigid, is not coherent, and is not compact? -/
def Curated100Frontier8211 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(CompactSpace X)

/-- TBE-OP-8212: Space: rigid, not coherent, not pseudocompact. Does there exist a topological space
that is rigid, is not coherent, and is not pseudocompact? -/
def Curated100Frontier8212 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-8213: Space: functionally Hausdorff, P-space, not countable dense homogeneous. Does there
exist a topological space that is functionally Hausdorff, is a P-space, and is not countable
dense homogeneous? -/
def Curated100Frontier8213 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.PSpace X ∧
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X)

/-- TBE-OP-8214: Space: totally path disconnected, weakly locally compact, not countably
metacompact. Does there exist a topological space that is totally path disconnected, is weakly
locally compact, and is not countably metacompact? -/
def Curated100Frontier8214 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    WeaklyLocallyCompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8215: Space: P-space, sequential, not first countable. Does there exist a topological
space that is a P-space, is sequential, and is not first countable? -/
def Curated100Frontier8215 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    SequentialSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8216: Space: biconnected, contains a copy of $\beta\mathbb{N}$, Hausdorff. Does there
exist a topological space that is biconnected, contains a copy of $\beta\mathbb{N}$, and is
Hausdorff? -/
def Curated100Frontier8216 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    T2Space X

/-- TBE-OP-8217: Space: contractible, linearly orderable, not countable chain condition. Does there
exist a topological space that is contractible, is linearly orderable, and does not satisfy the
countable chain condition? -/
def Curated100Frontier8217 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ContractibleSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8218: Space: linearly orderable, rigid, not zero-dimensional. Does there exist a
topological space that is linearly orderable, is rigid, and is not zero-dimensional? -/
def Curated100Frontier8218 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-8219: Space: fixed-point property, Hausdorff, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that has the fixed-point property, is Hausdorff, and does
not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8219 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T2Space X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8220: Space: rigid, well-filtered, not coherent. Does there exist a topological space
that is rigid, is well-filtered, and is not coherent? -/
def Curated100Frontier8220 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WellFilteredSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8221: Space: rigid, totally path disconnected, not countably metacompact. Does there
exist a topological space that is rigid, is totally path disconnected, and is not countably
metacompact? -/
def Curated100Frontier8221 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8222: Space: ultraconnected, not has a nontrivial convergent sequence, not σ-compact.
Does there exist a topological space that is ultraconnected, has no nontrivial convergent
sequence, and is not σ-compact? -/
def Curated100Frontier8222 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-8223: Space: anticompact, has a dispersion point, not pseudocompact. Does there exist a
topological space that is anticompact, has a dispersion point, and is not pseudocompact? -/
def Curated100Frontier8223 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-8224: Space: anticompact, has a dispersion point, not second category. Does there exist a
topological space that is anticompact, has a dispersion point, and is not of second category? -/
def Curated100Frontier8224 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8225: Space: biconnected, realcompact, not fully normal. Does there exist a topological
space that is biconnected, is realcompact, and is not fully normal? -/
def Curated100Frontier8225 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-8226: Space: coherent, ultraconnected, not weakly locally compact. Does there exist a
topological space that is coherent, is ultraconnected, and is not weakly locally compact? -/
def Curated100Frontier8226 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoherentSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-8227: Space: contains a copy of $\beta\mathbb{N}$, has a dispersion point, Urysohn. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, has a dispersion
point, and is Urysohn? -/
def Curated100Frontier8227 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasDispersionPoint X ∧
    T25Space X

/-- TBE-OP-8228: Space: countable dense homogeneous, separable, not T₁. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not T₁? -/
def Curated100Frontier8228 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(T1Space X)

/-- TBE-OP-8229: Space: countable dense homogeneous, hereditarily separable, not countably
paracompact. Does there exist a topological space that is countable dense homogeneous, is
hereditarily separable, and is not countably paracompact? -/
def Curated100Frontier8229 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8230: Space: has a dispersion point, has a σ-locally finite base, not weight at most
$\mathfrak{c}$. Does there exist a topological space that has a dispersion point, has a
σ-locally finite base, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier8230 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8231: Space: linearly orderable, sequentially discrete, not totally disconnected. Does
there exist a topological space that is linearly orderable, is sequentially discrete, and is not
totally disconnected? -/
def Curated100Frontier8231 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TotallyDisconnectedSpace X)

/-- TBE-OP-8232: Space: rigid, submetrizable, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is rigid, is submetrizable, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier8232 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8233: Space: completely regular, fixed-point property, not Baire. Does there exist a
topological space that is completely regular, has the fixed-point property, and is not a Baire
space? -/
def Curated100Frontier8233 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8234: Space: fully normal, sequentially discrete, not Baire. Does there exist a
topological space that is fully normal, is sequentially discrete, and is not a Baire space? -/
def Curated100Frontier8234 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8235: Space: normal, sequentially discrete, not Baire. Does there exist a topological
space that is normal, is sequentially discrete, and is not a Baire space? -/
def Curated100Frontier8235 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8236: Space: fixed-point property, Urysohn, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that has the fixed-point property, is Urysohn, and does not
have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8236 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T25Space X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8237: Space: admits a topological group structure, locally compact, not countably
paracompact. Does there exist a topological space that admits a topological group structure, is
locally compact, and is not countably paracompact? -/
def Curated100Frontier8237 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    LocallyCompactSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8238: Space: biconnected, contains a copy of $\beta\mathbb{N}$, Urysohn. Does there exist
a topological space that is biconnected, contains a copy of $\beta\mathbb{N}$, and is Urysohn? -/
def Curated100Frontier8238 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    T25Space X

/-- TBE-OP-8239: Space: biconnected, rigid, not separable. Does there exist a topological space that
is biconnected, is rigid, and is not separable? -/
def Curated100Frontier8239 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8240: Space: pseudocompact, submetrizable, not weakly locally compact. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not weakly locally compact? -/
def Curated100Frontier8240 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-8241: Space: rigid, totally path disconnected, not separable. Does there exist a
topological space that is rigid, is totally path disconnected, and is not separable? -/
def Curated100Frontier8241 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8242: Space: rigid, not countable tightness, not separable. Does there exist a
topological space that is rigid, does not have countable tightness, and is not separable? -/
def Curated100Frontier8242 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-8243: Space: anticompact, linearly orderable, not paracompact. Does there exist a
topological space that is anticompact, is linearly orderable, and is not paracompact? -/
def Curated100Frontier8243 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-8244: Space: contains a copy of $\beta\mathbb{N}$, rigid, not σ-compact. Does there exist
a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not σ-compact? -/
def Curated100Frontier8244 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-8245: Space: contains a copy of $\beta\mathbb{N}$, rigid, not σ-locally compact. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not
σ-locally compact? -/
def Curated100Frontier8245 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-8246: Space: fixed-point property, not regular, not torsion-free fundamental group. Does
there exist a topological space that has the fixed-point property, is not regular, and does not
have a torsion-free fundamental group? -/
def Curated100Frontier8246 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(RegularSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8247: Space: rigid, T₁, not semiregular. Does there exist a topological space that is
rigid, is T₁, and is not semiregular? -/
def Curated100Frontier8247 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-8248: Space: rigid, T₁, not sober. Does there exist a topological space that is rigid, is
T₁, and is not sober? -/
def Curated100Frontier8248 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-8249: Space: fixed-point property, not aspherical, not regular. Does there exist a
topological space that has the fixed-point property, is not aspherical, and is not regular? -/
def Curated100Frontier8249 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(RegularSpace X)

/-- TBE-OP-8250: Space: regular, rigid, not Baire. Does there exist a topological space that is
regular, is rigid, and is not a Baire space? -/
def Curated100Frontier8250 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8251: Space: linearly orderable, rigid, not cardinality less than $\mathfrak{c}$. Does
there exist a topological space that is linearly orderable, is rigid, and does not have
cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier8251 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-8252: Space: hereditarily separable, regular, not countably paracompact. Does there exist
a topological space that is hereditarily separable, is regular, and is not countably
paracompact? -/
def Curated100Frontier8252 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    RegularSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8253: Space: realcompact, rigid, not Lindelöf. Does there exist a topological space that
is realcompact, is rigid, and is not Lindelöf? -/
def Curated100Frontier8253 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8254: Space: countable dense homogeneous, separable, not sober. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not sober? -/
def Curated100Frontier8254 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-8255: Space: fixed-point property, not functionally Hausdorff, not torsion-free
fundamental group. Does there exist a topological space that has the fixed-point property, is
not functionally Hausdorff, and does not have a torsion-free fundamental group? -/
def Curated100Frontier8255 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X) ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-8256: Space: linearly orderable, rigid, not P-space. Does there exist a topological space
that is linearly orderable, is rigid, and is not a P-space? -/
def Curated100Frontier8256 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-8257: Space: locally injectively path connected, unique sequential limits, not Hausdorff.
Does there exist a topological space that is locally injectively path connected, has unique
sequential limits, and is not Hausdorff? -/
def Curated100Frontier8257 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-8258: Space: fixed-point property, not aspherical, not functionally Hausdorff. Does there
exist a topological space that has the fixed-point property, is not aspherical, and is not
functionally Hausdorff? -/
def Curated100Frontier8258 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    ¬(TopologyByExample.AsphericalSpace X) ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-8259: Space: functionally Hausdorff, rigid, not Baire. Does there exist a topological
space that is functionally Hausdorff, is rigid, and is not a Baire space? -/
def Curated100Frontier8259 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8260: Space: rigid, totally path disconnected, not countably paracompact. Does there
exist a topological space that is rigid, is totally path disconnected, and is not countably
paracompact? -/
def Curated100Frontier8260 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8261: Space: linearly orderable, rigid, not extremally disconnected. Does there exist a
topological space that is linearly orderable, is rigid, and is not extremally disconnected? -/
def Curated100Frontier8261 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(ExtremallyDisconnected X)

/-- TBE-OP-8262: Space: biconnected, sequentially discrete, not coherent. Does there exist a
topological space that is biconnected, is sequentially discrete, and is not coherent? -/
def Curated100Frontier8262 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8263: Space: cardinality less than $\mathfrak{c}$, totally separated, not countably
metacompact. Does there exist a topological space that has cardinality less than $\mathfrak{c}$,
is totally separated, and is not countably metacompact? -/
def Curated100Frontier8263 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8264: Space: cardinality less than $\mathfrak{c}$, unique sequential limits, not
countably metacompact. Does there exist a topological space that has cardinality less than
$\mathfrak{c}$, has unique sequential limits, and is not countably metacompact? -/
def Curated100Frontier8264 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8265: Space: fully normal, has a dispersion point, not second category. Does there exist
a topological space that is fully normal, has a dispersion point, and is not of second category? -/
def Curated100Frontier8265 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8266: Space: has a dispersion point, locally compact, not pseudocompact. Does there exist
a topological space that has a dispersion point, is locally compact, and is not pseudocompact? -/
def Curated100Frontier8266 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    LocallyCompactSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-8267: Space: has a dispersion point, perfectly normal, not second category. Does there
exist a topological space that has a dispersion point, is perfectly normal, and is not of second
category? -/
def Curated100Frontier8267 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    PerfectlyNormalSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8268: Space: perfectly normal, sequentially discrete, not totally disconnected. Does
there exist a topological space that is perfectly normal, is sequentially discrete, and is not
totally disconnected? -/
def Curated100Frontier8268 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TotallyDisconnectedSpace X)

/-- TBE-OP-8269: Space: second countable, semiregular, not countably metacompact. Does there exist a
topological space that is second countable, is semiregular, and is not countably metacompact? -/
def Curated100Frontier8269 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SecondCountableTopology X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8270: Space: scattered, sequentially discrete, not KC. Does there exist a topological
space that is scattered, is sequentially discrete, and is not KC? -/
def Curated100Frontier8270 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ScatteredSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-8271: Space: locally path connected, unique sequential limits, not KC square. Does there
exist a topological space that is locally path connected, has unique sequential limits, and does
not have a KC square? -/
def Curated100Frontier8271 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyPathConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-8272: Space: biconnected, not extremally disconnected, not T₀. Does there exist a
topological space that is biconnected, is not extremally disconnected, and is not T₀? -/
def Curated100Frontier8272 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(ExtremallyDisconnected X) ∧
    ¬(T0Space X)

/-- TBE-OP-8273: Space: cardinality equal to $\mathfrak{c}$, sequentially discrete, σ-locally
compact. Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, is
sequentially discrete, and is σ-locally compact? -/
def Curated100Frontier8273 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)

/-- TBE-OP-8274: Space: countable chain condition, CW-complex, not hereditarily separable. Does
there exist a topological space that satisfies the countable chain condition, is a CW-complex,
and is not hereditarily separable? -/
def Curated100Frontier8274 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    TopologyByExample.CWComplexSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-8275: Space: sequentially discrete, σ-compact, not countably metacompact. Does there
exist a topological space that is sequentially discrete, is σ-compact, and is not countably
metacompact? -/
def Curated100Frontier8275 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    SigmaCompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8276: Space: cardinality at most $2^{\mathfrak{c}}$, rigid, not first countable. Does
there exist a topological space that has cardinality at most $2^{\mathfrak{c}}$, is rigid, and
is not first countable? -/
def Curated100Frontier8276 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-8277: Space: compact, perfectly normal, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is compact, is perfectly normal, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier8277 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8278: Space: contains a copy of $\beta\mathbb{N}$, rigid, not second category. Does there
exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is not of
second category? -/
def Curated100Frontier8278 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8279: Space: countable, P-space, not sequential. Does there exist a topological space
that is countable, is a P-space, and is not sequential? -/
def Curated100Frontier8279 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.PSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8280: Space: hereditarily separable, totally separated, not Lindelöf. Does there exist a
topological space that is hereditarily separable, is totally separated, and is not Lindelöf? -/
def Curated100Frontier8280 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8281: Space: extremally disconnected, fully normal, not Baire. Does there exist a
topological space that is extremally disconnected, is fully normal, and is not a Baire space? -/
def Curated100Frontier8281 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    ¬(BaireSpace X)

/-- TBE-OP-8282: Space: countable dense homogeneous, hereditarily separable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is countable dense homogeneous, is
hereditarily separable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8282 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8283: Space: hereditarily paracompact, sequentially discrete, not coherent. Does there
exist a topological space that is hereditarily paracompact, is sequentially discrete, and is not
coherent? -/
def Curated100Frontier8283 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-8284: Space: pseudocompact, submetrizable, not countable tightness. Does there exist a
topological space that is pseudocompact, is submetrizable, and does not have countable
tightness? -/
def Curated100Frontier8284 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8285: Space: biconnected, realcompact, not hereditarily Lindelöf. Does there exist a
topological space that is biconnected, is realcompact, and is not hereditarily Lindelöf? -/
def Curated100Frontier8285 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-8286: Space: KC square, σ-locally compact, not sober. Does there exist a topological
space that has a KC square, is σ-locally compact, and is not sober? -/
def Curated100Frontier8286 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-8287: Space: simply connected, unique sequential limits, not Hausdorff. Does there exist
a topological space that is simply connected, has unique sequential limits, and is not
Hausdorff? -/
def Curated100Frontier8287 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SimplyConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-8288: Space: KC square, σ-locally compact, not Baire. Does there exist a topological
space that has a KC square, is σ-locally compact, and is not a Baire space? -/
def Curated100Frontier8288 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(BaireSpace X)

/-- TBE-OP-8289: Space: rigid, not first countable, not sober. Does there exist a topological space
that is rigid, is not first countable, and is not sober? -/
def Curated100Frontier8289 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-8290: Space: anticompact, ultraconnected, not Baire. Does there exist a topological space
that is anticompact, is ultraconnected, and is not a Baire space? -/
def Curated100Frontier8290 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8291: Space: anticompact, rigid, not locally connected. Does there exist a topological
space that is anticompact, is rigid, and is not locally connected? -/
def Curated100Frontier8291 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-8292: Space: countable dense homogeneous, second countable, not normal. Does there exist
a topological space that is countable dense homogeneous, is second countable, and is not normal? -/
def Curated100Frontier8292 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    ¬(NormalSpace X)

/-- TBE-OP-8293: Space: rigid, semiregular, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is rigid, is semiregular, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier8293 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-8294: Space: hereditarily Lindelöf, totally separated, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is hereditarily Lindelöf, is
totally separated, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8294 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8295: Space: fixed-point property, realcompact, not countably metacompact. Does there
exist a topological space that has the fixed-point property, is realcompact, and is not
countably metacompact? -/
def Curated100Frontier8295 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8296: Space: admits a topological group structure, not contains a copy of
$\beta\mathbb{N}$, not countably paracompact. Does there exist a topological space that admits a
topological group structure, does not contain a copy of $\beta\mathbb{N}$, and is not countably
paracompact? -/
def Curated100Frontier8296 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-8297: Space: anticompact, rigid, not countable chain condition. Does there exist a
topological space that is anticompact, is rigid, and does not satisfy the countable chain
condition? -/
def Curated100Frontier8297 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8298: Space: anticompact, rigid, not radial. Does there exist a topological space that is
anticompact, is rigid, and is not radial? -/
def Curated100Frontier8298 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-8299: Space: contains a copy of $\beta\mathbb{N}$, fully normal, has a dispersion point.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is fully normal,
and has a dispersion point? -/
def Curated100Frontier8299 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.HasDispersionPoint X

/-- TBE-OP-8300: Space: core-compact, rigid, not countable tightness. Does there exist a topological
space that is core-compact, is rigid, and does not have countable tightness? -/
def Curated100Frontier8300 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-8301: Space: core-compact, unique sequential limits, not countably metacompact. Does
there exist a topological space that is core-compact, has unique sequential limits, and is not
countably metacompact? -/
def Curated100Frontier8301 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-8302: Space: countable, P-space, not locally connected. Does there exist a topological
space that is countable, is a P-space, and is not locally connected? -/
def Curated100Frontier8302 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.PSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-8303: Space: countably compact, homogeneous, not locally relatively compact. Does there
exist a topological space that is countably compact, is homogeneous, and is not locally
relatively compact? -/
def Curated100Frontier8303 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-8304: Space: extremally disconnected, homogeneous, not locally connected. Does there
exist a topological space that is extremally disconnected, is homogeneous, and is not locally
connected? -/
def Curated100Frontier8304 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-8305: Space: countably paracompact, not Baire, not has a nontrivial convergent sequence.
Does there exist a topological space that is countably paracompact, is not a Baire space, and
has no nontrivial convergent sequence? -/
def Curated100Frontier8305 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyParacompactSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8306: Space: hereditarily paracompact, rigid, not hereditarily Lindelöf. Does there exist
a topological space that is hereditarily paracompact, is rigid, and is not hereditarily
Lindelöf? -/
def Curated100Frontier8306 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-8307: Space: admits a topological group structure, radial, not completely normal. Does
there exist a topological space that admits a topological group structure, is radial, and is not
completely normal? -/
def Curated100Frontier8307 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.RadialSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-8308: Space: anticompact, rigid, not P-space. Does there exist a topological space that
is anticompact, is rigid, and is not a P-space? -/
def Curated100Frontier8308 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-8309: Space: fixed-point property, submetrizable, not semiregular. Does there exist a
topological space that has the fixed-point property, is submetrizable, and is not semiregular? -/
def Curated100Frontier8309 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-8310: Space: hereditarily paracompact, KC square, not sober. Does there exist a
topological space that is hereditarily paracompact, has a KC square, and is not sober? -/
def Curated100Frontier8310 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-8311: Space: cardinality less than $\mathfrak{c}$, rigid, not Alexandrov. Does there
exist a topological space that has cardinality less than $\mathfrak{c}$, is rigid, and is not
Alexandrov? -/
def Curated100Frontier8311 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(AlexandrovDiscrete X)

/-- TBE-OP-8312: Space: Corson compact, fixed-point property, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is Corson compact, has the
fixed-point property, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8312 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.FixedPointProperty X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8313: Space: pseudocompact, submetrizable, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is pseudocompact, is submetrizable, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier8313 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8314: Space: anticompact, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is anticompact, is rigid, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier8314 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-8315: Space: anticompact, linearly orderable, not has a countable dispersion set. Does
there exist a topological space that is anticompact, is linearly orderable, and has no countable
dispersion set? -/
def Curated100Frontier8315 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-8316: Space: biconnected, not completely normal, not fixed-point property. Does there
exist a topological space that is biconnected, is not completely normal, and does not have the
fixed-point property? -/
def Curated100Frontier8316 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(CompletelyNormalSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-8317: Space: contains a copy of $\beta\mathbb{N}$, homogeneous, ultraconnected. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is homogeneous, and
is ultraconnected? -/
def Curated100Frontier8317 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.UltraconnectedSpace X

/-- TBE-OP-8318: Space: contains a copy of $\beta\mathbb{N}$, rigid, not countable chain condition.
Does there exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and
does not satisfy the countable chain condition? -/
def Curated100Frontier8318 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-8319: Space: fixed-point property, Hausdorff, not normal. Does there exist a topological
space that has the fixed-point property, is Hausdorff, and is not normal? -/
def Curated100Frontier8319 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T2Space X ∧
    ¬(NormalSpace X)

/-- TBE-OP-8320: Space: has a dispersion point, Noetherian, not radial. Does there exist a
topological space that has a dispersion point, is Noetherian, and is not radial? -/
def Curated100Frontier8320 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-8321: Space: has a dispersion point, submetrizable, not semiregular. Does there exist a
topological space that has a dispersion point, is submetrizable, and is not semiregular? -/
def Curated100Frontier8321 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-8322: Space: linearly orderable, rigid, not totally path disconnected. Does there exist a
topological space that is linearly orderable, is rigid, and is not totally path disconnected? -/
def Curated100Frontier8322 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-8323: Space: pseudocompact, submetrizable, not semiregular. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not semiregular? -/
def Curated100Frontier8323 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-8324: Space: fixed-point property, Hausdorff, not Baire. Does there exist a topological
space that has the fixed-point property, is Hausdorff, and is not a Baire space? -/
def Curated100Frontier8324 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    T2Space X ∧
    ¬(BaireSpace X)

/-- TBE-OP-8325: Space: normal, not Baire, not has a nontrivial convergent sequence. Does there
exist a topological space that is normal, is not a Baire space, and has no nontrivial convergent
sequence? -/
def Curated100Frontier8325 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧
    ¬(BaireSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-8326: Space: rigid, not Noetherian, not second category. Does there exist a topological
space that is rigid, is not Noetherian, and is not of second category? -/
def Curated100Frontier8326 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.NoetherianSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-8327: Space: anticompact, linearly orderable, not totally disconnected. Does there exist
a topological space that is anticompact, is linearly orderable, and is not totally disconnected? -/
def Curated100Frontier8327 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TotallyDisconnectedSpace X)

/-- TBE-OP-8328: Space: anticompact, fully normal, not Baire. Does there exist a topological space
that is anticompact, is fully normal, and is not a Baire space? -/
def Curated100Frontier8328 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    ¬(BaireSpace X)

/-- TBE-OP-8329: Space: cardinality at most $2^{\mathfrak{c}}$, rigid, not Fréchet–Urysohn. Does
there exist a topological space that has cardinality at most $2^{\mathfrak{c}}$, is rigid, and
is not Fréchet–Urysohn? -/
def Curated100Frontier8329 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-8330: Space: extremally disconnected, linearly orderable, not P-space. Does there exist a
topological space that is extremally disconnected, is linearly orderable, and is not a P-space? -/
def Curated100Frontier8330 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-8331: Space: fixed-point property, submetrizable, not hereditarily separable. Does there
exist a topological space that has the fixed-point property, is submetrizable, and is not
hereditarily separable? -/
def Curated100Frontier8331 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-8332: Space: has a dispersion point, Noetherian, not sequential. Does there exist a
topological space that has a dispersion point, is Noetherian, and is not sequential? -/
def Curated100Frontier8332 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.NoetherianSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-8333: Space: radial, sequentially discrete, not well-filtered. Does there exist a
topological space that is radial, is sequentially discrete, and is not well-filtered? -/
def Curated100Frontier8333 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RadialSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-8334: Space: countable dense homogeneous, second countable, not completely normal. Does
there exist a topological space that is countable dense homogeneous, is second countable, and is
not completely normal? -/
def Curated100Frontier8334 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-8335: Space: rigid, not Fréchet–Urysohn, not sober. Does there exist a topological space
that is rigid, is not Fréchet–Urysohn, and is not sober? -/
def Curated100Frontier8335 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(FrechetUrysohnSpace X) ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-8336: Space: pseudocompact, submetrizable, not Lindelöf. Does there exist a topological
space that is pseudocompact, is submetrizable, and is not Lindelöf? -/
def Curated100Frontier8336 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-8337: Space: P-space, separable, not locally path connected. Does there exist a
topological space that is a P-space, is separable, and is not locally path connected? -/
def Curated100Frontier8337 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-8338: Space: admits a topological group structure, cardinality less than $\mathfrak{c}$,
not has a σ-locally finite base. Does there exist a topological space that admits a topological
group structure, has cardinality less than $\mathfrak{c}$, and has no σ-locally finite base? -/
def Curated100Frontier8338 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-8339: Space: biconnected, realcompact, not hereditarily paracompact. Does there exist a
topological space that is biconnected, is realcompact, and is not hereditarily paracompact? -/
def Curated100Frontier8339 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-8340: Space: fixed-point property, submetrizable, not hereditarily Lindelöf. Does there
exist a topological space that has the fixed-point property, is submetrizable, and is not
hereditarily Lindelöf? -/
def Curated100Frontier8340 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-8341: Space: fixed-point property, submetrizable, not regular. Does there exist a
topological space that has the fixed-point property, is submetrizable, and is not regular? -/
def Curated100Frontier8341 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-8342: Space: has a countable dispersion set, rigid, not σ-compact. Does there exist a
topological space that has a countable dispersion set, is rigid, and is not σ-compact? -/
def Curated100Frontier8342 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SigmaCompactSpace X)

/-! ### Follow-ups with arcs as embeddings -/

/-- TBE-OP-11183: Space: locally arc connected, unique sequential limits, not Hausdorff (with arcs).
Does there exist a topological space that is locally arc connected, has unique sequential limits,
and is not Hausdorff, where arcs are embeddings of [0, 1]? -/
def Curated100Frontier11183 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(T2Space X)

end TopologyByExample.OpenProblems.FrontierMined

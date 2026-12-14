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
# Curated-100 size ≤ 3 frontier problems (shard 01)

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

/-- TBE-OP-6651: Nontrivial space: rigid, totally disconnected. Does there exist a nontrivial
topological space that is rigid and is totally disconnected? -/
def Curated100Frontier6651 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nontrivial X ∧
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X

/-- TBE-OP-6652: Nontrivial space: rigid, totally separated. Does there exist a nontrivial
topological space that is rigid and is totally separated? -/
def Curated100Frontier6652 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nontrivial X ∧
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X

/-- TBE-OP-6653: Nontrivial space: has a dispersion point, sequentially discrete. Does there exist a
nontrivial topological space that has a dispersion point and is sequentially discrete? -/
def Curated100Frontier6653 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nontrivial X ∧
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-6654: Nontrivial space: rigid, zero-dimensional. Does there exist a nontrivial
topological space that is rigid and is zero-dimensional? -/
def Curated100Frontier6654 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nontrivial X ∧
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X

/-- TBE-OP-6655: Space: ultraconnected, not anticompact, not simply connected. Does there exist a
topological space that is ultraconnected, is not anticompact, and is not simply connected? -/
def Curated100Frontier6655 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X) ∧
    ¬(SimplyConnectedSpace X)

/-- TBE-OP-6656: Space: has a dispersion point, rigid, not locally connected. Does there exist a
topological space that has a dispersion point, is rigid, and is not locally connected? -/
def Curated100Frontier6656 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-6657: Space: fully normal, not realcompact. Does there exist a topological space that is
fully normal and is not realcompact? -/
def Curated100Frontier6657 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-6658: Space: has a dispersion point, rigid, not normal. Does there exist a topological
space that has a dispersion point, is rigid, and is not normal? -/
def Curated100Frontier6658 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-6659: Nontrivial space: rigid, sequentially discrete. Does there exist a nontrivial
topological space that is rigid and is sequentially discrete? -/
def Curated100Frontier6659 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nontrivial X ∧
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X

/-- TBE-OP-6660: Space: biconnected, rigid, not locally connected. Does there exist a topological
space that is biconnected, is rigid, and is not locally connected? -/
def Curated100Frontier6660 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-6661: Space: biconnected, rigid, not normal. Does there exist a topological space that is
biconnected, is rigid, and is not normal? -/
def Curated100Frontier6661 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-6662: Space: rigid, totally disconnected, not Corson compact. Does there exist a
topological space that is rigid, is totally disconnected, and is not Corson compact? -/
def Curated100Frontier6662 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CorsonCompactSpace X)

/-- TBE-OP-6663: Space: dyadic, rigid, not second countable. Does there exist a topological space
that is dyadic, is rigid, and is not second countable? -/
def Curated100Frontier6663 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DyadicSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-6664: Space: admits a topological group structure, biconnected, not cardinality less than
$\mathfrak{c}$. Does there exist a topological space that admits a topological group structure,
is biconnected, and does not have cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier6664 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-6665: Space: has a dispersion point, rigid, not Noetherian. Does there exist a
topological space that has a dispersion point, is rigid, and is not Noetherian? -/
def Curated100Frontier6665 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.NoetherianSpace X)

/-- TBE-OP-6666: Space: has a dispersion point, rigid, not Alexandrov. Does there exist a
topological space that has a dispersion point, is rigid, and is not Alexandrov? -/
def Curated100Frontier6666 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(AlexandrovDiscrete X)

/-- TBE-OP-6667: Space: has a dispersion point, rigid, not hyperconnected. Does there exist a
topological space that has a dispersion point, is rigid, and is not hyperconnected? -/
def Curated100Frontier6667 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(PreirreducibleSpace X)

/-- TBE-OP-6668: Space: rigid, not connected, not normal. Does there exist a topological space that
is rigid, is not connected, and is not normal? -/
def Curated100Frontier6668 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(PreconnectedSpace X) ∧
    ¬(NormalSpace X)

/-- TBE-OP-6669: Space: has a dispersion point, rigid, not hereditarily paracompact. Does there
exist a topological space that has a dispersion point, is rigid, and is not hereditarily
paracompact? -/
def Curated100Frontier6669 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-6670: Space: has a dispersion point, has a nontrivial convergent sequence, rigid. Does
there exist a topological space that has a dispersion point, has a nontrivial convergent
sequence, and is rigid? -/
def Curated100Frontier6670 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.HasNontrivialConvergentSequence X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-6671: Space: rigid, zero-dimensional, not fully normal. Does there exist a topological
space that is rigid, is zero-dimensional, and is not fully normal? -/
def Curated100Frontier6671 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-6672: Space: rigid, totally separated, not fully normal. Does there exist a topological
space that is rigid, is totally separated, and is not fully normal? -/
def Curated100Frontier6672 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-6673: Space: rigid, zero-dimensional, not second countable. Does there exist a
topological space that is rigid, is zero-dimensional, and is not second countable? -/
def Curated100Frontier6673 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-6674: Space: metrizable, rigid, not second countable. Does there exist a topological
space that is metrizable, is rigid, and is not second countable? -/
def Curated100Frontier6674 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.MetrizableSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-6675: Space: rigid, totally separated, not σ-locally compact. Does there exist a
topological space that is rigid, is totally separated, and is not σ-locally compact? -/
def Curated100Frontier6675 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-6676: Space: rigid, totally separated, not compact. Does there exist a topological space
that is rigid, is totally separated, and is not compact? -/
def Curated100Frontier6676 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(CompactSpace X)

/-- TBE-OP-6677: Space: rigid, totally disconnected, not completely metrizable. Does there exist a
topological space that is rigid, is totally disconnected, and is not completely metrizable? -/
def Curated100Frontier6677 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologicalSpace.IsCompletelyMetrizableSpace X)

/-- TBE-OP-6678: Space: rigid, totally disconnected, not dyadic. Does there exist a topological
space that is rigid, is totally disconnected, and is not dyadic? -/
def Curated100Frontier6678 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.DyadicSpace X)

/-- TBE-OP-6679: Space: rigid, totally separated, not Corson compact. Does there exist a topological
space that is rigid, is totally separated, and is not Corson compact? -/
def Curated100Frontier6679 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.CorsonCompactSpace X)

/-- TBE-OP-6680: Space: locally arc connected, not anticompact, not has a nontrivial convergent
sequence. Does there exist a topological space that is locally arc connected, is not
anticompact, and has no nontrivial convergent sequence? -/
def Curated100Frontier6680 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-6681: Space: completely metrizable, has a dispersion point, not Lindelöf. Does there
exist a topological space that is completely metrizable, has a dispersion point, and is not
Lindelöf? -/
def Curated100Frontier6681 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-6682: Space: has a dispersion point, metrizable, not second countable. Does there exist a
topological space that has a dispersion point, is metrizable, and is not second countable? -/
def Curated100Frontier6682 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-6683: Space: KC square, locally relatively compact, not regular. Does there exist a
topological space that has a KC square, is locally relatively compact, and is not regular? -/
def Curated100Frontier6683 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-6684: Space: biconnected, rigid, not Noetherian. Does there exist a topological space
that is biconnected, is rigid, and is not Noetherian? -/
def Curated100Frontier6684 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.NoetherianSpace X)

/-- TBE-OP-6685: Space: has a dispersion point, rigid, not finite. Does there exist a topological
space that has a dispersion point, is rigid, and is not finite? -/
def Curated100Frontier6685 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Finite X)

/-- TBE-OP-6686: Space: biconnected, rigid, not Alexandrov. Does there exist a topological space
that is biconnected, is rigid, and is not Alexandrov? -/
def Curated100Frontier6686 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(AlexandrovDiscrete X)

/-- TBE-OP-6687: Space: biconnected, rigid, not locally path connected. Does there exist a
topological space that is biconnected, is rigid, and is not locally path connected? -/
def Curated100Frontier6687 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-6688: Space: biconnected, rigid, not hereditarily paracompact. Does there exist a
topological space that is biconnected, is rigid, and is not hereditarily paracompact? -/
def Curated100Frontier6688 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-6689: Space: has a dispersion point, rigid, not scattered. Does there exist a topological
space that has a dispersion point, is rigid, and is not scattered? -/
def Curated100Frontier6689 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.ScatteredSpace X)

/-- TBE-OP-6690: Space: has a dispersion point, rigid, not fully T₄. Does there exist a topological
space that has a dispersion point, is rigid, and is not fully T₄? -/
def Curated100Frontier6690 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-6691: Space: has a dispersion point, rigid, not anticompact. Does there exist a
topological space that has a dispersion point, is rigid, and is not anticompact? -/
def Curated100Frontier6691 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-6692: Space: biconnected, has a nontrivial convergent sequence, rigid. Does there exist a
topological space that is biconnected, has a nontrivial convergent sequence, and is rigid? -/
def Curated100Frontier6692 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HasNontrivialConvergentSequence X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-6693: Space: rigid, zero-dimensional, not Lindelöf. Does there exist a topological space
that is rigid, is zero-dimensional, and is not Lindelöf? -/
def Curated100Frontier6693 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-6694: Space: rigid, Hausdorff, not hereditarily separable. Does there exist a topological
space that is rigid, is Hausdorff, and is not hereditarily separable? -/
def Curated100Frontier6694 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6695: Space: rigid, Urysohn, not hereditarily separable. Does there exist a topological
space that is rigid, is Urysohn, and is not hereditarily separable? -/
def Curated100Frontier6695 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6696: Space: functionally Hausdorff, rigid, not hereditarily separable. Does there exist
a topological space that is functionally Hausdorff, is rigid, and is not hereditarily separable? -/
def Curated100Frontier6696 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6697: Space: rigid, totally separated, not Lindelöf. Does there exist a topological space
that is rigid, is totally separated, and is not Lindelöf? -/
def Curated100Frontier6697 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-6698: Space: CW-complex, rigid, not separable. Does there exist a topological space that
is a CW-complex, is rigid, and is not separable? -/
def Curated100Frontier6698 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6699: Space: completely regular, rigid, not hereditarily separable. Does there exist a
topological space that is completely regular, is rigid, and is not hereditarily separable? -/
def Curated100Frontier6699 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6700: Space: has a dispersion point, T₁, not fixed-point property. Does there exist a
topological space that has a dispersion point, is T₁, and does not have the fixed-point
property? -/
def Curated100Frontier6700 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    T1Space X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-6701: Space: rigid, zero-dimensional, not hereditarily Lindelöf. Does there exist a
topological space that is rigid, is zero-dimensional, and is not hereditarily Lindelöf? -/
def Curated100Frontier6701 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-6702: Space: rigid, zero-dimensional, not σ-locally compact. Does there exist a
topological space that is rigid, is zero-dimensional, and is not σ-locally compact? -/
def Curated100Frontier6702 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-6703: Space: rigid, zero-dimensional, not has a σ-locally finite base. Does there exist a
topological space that is rigid, is zero-dimensional, and has no σ-locally finite base? -/
def Curated100Frontier6703 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-6704: Space: rigid, zero-dimensional, not compact. Does there exist a topological space
that is rigid, is zero-dimensional, and is not compact? -/
def Curated100Frontier6704 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(CompactSpace X)

/-- TBE-OP-6705: Space: completely metrizable, rigid, not second countable. Does there exist a
topological space that is completely metrizable, is rigid, and is not second countable? -/
def Curated100Frontier6705 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-6706: Space: rigid, zero-dimensional, not countable. Does there exist a topological space
that is rigid, is zero-dimensional, and is not countable? -/
def Curated100Frontier6706 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(Countable X)

/-- TBE-OP-6707: Space: rigid, zero-dimensional, not Corson compact. Does there exist a topological
space that is rigid, is zero-dimensional, and is not Corson compact? -/
def Curated100Frontier6707 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CorsonCompactSpace X)

/-- TBE-OP-6708: Space: rigid, zero-dimensional, not dyadic. Does there exist a topological space
that is rigid, is zero-dimensional, and is not dyadic? -/
def Curated100Frontier6708 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.DyadicSpace X)

/-- TBE-OP-6709: Space: rigid, totally separated, not has a σ-locally finite base. Does there exist
a topological space that is rigid, is totally separated, and has no σ-locally finite base? -/
def Curated100Frontier6709 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-6710: Space: rigid, totally separated, not second countable. Does there exist a
topological space that is rigid, is totally separated, and is not second countable? -/
def Curated100Frontier6710 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-6711: Space: rigid, totally separated, not metrizable. Does there exist a topological
space that is rigid, is totally separated, and is not metrizable? -/
def Curated100Frontier6711 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-6712: Space: rigid, totally separated, not countable. Does there exist a topological
space that is rigid, is totally separated, and is not countable? -/
def Curated100Frontier6712 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(Countable X)

/-- TBE-OP-6713: Space: rigid, totally separated, not completely metrizable. Does there exist a
topological space that is rigid, is totally separated, and is not completely metrizable? -/
def Curated100Frontier6713 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologicalSpace.IsCompletelyMetrizableSpace X)

/-- TBE-OP-6714: Space: rigid, totally separated, not dyadic. Does there exist a topological space
that is rigid, is totally separated, and is not dyadic? -/
def Curated100Frontier6714 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.DyadicSpace X)

/-- TBE-OP-6715: Space: rigid, totally disconnected, not metrizable. Does there exist a topological
space that is rigid, is totally disconnected, and is not metrizable? -/
def Curated100Frontier6715 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-6716: Space: rigid, totally disconnected, not compact. Does there exist a topological
space that is rigid, is totally disconnected, and is not compact? -/
def Curated100Frontier6716 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(CompactSpace X)

/-- TBE-OP-6717: Space: dyadic, not completely metrizable, not contains a copy of $\beta\mathbb{N}$.
Does there exist a topological space that is dyadic, is not completely metrizable, and does not
contain a copy of $\beta\mathbb{N}$? -/
def Curated100Frontier6717 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DyadicSpace X ∧
    ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∧
    ¬(TopologyByExample.ContainsBetaNat X)

/-- TBE-OP-6718: Space: rigid, totally disconnected, not second countable. Does there exist a
topological space that is rigid, is totally disconnected, and is not second countable? -/
def Curated100Frontier6718 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-6719: Nontrivial space: CW-complex, rigid. Does there exist a nontrivial topological
space that is a CW-complex and is rigid? -/
def Curated100Frontier6719 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nontrivial X ∧
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-6720: Space: biconnected, has a σ-locally finite base, not countable chain condition.
Does there exist a topological space that is biconnected, has a σ-locally finite base, and does
not satisfy the countable chain condition? -/
def Curated100Frontier6720 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-6721: Space: completely metrizable, not realcompact. Does there exist a topological space
that is completely metrizable and is not realcompact? -/
def Curated100Frontier6721 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-6722: Space: metrizable, not realcompact. Does there exist a topological space that is
metrizable and is not realcompact? -/
def Curated100Frontier6722 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.MetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-6723: Space: biconnected, metrizable, not second countable. Does there exist a
topological space that is biconnected, is metrizable, and is not second countable? -/
def Curated100Frontier6723 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-6724: Space: functionally Hausdorff, locally compact, not countably metacompact. Does
there exist a topological space that is functionally Hausdorff, is locally compact, and is not
countably metacompact? -/
def Curated100Frontier6724 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    LocallyCompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-6725: Space: biconnected, rigid, not finite. Does there exist a topological space that is
biconnected, is rigid, and is not finite? -/
def Curated100Frontier6725 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Finite X)

/-- TBE-OP-6726: Space: contains a copy of $\beta\mathbb{N}$, rigid, zero-dimensional. Does there
exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is
zero-dimensional? -/
def Curated100Frontier6726 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X

/-- TBE-OP-6727: Space: rigid, not normal, not path connected. Does there exist a topological space
that is rigid, is not normal, and is not path connected? -/
def Curated100Frontier6727 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(NormalSpace X) ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-6728: Space: rigid, zero-dimensional, not countably paracompact. Does there exist a
topological space that is rigid, is zero-dimensional, and is not countably paracompact? -/
def Curated100Frontier6728 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-6729: Space: has a dispersion point, rigid, not ultraconnected. Does there exist a
topological space that has a dispersion point, is rigid, and is not ultraconnected? -/
def Curated100Frontier6729 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.UltraconnectedSpace X)

/-- TBE-OP-6730: Space: contains a copy of $\beta\mathbb{N}$, rigid, totally separated. Does there
exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is totally
separated? -/
def Curated100Frontier6730 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X

/-- TBE-OP-6731: Space: biconnected, rigid, not extremally disconnected. Does there exist a
topological space that is biconnected, is rigid, and is not extremally disconnected? -/
def Curated100Frontier6731 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(ExtremallyDisconnected X)

/-- TBE-OP-6732: Space: biconnected, rigid, not fully T₄. Does there exist a topological space that
is biconnected, is rigid, and is not fully T₄? -/
def Curated100Frontier6732 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-6733: Space: biconnected, rigid, not scattered. Does there exist a topological space that
is biconnected, is rigid, and is not scattered? -/
def Curated100Frontier6733 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.ScatteredSpace X)

/-- TBE-OP-6734: Space: has a countable dispersion set, rigid, not locally connected. Does there
exist a topological space that has a countable dispersion set, is rigid, and is not locally
connected? -/
def Curated100Frontier6734 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-6735: Space: biconnected, rigid, not anticompact. Does there exist a topological space
that is biconnected, is rigid, and is not anticompact? -/
def Curated100Frontier6735 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-6736: Space: has a dispersion point, rigid, not completely normal. Does there exist a
topological space that has a dispersion point, is rigid, and is not completely normal? -/
def Curated100Frontier6736 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-6737: Space: rigid, zero-dimensional, not metacompact. Does there exist a topological
space that is rigid, is zero-dimensional, and is not metacompact? -/
def Curated100Frontier6737 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-6738: Space: rigid, totally separated, not completely regular. Does there exist a
topological space that is rigid, is totally separated, and is not completely regular? -/
def Curated100Frontier6738 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-6739: Space: rigid, totally separated, not countable tightness. Does there exist a
topological space that is rigid, is totally separated, and does not have countable tightness? -/
def Curated100Frontier6739 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-6740: Space: KC, rigid, not hereditarily separable. Does there exist a topological space
that is KC, is rigid, and is not hereditarily separable? -/
def Curated100Frontier6740 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6741: Space: KC square, rigid, not hereditarily separable. Does there exist a topological
space that has a KC square, is rigid, and is not hereditarily separable? -/
def Curated100Frontier6741 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6742: Space: rigid, totally separated, not normal. Does there exist a topological space
that is rigid, is totally separated, and is not normal? -/
def Curated100Frontier6742 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-6743: Space: rigid, zero-dimensional, not hereditarily paracompact. Does there exist a
topological space that is rigid, is zero-dimensional, and is not hereditarily paracompact? -/
def Curated100Frontier6743 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-6744: Space: rigid, zero-dimensional, not σ-compact. Does there exist a topological space
that is rigid, is zero-dimensional, and is not σ-compact? -/
def Curated100Frontier6744 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-6745: Space: regular, rigid, not hereditarily separable. Does there exist a topological
space that is regular, is rigid, and is not hereditarily separable? -/
def Curated100Frontier6745 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6746: Space: has a dispersion point, KC square, not fixed-point property. Does there
exist a topological space that has a dispersion point, has a KC square, and does not have the
fixed-point property? -/
def Curated100Frontier6746 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.KCSquare X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-6747: Space: has a dispersion point, KC, not fixed-point property. Does there exist a
topological space that has a dispersion point, is KC, and does not have the fixed-point
property? -/
def Curated100Frontier6747 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-6748: Space: has a dispersion point, unique sequential limits, not fixed-point property.
Does there exist a topological space that has a dispersion point, has unique sequential limits,
and does not have the fixed-point property? -/
def Curated100Frontier6748 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-6749: Space: rigid, totally separated, not weakly locally compact. Does there exist a
topological space that is rigid, is totally separated, and is not weakly locally compact? -/
def Curated100Frontier6749 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-6750: Space: has a dispersion point, not has a nontrivial convergent sequence, not
locally connected. Does there exist a topological space that has a dispersion point, has no
nontrivial convergent sequence, and is not locally connected? -/
def Curated100Frontier6750 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-6751: Space: KC square, rigid, not separable. Does there exist a topological space that
has a KC square, is rigid, and is not separable? -/
def Curated100Frontier6751 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6752: Space: rigid, totally separated, not countably compact. Does there exist a
topological space that is rigid, is totally separated, and is not countably compact? -/
def Curated100Frontier6752 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-6753: Space: rigid, Hausdorff, not separable. Does there exist a topological space that
is rigid, is Hausdorff, and is not separable? -/
def Curated100Frontier6753 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6754: Space: rigid, totally separated, not hereditarily separable. Does there exist a
topological space that is rigid, is totally separated, and is not hereditarily separable? -/
def Curated100Frontier6754 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6755: Space: rigid, totally separated, not σ-compact. Does there exist a topological
space that is rigid, is totally separated, and is not σ-compact? -/
def Curated100Frontier6755 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-6756: Space: rigid, Urysohn, not separable. Does there exist a topological space that is
rigid, is Urysohn, and is not separable? -/
def Curated100Frontier6756 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6757: Space: rigid, Hausdorff, not fully normal. Does there exist a topological space
that is rigid, is Hausdorff, and is not fully normal? -/
def Curated100Frontier6757 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-6758: Space: rigid, zero-dimensional, not completely metrizable. Does there exist a
topological space that is rigid, is zero-dimensional, and is not completely metrizable? -/
def Curated100Frontier6758 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologicalSpace.IsCompletelyMetrizableSpace X)

/-- TBE-OP-6759: Space: functionally Hausdorff, rigid, not separable. Does there exist a topological
space that is functionally Hausdorff, is rigid, and is not separable? -/
def Curated100Frontier6759 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6760: Space: rigid, totally separated, not hereditarily Lindelöf. Does there exist a
topological space that is rigid, is totally separated, and is not hereditarily Lindelöf? -/
def Curated100Frontier6760 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-6761: Space: regular, rigid, not separable. Does there exist a topological space that is
regular, is rigid, and is not separable? -/
def Curated100Frontier6761 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6762: Space: has a dispersion point, T₀, not fixed-point property. Does there exist a
topological space that has a dispersion point, is T₀, and does not have the fixed-point
property? -/
def Curated100Frontier6762 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    T0Space X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-6763: Space: completely regular, rigid, not separable. Does there exist a topological
space that is completely regular, is rigid, and is not separable? -/
def Curated100Frontier6763 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6764: Space: rigid, totally separated, not hereditarily paracompact. Does there exist a
topological space that is rigid, is totally separated, and is not hereditarily paracompact? -/
def Curated100Frontier6764 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-6765: Space: rigid, totally disconnected, not paracompact. Does there exist a topological
space that is rigid, is totally disconnected, and is not paracompact? -/
def Curated100Frontier6765 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-6766: Nontrivial space: linearly orderable, rigid. Does there exist a nontrivial
topological space that is linearly orderable and is rigid? -/
def Curated100Frontier6766 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nontrivial X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-6767: Space: rigid, totally disconnected, not σ-locally compact. Does there exist a
topological space that is rigid, is totally disconnected, and is not σ-locally compact? -/
def Curated100Frontier6767 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-6768: Space: rigid, totally disconnected, not has a σ-locally finite base. Does there
exist a topological space that is rigid, is totally disconnected, and has no σ-locally finite
base? -/
def Curated100Frontier6768 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-6769: Space: rigid, totally disconnected, not fully normal. Does there exist a
topological space that is rigid, is totally disconnected, and is not fully normal? -/
def Curated100Frontier6769 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-6770: Space: rigid, totally disconnected, not countable. Does there exist a topological
space that is rigid, is totally disconnected, and is not countable? -/
def Curated100Frontier6770 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(Countable X)

/-- TBE-OP-6771: Space: admits a topological group structure, Corson compact, not first countable.
Does there exist a topological space that admits a topological group structure, is Corson
compact, and is not first countable? -/
def Curated100Frontier6771 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.CorsonCompactSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-6772: Space: has a dispersion point, sequentially discrete, not fully normal. Does there
exist a topological space that has a dispersion point, is sequentially discrete, and is not
fully normal? -/
def Curated100Frontier6772 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-6773: Space: has a dispersion point, sequentially discrete, not countable. Does there
exist a topological space that has a dispersion point, is sequentially discrete, and is not
countable? -/
def Curated100Frontier6773 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Countable X)

/-- TBE-OP-6774: Space: CW-complex, not realcompact. Does there exist a topological space that is a
CW-complex and is not realcompact? -/
def Curated100Frontier6774 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-6775: Space: completely regular, locally compact, not countably metacompact. Does there
exist a topological space that is completely regular, is locally compact, and is not countably
metacompact? -/
def Curated100Frontier6775 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    LocallyCompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-6776: Space: KC square, σ-locally compact, not Hausdorff. Does there exist a topological
space that has a KC square, is σ-locally compact, and is not Hausdorff? -/
def Curated100Frontier6776 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    ¬(T2Space X)

/-- TBE-OP-6777: Space: rigid, zero-dimensional, not countably metacompact. Does there exist a
topological space that is rigid, is zero-dimensional, and is not countably metacompact? -/
def Curated100Frontier6777 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-6778: Space: biconnected, rigid, not ultraconnected. Does there exist a topological space
that is biconnected, is rigid, and is not ultraconnected? -/
def Curated100Frontier6778 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.UltraconnectedSpace X)

/-- TBE-OP-6779: Space: rigid, not normal, not simply connected. Does there exist a topological
space that is rigid, is not normal, and is not simply connected? -/
def Curated100Frontier6779 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(NormalSpace X) ∧
    ¬(SimplyConnectedSpace X)

/-- TBE-OP-6780: Space: rigid, zero-dimensional, not normal. Does there exist a topological space
that is rigid, is zero-dimensional, and is not normal? -/
def Curated100Frontier6780 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-6781: Space: rigid, T₁, not fully normal. Does there exist a topological space that is
rigid, is T₁, and is not fully normal? -/
def Curated100Frontier6781 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-6782: Space: rigid, totally separated, not regular. Does there exist a topological space
that is rigid, is totally separated, and is not regular? -/
def Curated100Frontier6782 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-6783: Space: rigid, zero-dimensional, not countable tightness. Does there exist a
topological space that is rigid, is zero-dimensional, and does not have countable tightness? -/
def Curated100Frontier6783 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-6784: Space: rigid, well-filtered, not hereditarily separable. Does there exist a
topological space that is rigid, is well-filtered, and is not hereditarily separable? -/
def Curated100Frontier6784 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WellFilteredSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6785: Space: rigid, totally separated, not countably metacompact. Does there exist a
topological space that is rigid, is totally separated, and is not countably metacompact? -/
def Curated100Frontier6785 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-6786: Space: rigid, T₁, not hereditarily separable. Does there exist a topological space
that is rigid, is T₁, and is not hereditarily separable? -/
def Curated100Frontier6786 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6787: Space: contains a copy of $\beta\mathbb{N}$, rigid, totally disconnected. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is
totally disconnected? -/
def Curated100Frontier6787 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X

/-- TBE-OP-6788: Space: dyadic, rigid, not separable. Does there exist a topological space that is
dyadic, is rigid, and is not separable? -/
def Curated100Frontier6788 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DyadicSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6789: Space: rigid, unique sequential limits, not hereditarily separable. Does there
exist a topological space that is rigid, has unique sequential limits, and is not hereditarily
separable? -/
def Curated100Frontier6789 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6790: Space: rigid, sober, not hereditarily separable. Does there exist a topological
space that is rigid, is sober, and is not hereditarily separable? -/
def Curated100Frontier6790 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6791: Space: rigid, unique sequential limits, not fully normal. Does there exist a
topological space that is rigid, has unique sequential limits, and is not fully normal? -/
def Curated100Frontier6791 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-6792: Space: rigid, totally separated, not countably paracompact. Does there exist a
topological space that is rigid, is totally separated, and is not countably paracompact? -/
def Curated100Frontier6792 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-6793: Space: rigid, totally separated, not metacompact. Does there exist a topological
space that is rigid, is totally separated, and is not metacompact? -/
def Curated100Frontier6793 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-6794: Space: rigid, zero-dimensional, not separable. Does there exist a topological space
that is rigid, is zero-dimensional, and is not separable? -/
def Curated100Frontier6794 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6795: Space: rigid, zero-dimensional, not weakly locally compact. Does there exist a
topological space that is rigid, is zero-dimensional, and is not weakly locally compact? -/
def Curated100Frontier6795 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-6796: Space: rigid, zero-dimensional, not Fréchet–Urysohn. Does there exist a topological
space that is rigid, is zero-dimensional, and is not Fréchet–Urysohn? -/
def Curated100Frontier6796 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-6797: Space: rigid, zero-dimensional, not perfectly normal. Does there exist a
topological space that is rigid, is zero-dimensional, and is not perfectly normal? -/
def Curated100Frontier6797 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-6798: Space: rigid, zero-dimensional, not countably compact. Does there exist a
topological space that is rigid, is zero-dimensional, and is not countably compact? -/
def Curated100Frontier6798 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-6799: Space: rigid, totally disconnected, not countable tightness. Does there exist a
topological space that is rigid, is totally disconnected, and does not have countable tightness? -/
def Curated100Frontier6799 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-6800: Space: rigid, zero-dimensional, not hereditarily separable. Does there exist a
topological space that is rigid, is zero-dimensional, and is not hereditarily separable? -/
def Curated100Frontier6800 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6801: Space: KC, rigid, not fully normal. Does there exist a topological space that is
KC, is rigid, and is not fully normal? -/
def Curated100Frontier6801 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-6802: Space: rigid, totally separated, not separable. Does there exist a topological
space that is rigid, is totally separated, and is not separable? -/
def Curated100Frontier6802 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6803: Space: rigid, zero-dimensional, not first countable. Does there exist a topological
space that is rigid, is zero-dimensional, and is not first countable? -/
def Curated100Frontier6803 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-6804: Space: functionally Hausdorff, has a dispersion point, not fixed-point property.
Does there exist a topological space that is functionally Hausdorff, has a dispersion point, and
does not have the fixed-point property? -/
def Curated100Frontier6804 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-6805: Space: rigid, not first countable, not has a nontrivial convergent sequence. Does
there exist a topological space that is rigid, is not first countable, and has no nontrivial
convergent sequence? -/
def Curated100Frontier6805 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(FirstCountableTopology X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

/-- TBE-OP-6806: Space: has a dispersion point, Urysohn, not fixed-point property. Does there exist
a topological space that has a dispersion point, is Urysohn, and does not have the fixed-point
property? -/
def Curated100Frontier6806 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    T25Space X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-6807: Space: has a dispersion point, Hausdorff, not fixed-point property. Does there
exist a topological space that has a dispersion point, is Hausdorff, and does not have the
fixed-point property? -/
def Curated100Frontier6807 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    T2Space X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-6808: Space: KC square, rigid, not fully normal. Does there exist a topological space
that has a KC square, is rigid, and is not fully normal? -/
def Curated100Frontier6808 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-6809: Space: KC, rigid, not separable. Does there exist a topological space that is KC,
is rigid, and is not separable? -/
def Curated100Frontier6809 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6810: Space: rigid, totally separated, not Fréchet–Urysohn. Does there exist a
topological space that is rigid, is totally separated, and is not Fréchet–Urysohn? -/
def Curated100Frontier6810 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-6811: Space: KC, rigid, not paracompact. Does there exist a topological space that is KC,
is rigid, and is not paracompact? -/
def Curated100Frontier6811 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-6812: Space: KC square, rigid, not paracompact. Does there exist a topological space that
has a KC square, is rigid, and is not paracompact? -/
def Curated100Frontier6812 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-6813: Space: rigid, totally disconnected, not Lindelöf. Does there exist a topological
space that is rigid, is totally disconnected, and is not Lindelöf? -/
def Curated100Frontier6813 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-6814: Space: rigid, totally separated, not completely normal. Does there exist a
topological space that is rigid, is totally separated, and is not completely normal? -/
def Curated100Frontier6814 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-6815: Space: rigid, totally separated, not first countable. Does there exist a
topological space that is rigid, is totally separated, and is not first countable? -/
def Curated100Frontier6815 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-6816: Space: sequentially discrete, not KC, not second category. Does there exist a
topological space that is sequentially discrete, is not KC, and is not of second category? -/
def Curated100Frontier6816 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-6817: Space: rigid, totally disconnected, not weakly locally compact. Does there exist a
topological space that is rigid, is totally disconnected, and is not weakly locally compact? -/
def Curated100Frontier6817 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-6818: Space: rigid, totally disconnected, not completely regular. Does there exist a
topological space that is rigid, is totally disconnected, and is not completely regular? -/
def Curated100Frontier6818 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-6819: Space: rigid, Urysohn, not fully normal. Does there exist a topological space that
is rigid, is Urysohn, and is not fully normal? -/
def Curated100Frontier6819 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-6820: Space: rigid, totally separated, not perfectly normal. Does there exist a
topological space that is rigid, is totally separated, and is not perfectly normal? -/
def Curated100Frontier6820 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-6821: Space: rigid, totally disconnected, not countably compact. Does there exist a
topological space that is rigid, is totally disconnected, and is not countably compact? -/
def Curated100Frontier6821 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-6822: Space: rigid, totally disconnected, not Fréchet–Urysohn. Does there exist a
topological space that is rigid, is totally disconnected, and is not Fréchet–Urysohn? -/
def Curated100Frontier6822 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-6823: Space: rigid, totally disconnected, not σ-compact. Does there exist a topological
space that is rigid, is totally disconnected, and is not σ-compact? -/
def Curated100Frontier6823 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-6824: Space: rigid, totally separated, not sequentially compact. Does there exist a
topological space that is rigid, is totally separated, and is not sequentially compact? -/
def Curated100Frontier6824 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-6825: Space: rigid, totally disconnected, not hereditarily separable. Does there exist a
topological space that is rigid, is totally disconnected, and is not hereditarily separable? -/
def Curated100Frontier6825 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6826: Space: rigid, totally disconnected, not first countable. Does there exist a
topological space that is rigid, is totally disconnected, and is not first countable? -/
def Curated100Frontier6826 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-6827: Space: rigid, totally disconnected, not normal. Does there exist a topological
space that is rigid, is totally disconnected, and is not normal? -/
def Curated100Frontier6827 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-6828: Space: rigid, totally disconnected, not hereditarily Lindelöf. Does there exist a
topological space that is rigid, is totally disconnected, and is not hereditarily Lindelöf? -/
def Curated100Frontier6828 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-6829: Space: fully normal, rigid, not Lindelöf. Does there exist a topological space that
is fully normal, is rigid, and is not Lindelöf? -/
def Curated100Frontier6829 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-6830: Space: rigid, totally disconnected, not completely normal. Does there exist a
topological space that is rigid, is totally disconnected, and is not completely normal? -/
def Curated100Frontier6830 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-6831: Space: perfectly normal, rigid, not countable chain condition. Does there exist a
topological space that is perfectly normal, is rigid, and does not satisfy the countable chain
condition? -/
def Curated100Frontier6831 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-6832: Space: rigid, totally disconnected, not hereditarily paracompact. Does there exist
a topological space that is rigid, is totally disconnected, and is not hereditarily paracompact? -/
def Curated100Frontier6832 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-6833: Space: rigid, totally disconnected, not perfectly normal. Does there exist a
topological space that is rigid, is totally disconnected, and is not perfectly normal? -/
def Curated100Frontier6833 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-6834: Space: functionally Hausdorff, perfectly normal, not realcompact. Does there exist
a topological space that is functionally Hausdorff, is perfectly normal, and is not realcompact? -/
def Curated100Frontier6834 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-6835: Space: rigid, totally disconnected, not linearly orderable. Does there exist a
topological space that is rigid, is totally disconnected, and is not linearly orderable? -/
def Curated100Frontier6835 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder))

/-- TBE-OP-6836: Space: cardinality less than $\mathfrak{c}$, dyadic, not first countable. Does
there exist a topological space that has cardinality less than $\mathfrak{c}$, is dyadic, and is
not first countable? -/
def Curated100Frontier6836 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    TopologyByExample.DyadicSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-6837: Space: completely regular, rigid, not countable chain condition. Does there exist a
topological space that is completely regular, is rigid, and does not satisfy the countable chain
condition? -/
def Curated100Frontier6837 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-6838: Space: has a dispersion point, sequentially discrete, not completely regular. Does
there exist a topological space that has a dispersion point, is sequentially discrete, and is
not completely regular? -/
def Curated100Frontier6838 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-6839: Space: has a dispersion point, sequentially discrete, not normal. Does there exist
a topological space that has a dispersion point, is sequentially discrete, and is not normal? -/
def Curated100Frontier6839 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-6840: Space: has a dispersion point, sequentially discrete, not completely normal. Does
there exist a topological space that has a dispersion point, is sequentially discrete, and is
not completely normal? -/
def Curated100Frontier6840 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-6841: Space: has a dispersion point, sequentially discrete, not perfectly normal. Does
there exist a topological space that has a dispersion point, is sequentially discrete, and is
not perfectly normal? -/
def Curated100Frontier6841 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-6842: Space: has a dispersion point, sequentially discrete, not compact. Does there exist
a topological space that has a dispersion point, is sequentially discrete, and is not compact? -/
def Curated100Frontier6842 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(CompactSpace X)

/-- TBE-OP-6843: Space: cardinality equal to $\mathfrak{c}$, dyadic, not first countable. Does there
exist a topological space that has cardinality equal to $\mathfrak{c}$, is dyadic, and is not
first countable? -/
def Curated100Frontier6843 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.DyadicSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-6844: Space: biconnected, completely metrizable, not countable chain condition. Does
there exist a topological space that is biconnected, is completely metrizable, and does not
satisfy the countable chain condition? -/
def Curated100Frontier6844 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-6845: Space: has a dispersion point, has a σ-locally finite base, not Lindelöf. Does
there exist a topological space that has a dispersion point, has a σ-locally finite base, and is
not Lindelöf? -/
def Curated100Frontier6845 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-6846: Space: anticompact, ultraconnected, not weakly locally compact. Does there exist a
topological space that is anticompact, is ultraconnected, and is not weakly locally compact? -/
def Curated100Frontier6846 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-6847: Space: perfectly normal, separable, not fully T₄. Does there exist a topological
space that is perfectly normal, is separable, and is not fully T₄? -/
def Curated100Frontier6847 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-6848: Space: has a countable dispersion set, rigid, not locally path connected. Does
there exist a topological space that has a countable dispersion set, is rigid, and is not
locally path connected? -/
def Curated100Frontier6848 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-6849: Space: rigid, not fixed-point property, not normal. Does there exist a topological
space that is rigid, does not have the fixed-point property, and is not normal? -/
def Curated100Frontier6849 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(NormalSpace X)

/-- TBE-OP-6850: Space: biconnected, rigid, not completely normal. Does there exist a topological
space that is biconnected, is rigid, and is not completely normal? -/
def Curated100Frontier6850 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-6851: Space: rigid, totally path disconnected, not locally connected. Does there exist a
topological space that is rigid, is totally path disconnected, and is not locally connected? -/
def Curated100Frontier6851 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-6852: Space: $d$-space, rigid, not hereditarily separable. Does there exist a topological
space that is a $d$-space, is rigid, and is not hereditarily separable? -/
def Curated100Frontier6852 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6853: Space: rigid, totally separated, not semiregular. Does there exist a topological
space that is rigid, is totally separated, and is not semiregular? -/
def Curated100Frontier6853 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-6854: Space: rigid, zero-dimensional, not weight at most $\mathfrak{c}$. Does there exist
a topological space that is rigid, is zero-dimensional, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier6854 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-6855: Space: rigid, totally separated, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is rigid, is totally separated, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier6855 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-6856: Space: rigid, zero-dimensional, not completely normal. Does there exist a
topological space that is rigid, is zero-dimensional, and is not completely normal? -/
def Curated100Frontier6856 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-6857: Space: rigid, zero-dimensional, not sequential. Does there exist a topological
space that is rigid, is zero-dimensional, and is not sequential? -/
def Curated100Frontier6857 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-6858: Space: linearly orderable, rigid, not paracompact. Does there exist a topological
space that is linearly orderable, is rigid, and is not paracompact? -/
def Curated100Frontier6858 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-6859: Space: rigid, totally path disconnected, not has a σ-locally finite base. Does
there exist a topological space that is rigid, is totally path disconnected, and has no
σ-locally finite base? -/
def Curated100Frontier6859 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-6860: Space: contains a copy of $\beta\mathbb{N}$, dyadic, rigid. Does there exist a
topological space that contains a copy of $\beta\mathbb{N}$, is dyadic, and is rigid? -/
def Curated100Frontier6860 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.DyadicSpace X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-6861: Space: rigid, well-filtered, not separable. Does there exist a topological space
that is rigid, is well-filtered, and is not separable? -/
def Curated100Frontier6861 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WellFilteredSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6862: Space: metrizable, rigid, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is metrizable, is rigid, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier6862 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.MetrizableSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-6863: Space: rigid, T₁, not separable. Does there exist a topological space that is
rigid, is T₁, and is not separable? -/
def Curated100Frontier6863 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6864: Space: rigid, totally separated, not radial. Does there exist a topological space
that is rigid, is totally separated, and is not radial? -/
def Curated100Frontier6864 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-6865: Space: rigid, totally separated, not zero-dimensional. Does there exist a
topological space that is rigid, is totally separated, and is not zero-dimensional? -/
def Curated100Frontier6865 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-6866: Space: linearly orderable, rigid, not sequential. Does there exist a topological
space that is linearly orderable, is rigid, and is not sequential? -/
def Curated100Frontier6866 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-6867: Space: rigid, sober, not separable. Does there exist a topological space that is
rigid, is sober, and is not separable? -/
def Curated100Frontier6867 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6868: Space: rigid, unique sequential limits, not separable. Does there exist a
topological space that is rigid, has unique sequential limits, and is not separable? -/
def Curated100Frontier6868 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6869: Space: rigid, totally separated, not sequential. Does there exist a topological
space that is rigid, is totally separated, and is not sequential? -/
def Curated100Frontier6869 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-6870: Space: sequentially discrete, not KC square, not second category. Does there exist
a topological space that is sequentially discrete, does not have a KC square, and is not of
second category? -/
def Curated100Frontier6870 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-6871: Space: rigid, T₁, not normal. Does there exist a topological space that is rigid,
is T₁, and is not normal? -/
def Curated100Frontier6871 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(NormalSpace X)

/-- TBE-OP-6872: Space: rigid, unique sequential limits, not paracompact. Does there exist a
topological space that is rigid, has unique sequential limits, and is not paracompact? -/
def Curated100Frontier6872 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-6873: Space: rigid, totally path disconnected, not Fréchet–Urysohn. Does there exist a
topological space that is rigid, is totally path disconnected, and is not Fréchet–Urysohn? -/
def Curated100Frontier6873 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-6874: Space: rigid, zero-dimensional, not linearly orderable. Does there exist a
topological space that is rigid, is zero-dimensional, and is not linearly orderable? -/
def Curated100Frontier6874 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder))

/-- TBE-OP-6875: Space: rigid, totally separated, not realcompact. Does there exist a topological
space that is rigid, is totally separated, and is not realcompact? -/
def Curated100Frontier6875 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-6876: Space: rigid, totally disconnected, not countably paracompact. Does there exist a
topological space that is rigid, is totally disconnected, and is not countably paracompact? -/
def Curated100Frontier6876 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-6877: Space: rigid, totally path disconnected, not sequential. Does there exist a
topological space that is rigid, is totally path disconnected, and is not sequential? -/
def Curated100Frontier6877 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-6878: Space: rigid, totally disconnected, not Urysohn. Does there exist a topological
space that is rigid, is totally disconnected, and is not Urysohn? -/
def Curated100Frontier6878 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(T25Space X)

/-- TBE-OP-6879: Space: rigid, zero-dimensional, not sequentially compact. Does there exist a
topological space that is rigid, is zero-dimensional, and is not sequentially compact? -/
def Curated100Frontier6879 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-6880: Space: rigid, T₁, not completely regular. Does there exist a topological space that
is rigid, is T₁, and is not completely regular? -/
def Curated100Frontier6880 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-6881: Space: rigid, totally disconnected, not functionally Hausdorff. Does there exist a
topological space that is rigid, is totally disconnected, and is not functionally Hausdorff? -/
def Curated100Frontier6881 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-6882: Space: rigid, not has a nontrivial convergent sequence, not locally path connected.
Does there exist a topological space that is rigid, has no nontrivial convergent sequence, and
is not locally path connected? -/
def Curated100Frontier6882 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-6883: Space: biconnected, not fixed-point property, not locally connected. Does there
exist a topological space that is biconnected, does not have the fixed-point property, and is
not locally connected? -/
def Curated100Frontier6883 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(LocallyConnectedSpace X)

/-- TBE-OP-6884: Space: rigid, totally disconnected, not regular. Does there exist a topological
space that is rigid, is totally disconnected, and is not regular? -/
def Curated100Frontier6884 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-6885: Space: rigid, totally disconnected, not separable. Does there exist a topological
space that is rigid, is totally disconnected, and is not separable? -/
def Curated100Frontier6885 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6886: Space: rigid, totally disconnected, not sequential. Does there exist a topological
space that is rigid, is totally disconnected, and is not sequential? -/
def Curated100Frontier6886 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-6887: Space: rigid, totally separated, not P-space. Does there exist a topological space
that is rigid, is totally separated, and is not a P-space? -/
def Curated100Frontier6887 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-6888: Space: biconnected, not fixed-point property, not strongly connected. Does there
exist a topological space that is biconnected, does not have the fixed-point property, and is
not strongly connected? -/
def Curated100Frontier6888 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-6889: Space: rigid, totally separated, not linearly orderable. Does there exist a
topological space that is rigid, is totally separated, and is not linearly orderable? -/
def Curated100Frontier6889 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder))

/-- TBE-OP-6890: Space: fully normal, rigid, not hereditarily separable. Does there exist a
topological space that is fully normal, is rigid, and is not hereditarily separable? -/
def Curated100Frontier6890 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-6891: Space: rigid, totally disconnected, not locally relatively compact. Does there
exist a topological space that is rigid, is totally disconnected, and is not locally relatively
compact? -/
def Curated100Frontier6891 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-6892: Space: rigid, totally disconnected, not locally compact. Does there exist a
topological space that is rigid, is totally disconnected, and is not locally compact? -/
def Curated100Frontier6892 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-6893: Space: functionally Hausdorff, rigid, not paracompact. Does there exist a
topological space that is functionally Hausdorff, is rigid, and is not paracompact? -/
def Curated100Frontier6893 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-6894: Space: linearly orderable, rigid, not countable chain condition. Does there exist a
topological space that is linearly orderable, is rigid, and does not satisfy the countable chain
condition? -/
def Curated100Frontier6894 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-6895: Space: has a dispersion point, rigid, not metacompact. Does there exist a
topological space that has a dispersion point, is rigid, and is not metacompact? -/
def Curated100Frontier6895 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-6896: Space: rigid, totally disconnected, not sequentially compact. Does there exist a
topological space that is rigid, is totally disconnected, and is not sequentially compact? -/
def Curated100Frontier6896 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-6897: Space: rigid, totally disconnected, not P-space. Does there exist a topological
space that is rigid, is totally disconnected, and is not a P-space? -/
def Curated100Frontier6897 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-6898: Space: KC square, rigid, not countable chain condition. Does there exist a
topological space that has a KC square, is rigid, and does not satisfy the countable chain
condition? -/
def Curated100Frontier6898 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-6899: Space: rigid, Hausdorff, not countable chain condition. Does there exist a
topological space that is rigid, is Hausdorff, and does not satisfy the countable chain
condition? -/
def Curated100Frontier6899 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-6900: Space: admits a topological group structure, biconnected, not second countable.
Does there exist a topological space that admits a topological group structure, is biconnected,
and is not second countable? -/
def Curated100Frontier6900 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-6901: Space: rigid, Urysohn, not countable chain condition. Does there exist a
topological space that is rigid, is Urysohn, and does not satisfy the countable chain condition? -/
def Curated100Frontier6901 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-6902: Space: CW-complex, rigid, not weakly locally compact. Does there exist a
topological space that is a CW-complex, is rigid, and is not weakly locally compact? -/
def Curated100Frontier6902 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-6903: Space: has a dispersion point, sequentially discrete, not Hausdorff. Does there
exist a topological space that has a dispersion point, is sequentially discrete, and is not
Hausdorff? -/
def Curated100Frontier6903 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-6904: Space: functionally Hausdorff, rigid, not countable chain condition. Does there
exist a topological space that is functionally Hausdorff, is rigid, and does not satisfy the
countable chain condition? -/
def Curated100Frontier6904 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-6905: Space: has a dispersion point, sequentially discrete, not Urysohn. Does there exist
a topological space that has a dispersion point, is sequentially discrete, and is not Urysohn? -/
def Curated100Frontier6905 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(T25Space X)

/-- TBE-OP-6906: Space: regular, rigid, not countable chain condition. Does there exist a
topological space that is regular, is rigid, and does not satisfy the countable chain condition? -/
def Curated100Frontier6906 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-6907: Space: fully normal, rigid, not separable. Does there exist a topological space
that is fully normal, is rigid, and is not separable? -/
def Curated100Frontier6907 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6908: Space: has a dispersion point, sequentially discrete, not functionally Hausdorff.
Does there exist a topological space that has a dispersion point, is sequentially discrete, and
is not functionally Hausdorff? -/
def Curated100Frontier6908 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-6909: Space: has a dispersion point, sequentially discrete, not regular. Does there exist
a topological space that has a dispersion point, is sequentially discrete, and is not regular? -/
def Curated100Frontier6909 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-6910: Space: locally relatively compact, not countably metacompact. Does there exist a
topological space that is locally relatively compact and is not countably metacompact? -/
def Curated100Frontier6910 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-6911: Space: linearly orderable, has a σ-locally finite base, not realcompact. Does there
exist a topological space that is linearly orderable, has a σ-locally finite base, and is not
realcompact? -/
def Curated100Frontier6911 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-6912: Space: admits a topological group structure, sequentially compact, not σ-compact.
Does there exist a topological space that admits a topological group structure, is sequentially
compact, and is not σ-compact? -/
def Curated100Frontier6912 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    SeqCompactSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-6913: Space: Corson compact, rigid, not second countable. Does there exist a topological
space that is Corson compact, is rigid, and is not second countable? -/
def Curated100Frontier6913 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-6914: Space: Corson compact, perfectly normal, not second countable. Does there exist a
topological space that is Corson compact, is perfectly normal, and is not second countable? -/
def Curated100Frontier6914 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-6915: Space: CW-complex, rigid, not sequentially compact. Does there exist a topological
space that is a CW-complex, is rigid, and is not sequentially compact? -/
def Curated100Frontier6915 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-6916: Space: dyadic, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does there exist
a topological space that is dyadic, is rigid, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier6916 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DyadicSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-6917: Space: rigid, zero-dimensional, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is rigid, is zero-dimensional, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier6917 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-6918: Space: rigid, totally path disconnected, not metrizable. Does there exist a
topological space that is rigid, is totally path disconnected, and is not metrizable? -/
def Curated100Frontier6918 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-6919: Space: rigid, zero-dimensional, not countable chain condition. Does there exist a
topological space that is rigid, is zero-dimensional, and does not satisfy the countable chain
condition? -/
def Curated100Frontier6919 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-6920: Space: rigid, zero-dimensional, not Baire. Does there exist a topological space
that is rigid, is zero-dimensional, and is not a Baire space? -/
def Curated100Frontier6920 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-6921: Space: rigid, zero-dimensional, not realcompact. Does there exist a topological
space that is rigid, is zero-dimensional, and is not realcompact? -/
def Curated100Frontier6921 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-6922: Space: biconnected, not finite, not fixed-point property. Does there exist a
topological space that is biconnected, is not finite, and does not have the fixed-point
property? -/
def Curated100Frontier6922 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(Finite X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-6923: Space: rigid, totally separated, not countable chain condition. Does there exist a
topological space that is rigid, is totally separated, and does not satisfy the countable chain
condition? -/
def Curated100Frontier6923 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-6924: Space: rigid, not has a nontrivial convergent sequence, not second countable. Does
there exist a topological space that is rigid, has no nontrivial convergent sequence, and is not
second countable? -/
def Curated100Frontier6924 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-6925: Space: metrizable, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is metrizable, is rigid, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier6925 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.MetrizableSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-6926: Space: CW-complex, rigid, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is a CW-complex, is rigid, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier6926 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-6927: Space: rigid, zero-dimensional, not radial. Does there exist a topological space
that is rigid, is zero-dimensional, and is not radial? -/
def Curated100Frontier6927 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-6928: Space: $d$-space, rigid, not separable. Does there exist a topological space that
is a $d$-space, is rigid, and is not separable? -/
def Curated100Frontier6928 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-6929: Space: biconnected, not fixed-point property, not Noetherian. Does there exist a
topological space that is biconnected, does not have the fixed-point property, and is not
Noetherian? -/
def Curated100Frontier6929 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologicalSpace.NoetherianSpace X)

/-- TBE-OP-6930: Space: rigid, totally separated, not Baire. Does there exist a topological space
that is rigid, is totally separated, and is not a Baire space? -/
def Curated100Frontier6930 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-6931: Space: completely metrizable, rigid, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is completely metrizable, is rigid, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier6931 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-6932: Space: has a dispersion point, metrizable, not fixed-point property. Does there
exist a topological space that has a dispersion point, is metrizable, and does not have the
fixed-point property? -/
def Curated100Frontier6932 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-6933: Space: rigid, T₁, not paracompact. Does there exist a topological space that is
rigid, is T₁, and is not paracompact? -/
def Curated100Frontier6933 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-6934: Space: fully normal, has a dispersion point, not fixed-point property. Does there
exist a topological space that is fully normal, has a dispersion point, and does not have the
fixed-point property? -/
def Curated100Frontier6934 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-6935: Space: has a dispersion point, submetrizable, not fixed-point property. Does there
exist a topological space that has a dispersion point, is submetrizable, and does not have the
fixed-point property? -/
def Curated100Frontier6935 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-6936: Space: rigid, totally path disconnected, not first countable. Does there exist a
topological space that is rigid, is totally path disconnected, and is not first countable? -/
def Curated100Frontier6936 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-6937: Space: rigid, totally disconnected, not countably metacompact. Does there exist a
topological space that is rigid, is totally disconnected, and is not countably metacompact? -/
def Curated100Frontier6937 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-6938: Space: rigid, totally disconnected, not KC. Does there exist a topological space
that is rigid, is totally disconnected, and is not KC? -/
def Curated100Frontier6938 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-6939: Space: rigid, totally disconnected, not KC square. Does there exist a topological
space that is rigid, is totally disconnected, and does not have a KC square? -/
def Curated100Frontier6939 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-6940: Space: rigid, totally separated, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is rigid, is totally separated, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier6940 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-6941: Space: rigid, zero-dimensional, not cardinality less than $\mathfrak{c}$. Does
there exist a topological space that is rigid, is zero-dimensional, and does not have
cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier6941 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-6942: Space: biconnected, not compact, not fixed-point property. Does there exist a
topological space that is biconnected, is not compact, and does not have the fixed-point
property? -/
def Curated100Frontier6942 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(CompactSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-6943: Space: rigid, totally disconnected, not Hausdorff. Does there exist a topological
space that is rigid, is totally disconnected, and is not Hausdorff? -/
def Curated100Frontier6943 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-6944: Space: rigid, zero-dimensional, not anticompact. Does there exist a topological
space that is rigid, is zero-dimensional, and is not anticompact? -/
def Curated100Frontier6944 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-6945: Space: rigid, sequentially discrete, not KC square. Does there exist a topological
space that is rigid, is sequentially discrete, and does not have a KC square? -/
def Curated100Frontier6945 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-6946: Space: rigid, zero-dimensional, not P-space. Does there exist a topological space
that is rigid, is zero-dimensional, and is not a P-space? -/
def Curated100Frontier6946 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-6947: Space: biconnected, not fixed-point property, not path connected. Does there exist
a topological space that is biconnected, does not have the fixed-point property, and is not path
connected? -/
def Curated100Frontier6947 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.PathPreconnectedSpace X)

/-- TBE-OP-6948: Space: rigid, sequentially discrete, not Hausdorff. Does there exist a topological
space that is rigid, is sequentially discrete, and is not Hausdorff? -/
def Curated100Frontier6948 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(T2Space X)

/-- TBE-OP-6949: Space: rigid, totally disconnected, not metacompact. Does there exist a topological
space that is rigid, is totally disconnected, and is not metacompact? -/
def Curated100Frontier6949 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-6950: Space: rigid, totally disconnected, not radial. Does there exist a topological
space that is rigid, is totally disconnected, and is not radial? -/
def Curated100Frontier6950 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-6951: Space: KC square, rigid, not Lindelöf. Does there exist a topological space that
has a KC square, is rigid, and is not Lindelöf? -/
def Curated100Frontier6951 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-6952: Space: dyadic, rigid, not sequentially compact. Does there exist a topological
space that is dyadic, is rigid, and is not sequentially compact? -/
def Curated100Frontier6952 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DyadicSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-6953: Space: rigid, sequentially discrete, not Urysohn. Does there exist a topological
space that is rigid, is sequentially discrete, and is not Urysohn? -/
def Curated100Frontier6953 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(T25Space X)

/-- TBE-OP-6954: Space: rigid, Hausdorff, not Lindelöf. Does there exist a topological space that is
rigid, is Hausdorff, and is not Lindelöf? -/
def Curated100Frontier6954 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-6955: Space: ultraconnected, not abelian fundamental group. Does there exist a
topological space that is ultraconnected and does not have an abelian fundamental group? -/
def Curated100Frontier6955 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.AbelianFundamentalGroupSpace X)

/-- TBE-OP-6956: Space: ultraconnected, not torsion-free fundamental group. Does there exist a
topological space that is ultraconnected and does not have a torsion-free fundamental group? -/
def Curated100Frontier6956 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-6957: Space: rigid, Urysohn, not Lindelöf. Does there exist a topological space that is
rigid, is Urysohn, and is not Lindelöf? -/
def Curated100Frontier6957 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-6958: Space: rigid, totally separated, not cardinality less than $\mathfrak{c}$. Does
there exist a topological space that is rigid, is totally separated, and does not have
cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier6958 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-6959: Space: linearly orderable, rigid, not Lindelöf. Does there exist a topological
space that is linearly orderable, is rigid, and is not Lindelöf? -/
def Curated100Frontier6959 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-6960: Space: rigid, totally separated, not anticompact. Does there exist a topological
space that is rigid, is totally separated, and is not anticompact? -/
def Curated100Frontier6960 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-6961: Space: rigid, totally disconnected, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is rigid, is totally disconnected, and does not have weight at
most $\mathfrak{c}$? -/
def Curated100Frontier6961 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-6962: Space: regular, rigid, not Lindelöf. Does there exist a topological space that is
regular, is rigid, and is not Lindelöf? -/
def Curated100Frontier6962 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-6963: Space: biconnected, not fixed-point property, not σ-compact. Does there exist a
topological space that is biconnected, does not have the fixed-point property, and is not
σ-compact? -/
def Curated100Frontier6963 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-6964: Space: rigid, sequentially discrete, not functionally Hausdorff. Does there exist a
topological space that is rigid, is sequentially discrete, and is not functionally Hausdorff? -/
def Curated100Frontier6964 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-6965: Space: biconnected, not fixed-point property, not weakly locally compact. Does
there exist a topological space that is biconnected, does not have the fixed-point property, and
is not weakly locally compact? -/
def Curated100Frontier6965 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-6966: Space: has a dispersion point, rigid, not compact. Does there exist a topological
space that has a dispersion point, is rigid, and is not compact? -/
def Curated100Frontier6966 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompactSpace X)

/-- TBE-OP-6967: Space: rigid, unique sequential limits, not normal. Does there exist a topological
space that is rigid, has unique sequential limits, and is not normal? -/
def Curated100Frontier6967 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-6968: Space: rigid, sequentially discrete, not regular. Does there exist a topological
space that is rigid, is sequentially discrete, and is not regular? -/
def Curated100Frontier6968 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-6969: Space: functionally Hausdorff, rigid, not Lindelöf. Does there exist a topological
space that is functionally Hausdorff, is rigid, and is not Lindelöf? -/
def Curated100Frontier6969 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-6970: Space: has a dispersion point, rigid, not has a σ-locally finite base. Does there
exist a topological space that has a dispersion point, is rigid, and has no σ-locally finite
base? -/
def Curated100Frontier6970 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-6971: Space: rigid, sequentially discrete, not completely regular. Does there exist a
topological space that is rigid, is sequentially discrete, and is not completely regular? -/
def Curated100Frontier6971 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-6972: Space: has a dispersion point, not finite, not fixed-point property. Does there
exist a topological space that has a dispersion point, is not finite, and does not have the
fixed-point property? -/
def Curated100Frontier6972 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(Finite X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-6973: Space: completely regular, rigid, not Lindelöf. Does there exist a topological
space that is completely regular, is rigid, and is not Lindelöf? -/
def Curated100Frontier6973 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-6974: Space: has a dispersion point, rigid, not paracompact. Does there exist a
topological space that has a dispersion point, is rigid, and is not paracompact? -/
def Curated100Frontier6974 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-6975: Space: has a dispersion point, sequentially discrete, not KC. Does there exist a
topological space that has a dispersion point, is sequentially discrete, and is not KC? -/
def Curated100Frontier6975 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-6976: Space: rigid, totally disconnected, not cardinality less than $\mathfrak{c}$. Does
there exist a topological space that is rigid, is totally disconnected, and does not have
cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier6976 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-6977: Space: rigid, totally disconnected, not submetrizable. Does there exist a
topological space that is rigid, is totally disconnected, and is not submetrizable? -/
def Curated100Frontier6977 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-6978: Space: rigid, totally disconnected, not anticompact. Does there exist a topological
space that is rigid, is totally disconnected, and is not anticompact? -/
def Curated100Frontier6978 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-6979: Space: rigid, unique sequential limits, not completely regular. Does there exist a
topological space that is rigid, has unique sequential limits, and is not completely regular? -/
def Curated100Frontier6979 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-6980: Space: rigid, sequentially discrete, not normal. Does there exist a topological
space that is rigid, is sequentially discrete, and is not normal? -/
def Curated100Frontier6980 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-6981: Space: rigid, totally disconnected, not realcompact. Does there exist a topological
space that is rigid, is totally disconnected, and is not realcompact? -/
def Curated100Frontier6981 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-6982: Space: admits a topological group structure, biconnected, not first countable. Does
there exist a topological space that admits a topological group structure, is biconnected, and
is not first countable? -/
def Curated100Frontier6982 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-6983: Space: has a dispersion point, sequentially discrete, not KC square. Does there
exist a topological space that has a dispersion point, is sequentially discrete, and does not
have a KC square? -/
def Curated100Frontier6983 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSquare X)

/-- TBE-OP-6984: Space: admits a topological group structure, biconnected, not hereditarily
Lindelöf. Does there exist a topological space that admits a topological group structure, is
biconnected, and is not hereditarily Lindelöf? -/
def Curated100Frontier6984 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(HereditarilyLindelofSpace X)

/-- TBE-OP-6985: Space: rigid, totally disconnected, not zero-dimensional. Does there exist a
topological space that is rigid, is totally disconnected, and is not zero-dimensional? -/
def Curated100Frontier6985 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-6986: Space: KC, rigid, not countable chain condition. Does there exist a topological
space that is KC, is rigid, and does not satisfy the countable chain condition? -/
def Curated100Frontier6986 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-6987: Space: countably compact, perfectly normal, not countable chain condition. Does
there exist a topological space that is countably compact, is perfectly normal, and does not
satisfy the countable chain condition? -/
def Curated100Frontier6987 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧
    PerfectlyNormalSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-6988: Space: fully normal, rigid, not countable chain condition. Does there exist a
topological space that is fully normal, is rigid, and does not satisfy the countable chain
condition? -/
def Curated100Frontier6988 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-6989: Space: has a dispersion point, sequentially discrete, not paracompact. Does there
exist a topological space that has a dispersion point, is sequentially discrete, and is not
paracompact? -/
def Curated100Frontier6989 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-6990: Space: completely regular, rigid, not weight at most $\mathfrak{c}$. Does there
exist a topological space that is completely regular, is rigid, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier6990 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-6991: Space: has a dispersion point, sequentially discrete, not limit point compact. Does
there exist a topological space that has a dispersion point, is sequentially discrete, and is
not limit point compact? -/
def Curated100Frontier6991 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)))

/-- TBE-OP-6992: Space: has a dispersion point, sequentially discrete, not anticompact. Does there
exist a topological space that has a dispersion point, is sequentially discrete, and is not
anticompact? -/
def Curated100Frontier6992 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-6993: Space: completely regular, rigid, not fully normal. Does there exist a topological
space that is completely regular, is rigid, and is not fully normal? -/
def Curated100Frontier6993 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-6994: Space: has a dispersion point, sequentially discrete, not locally compact. Does
there exist a topological space that has a dispersion point, is sequentially discrete, and is
not locally compact? -/
def Curated100Frontier6994 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-6995: Space: has a dispersion point, sequentially discrete, not cardinality less than
$\mathfrak{c}$. Does there exist a topological space that has a dispersion point, is
sequentially discrete, and does not have cardinality less than $\mathfrak{c}$? -/
def Curated100Frontier6995 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum)

/-- TBE-OP-6996: Space: regular, rigid, not fully normal. Does there exist a topological space that
is regular, is rigid, and is not fully normal? -/
def Curated100Frontier6996 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-6997: Space: dyadic, sequentially compact, not has a σ-locally finite base. Does there
exist a topological space that is dyadic, is sequentially compact, and has no σ-locally finite
base? -/
def Curated100Frontier6997 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DyadicSpace X ∧
    SeqCompactSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-6998: Space: linearly orderable, locally arc connected, not locally compact. Does there
exist a topological space that is linearly orderable, is locally arc connected, and is not
locally compact? -/
def Curated100Frontier6998 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-6999: Space: pseudocompact, submetrizable, not completely normal. Does there exist a
topological space that is pseudocompact, is submetrizable, and is not completely normal? -/
def Curated100Frontier6999 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7000: Space: extremally disconnected, linearly orderable, not locally arc connected. Does
there exist a topological space that is extremally disconnected, is linearly orderable, and is
not locally arc connected? -/
def Curated100Frontier7000 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.LocallyArcConnectedSpace X)

/-- TBE-OP-7001: Space: has a dispersion point, not extremally disconnected, not fixed-point
property. Does there exist a topological space that has a dispersion point, is not extremally
disconnected, and does not have the fixed-point property? -/
def Curated100Frontier7001 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(ExtremallyDisconnected X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7002: Space: arc connected, linearly orderable, not locally compact. Does there exist a
topological space that is arc connected, is linearly orderable, and is not locally compact? -/
def Curated100Frontier7002 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-7003: Space: countable chain condition, perfectly normal, not fully T₄. Does there exist
a topological space that satisfies the countable chain condition, is perfectly normal, and is
not fully T₄? -/
def Curated100Frontier7003 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    PerfectlyNormalSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-7004: Space: Lindelöf, locally relatively compact, not paracompact. Does there exist a
topological space that is Lindelöf, is locally relatively compact, and is not paracompact? -/
def Curated100Frontier7004 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LindelofSpace X ∧
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-7005: Space: pseudocompact, has a σ-locally finite base, not second countable. Does there
exist a topological space that is pseudocompact, has a σ-locally finite base, and is not second
countable? -/
def Curated100Frontier7005 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7006: Space: locally compact, perfectly normal, not paracompact. Does there exist a
topological space that is locally compact, is perfectly normal, and is not paracompact? -/
def Curated100Frontier7006 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-7007: Space: rigid, T₁, not completely normal. Does there exist a topological space that
is rigid, is T₁, and is not completely normal? -/
def Curated100Frontier7007 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7008: Space: CW-complex, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is a CW-complex, is rigid, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier7008 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7009: Space: biconnected, not fixed-point property, not ultraconnected. Does there exist
a topological space that is biconnected, does not have the fixed-point property, and is not
ultraconnected? -/
def Curated100Frontier7009 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.UltraconnectedSpace X)

/-- TBE-OP-7010: Space: rigid, totally path disconnected, not second countable. Does there exist a
topological space that is rigid, is totally path disconnected, and is not second countable? -/
def Curated100Frontier7010 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7011: Space: rigid, totally disconnected, not coherent. Does there exist a topological
space that is rigid, is totally disconnected, and is not coherent? -/
def Curated100Frontier7011 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7012: Space: has a dispersion point, sequentially discrete, not fixed-point property.
Does there exist a topological space that has a dispersion point, is sequentially discrete, and
does not have the fixed-point property? -/
def Curated100Frontier7012 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7013: Space: completely metrizable, rigid, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is completely metrizable, is rigid, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7013 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7014: Space: linearly orderable, rigid, not metacompact. Does there exist a topological
space that is linearly orderable, is rigid, and is not metacompact? -/
def Curated100Frontier7014 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7015: Space: rigid, unique sequential limits, not completely normal. Does there exist a
topological space that is rigid, has unique sequential limits, and is not completely normal? -/
def Curated100Frontier7015 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7016: Space: rigid, zero-dimensional, not submetrizable. Does there exist a topological
space that is rigid, is zero-dimensional, and is not submetrizable? -/
def Curated100Frontier7016 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-7017: Space: biconnected, not Alexandrov, not fixed-point property. Does there exist a
topological space that is biconnected, is not Alexandrov, and does not have the fixed-point
property? -/
def Curated100Frontier7017 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(AlexandrovDiscrete X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7018: Space: rigid, zero-dimensional, not sequentially discrete. Does there exist a
topological space that is rigid, is zero-dimensional, and is not sequentially discrete? -/
def Curated100Frontier7018 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.SequentiallyDiscreteSpace X)

/-- TBE-OP-7019: Space: rigid, totally separated, not pseudocompact. Does there exist a topological
space that is rigid, is totally separated, and is not pseudocompact? -/
def Curated100Frontier7019 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-7020: Space: biconnected, not countable, not fixed-point property. Does there exist a
topological space that is biconnected, is not countable, and does not have the fixed-point
property? -/
def Curated100Frontier7020 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(Countable X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7021: Space: rigid, totally disconnected, not countable chain condition. Does there exist
a topological space that is rigid, is totally disconnected, and does not satisfy the countable
chain condition? -/
def Curated100Frontier7021 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7022: Space: rigid, sequentially discrete, not KC. Does there exist a topological space
that is rigid, is sequentially discrete, and is not KC? -/
def Curated100Frontier7022 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-7023: Space: KC, rigid, not completely normal. Does there exist a topological space that
is KC, is rigid, and is not completely normal? -/
def Curated100Frontier7023 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7024: Space: rigid, zero-dimensional, not extremally disconnected. Does there exist a
topological space that is rigid, is zero-dimensional, and is not extremally disconnected? -/
def Curated100Frontier7024 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(ExtremallyDisconnected X)

/-- TBE-OP-7025: Space: biconnected, not fixed-point property, not locally path connected. Does
there exist a topological space that is biconnected, does not have the fixed-point property, and
is not locally path connected? -/
def Curated100Frontier7025 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(LocallyPathConnectedSpace X)

/-- TBE-OP-7026: Space: rigid, totally disconnected, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is rigid, is totally disconnected, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7026 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7027: Space: rigid, unique sequential limits, not Lindelöf. Does there exist a
topological space that is rigid, has unique sequential limits, and is not Lindelöf? -/
def Curated100Frontier7027 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7028: Space: biconnected, rigid, not compact. Does there exist a topological space that
is biconnected, is rigid, and is not compact? -/
def Curated100Frontier7028 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompactSpace X)

/-- TBE-OP-7029: Space: KC, rigid, not Lindelöf. Does there exist a topological space that is KC, is
rigid, and is not Lindelöf? -/
def Curated100Frontier7029 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7030: Space: rigid, totally separated, not sequentially discrete. Does there exist a
topological space that is rigid, is totally separated, and is not sequentially discrete? -/
def Curated100Frontier7030 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.SequentiallyDiscreteSpace X)

/-- TBE-OP-7031: Space: rigid, totally separated, not submetrizable. Does there exist a topological
space that is rigid, is totally separated, and is not submetrizable? -/
def Curated100Frontier7031 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.SubmetrizableSpace X)

/-- TBE-OP-7032: Space: KC square, rigid, not completely normal. Does there exist a topological
space that has a KC square, is rigid, and is not completely normal? -/
def Curated100Frontier7032 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7033: Space: biconnected, not fixed-point property, not locally compact. Does there exist
a topological space that is biconnected, does not have the fixed-point property, and is not
locally compact? -/
def Curated100Frontier7033 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-7034: Space: biconnected, not fixed-point property, not σ-locally compact. Does there
exist a topological space that is biconnected, does not have the fixed-point property, and is
not σ-locally compact? -/
def Curated100Frontier7034 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-7035: Space: biconnected, not core-compact, not fixed-point property. Does there exist a
topological space that is biconnected, is not core-compact, and does not have the fixed-point
property? -/
def Curated100Frontier7035 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.CoreCompactSpace X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7036: Space: biconnected, not fixed-point property, not locally relatively compact. Does
there exist a topological space that is biconnected, does not have the fixed-point property, and
is not locally relatively compact? -/
def Curated100Frontier7036 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-7037: Space: has a dispersion point, rigid, not second countable. Does there exist a
topological space that has a dispersion point, is rigid, and is not second countable? -/
def Curated100Frontier7037 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7038: Space: rigid, totally separated, not extremally disconnected. Does there exist a
topological space that is rigid, is totally separated, and is not extremally disconnected? -/
def Curated100Frontier7038 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(ExtremallyDisconnected X)

/-- TBE-OP-7039: Space: rigid, totally path disconnected, not fully normal. Does there exist a
topological space that is rigid, is totally path disconnected, and is not fully normal? -/
def Curated100Frontier7039 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-7040: Space: rigid, Hausdorff, not completely normal. Does there exist a topological
space that is rigid, is Hausdorff, and is not completely normal? -/
def Curated100Frontier7040 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7041: Space: completely metrizable, has a dispersion point, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that is completely metrizable, has a
dispersion point, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7041 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7042: Space: rigid, T₁, not regular. Does there exist a topological space that is rigid,
is T₁, and is not regular? -/
def Curated100Frontier7042 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(RegularSpace X)

/-- TBE-OP-7043: Space: admits a topological group structure, biconnected, not fully T₄. Does there
exist a topological space that admits a topological group structure, is biconnected, and is not
fully T₄? -/
def Curated100Frontier7043 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FullyT4Space X)

/-- TBE-OP-7044: Space: has a dispersion point, sequentially discrete, not coherent. Does there
exist a topological space that has a dispersion point, is sequentially discrete, and is not
coherent? -/
def Curated100Frontier7044 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7045: Space: linearly orderable, rigid, not hereditarily paracompact. Does there exist a
topological space that is linearly orderable, is rigid, and is not hereditarily paracompact? -/
def Curated100Frontier7045 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7046: Space: biconnected, rigid, not paracompact. Does there exist a topological space
that is biconnected, is rigid, and is not paracompact? -/
def Curated100Frontier7046 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-7047: Space: rigid, Urysohn, not completely normal. Does there exist a topological space
that is rigid, is Urysohn, and is not completely normal? -/
def Curated100Frontier7047 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7048: Space: rigid, well-filtered, not countable chain condition. Does there exist a
topological space that is rigid, is well-filtered, and does not satisfy the countable chain
condition? -/
def Curated100Frontier7048 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WellFilteredSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7049: Space: admits a topological group structure, biconnected, not hereditarily
paracompact. Does there exist a topological space that admits a topological group structure, is
biconnected, and is not hereditarily paracompact? -/
def Curated100Frontier7049 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- TBE-OP-7050: Space: biconnected, rigid, not metacompact. Does there exist a topological space
that is biconnected, is rigid, and is not metacompact? -/
def Curated100Frontier7050 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7051: Space: rigid, totally disconnected, not sequentially discrete. Does there exist a
topological space that is rigid, is totally disconnected, and is not sequentially discrete? -/
def Curated100Frontier7051 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.SequentiallyDiscreteSpace X)

/-- TBE-OP-7052: Space: rigid, T₁, not countable chain condition. Does there exist a topological
space that is rigid, is T₁, and does not satisfy the countable chain condition? -/
def Curated100Frontier7052 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7053: Space: has a dispersion point, rigid, not locally relatively compact. Does there
exist a topological space that has a dispersion point, is rigid, and is not locally relatively
compact? -/
def Curated100Frontier7053 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-7054: Space: admits a topological group structure, biconnected, not Lindelöf. Does there
exist a topological space that admits a topological group structure, is biconnected, and is not
Lindelöf? -/
def Curated100Frontier7054 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7055: Space: rigid, sober, not countable chain condition. Does there exist a topological
space that is rigid, is sober, and does not satisfy the countable chain condition? -/
def Curated100Frontier7055 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SoberSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7056: Space: rigid, unique sequential limits, not countable chain condition. Does there
exist a topological space that is rigid, has unique sequential limits, and does not satisfy the
countable chain condition? -/
def Curated100Frontier7056 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7057: Space: rigid, totally disconnected, not totally separated. Does there exist a
topological space that is rigid, is totally disconnected, and is not totally separated? -/
def Curated100Frontier7057 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TotallySeparatedSpace X)

/-- TBE-OP-7058: Space: completely regular, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is completely regular, is rigid, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7058 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7059: Space: completely regular, contains a copy of $\beta\mathbb{N}$, rigid. Does there
exist a topological space that is completely regular, contains a copy of $\beta\mathbb{N}$, and
is rigid? -/
def Curated100Frontier7059 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-7060: Space: countable, sequentially discrete, not coherent. Does there exist a
topological space that is countable, is sequentially discrete, and is not coherent? -/
def Curated100Frontier7060 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7061: Space: has a dispersion point, metrizable, not cardinality at most
$2^{\mathfrak{c}}$. Does there exist a topological space that has a dispersion point, is
metrizable, and does not have cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7061 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologicalSpace.MetrizableSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7062: Space: admits a topological group structure, biconnected, not sequentially compact.
Does there exist a topological space that admits a topological group structure, is biconnected,
and is not sequentially compact? -/
def Curated100Frontier7062 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(SeqCompactSpace X)

/-- TBE-OP-7063: Space: KC, rigid, not countable tightness. Does there exist a topological space
that is KC, is rigid, and does not have countable tightness? -/
def Curated100Frontier7063 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7064: Space: regular, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does there exist
a topological space that is regular, is rigid, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier7064 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7065: Space: KC square, rigid, not countable tightness. Does there exist a topological
space that has a KC square, is rigid, and does not have countable tightness? -/
def Curated100Frontier7065 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7066: Space: has a dispersion point, sequentially discrete, not countably paracompact.
Does there exist a topological space that has a dispersion point, is sequentially discrete, and
is not countably paracompact? -/
def Curated100Frontier7066 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyParacompactSpace X)

/-- TBE-OP-7067: Space: has a dispersion point, not fixed-point property, not Noetherian. Does there
exist a topological space that has a dispersion point, does not have the fixed-point property,
and is not Noetherian? -/
def Curated100Frontier7067 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologicalSpace.NoetherianSpace X)

/-- TBE-OP-7068: Space: KC, rigid, not normal. Does there exist a topological space that is KC, is
rigid, and is not normal? -/
def Curated100Frontier7068 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7069: Space: rigid, Hausdorff, not countable tightness. Does there exist a topological
space that is rigid, is Hausdorff, and does not have countable tightness? -/
def Curated100Frontier7069 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7070: Space: fully normal, rigid, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is fully normal, is rigid, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier7070 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7071: Space: functionally Hausdorff, rigid, not cardinality at most $2^{\mathfrak{c}}$.
Does there exist a topological space that is functionally Hausdorff, is rigid, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7071 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7072: Space: rigid, sequentially discrete, not fully normal. Does there exist a
topological space that is rigid, is sequentially discrete, and is not fully normal? -/
def Curated100Frontier7072 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-7073: Space: realcompact, rigid, not hereditarily separable. Does there exist a
topological space that is realcompact, is rigid, and is not hereditarily separable? -/
def Curated100Frontier7073 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7074: Space: functionally Hausdorff, hereditarily paracompact, not realcompact. Does
there exist a topological space that is functionally Hausdorff, is hereditarily paracompact, and
is not realcompact? -/
def Curated100Frontier7074 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7075: Space: rigid, sequentially discrete, not completely normal. Does there exist a
topological space that is rigid, is sequentially discrete, and is not completely normal? -/
def Curated100Frontier7075 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7076: Space: rigid, Urysohn, not countable tightness. Does there exist a topological
space that is rigid, is Urysohn, and does not have countable tightness? -/
def Curated100Frontier7076 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7077: Space: linearly orderable, rigid, not separable. Does there exist a topological
space that is linearly orderable, is rigid, and is not separable? -/
def Curated100Frontier7077 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7078: Space: rigid, Urysohn, not completely regular. Does there exist a topological space
that is rigid, is Urysohn, and is not completely regular? -/
def Curated100Frontier7078 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-7079: Space: hereditarily separable, perfectly normal, not Lindelöf. Does there exist a
topological space that is hereditarily separable, is perfectly normal, and is not Lindelöf? -/
def Curated100Frontier7079 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    PerfectlyNormalSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7080: Space: has a dispersion point, sequentially discrete, not σ-locally compact. Does
there exist a topological space that has a dispersion point, is sequentially discrete, and is
not σ-locally compact? -/
def Curated100Frontier7080 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X))

/-- TBE-OP-7081: Space: rigid, Urysohn, not cardinality at most $2^{\mathfrak{c}}$. Does there exist
a topological space that is rigid, is Urysohn, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier7081 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7082: Space: locally compact, totally separated, not countably metacompact. Does there
exist a topological space that is locally compact, is totally separated, and is not countably
metacompact? -/
def Curated100Frontier7082 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7083: Space: fully T₄, submetrizable, not realcompact. Does there exist a topological
space that is fully T₄, is submetrizable, and is not realcompact? -/
def Curated100Frontier7083 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7084: Space: functionally Hausdorff, rigid, not countable tightness. Does there exist a
topological space that is functionally Hausdorff, is rigid, and does not have countable
tightness? -/
def Curated100Frontier7084 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7085: Space: hereditarily paracompact, submetrizable, not realcompact. Does there exist a
topological space that is hereditarily paracompact, is submetrizable, and is not realcompact? -/
def Curated100Frontier7085 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7086: Space: hereditarily separable, realcompact, not Lindelöf. Does there exist a
topological space that is hereditarily separable, is realcompact, and is not Lindelöf? -/
def Curated100Frontier7086 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7087: Space: regular, rigid, not countable tightness. Does there exist a topological
space that is regular, is rigid, and does not have countable tightness? -/
def Curated100Frontier7087 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7088: Space: regular, rigid, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is regular, is rigid, and does not have weight at most $\mathfrak{c}$? -/
def Curated100Frontier7088 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7089: Space: completely regular, rigid, not countable tightness. Does there exist a
topological space that is completely regular, is rigid, and does not have countable tightness? -/
def Curated100Frontier7089 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7090: Space: Corson compact, homogeneous, not metrizable. Does there exist a topological
space that is Corson compact, is homogeneous, and is not metrizable? -/
def Curated100Frontier7090 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-7091: Space: countable, sequentially discrete, not KC. Does there exist a topological
space that is countable, is sequentially discrete, and is not KC? -/
def Curated100Frontier7091 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.KCSpace X)

/-- TBE-OP-7092: Space: countable dense homogeneous, second countable, not fully normal. Does there
exist a topological space that is countable dense homogeneous, is second countable, and is not
fully normal? -/
def Curated100Frontier7092 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    SecondCountableTopology X ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X))

/-- TBE-OP-7093: Space: CW-complex, first countable, not metrizable. Does there exist a topological
space that is a CW-complex, is first countable, and is not metrizable? -/
def Curated100Frontier7093 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    FirstCountableTopology X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-7094: Space: has a σ-locally finite base, ultraconnected, not countable chain condition.
Does there exist a topological space that has a σ-locally finite base, is ultraconnected, and
does not satisfy the countable chain condition? -/
def Curated100Frontier7094 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7095: Space: has a σ-locally finite base, strongly connected, not countable chain
condition. Does there exist a topological space that has a σ-locally finite base, is strongly
connected, and does not satisfy the countable chain condition? -/
def Curated100Frontier7095 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SigmaLocallyFiniteBase X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7096: Space: rigid, sequentially discrete, not coherent. Does there exist a topological
space that is rigid, is sequentially discrete, and is not coherent? -/
def Curated100Frontier7096 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-7097: Space: rigid, zero-dimensional, not pseudocompact. Does there exist a topological
space that is rigid, is zero-dimensional, and is not pseudocompact? -/
def Curated100Frontier7097 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-7098: Space: rigid, semiregular, not hereditarily separable. Does there exist a
topological space that is rigid, is semiregular, and is not hereditarily separable? -/
def Curated100Frontier7098 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7099: Space: completely metrizable, has a dispersion point, not fixed-point property.
Does there exist a topological space that is completely metrizable, has a dispersion point, and
does not have the fixed-point property? -/
def Curated100Frontier7099 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7100: Space: rigid, sequentially discrete, not well-filtered. Does there exist a
topological space that is rigid, is sequentially discrete, and is not well-filtered? -/
def Curated100Frontier7100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-7101: Space: has a dispersion point, realcompact, not fixed-point property. Does there
exist a topological space that has a dispersion point, is realcompact, and does not have the
fixed-point property? -/
def Curated100Frontier7101 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RealcompactSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7102: Space: rigid, not contains a copy of $\beta\mathbb{N}$, not first countable. Does
there exist a topological space that is rigid, does not contain a copy of $\beta\mathbb{N}$, and
is not first countable? -/
def Curated100Frontier7102 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(FirstCountableTopology X)

/-- TBE-OP-7103: Space: has a countable dispersion set, rigid, not second countable. Does there
exist a topological space that has a countable dispersion set, is rigid, and is not second
countable? -/
def Curated100Frontier7103 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7104: Space: rigid, sequentially discrete, not sober. Does there exist a topological
space that is rigid, is sequentially discrete, and is not sober? -/
def Curated100Frontier7104 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.SoberSpace X)

/-- TBE-OP-7105: Space: biconnected, not extremally disconnected, not fixed-point property. Does
there exist a topological space that is biconnected, is not extremally disconnected, and does
not have the fixed-point property? -/
def Curated100Frontier7105 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(ExtremallyDisconnected X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7106: Space: biconnected, rigid, not second countable. Does there exist a topological
space that is biconnected, is rigid, and is not second countable? -/
def Curated100Frontier7106 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7107: Space: rigid, T₁, not Lindelöf. Does there exist a topological space that is rigid,
is T₁, and is not Lindelöf? -/
def Curated100Frontier7107 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7108: Space: Corson compact, rigid, not weight at most $\mathfrak{c}$. Does there exist a
topological space that is Corson compact, is rigid, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier7108 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7109: Space: rigid, semiregular, not separable. Does there exist a topological space that
is rigid, is semiregular, and is not separable? -/
def Curated100Frontier7109 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7110: Space: rigid, totally disconnected, not semiregular. Does there exist a topological
space that is rigid, is totally disconnected, and is not semiregular? -/
def Curated100Frontier7110 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.SemiregularSpace X)

/-- TBE-OP-7111: Space: biconnected, rigid, not countable. Does there exist a topological space that
is biconnected, is rigid, and is not countable? -/
def Curated100Frontier7111 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Countable X)

/-- TBE-OP-7112: Space: sequentially discrete, not anticompact, not contains a copy of
$\beta\mathbb{N}$. Does there exist a topological space that is sequentially discrete, is not
anticompact, and does not contain a copy of $\beta\mathbb{N}$? -/
def Curated100Frontier7112 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X) ∧
    ¬(TopologyByExample.ContainsBetaNat X)

/-- TBE-OP-7113: Space: cardinality equal to $\mathfrak{c}$, rigid, totally separated. Does there
exist a topological space that has cardinality equal to $\mathfrak{c}$, is rigid, and is totally
separated? -/
def Curated100Frontier7113 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    TotallySeparatedSpace X

/-- TBE-OP-7114: Space: biconnected, not cardinality less than $\mathfrak{c}$, not fixed-point
property. Does there exist a topological space that is biconnected, does not have cardinality
less than $\mathfrak{c}$, and does not have the fixed-point property? -/
def Curated100Frontier7114 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(Cardinal.mk X < Cardinal.continuum) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7115: Space: rigid, totally disconnected, not pseudocompact. Does there exist a
topological space that is rigid, is totally disconnected, and is not pseudocompact? -/
def Curated100Frontier7115 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X)

/-- TBE-OP-7116: Space: biconnected, not fixed-point property, not P-space. Does there exist a
topological space that is biconnected, does not have the fixed-point property, and is not a
P-space? -/
def Curated100Frontier7116 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.PSpace X)

/-- TBE-OP-7117: Space: rigid, totally disconnected, not Baire. Does there exist a topological space
that is rigid, is totally disconnected, and is not a Baire space? -/
def Curated100Frontier7117 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(BaireSpace X)

/-- TBE-OP-7118: Space: biconnected, rigid, not has a σ-locally finite base. Does there exist a
topological space that is biconnected, is rigid, and has no σ-locally finite base? -/
def Curated100Frontier7118 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteBase X)

/-- TBE-OP-7119: Space: has a dispersion point, rigid, not countable. Does there exist a topological
space that has a dispersion point, is rigid, and is not countable? -/
def Curated100Frontier7119 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Countable X)

/-- TBE-OP-7120: Space: $d$-space, rigid, not countable tightness. Does there exist a topological
space that is a $d$-space, is rigid, and does not have countable tightness? -/
def Curated100Frontier7120 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7121: Space: completely regular, rigid, not countably metacompact. Does there exist a
topological space that is completely regular, is rigid, and is not countably metacompact? -/
def Curated100Frontier7121 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7122: Space: $d$-space, rigid, not countable chain condition. Does there exist a
topological space that is a $d$-space, is rigid, and does not satisfy the countable chain
condition? -/
def Curated100Frontier7122 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DSpace X ∧
    TopologyByExample.RigidSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7123: Space: linearly orderable, rigid, not perfectly normal. Does there exist a
topological space that is linearly orderable, is rigid, and is not perfectly normal? -/
def Curated100Frontier7123 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7124: Space: perfectly normal, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is perfectly normal, is rigid, and does not have
cardinality at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7124 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7125: Space: biconnected, rigid, not locally relatively compact. Does there exist a
topological space that is biconnected, is rigid, and is not locally relatively compact? -/
def Curated100Frontier7125 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-7126: Space: contains a copy of $\beta\mathbb{N}$, has a dispersion point, rigid. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, has a dispersion
point, and is rigid? -/
def Curated100Frontier7126 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-7127: Space: admits a topological group structure, biconnected, not perfectly normal.
Does there exist a topological space that admits a topological group structure, is biconnected,
and is not perfectly normal? -/
def Curated100Frontier7127 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7128: Space: fully normal, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is fully normal, is rigid, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier7128 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7129: Space: contains a copy of $\beta\mathbb{N}$, fully normal, rigid. Does there exist
a topological space that contains a copy of $\beta\mathbb{N}$, is fully normal, and is rigid? -/
def Curated100Frontier7129 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-7130: Space: contains a copy of $\beta\mathbb{N}$, realcompact, rigid. Does there exist a
topological space that contains a copy of $\beta\mathbb{N}$, is realcompact, and is rigid? -/
def Curated100Frontier7130 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-7131: Space: rigid, T₁, not countable tightness. Does there exist a topological space
that is rigid, is T₁, and does not have countable tightness? -/
def Curated100Frontier7131 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7132: Space: rigid, well-filtered, not countable tightness. Does there exist a
topological space that is rigid, is well-filtered, and does not have countable tightness? -/
def Curated100Frontier7132 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.WellFilteredSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7133: Space: admits a topological group structure, biconnected, not Fréchet–Urysohn. Does
there exist a topological space that admits a topological group structure, is biconnected, and
is not Fréchet–Urysohn? -/
def Curated100Frontier7133 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(FrechetUrysohnSpace X)

/-- TBE-OP-7134: Space: biconnected, homogeneous, not strongly connected. Does there exist a
topological space that is biconnected, is homogeneous, and is not strongly connected? -/
def Curated100Frontier7134 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BiconnectedSpace X ∧
    TopologyByExample.HomogeneousSpace X ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-7135: Space: countable dense homogeneous, separable, not completely regular. Does there
exist a topological space that is countable dense homogeneous, is separable, and is not
completely regular? -/
def Curated100Frontier7135 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-7136: Space: admits a topological group structure, biconnected, not countably compact.
Does there exist a topological space that admits a topological group structure, is biconnected,
and is not countably compact? -/
def Curated100Frontier7136 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(CountablyCompactSpace X)

/-- TBE-OP-7137: Space: functionally Hausdorff, rigid, not regular. Does there exist a topological
space that is functionally Hausdorff, is rigid, and is not regular? -/
def Curated100Frontier7137 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-7138: Space: admits a topological group structure, biconnected, not hereditarily
separable. Does there exist a topological space that admits a topological group structure, is
biconnected, and is not hereditarily separable? -/
def Curated100Frontier7138 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsTopologicalGroupStructure X ∧
    TopologyByExample.BiconnectedSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7139: Space: rigid, totally disconnected, not extremally disconnected. Does there exist a
topological space that is rigid, is totally disconnected, and is not extremally disconnected? -/
def Curated100Frontier7139 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(ExtremallyDisconnected X)

/-- TBE-OP-7140: Space: rigid, T₁, not functionally Hausdorff. Does there exist a topological space
that is rigid, is T₁, and is not functionally Hausdorff? -/
def Curated100Frontier7140 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.FunctionallyHausdorffSpace X)

/-- TBE-OP-7141: Space: countable dense homogeneous, separable, not regular. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not regular? -/
def Curated100Frontier7141 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-7142: Space: rigid, unique sequential limits, not countable tightness. Does there exist a
topological space that is rigid, has unique sequential limits, and does not have countable
tightness? -/
def Curated100Frontier7142 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7143: Space: rigid, sober, not countable tightness. Does there exist a topological space
that is rigid, is sober, and does not have countable tightness? -/
def Curated100Frontier7143 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SoberSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7144: Space: completely regular, rigid, not metacompact. Does there exist a topological
space that is completely regular, is rigid, and is not metacompact? -/
def Curated100Frontier7144 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7145: Space: functionally Hausdorff, rigid, not completely normal. Does there exist a
topological space that is functionally Hausdorff, is rigid, and is not completely normal? -/
def Curated100Frontier7145 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyNormalSpace X)

/-- TBE-OP-7146: Space: functionally Hausdorff, rigid, not completely regular. Does there exist a
topological space that is functionally Hausdorff, is rigid, and is not completely regular? -/
def Curated100Frontier7146 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-7147: Space: CW-complex, rigid, not hereditarily separable. Does there exist a
topological space that is a CW-complex, is rigid, and is not hereditarily separable? -/
def Curated100Frontier7147 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X)

/-- TBE-OP-7148: Space: rigid, Urysohn, not regular. Does there exist a topological space that is
rigid, is Urysohn, and is not regular? -/
def Curated100Frontier7148 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(RegularSpace X)

/-- TBE-OP-7149: Space: contains a copy of $\beta\mathbb{N}$, regular, rigid. Does there exist a
topological space that contains a copy of $\beta\mathbb{N}$, is regular, and is rigid? -/
def Curated100Frontier7149 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    RegularSpace X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-7150: Space: perfectly normal, rigid, not weight at most $\mathfrak{c}$. Does there exist
a topological space that is perfectly normal, is rigid, and does not have weight at most
$\mathfrak{c}$? -/
def Curated100Frontier7150 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-7151: Space: has a dispersion point, sequentially discrete, not metacompact. Does there
exist a topological space that has a dispersion point, is sequentially discrete, and is not
metacompact? -/
def Curated100Frontier7151 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-7152: Space: rigid, T₁, not Urysohn. Does there exist a topological space that is rigid,
is T₁, and is not Urysohn? -/
def Curated100Frontier7152 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(T25Space X)

/-- TBE-OP-7153: Space: has a dispersion point, sequentially discrete, not separable. Does there
exist a topological space that has a dispersion point, is sequentially discrete, and is not
separable? -/
def Curated100Frontier7153 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7154: Space: contains a copy of $\beta\mathbb{N}$, functionally Hausdorff, rigid. Does
there exist a topological space that contains a copy of $\beta\mathbb{N}$, is functionally
Hausdorff, and is rigid? -/
def Curated100Frontier7154 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X

/-- TBE-OP-7155: Space: has a dispersion point, sequentially discrete, not strongly connected. Does
there exist a topological space that has a dispersion point, is sequentially discrete, and is
not strongly connected? -/
def Curated100Frontier7155 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-7156: Space: hereditarily separable, regular, not Lindelöf. Does there exist a
topological space that is hereditarily separable, is regular, and is not Lindelöf? -/
def Curated100Frontier7156 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    RegularSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7157: Space: has a dispersion point, sequentially discrete, not σ-compact. Does there
exist a topological space that has a dispersion point, is sequentially discrete, and is not
σ-compact? -/
def Curated100Frontier7157 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-7158: Space: countable dense homogeneous, hereditarily separable, not completely regular.
Does there exist a topological space that is countable dense homogeneous, is hereditarily
separable, and is not completely regular? -/
def Curated100Frontier7158 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-7159: Space: rigid, totally path disconnected, not normal. Does there exist a topological
space that is rigid, is totally path disconnected, and is not normal? -/
def Curated100Frontier7159 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7160: Space: has a dispersion point, sequentially discrete, not countable tightness. Does
there exist a topological space that has a dispersion point, is sequentially discrete, and does
not have countable tightness? -/
def Curated100Frontier7160 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7161: Space: countable dense homogeneous, hereditarily separable, not regular. Does there
exist a topological space that is countable dense homogeneous, is hereditarily separable, and is
not regular? -/
def Curated100Frontier7161 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-7162: Space: has a dispersion point, sequentially discrete, not locally relatively
compact. Does there exist a topological space that has a dispersion point, is sequentially
discrete, and is not locally relatively compact? -/
def Curated100Frontier7162 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-7163: Space: rigid, sequentially discrete, not realcompact. Does there exist a
topological space that is rigid, is sequentially discrete, and is not realcompact? -/
def Curated100Frontier7163 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7164: Space: rigid, Hausdorff, not regular. Does there exist a topological space that is
rigid, is Hausdorff, and is not regular? -/
def Curated100Frontier7164 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(RegularSpace X)

/-- TBE-OP-7165: Space: rigid, unique sequential limits, not regular. Does there exist a topological
space that is rigid, has unique sequential limits, and is not regular? -/
def Curated100Frontier7165 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(RegularSpace X)

/-- TBE-OP-7166: Space: contains a copy of $\beta\mathbb{N}$, rigid, Urysohn. Does there exist a
topological space that contains a copy of $\beta\mathbb{N}$, is rigid, and is Urysohn? -/
def Curated100Frontier7166 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RigidSpace X ∧
    T25Space X

/-- TBE-OP-7167: Space: fully T₄, totally path disconnected, not realcompact. Does there exist a
topological space that is fully T₄, is totally path disconnected, and is not realcompact? -/
def Curated100Frontier7167 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7168: Space: has a dispersion point, not countable chain condition, not fixed-point
property. Does there exist a topological space that has a dispersion point, does not satisfy the
countable chain condition, and does not have the fixed-point property? -/
def Curated100Frontier7168 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7169: Space: has a dispersion point, not Alexandrov, not fixed-point property. Does there
exist a topological space that has a dispersion point, is not Alexandrov, and does not have the
fixed-point property? -/
def Curated100Frontier7169 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(AlexandrovDiscrete X) ∧
    ¬(TopologyByExample.FixedPointProperty X)

/-- TBE-OP-7170: Space: rigid, sequentially discrete, not countable. Does there exist a topological
space that is rigid, is sequentially discrete, and is not countable? -/
def Curated100Frontier7170 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(Countable X)

/-- TBE-OP-7171: Space: rigid, sequentially discrete, not perfectly normal. Does there exist a
topological space that is rigid, is sequentially discrete, and is not perfectly normal? -/
def Curated100Frontier7171 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(PerfectlyNormalSpace X)

/-- TBE-OP-7172: Space: fully T₄, linearly orderable, not realcompact. Does there exist a
topological space that is fully T₄, is linearly orderable, and is not realcompact? -/
def Curated100Frontier7172 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7173: Space: fully T₄, totally disconnected, not realcompact. Does there exist a
topological space that is fully T₄, is totally disconnected, and is not realcompact? -/
def Curated100Frontier7173 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7174: Space: KC square, rigid, not normal. Does there exist a topological space that has
a KC square, is rigid, and is not normal? -/
def Curated100Frontier7174 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSquare X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7175: Space: perfectly normal, submetrizable, not realcompact. Does there exist a
topological space that is perfectly normal, is submetrizable, and is not realcompact? -/
def Curated100Frontier7175 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7176: Space: rigid, sequentially discrete, not zero-dimensional. Does there exist a
topological space that is rigid, is sequentially discrete, and is not zero-dimensional? -/
def Curated100Frontier7176 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(ZeroDimensionalSpace X)

/-- TBE-OP-7177: Space: rigid, sequentially discrete, not compact. Does there exist a topological
space that is rigid, is sequentially discrete, and is not compact? -/
def Curated100Frontier7177 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(CompactSpace X)

/-- TBE-OP-7178: Space: rigid, totally path disconnected, not completely regular. Does there exist a
topological space that is rigid, is totally path disconnected, and is not completely regular? -/
def Curated100Frontier7178 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.TotallyPathDisconnectedSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-7179: Space: rigid, submetrizable, not countable chain condition. Does there exist a
topological space that is rigid, is submetrizable, and does not satisfy the countable chain
condition? -/
def Curated100Frontier7179 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SubmetrizableSpace X ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))

/-- TBE-OP-7180: Space: rigid, sequentially discrete, not linearly orderable. Does there exist a
topological space that is rigid, is sequentially discrete, and is not linearly orderable? -/
def Curated100Frontier7180 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder))

/-- TBE-OP-7181: Space: fully T₄, totally separated, not realcompact. Does there exist a topological
space that is fully T₄, is totally separated, and is not realcompact? -/
def Curated100Frontier7181 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FullyT4Space X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7182: Space: rigid, Hausdorff, not cardinality at most $2^{\mathfrak{c}}$. Does there
exist a topological space that is rigid, is Hausdorff, and does not have cardinality at most
$2^{\mathfrak{c}}$? -/
def Curated100Frontier7182 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7183: Space: locally compact, semiregular, not countably metacompact. Does there exist a
topological space that is locally compact, is semiregular, and is not countably metacompact? -/
def Curated100Frontier7183 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X)

/-- TBE-OP-7184: Space: completely regular, hereditarily separable, not Lindelöf. Does there exist a
topological space that is completely regular, is hereditarily separable, and is not Lindelöf? -/
def Curated100Frontier7184 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyRegularSpace X ∧
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(LindelofSpace X)

/-- TBE-OP-7185: Space: functionally Hausdorff, rigid, not normal. Does there exist a topological
space that is functionally Hausdorff, is rigid, and is not normal? -/
def Curated100Frontier7185 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FunctionallyHausdorffSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7186: Space: hereditarily paracompact, linearly orderable, not realcompact. Does there
exist a topological space that is hereditarily paracompact, is linearly orderable, and is not
realcompact? -/
def Curated100Frontier7186 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7187: Space: KC, rigid, not completely regular. Does there exist a topological space that
is KC, is rigid, and is not completely regular? -/
def Curated100Frontier7187 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.KCSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-7188: Space: rigid, Hausdorff, not completely regular. Does there exist a topological
space that is rigid, is Hausdorff, and is not completely regular? -/
def Curated100Frontier7188 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(CompletelyRegularSpace X)

/-- TBE-OP-7189: Space: has a dispersion point, not fixed-point property, not separable. Does there
exist a topological space that has a dispersion point, does not have the fixed-point property,
and is not separable? -/
def Curated100Frontier7189 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7190: Space: hereditarily paracompact, totally separated, not realcompact. Does there
exist a topological space that is hereditarily paracompact, is totally separated, and is not
realcompact? -/
def Curated100Frontier7190 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TotallySeparatedSpace X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7191: Space: has a dispersion point, not fixed-point property, not strongly connected.
Does there exist a topological space that has a dispersion point, does not have the fixed-point
property, and is not strongly connected? -/
def Curated100Frontier7191 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasDispersionPoint X ∧
    ¬(TopologyByExample.FixedPointProperty X) ∧
    ¬(TopologyByExample.StronglyConnectedSpace X)

/-- TBE-OP-7192: Space: CW-complex, rigid, not second countable. Does there exist a topological
space that is a CW-complex, is rigid, and is not second countable? -/
def Curated100Frontier7192 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CWComplexSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7193: Space: sequentially discrete, not coherent, not second category. Does there exist a
topological space that is sequentially discrete, is not coherent, and is not of second category? -/
def Curated100Frontier7193 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.CoherentSpace X) ∧
    ¬(¬ IsMeagre (Set.univ : Set X))

/-- TBE-OP-7194: Space: cardinality equal to $\mathfrak{c}$, sequentially discrete, not anticompact.
Does there exist a topological space that has cardinality equal to $\mathfrak{c}$, is
sequentially discrete, and is not anticompact? -/
def Curated100Frontier7194 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.SequentiallyDiscreteSpace X ∧
    ¬(TopologyByExample.AnticompactSpace X)

/-- TBE-OP-7195: Space: fully normal, rigid, not countable tightness. Does there exist a topological
space that is fully normal, is rigid, and does not have countable tightness? -/
def Curated100Frontier7195 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7196: Space: realcompact, rigid, not countable tightness. Does there exist a topological
space that is realcompact, is rigid, and does not have countable tightness? -/
def Curated100Frontier7196 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologyByExample.CountablyTightSpace X)

/-- TBE-OP-7197: Space: rigid, Urysohn, not normal. Does there exist a topological space that is
rigid, is Urysohn, and is not normal? -/
def Curated100Frontier7197 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T25Space X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7198: Space: Corson compact, countable chain condition, not metrizable. Does there exist
a topological space that is Corson compact, satisfies the countable chain condition, and is not
metrizable? -/
def Curated100Frontier7198 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-7199: Space: perfectly normal, rigid, not separable. Does there exist a topological space
that is perfectly normal, is rigid, and is not separable? -/
def Curated100Frontier7199 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7200: Space: rigid, Hausdorff, not normal. Does there exist a topological space that is
rigid, is Hausdorff, and is not normal? -/
def Curated100Frontier7200 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T2Space X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7201: Space: realcompact, rigid, not separable. Does there exist a topological space that
is realcompact, is rigid, and is not separable? -/
def Curated100Frontier7201 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RealcompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(TopologicalSpace.SeparableSpace X)

/-- TBE-OP-7202: Space: anticompact, ultraconnected, not second countable. Does there exist a
topological space that is anticompact, is ultraconnected, and is not second countable? -/
def Curated100Frontier7202 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(SecondCountableTopology X)

/-- TBE-OP-7203: Space: linearly orderable, locally arc connected, not sequential. Does there exist
a topological space that is linearly orderable, is locally arc connected, and is not sequential? -/
def Curated100Frontier7203 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-7204: Space: anticompact, rigid, not sequential. Does there exist a topological space
that is anticompact, is rigid, and is not sequential? -/
def Curated100Frontier7204 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AnticompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-7205: Space: hereditarily paracompact, KC, not normal. Does there exist a topological
space that is hereditarily paracompact, is KC, and is not normal? -/
def Curated100Frontier7205 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.KCSpace X ∧
    ¬(NormalSpace X)

/-- TBE-OP-7206: Space: homogeneous, sequentially compact, not σ-compact. Does there exist a
topological space that is homogeneous, is sequentially compact, and is not σ-compact? -/
def Curated100Frontier7206 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    SeqCompactSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-7207: Space: arc connected, linearly orderable, not sequential. Does there exist a
topological space that is arc connected, is linearly orderable, and is not sequential? -/
def Curated100Frontier7207 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
    ¬(SequentialSpace X)

/-- TBE-OP-7208: Space: semiregular, ultraconnected, not weakly locally compact. Does there exist a
topological space that is semiregular, is ultraconnected, and is not weakly locally compact? -/
def Curated100Frontier7208 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.UltraconnectedSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-7209: Space: rigid, totally disconnected, not unique sequential limits. Does there exist
a topological space that is rigid, is totally disconnected, and does not have unique sequential
limits? -/
def Curated100Frontier7209 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    TotallyDisconnectedSpace X ∧
    ¬(TopologyByExample.UniqueSequentialLimitsSpace X)

/-- TBE-OP-7210: Space: rigid, T₁, not realcompact. Does there exist a topological space that is
rigid, is T₁, and is not realcompact? -/
def Curated100Frontier7210 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.RigidSpace X ∧
    T1Space X ∧
    ¬(TopologyByExample.RealcompactSpace X)

/-- TBE-OP-7211: Space: Corson compact, rigid, not cardinality at most $2^{\mathfrak{c}}$. Does
there exist a topological space that is Corson compact, is rigid, and does not have cardinality
at most $2^{\mathfrak{c}}$? -/
def Curated100Frontier7211 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CorsonCompactSpace X ∧
    TopologyByExample.RigidSpace X ∧
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)

/-- TBE-OP-7212: Space: cardinality equal to $\mathfrak{c}$, rigid, zero-dimensional. Does there
exist a topological space that has cardinality equal to $\mathfrak{c}$, is rigid, and is
zero-dimensional? -/
def Curated100Frontier7212 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X = Cardinal.continuum ∧
    TopologyByExample.RigidSpace X ∧
    ZeroDimensionalSpace X

/-- TBE-OP-7213: Space: countable dense homogeneous, separable, not metrizable. Does there exist a
topological space that is countable dense homogeneous, is separable, and is not metrizable? -/
def Curated100Frontier7213 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologicalSpace.SeparableSpace X ∧
    ¬(TopologicalSpace.MetrizableSpace X)

/-- TBE-OP-7214: Space: not anticompact, not contains a copy of $\beta\mathbb{N}$, not has a
nontrivial convergent sequence. Does there exist a topological space that is not anticompact,
does not contain a copy of $\beta\mathbb{N}$, and has no nontrivial convergent sequence? -/
def Curated100Frontier7214 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.AnticompactSpace X) ∧
    ¬(TopologyByExample.ContainsBetaNat X) ∧
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)

end TopologyByExample.OpenProblems.FrontierMined

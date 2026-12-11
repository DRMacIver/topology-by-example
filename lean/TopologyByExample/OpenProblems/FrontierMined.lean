/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Ellentuck

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.ArensSquare
public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.BucketHandle
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
public import TopologyByExample.Spaces.ClopenDispersionTree
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Spaces.CompactComplement
public import TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
public import TopologyByExample.Spaces.CompleteErdos
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.CountableMetricHedgehog
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.SolomonVariantDouble
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.ClosureComplementSubsets
public import TopologyByExample.Spaces.ClosureComplementComplement
public import TopologyByExample.Spaces.FranklinRajagopalanPower
public import TopologyByExample.Spaces.GolombSpace
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.HartModifiedCocountable
public import TopologyByExample.Spaces.HartModifiedProperties
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.HewittBernsteinTPD
public import TopologyByExample.Spaces.HewittCondensedLongPlank
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittStarIndiscreteLoop
public import TopologyByExample.Spaces.HewittStarIndiscreteTail
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Spaces.IrrationalCoordinateProperties
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterNonUrysohnBouquet
public import TopologyByExample.Spaces.KnasterOmegaOneBouquet
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MichaelLineTimesIrrationals
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.ModifiedTelophase
public import TopologyByExample.Spaces.NestedAngles
public import TopologyByExample.Spaces.NestedRectangles
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OscillatoryGraph
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace
public import TopologyByExample.Spaces.RationalIntervalsUpperSetSpace
public import TopologyByExample.Spaces.RationalsPower
public import TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Spaces.RealLayeredSpace
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.ScatteredOmegaOneInterval
public import TopologyByExample.Spaces.ScatteredOmegaOneNatTail
public import TopologyByExample.Spaces.ScottArensBernsteinSpace
public import TopologyByExample.Spaces.SharpLayeredSpace
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain
public import TopologyByExample.Spaces.SolomonVariant
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.StationaryGraphQuotients
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.TopologistsSineCurveChain
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.TwoLimitLattice
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Theorems.MADLabelled
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.UniversalDendrite

/-!
# Dataset-Mined Conjectures and Research Frontier Open Problems

This module formalizes the open problems arising directly from the *Topology by Example* research
frontier and dataset mining:

* The open problems curated in `content/problems/` (Nyikos's Problem 1, Vaughan's question,
  Ellentuck / van Douwen's `Ω` countable metacompactness, real box product covering/normality
  questions, and punctured `ℕ*` normality).
* Volume 1 (*Separation, Connectedness, and Covering*) ZFC-vs-conditional frontier boundaries and
  Lipham's Polish dispersion-free biconnected question.
* Volume 2 (*Compact Hausdorff Spaces*) unresolved ZFC-vs-conditional boundaries, minimal size-3
  frontier triples, and cardinal-invariant polytope questions (excluding the 47 already resolved
  by Compact Hausdorff v0.8.0 and the Lean forcing library).
* WIP *Other Properties* study 24 minimal size-3 ZFC-unresolved triples.
* High-signal sharpening conjectures mined via `tools/sharpness.py`.

Every entry is stated as a Lean 4 `Prop` definition with explicit standing hypotheses, zero
`sorry`, and zero custom axioms.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. The two countable dense homogeneity
follow-ups at the end were added by Claude (Anthropic's AI model) working under his direction.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.FrontierMined

/-- Nyikos's Problem 1: separable first-countable countably compact noncompact Hausdorff space
[nyikos-2007, Problem 1, p. 1; content/problems/nyikos-problem-1.md; Type A (ZFC)]. Does
there exist in ZFC a separable, first-countable, countably compact, noncompact Hausdorff
space? -/
def NyikosProblem1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ SeparableSpace X ∧ FirstCountableTopology X ∧
    CountablyCompactSpace X ∧ ¬ CompactSpace X

/-- Vaughan's Question: separable first-countable countably compact regular non-normal space
[vaughan-1979, p. 339; content/problems/separable-countably-compact-non-normal.md; Type A
(ZFC)]. Does there exist in ZFC a separable, first-countable, countably compact, regular
space that is not normal? -/
def VaughanSeparableCountablyCompactNonNormal : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ SeparableSpace X ∧ FirstCountableTopology X ∧
    CountablyCompactSpace X ∧ ¬ NormalSpace X

/-- Countable metacompactness of the Ellentuck space (van Douwen's Omega)
[ellentuck-1974-analytic-ramsey, content/problems/ellentuck-countable-metacompactness.md;
Daniels 1982, pp. 208-218; Type A (ZFC)]. Is the Ellentuck space countably metacompact? -/
def EllentuckCountableMetacompactness : Prop :=
  CountablyMetacompactSpace TopologyByExample.Ellentuck

/-- Normality of the countable box product of the real line [van-mill-reed-1990-open-problems,
Ch. 10; content/problems/real-box-normality.md; Type A (ZFC)]. Is the countable box product
of copies of the real line normal in ZFC? -/
def RealBoxProductNormal : Prop :=
  NormalSpace TopologyByExample.BoxRealPower.Space

/-- Paracompactness of the countable box product of the real line
[van-mill-reed-1990-open-problems, Ch. 10; content/problems/real-box-normality.md; Type A
(ZFC)]. Is the countable box product of copies of the real line paracompact in ZFC? -/
def RealBoxProductParacompact : Prop :=
  ParacompactSpace TopologyByExample.BoxRealPower.Space

/-- Countable paracompactness of the countable box product of the real line
[handbook-set-theoretic-topology, Ch. 4 (Williams);
content/problems/real-box-covering-properties.md; Type A (ZFC)]. Is the countable box
product of copies of the real line countably paracompact in ZFC? -/
def RealBoxProductCountablyParacompact : Prop :=
  CountablyParacompactSpace TopologyByExample.BoxRealPower.Space

/-- Metacompactness of the countable box product of the real line
[handbook-set-theoretic-topology, Ch. 4 (Williams);
content/problems/real-box-covering-properties.md; Type A (ZFC)]. Is the countable box
product of copies of the real line metacompact in ZFC? -/
def RealBoxProductMetacompact : Prop :=
  MetacompactSpace TopologyByExample.BoxRealPower.Space

/-- Normality of N* minus a weak non-P-point in ZFC [hart-van-mill-2025, Question 13, p. 5;
content/problems/weak-p-point-deletion-normality.md; Type A (ZFC)]. For a weak P-point p of
N* that is not a P-point, is N* \ {p} always non-normal in ZFC? -/
def WeakPPointDeletionNormal : Prop :=
  ∀ p : BetaNatRemainder, IsWeakPPoint p → ¬ IsPPointUltrafilter p.val →
    ¬ NormalSpace ({q : BetaNatRemainder // q ≠ p})

/-- Lipham's Question: Polish biconnected space with no dispersion point [lipham-2018, Section
7, Question 1; Monograph Vol. 1 Open Question 4; Type A (ZFC)]. Does there exist a
separable, completely metrizable (Polish) biconnected space with no dispersion point? -/
def LiphamPolishBiconnectedNoDispersion : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nontrivial X ∧ SeparableSpace X ∧ IsCompletelyMetrizableSpace X ∧
    BiconnectedSpace X ∧ ¬ HasDispersionPoint X

/-- Metrizable biconnected space without a dispersion point in ZFC [miller-1932, Monograph Vol.
1 Open Question 3; Miller 1932; Rudin 1995; Type A (ZFC)]. Does there exist in ZFC a
metrizable biconnected space with no dispersion point? -/
def Vol1ZfcMetrizableBiconnectedNoDispersion : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nontrivial X ∧ MetrizableSpace X ∧ BiconnectedSpace X ∧ ¬ HasDispersionPoint X

/-- Completely metrizable biconnected space without a dispersion point in ZFC [lipham-2018,
Monograph Vol. 1 Open Question 3 & 4; Type A (ZFC)]. Does there exist in ZFC a completely
metrizable biconnected space with no dispersion point? -/
def Vol1ZfcCompletelyMetrizableBiconnectedNoDispersion : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nontrivial X ∧ IsCompletelyMetrizableSpace X ∧ BiconnectedSpace X ∧ ¬ HasDispersionPoint X

/-- Completely normal Hausdorff scattered non-zero-dimensional space in ZFC
[solomon-1976-scattered, Monograph Vol. 1 Open Question 1; Type A (ZFC)]. Does there exist
in ZFC a completely normal Hausdorff scattered space that is not zero-dimensional? -/
def Vol1ZfcCompletelyNormalScatteredNonZd : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ CompletelyNormalSpace X ∧ ScatteredSpace X ∧ ¬ ZeroDimensionalSpace X

/-- Compact perfectly normal locally connected non-metrizable Hausdorff space in ZFC
[van-mill-reed-1990-open-problems, Monograph Vol. 1 Open Question 2; Type A (ZFC)]. Does
there exist in ZFC a compact, connected, locally connected, perfectly normal Hausdorff space
that is not metrizable? -/
def Vol1ZfcCompactT6LocallyConnectedNonMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X ∧ LocallyConnectedSpace X ∧
    PerfectlyNormalSpace X ∧ ¬ MetrizableSpace X

/-- Vol. 1 ZFC Frontier #1: perfectly normal, not zero dimensional, scattered
[solomon-1976-scattered, Monograph Vol. 1 minimal ZFC-unresolved triple #1; Type A (ZFC)].
Does there exist in ZFC a topological space that is perfectly normal, not zero dimensional,
scattered? -/
def Vol1ZfcFrontier01T6AndNotZdAndScattered : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ ZeroDimensionalSpace X ∧
    ScatteredSpace X

/-- Vol. 1 ZFC Frontier #2: perfectly normal, not totally separated, scattered
[solomon-1976-scattered, Monograph Vol. 1 minimal ZFC-unresolved triple #2; Type A (ZFC)].
Does there exist in ZFC a topological space that is perfectly normal, not totally separated,
scattered? -/
def Vol1ZfcFrontier02T6AndNotTsAndScattered : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ TotallySeparatedSpace X ∧
    ScatteredSpace X

/-- Compact Hausdorff ZFC Boundary #1: not sequentially compact, not contains beta nat
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary #1;
Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is not sequentially
compact, not contains beta nat? -/
def ChZfcBoundary01NotSeqCompactAndNotBetaNat : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ SeqCompactSpace X ∧
    ¬ ContainsBetaNat X

/-- Compact Hausdorff ZFC Boundary #2: not sequential, countable tightness
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary #2;
Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is not sequential,
countable tightness? -/
def ChZfcBoundary02NotSequentialAndCountTight : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ SequentialSpace X ∧
    CountablyTightSpace X

/-- Compact Hausdorff ZFC Boundary #3: not radial, completely normal
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary #3;
Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is not radial,
completely normal? -/
def ChZfcBoundary03NotRadialAndT5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ RadialSpace X ∧
    CompletelyNormalSpace X

/-- Compact Hausdorff ZFC Boundary #4: countable tightness, not sequentially compact
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary #4;
Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is countable
tightness, not sequentially compact? -/
def ChZfcBoundary04CountTightAndNotSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CountablyTightSpace X ∧
    ¬ SeqCompactSpace X

/-- Compact Hausdorff ZFC Boundary #5: not sequentially compact, completely normal
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary #5;
Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is not sequentially
compact, completely normal? -/
def ChZfcBoundary05NotSeqCompactAndT5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ SeqCompactSpace X ∧
    CompletelyNormalSpace X

/-- Compact Hausdorff Frontier Triple #1: countable chain condition, not countable tightness,
completely normal [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #1; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is countable chain condition, not countable tightness, completely normal? -/
def ChFrontier01CccAndNotCountTightAndT5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    ¬ CountablyTightSpace X ∧
    CompletelyNormalSpace X

/-- Compact Hausdorff Frontier Triple #2: cardinality at most c, countable tightness, not
sequentially compact [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #2; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is cardinality at most c, countable tightness, not sequentially compact? -/
def ChFrontier02CardLeCAndCountTightAndNotSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    CountablyTightSpace X ∧
    ¬ SeqCompactSpace X

/-- Compact Hausdorff Frontier Triple #3: not countable tightness, not has nontrivial convergent
sequence, not contains beta nat [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0
minimal unresolved size-3 triple #3; Type A (ZFC)]. Does there exist a compact Hausdorff
space that is not countable tightness, not has nontrivial convergent sequence, not contains
beta nat? -/
def ChFrontier03NotCountTightAndNotConvSeqAndNotBetaNat : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ CountablyTightSpace X ∧
    ¬ HasNontrivialConvergentSequence X ∧
    ¬ ContainsBetaNat X

/-- Compact Hausdorff Frontier Triple #12: cardinality at most c, not sequentially compact,
completely normal [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #12; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is cardinality at most c, not sequentially compact, completely normal? -/
def ChFrontier12CardLeCAndNotSeqCompactAndT5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ SeqCompactSpace X ∧
    CompletelyNormalSpace X

/-- Compact Hausdorff Frontier Triple #24: not hereditarily paracompact, completely normal,
corson compact [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #24; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is not hereditarily paracompact, completely normal, corson compact? -/
def ChFrontier24NotHparAndT5AndCorson : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ HereditarilyParacompactSpace X ∧
    CompletelyNormalSpace X ∧
    CorsonCompactSpace X

/-- Compact Hausdorff Frontier Triple #26: not countable tightness, not has nontrivial
convergent sequence, completely normal [pearl-2007-open-problems-ii, Compact Hausdorff Study
v0.3.0 minimal unresolved size-3 triple #26; Type A (ZFC)]. Does there exist a compact
Hausdorff space that is not countable tightness, not has nontrivial convergent sequence,
completely normal? -/
def ChFrontier26NotCountTightAndNotConvSeqAndT5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ CountablyTightSpace X ∧
    ¬ HasNontrivialConvergentSequence X ∧
    CompletelyNormalSpace X

/-- Compact Hausdorff Frontier Triple #29: first countable, not hereditarily paracompact,
completely normal [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #29; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is first countable, not hereditarily paracompact, completely normal? -/
def ChFrontier29C1AndNotHparAndT5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    FirstCountableTopology X ∧
    ¬ HereditarilyParacompactSpace X ∧
    CompletelyNormalSpace X

/-- Compact Hausdorff Frontier Triple #31: countable chain condition, not frechet urysohn,
radial [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal unresolved
size-3 triple #31; Type A (ZFC)]. Does there exist a compact Hausdorff space that is
countable chain condition, not frechet urysohn, radial? -/
def ChFrontier31CccAndNotFuAndRadial : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    ¬ FrechetUrysohnSpace X ∧
    RadialSpace X

/-- Compact Hausdorff Frontier Triple #32: countable chain condition, not sequential, radial
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal unresolved size-3
triple #32; Type A (ZFC)]. Does there exist a compact Hausdorff space that is countable
chain condition, not sequential, radial? -/
def ChFrontier32CccAndNotSequentialAndRadial : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    ¬ SequentialSpace X ∧
    RadialSpace X

/-- Compact Hausdorff Frontier Triple #33: countable chain condition, not countable tightness,
radial [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal unresolved
size-3 triple #33; Type A (ZFC)]. Does there exist a compact Hausdorff space that is
countable chain condition, not countable tightness, radial? -/
def ChFrontier33CccAndNotCountTightAndRadial : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    ¬ CountablyTightSpace X ∧
    RadialSpace X

/-- Compact Hausdorff Frontier Triple #35: cardinality at most c, not sequentially compact,
hereditarily separable [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #35; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is cardinality at most c, not sequentially compact, hereditarily separable? -/
def ChFrontier35CardLeCAndNotSeqCompactAndHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ SeqCompactSpace X ∧
    HereditarilySeparableSpace X

/-- Compact Hausdorff Frontier Triple #39: not hereditarily paracompact, completely normal,
eberlein compact [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #39; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is not hereditarily paracompact, completely normal, eberlein compact? -/
def ChFrontier39NotHparAndT5AndEberlein : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ HereditarilyParacompactSpace X ∧
    CompletelyNormalSpace X ∧
    EberleinCompactSpace X

/-- Compact Hausdorff Frontier Triple #40: separable, not frechet urysohn, radial
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal unresolved size-3
triple #40; Type A (ZFC)]. Does there exist a compact Hausdorff space that is separable, not
frechet urysohn, radial? -/
def ChFrontier40SeparableAndNotFuAndRadial : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    SeparableSpace X ∧
    ¬ FrechetUrysohnSpace X ∧
    RadialSpace X

/-- Compact Hausdorff Frontier Triple #41: separable, not sequential, radial
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal unresolved size-3
triple #41; Type A (ZFC)]. Does there exist a compact Hausdorff space that is separable, not
sequential, radial? -/
def ChFrontier41SeparableAndNotSequentialAndRadial : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    SeparableSpace X ∧
    ¬ SequentialSpace X ∧
    RadialSpace X

/-- Compact Hausdorff Frontier Triple #42: separable, not countable tightness, radial
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal unresolved size-3
triple #42; Type A (ZFC)]. Does there exist a compact Hausdorff space that is separable, not
countable tightness, radial? -/
def ChFrontier42SeparableAndNotCountTightAndRadial : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    SeparableSpace X ∧
    ¬ CountablyTightSpace X ∧
    RadialSpace X

/-- Compact Hausdorff Frontier Triple #43: not cardinality at most c, sequentially compact,
hereditarily separable [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #43; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is not cardinality at most c, sequentially compact, hereditarily separable? -/
def ChFrontier43NotCardLeCAndSeqCompactAndHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ CardinalityAtMostContinuum X ∧
    SeqCompactSpace X ∧
    HereditarilySeparableSpace X

/-- Other-Properties Frontier Triple #1: completely normal, countably compact, not weakly
locally compact [steen-seebach-2e, WIP Other Properties study minimal size-3 triple #1; Type
A (ZFC)]. Does there exist in ZFC a topological space that is completely normal, countably
compact, not weakly locally compact? -/
def OtherPropsFrontier01T5AndCountCompactAndNotWlc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    CountablyCompactSpace X ∧
    ¬ WeaklyLocallyCompactSpace X

/-- Other-Properties Frontier Triple #2: completely normal, countably compact, not sequentially
compact [steen-seebach-2e, WIP Other Properties study minimal size-3 triple #2; Type A
(ZFC)]. Does there exist in ZFC a topological space that is completely normal, countably
compact, not sequentially compact? -/
def OtherPropsFrontier02T5AndCountCompactAndNotSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    CountablyCompactSpace X ∧
    ¬ SeqCompactSpace X

/-- Other-Properties Frontier Triple #3: completely normal, sequentially compact, not weakly
locally compact [steen-seebach-2e, WIP Other Properties study minimal size-3 triple #3; Type
A (ZFC)]. Does there exist in ZFC a topological space that is completely normal,
sequentially compact, not weakly locally compact? -/
def OtherPropsFrontier03T5AndSeqCompactAndNotWlc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    SeqCompactSpace X ∧
    ¬ WeaklyLocallyCompactSpace X

/-- Other-Properties Frontier Triple #4: perfectly normal, not separable, lindelof
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #4; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not separable, lindelof? -/
def OtherPropsFrontier04T6AndNotSeparableAndLindelof : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ SeparableSpace X ∧
    LindelofSpace X

/-- Other-Properties Frontier Triple #5: regular, not completely regular, countably compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #5; Type A (ZFC)]. Does
there exist in ZFC a topological space that is regular, not completely regular, countably
compact? -/
def OtherPropsFrontier05RegularAndNotT35AndCountCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬ CompletelyRegularSpace X ∧
    CountablyCompactSpace X

/-- Other-Properties Frontier Triple #6: perfectly normal, separable, not lindelof
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #6; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, separable, not lindelof? -/
def OtherPropsFrontier06T6AndSeparableAndNotLindelof : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    SeparableSpace X ∧
    ¬ LindelofSpace X

/-- Other-Properties Frontier Triple #7: regular, not completely regular, separable
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #7; Type A (ZFC)]. Does
there exist in ZFC a topological space that is regular, not completely regular, separable? -/
def OtherPropsFrontier07RegularAndNotT35AndSeparable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬ CompletelyRegularSpace X ∧
    SeparableSpace X

/-- Other-Properties Frontier Triple #8: perfectly normal, not lindelof, countably compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #8; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not lindelof, countably
compact? -/
def OtherPropsFrontier08T6AndNotLindelofAndCountCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ LindelofSpace X ∧
    CountablyCompactSpace X

/-- Other-Properties Frontier Triple #9: perfectly normal, not lindelof, sequentially compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #9; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not lindelof, sequentially
compact? -/
def OtherPropsFrontier09T6AndNotLindelofAndSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ LindelofSpace X ∧
    SeqCompactSpace X

/-- Other-Properties Frontier Triple #10: perfectly normal, not compact, countably compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #10; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not compact, countably
compact? -/
def OtherPropsFrontier10T6AndNotCompactAndCountCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ CompactSpace X ∧
    CountablyCompactSpace X

/-- Other-Properties Frontier Triple #11: perfectly normal, not compact, sequentially compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #11; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not compact, sequentially
compact? -/
def OtherPropsFrontier11T6AndNotCompactAndSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ CompactSpace X ∧
    SeqCompactSpace X

/-- Other-Properties Frontier Triple #12: perfectly normal, not sigma compact, countably compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #12; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not sigma compact,
countably compact? -/
def OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ SigmaCompactSpace X ∧
    CountablyCompactSpace X

/-- Other-Properties Frontier Triple #13: perfectly normal, not sigma compact, sequentially
compact [steen-seebach-2e, WIP Other Properties study minimal size-3 triple #13; Type A
(ZFC)]. Does there exist in ZFC a topological space that is perfectly normal, not sigma
compact, sequentially compact? -/
def OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ SigmaCompactSpace X ∧
    SeqCompactSpace X

/-- Other-Properties Frontier Triple #14: perfectly normal, not separable, sigma compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #14; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not separable, sigma
compact? -/
def OtherPropsFrontier14T6AndNotSeparableAndSigmaCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ SeparableSpace X ∧
    SigmaCompactSpace X

/-- Other-Properties Frontier Triple #15: regular, not completely regular, first countable
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #15; Type A (ZFC)]. Does
there exist in ZFC a topological space that is regular, not completely regular, first
countable? -/
def OtherPropsFrontier15RegularAndNotT35AndC1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬ CompletelyRegularSpace X ∧
    FirstCountableTopology X

/-- Other-Properties Frontier Triple #16: regular, not completely regular, sequentially compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #16; Type A (ZFC)]. Does
there exist in ZFC a topological space that is regular, not completely regular, sequentially
compact? -/
def OtherPropsFrontier16RegularAndNotT35AndSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧
    ¬ CompletelyRegularSpace X ∧
    SeqCompactSpace X

/-- Other-Properties Frontier Triple #17: completely normal, compact, not sequentially compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #17; Type A (ZFC)]. Does
there exist in ZFC a topological space that is completely normal, compact, not sequentially
compact? -/
def OtherPropsFrontier17T5AndCompactAndNotSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    CompactSpace X ∧
    ¬ SeqCompactSpace X

/-- Other-Properties Frontier Triple #18: perfectly normal, not separable, countably compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #18; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not separable, countably
compact? -/
def OtherPropsFrontier18T6AndNotSeparableAndCountCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ SeparableSpace X ∧
    CountablyCompactSpace X

/-- Other-Properties Frontier Triple #19: perfectly normal, not separable, sequentially compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #19; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not separable, sequentially
compact? -/
def OtherPropsFrontier19T6AndNotSeparableAndSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ SeparableSpace X ∧
    SeqCompactSpace X

/-- Other-Properties Frontier Triple #20: perfectly normal, countably compact, not weakly
locally compact [steen-seebach-2e, WIP Other Properties study minimal size-3 triple #20;
Type A (ZFC)]. Does there exist in ZFC a topological space that is perfectly normal,
countably compact, not weakly locally compact? -/
def OtherPropsFrontier20T6AndCountCompactAndNotWlc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    CountablyCompactSpace X ∧
    ¬ WeaklyLocallyCompactSpace X

/-- Other-Properties Frontier Triple #21: perfectly normal, sequentially compact, not weakly
locally compact [steen-seebach-2e, WIP Other Properties study minimal size-3 triple #21;
Type A (ZFC)]. Does there exist in ZFC a topological space that is perfectly normal,
sequentially compact, not weakly locally compact? -/
def OtherPropsFrontier21T6AndSeqCompactAndNotWlc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    SeqCompactSpace X ∧
    ¬ WeaklyLocallyCompactSpace X

/-- Other-Properties Frontier Triple #22: t2, not urysohn, countably compact [steen-seebach-2e,
WIP Other Properties study minimal size-3 triple #22; Type A (ZFC)]. Does there exist in ZFC
a topological space that is t2, not urysohn, countably compact? -/
def OtherPropsFrontier22T2AndNotUrysohnAndCountCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧
    ¬ T25Space X ∧
    CountablyCompactSpace X

/-- Other-Properties Frontier Triple #23: perfectly normal, not separable, compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #23; Type A (ZFC)]. Does
there exist in ZFC a topological space that is perfectly normal, not separable, compact? -/
def OtherPropsFrontier23T6AndNotSeparableAndCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧
    ¬ SeparableSpace X ∧
    CompactSpace X

/-- Other-Properties Frontier Triple #24: t2, not urysohn, sequentially compact
[steen-seebach-2e, WIP Other Properties study minimal size-3 triple #24; Type A (ZFC)]. Does
there exist in ZFC a topological space that is t2, not urysohn, sequentially compact? -/
def OtherPropsFrontier24T2AndNotUrysohnAndSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧
    ¬ T25Space X ∧
    SeqCompactSpace X

/-- Does linearly orderable + hereditarily paracompact imply first countable without
compactness? [steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does
linearly orderable + hereditarily paracompact imply first countable without compactness? -/
def SharpnessLinearlyOrderableHparFirstCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) →
    HereditarilyParacompactSpace X → FirstCountableTopology X

/-- Is every metrizable zero-dimensional space linearly orderable (without compactness)?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Is every
metrizable zero-dimensional space linearly orderable (without compactness)? -/
def SharpnessMetrizableZdLinearlyOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], MetrizableSpace X → ZeroDimensionalSpace X →
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder

/-- Does every separable metrizable biconnected space have a countable dispersion set?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does every
separable metrizable biconnected space have a countable dispersion set? -/
def SharpnessSeparableBiconnectedCountableDispersionSet : Prop :=
  ∀ (X : Type) [TopologicalSpace X], SeparableSpace X → MetrizableSpace X →
    BiconnectedSpace X → HasCountableDispersionSet X

/-- Does every completely metrizable biconnected space have a countable dispersion set?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does every
completely metrizable biconnected space have a countable dispersion set? -/
def SharpnessCompletelyMetrizableBiconnectedCountableDispersionSet : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsCompletelyMetrizableSpace X →
    BiconnectedSpace X → HasCountableDispersionSet X

/-- Does radial + ccc + Hausdorff imply |X| <= c without compactness? [steen-seebach-2e,
tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does radial + ccc + Hausdorff imply
|X| <= c without compactness? -/
def SharpnessCompactT2RadialCccCardLeCDropCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → RadialSpace X →
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) →
    CardinalityAtMostContinuum X

/-- Does Frechet-Urysohn + ccc + Hausdorff imply |X| <= c without compactness?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does
Frechet-Urysohn + ccc + Hausdorff imply |X| <= c without compactness? -/
def SharpnessT2FrechetCccCardLeCDropCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → FrechetUrysohnSpace X →
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) →
    CardinalityAtMostContinuum X

/-- Does countable tightness + ccc + Hausdorff imply weight <= c without compactness?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does countable
tightness + ccc + Hausdorff imply weight <= c without compactness? -/
def SharpnessT2CountablyTightCccWeightLeCDropCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → CountablyTightSpace X →
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) →
    WeightAtMostContinuum X

/-- Does F-space + ccc + Hausdorff imply extremally disconnected without complete regularity?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does F-space +
ccc + Hausdorff imply extremally disconnected without complete regularity? -/
def SharpnessFSpaceCccDropCompletelyRegular : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → FSpace X →
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) →
    ExtremallyDisconnected X

/-- Does regular + T1 + finite Cantor-Bendixson rank imply zero-dimensional without normality?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does regular + T1
+ finite Cantor-Bendixson rank imply zero-dimensional without normality? -/
def SharpnessRegularFiniteCbRankZdDropNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X →
    FiniteCantorBendixsonRankSpace X → ZeroDimensionalSpace X

/-- Does Arhangel'skii's bound |X| <= c for compact first-countable spaces extend to T1 spaces?
[steen-seebach-2e, tools/sharpness.py candidate sharpening; Type A (ZFC)]. Does
Arhangel'skii's bound |X| <= c for compact first-countable spaces extend to T1 spaces? -/
def SharpnessCompactFirstCountableNotT2CardLeC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T1Space X →
    FirstCountableTopology X → CardinalityAtMostContinuum X

/-- Compact Hausdorff ccc space with pi-character strictly less than tightness
[juhasz-1980-cardinal, Compact Hausdorff Study cardinal-invariant polytope frontier; Type A
(ZFC)]. Does there exist in ZFC a compact Hausdorff ccc space with πχ(X) < t(X)? -/
def PolytopeChStrictPicharLtTightnessCcc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ topCellularity X ≤ ℵ₀ ∧
    topPiCharacter X < topTightness X

/-- Compact Hausdorff hereditarily separable space with countable tightness and uncountable
character [juhasz-1980-cardinal, Compact Hausdorff Study cardinal-invariant polytope
frontier; Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff hereditarily separable
space with t(X) <= aleph_0 < chi(X)? -/
def PolytopeChStrictTightnessLtCharacterHereditarilySeparable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ HereditarilySeparableSpace X ∧
    topTightness X ≤ ℵ₀ ∧ ℵ₀ < topCharacter X

/-- Is Duncan's space zero-dimensional? [steen-seebach-2e, Problem 145, p. 212; Type A (ZFC)].
Does Duncan's space have a base of clopen sets? (Disproved in ZFC by
`TopologyByExample.DuncanSpace.not_zeroDimensionalSpace`.) -/
def DuncanSpaceZeroDimensional : Prop :=
  ZeroDimensionalSpace TopologyByExample.DuncanSpace

/-- Is Novak's space normal in ZFC? [van-douwen-1993-normal-products, Section 3, p. 512;
Type A (ZFC)]. Is Novak's subspace of `βℕ` normal? (Disproved in ZFC by
`TopologyByExample.NovakSpace.not_normalSpace`.) -/
def NovakSpaceNormal : Prop :=
  NormalSpace TopologyByExample.NovakSpace.Carrier

/-- Is the countable power of the Franklin–Rajagopalan space normal?
[handbook-set-theoretic-topology, ch. 3 (van Douwen), Example 7.1, pp. 133–134; Type A (ZFC)].
Is the countable product `ℕ → FranklinRajagopalan` normal? (Proved in ZFC by
`TopologyByExample.FranklinRajagopalanPower.instNormalSpace`.) -/
def FranklinRajagopalanPowerNormal : Prop :=
  NormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)

/-- Complete normality of the Franklin–Rajagopalan space
[handbook-set-theoretic-topology, Ch. 3 (van Douwen), Example 7.1, pp. 133–134;
content/problems/franklin-rajagopalan-complete-normality.md; Type A (ZFC)]. Is the
Franklin–Rajagopalan space completely normal in ZFC? -/
def FranklinRajagopalanCompletelyNormal : Prop :=
  CompletelyNormalSpace TopologyByExample.FranklinRajagopalan

/-- Complete normality of the initial part of the Franklin–Rajagopalan space
[nyikos-soukup-velickovic-1995, Theorem 0.6 & 1.1;
content/problems/franklin-rajagopalan-complete-normality.md; Type A (ZFC)]. Is the initial
part (first omega_1 levels plus N) of the Franklin–Rajagopalan space completely normal in
ZFC? -/
def FranklinRajagopalanInitialCompletelyNormal : Prop :=
  CompletelyNormalSpace TopologyByExample.FranklinRajagopalanInitial

/-- Full normality of the countable box product of the real line
[roitman-williams-2015-box-products, Sections 1.1–1.4;
content/problems/real-box-covering-properties.md; Type A (ZFC)]. Is the countable box
product of copies of the real line fully normal in ZFC? -/
def RealBoxProductFullyNormal : Prop :=
  TopologyByExample.FullyT4Space TopologyByExample.BoxRealPower.Space ∧
    T1Space TopologyByExample.BoxRealPower.Space

/-- Countable metacompactness of the countable box product of the real line
[roitman-williams-2015-box-products, Sections 1.1–1.4;
content/problems/real-box-covering-properties.md; Type A (ZFC)]. Is the countable box
product of copies of the real line countably metacompact in ZFC? -/
def RealBoxProductCountablyMetacompact : Prop :=
  CountablyMetacompactSpace TopologyByExample.BoxRealPower.Space

/-- Non-Hausdorff Frontier: core-compact d-space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory
minimal ZFC-unresolved size-3 combination; Type A (ZFC)]. Does there exist in ZFC a T_0
monotone convergence space (d-space) that is core-compact but not locally compact? -/
def NonHausdorffFrontierDSpaceCoreCompactNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧ TopologyByExample.DSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧ ¬ LocallyCompactSpace X

/-- Non-Hausdorff Frontier: first-countable Scott space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory
minimal ZFC-unresolved size-3 combination; Type A (ZFC)]. Does there exist in ZFC a
first-countable T_0 space carrying the Scott topology of its specialization order that is
not locally compact? -/
def NonHausdorffFrontierFirstCountableScottNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧ TopologyByExample.ScottTopologySpace X ∧
    FirstCountableTopology X ∧ ¬ LocallyCompactSpace X

/-- Non-Hausdorff Frontier: core-compact T_D space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory
minimal ZFC-unresolved size-3 combination; Type A (ZFC)]. Does there exist in ZFC a
core-compact T_D space that is not locally compact? -/
def NonHausdorffFrontierTDSpaceCoreCompactNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧ TopologyByExample.TDSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧ ¬ LocallyCompactSpace X

/-- Non-Hausdorff Frontier: countable core-compact T_0 space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory
minimal ZFC-unresolved size-3 combination; Type A (ZFC)]. Does there exist in ZFC a
countable core-compact T_0 space that is not locally compact? -/
def NonHausdorffFrontierCountableCoreCompactNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧ Countable X ∧
    TopologyByExample.CoreCompactSpace X ∧ ¬ LocallyCompactSpace X

/-- Realcompactness of every discrete space (Mackey–Ulam measurable cardinal problem)
[engelking-1989, Section 3.11; tools/sharpness.py candidate sharpening of
discrete-cardinality-c-implies-realcompact (drop cardinality-c); Type C (Consistency)]. Is
every discrete topological space realcompact? Equivalently (Mackey–Ulam), is there no
measurable cardinal? -/
def DiscreteSpacesRealcompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    DiscreteTopology X → TopologyByExample.RealcompactSpace X

/-- Is every rigid zero-dimensional completely metrizable space discrete?
[steen-seebach-2e, tools/sharpness.py candidate sharpening of
zero-dim-polish-rigid-implies-discrete (drop second-countable); Type A (ZFC)]. Must every
rigid, zero-dimensional (ind = 0), completely metrizable topological space be discrete
without assuming second countability? -/
def SharpnessZeroDimCompletelyMetrizableRigidDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ZeroDimensionalSpace X → IsCompletelyMetrizableSpace X →
    TopologyByExample.RigidSpace X → DiscreteTopology X

/-- Existence of a T1 core-compact space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (t1, core-compact, ~locally-compact); Type A (ZFC)]. Does there
exist in ZFC a T1, core-compact topological space that is not locally compact? (Hofmann and Lawson
proved that every sober core-compact space is locally compact, and Jia, Jung, and Li / Erne
studied core-compact non-locally-compact spaces, leaving the T1 case as a sharp minimal ZFC
frontier combination in the non-Hausdorff domain theory study.) -/
def NonHausdorffFrontierT1CoreCompactNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Existence of a core-compact Scott space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (scott-topology, core-compact, ~locally-compact); Type A (ZFC)].
Does there exist in ZFC a T0 Scott topological space that is core-compact but not locally compact?
(Core-compactness coincides with local compactness for sober spaces, so any witness must be a
non-sober core-compact Scott space.) -/
def NonHausdorffFrontierScottCoreCompactNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X

/-- Existence of a first-countable well-filtered non-sober T0 space
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (well-filtered, ~sober, first-countable); Type A (ZFC)]. Does
there exist in ZFC a first-countable, well-filtered T0 topological space that is not sober?
(Well-filtered non-sober spaces such as Kou's space exist in ZFC, while restricting to
first-countable spaces remains unresolved in the non-Hausdorff domain theory study.) -/
def NonHausdorffFrontierWellFilteredNonSoberFirstCountable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Existence of a second-countable well-filtered non-sober T0 space
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (well-filtered, ~sober, second-countable); Type A (ZFC)]. Does
there exist in ZFC a second-countable, well-filtered T0 topological space that is not sober?
(Strengthens the first-countable well-filtered non-sober frontier question to second-countable
spaces.) -/
def NonHausdorffFrontierWellFilteredNonSoberSecondCountable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      SecondCountableTopology X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Existence of a sober Scott space that is not a Baire space
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (sober, scott-topology, ~baire); Type A (ZFC)]. Does there exist
in ZFC a sober Scott topological space that is not a Baire space? (Every locally compact sober
space is a Baire space, so any witness must be a sober non-locally-compact Scott space failing the
Baire category property.) -/
def NonHausdorffFrontierSoberScottNotBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(BaireSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.SoberSpace X ∧
      T0Space X

/-- Existence of a compact KC-space that is not sober
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (kc-space, compact, ~sober); Type A (ZFC)]. Does there exist in
ZFC a compact KC-space (every compact subset is closed) that is not sober? (Equivalently, does
there exist a nontrivial compact hyperconnected T1 space in which every compact subset is closed?)
-/
def NonHausdorffFrontierCompactKCNotSober : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologyByExample.KCSpace X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X

/-- Existence of a second-countable Scott space that is not core-compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (scott-topology, second-countable, ~core-compact); Type A
(ZFC)]. Does there exist in ZFC a second-countable T0 Scott topological space that is not
core-compact? -/
def NonHausdorffFrontierSecondCountableScottNotCoreCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      SecondCountableTopology X ∧
      T0Space X

/-- Existence of a sober Scott space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (sober, scott-topology, ~locally-compact); Type A (ZFC)]. Does
there exist in ZFC a sober Scott topological space that is not locally compact? (Equivalently, by
Hofmann-Lawson, a sober Scott space that is not core-compact.) -/
def NonHausdorffFrontierSoberScottNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      TopologyByExample.SoberSpace X ∧
      T0Space X

/-- Does every noncompact locally connected Polish space fail the fixed-point property?
[steen-seebach-2e, Sharpness of
polish-locally-compact-locally-connected-noncompact-implies-not-fpp (drop locally-compact); Type A
(ZFC)]. Does every completely metrizable, separable, locally connected, noncompact space fail the
fixed-point property, dropping local compactness from Klee's ray-retraction theorem? -/
def SharpnessPolishLocallyConnectedNonCompactNotFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      LocallyConnectedSpace X →
      ¬(CompactSpace X) →
      ¬(TopologyByExample.FixedPointProperty X)

/-- Existence of a well-filtered non-sober Scott space
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (well-filtered, ~sober, scott); Type A (ZFC)]. Does there exist
in ZFC a T0 well-filtered topological space that has the Scott topology of its specialisation
preorder yet is not sober? (Well-filtered non-sober dcpo Scott spaces were studied by Kou,
Jia-Jung-Li, and Xu-Shen-Xi-Zhao; resolving this closes a central frontier boundary of the
non-Hausdorff domain theory study.) -/
def NonHausdorffFrontierWellFilteredNonSoberScott : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.ScottTopologySpace X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Existence of a well-filtered Scott space that is not core-compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (well-filtered, scott, ~core-compact); Type A (ZFC)]. Does there
exist in ZFC a T0 well-filtered Scott topological space that is not core-compact? -/
def NonHausdorffFrontierWellFilteredScottNotCoreCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Existence of a well-filtered Scott space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (well-filtered, scott, ~locally-compact); Type A (ZFC)]. Does
there exist in ZFC a T0 well-filtered Scott topological space that is not locally compact? -/
def NonHausdorffFrontierWellFilteredScottNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Existence of a well-filtered Scott space that is not a Baire space
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (well-filtered, scott, ~baire); Type A (ZFC)]. Does there exist
in ZFC a T0 well-filtered Scott topological space that is not a Baire space? -/
def NonHausdorffFrontierWellFilteredScottNotBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(BaireSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Existence of a second-countable Scott space that is not locally compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (scott, ~locally-compact, second-countable); Type A (ZFC)]. Does
there exist in ZFC a second-countable T0 Scott topological space that is not locally compact? -/
def NonHausdorffFrontierSecondCountableScottNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      SecondCountableTopology X ∧
      T0Space X

/-- Existence of a first-countable Scott space that is not core-compact
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
ZFC-unresolved size-3 combination (scott, ~core-compact, first-countable); Type A (ZFC)]. Does
there exist in ZFC a first-countable T0 Scott topological space that is not core-compact? -/
def NonHausdorffFrontierFirstCountableScottNotCoreCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      FirstCountableTopology X ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X

/-- Existence of a homogeneous non-bihomogeneous Polish space [steen-seebach-2e, Polish spaces
minimal ZFC-unresolved size-2 combination (homogeneous, ~bihomogeneous); Type A (ZFC)]. Does there
exist in ZFC a completely metrizable, separable (Polish) topological space that is homogeneous but
not bihomogeneous? (K. Kuperberg 1990 constructed a compact metric continuum with this property;
formalizing such a witness resolves a central size-2 frontier pair in the Polish spaces study.) -/
def PolishFrontierHomogeneousNotBihomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.BihomogeneousSpace X)

/-- Existence of a non-sigma-compact Polish space with the fixed-point property [steen-seebach-2e,
Polish spaces minimal ZFC-unresolved size-2 combination (fixed-point-property, ~sigma-compact);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable, separable (Polish) space that is
not sigma-compact yet has the fixed-point property? -/
def PolishFrontierFppNotSigmaCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(SigmaCompactSpace X)

/-- Existence of a rigid non-locally-connected Polish space [steen-seebach-2e, Polish spaces
minimal ZFC-unresolved size-2 combination (~locally-connected, rigid); Type A (ZFC)]. Does there
exist in ZFC a completely metrizable, separable (Polish) space that is rigid and not locally
connected? (Cook 1967 constructed a rigid compact metric continuum, which is hereditarily
indecomposable and hence not locally connected; formalizing a witness resolves this size-2 Polish
frontier pair.) -/
def PolishFrontierNotLocallyConnectedRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.RigidSpace X

/-- Existence of a nowhere locally compact Polish space with the fixed-point property
[steen-seebach-2e, Polish spaces minimal ZFC-unresolved size-2 combination (fixed-point-property,
nowhere-locally-compact); Type A (ZFC)]. Does there exist in ZFC a completely metrizable,
separable (Polish) space that is nowhere locally compact yet has the fixed-point property? -/
def PolishFrontierFppNowhereLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.NowhereLocallyCompactSpace X

/-- Existence of a uniquely homogeneous space with an uncountable homeomorphism group
[steen-seebach-2e, Homeomorphism groups minimal ZFC-unresolved size-2 combination
(~countable-homeomorphism-group, uniquely-homogeneous); Type A (ZFC)]. Does there exist in ZFC a
uniquely homogeneous topological space whose autohomeomorphism group is uncountable (equivalently,
an uncountable uniquely homogeneous space)? (Arhangel'skii, van Mill, Ungar, and Barit studied
uniquely homogeneous spaces and strong obstructions on their cardinality and algebraic structure.)
-/
def HomeoGroupsFrontierUncountableUniquelyHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.UniquelyHomogeneousSpace X

/-- Does every uniquely homogeneous space have an abelian homeomorphism group? [steen-seebach-2e,
Sharpness of discrete-uniquely-homogeneous-implies-abelian (drop discrete); Type A (ZFC)]. Does
every uniquely homogeneous topological space have an abelian autohomeomorphism group, dropping
discreteness from discrete-uniquely-homogeneous-implies-abelian? (Equivalently, can a non-abelian
group act sharply transitively as the full autohomeomorphism group of a topological space?) -/
def SharpnessUniquelyHomogeneousAbelianHomeoGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologyByExample.UniquelyHomogeneousSpace X →
      TopologyByExample.AbelianHomeomorphismGroup X

/-- Existence of a space with a torsion homeomorphism group failing compact-open continuity
[steen-seebach-2e, Homeomorphism groups minimal ZFC-unresolved size-2 combination
(torsion-homeomorphism-group, ~compact-open-homeo-group); Type A (ZFC)]. Does there exist in ZFC a
topological space whose autohomeomorphism group is torsion (every autohomeomorphism has finite
order) yet fails to be a topological group in the compact-open topology? -/
def HomeoGroupsFrontierTorsionNotCompactOpenHomeoGroup : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.TorsionHomeomorphismGroup X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X)

/-- Does every zero-dimensional space have covering dimension at most one without Lindelofness?
[engelking-1989, Sharpness of zero-dimensional-lindelof-implies-dim-at-most-one (drop lindelof);
Type A (ZFC)]. Does every zero-dimensional (small inductive dimension zero) topological space have
covering dimension at most one, dropping the Lindelof hypothesis? (Relates to Dowker, Roy, Mrowka,
Pol, and Kulesza's zero-dimensional spaces with positive covering dimension.) -/
def SharpnessZeroDimensionalDimAtMostOneNoLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      ZeroDimensionalSpace X →
      TopologyByExample.DimAtMostOneSpace X

/-- ZFC existence of a compact Hausdorff ccc completely normal space that is not perfectly normal
[hart-van-mill-2024, Compact Hausdorff spaces minimal ZFC-unresolved size-3 combination (ccc,
completely-normal, ~perfectly-normal); Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff,
ccc, completely normal (T5) space that is not perfectly normal? (Conditionally witnessed under CH,
diamond, b = aleph_1, and MA(aleph_1) + nsv-tower; the ZFC existence question sits at the heart of
the Gruenhage-Nyikos-Todorcevic theory of compact T5 spaces.) -/
def CompactHausdorffFrontierCccT5NotPerfectlyNormal : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
      CompletelyNormalSpace X ∧
      ¬(PerfectlyNormalSpace X)

/-- ZFC existence of a compact Hausdorff ccc completely normal space that is not hereditarily
paracompact [hart-van-mill-2024, Compact Hausdorff spaces minimal ZFC-unresolved size-3
combination (ccc, completely-normal, ~hereditarily-paracompact); Type A (ZFC)]. Does there exist
in ZFC a compact Hausdorff, ccc, completely normal (T5) space that is not hereditarily
paracompact? (Conditionally witnessed under CH, diamond, b = aleph_1, and MA(aleph_1) +
nsv-tower.) -/
def CompactHausdorffFrontierCccT5NotHereditarilyParacompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- ZFC existence of a compact Hausdorff countably tight T5 space that is not hereditarily
paracompact [hart-van-mill-2024, Compact Hausdorff spaces minimal ZFC-unresolved size-3
combination (countable-tightness, completely-normal, ~hereditarily-paracompact); Type A (ZFC)].
Does there exist in ZFC a compact Hausdorff, countably tight, completely normal (T5) space that is
not hereditarily paracompact? (Conditionally witnessed under CH, diamond, b = aleph_1, and
MA(sigma-centred) + ~CH.) -/
def CompactHausdorffFrontierCountablyTightT5NotHereditarilyParacompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      T2Space X ∧
      TopologyByExample.CountablyTightSpace X ∧
      CompletelyNormalSpace X ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X)

/-- Is every countable sober locally compact space second countable without coherence?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Sharpness of
countable-sober-locally-compact-coherent-implies-second-countable (drop coherent); Type A (ZFC)].
Is every countable, sober, locally compact topological space second countable, dropping the
coherence hypothesis? (By Batch 2, such spaces always have a basis of compact open sets, while the
second-countability proof via the compact Hausdorff patch topology uses coherence.) -/
def SharpnessCountableSoberLocallyCompactSecondCountableNoCoherent : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      Countable X →
      TopologyByExample.SoberSpace X →
      LocallyCompactSpace X →
      SecondCountableTopology X

/-- Is every compact scattered space sequentially compact without Hausdorffness?
[steen-seebach-2e, Sharpness of compact-t2-scattered-implies-sequentially-compact (drop t2); Type
A (ZFC)]. Is every compact, scattered topological space sequentially compact, dropping the
Hausdorff hypothesis? (In the Hausdorff setting regularity isolates a cluster point inside a
closed neighbourhood; without Hausdorffness cluster sets of subsequences may escape to the
boundary.) -/
def SharpnessCompactScatteredSeqCompactNoT2 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      CompactSpace X →
      TopologyByExample.ScatteredSpace X →
      SeqCompactSpace X

/-- Is every connected second-countable countable dense homogeneous space homogeneous without
Baire? [steen-seebach-2e, Sharpness of
connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous (drop baire);
Type A (ZFC)]. Is every connected, second-countable, countable dense homogeneous space
homogeneous, dropping the Baire category hypothesis? (Relates to Fitzpatrick and Zhou's programme
on homogeneity of connected CDH spaces.) -/
def SharpnessConnectedSecondCountableCdhHomogeneousNoBaire : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      PreconnectedSpace X →
      SecondCountableTopology X →
      TopologyByExample.CountableDenseHomogeneousSpace X →
      TopologyByExample.HomogeneousSpace X

/-- Is every connected countable dense homogeneous Polish space bihomogeneous without local
compactness? [steen-seebach-2e, Sharpness of
connected-locally-compact-polish-cdh-implies-bihomogeneous (drop locally-compact); Type A (ZFC)].
Is every connected, countable dense homogeneous Polish (completely metrizable, separable) space
bihomogeneous, dropping the local compactness hypothesis? -/
def SharpnessPolishConnectedCdhBihomogeneousNoLc : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      PreconnectedSpace X →
      TopologyByExample.CountableDenseHomogeneousSpace X →
      TopologyByExample.BihomogeneousSpace X

/-- Is every connected countable dense homogeneous Polish space locally connected without local
compactness? [steen-seebach-2e, Sharpness of
connected-locally-compact-polish-cdh-implies-locally-connected (drop locally-compact); Type A
(ZFC)]. Is every connected, countable dense homogeneous Polish (completely metrizable, separable)
space locally connected, dropping the local compactness hypothesis? -/
def SharpnessPolishConnectedCdhLocallyConnectedNoLc : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      PreconnectedSpace X →
      TopologyByExample.CountableDenseHomogeneousSpace X →
      LocallyConnectedSpace X

/-- Does every noncompact locally compact Polish space fail the fixed-point property without local
connectedness? [steen-seebach-2e, Sharpness of
polish-locally-compact-locally-connected-noncompact-implies-not-fpp (drop locally-connected); Type
A (ZFC)]. Does every noncompact, locally compact Polish (completely metrizable, separable) space
fail the fixed-point property, dropping the local connectedness hypothesis from Klee's
ray-retraction theorem? -/
def SharpnessPolishLocallyCompactNonCompactNotFppNoLc : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      LocallyCompactSpace X →
      ¬(CompactSpace X) →
      ¬(TopologyByExample.FixedPointProperty X)

/-- Is every rigid nowhere locally compact Polish space discrete without zero-dimensionality?
[steen-seebach-2e, Sharpness of nlc-zero-dim-polish-rigid-implies-discrete (drop
zero-dimensional); Type A (ZFC)]. Is every rigid, nowhere locally compact Polish (completely
metrizable, separable) space discrete (equivalently, empty), dropping the zero-dimensionality
hypothesis? -/
def SharpnessPolishNowhereLocallyCompactRigidDiscreteNoZeroDim : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      TopologyByExample.NowhereLocallyCompactSpace X →
      TopologyByExample.RigidSpace X →
      DiscreteTopology X

/-- Is every sigma-compact second-countable Hausdorff CDH space locally compact without Baire?
[steen-seebach-2e, Sharpness of
sigma-compact-second-countable-t2-baire-cdh-implies-locally-compact (drop baire); Type A (ZFC)].
Is every sigma-compact, second-countable, Hausdorff, countable dense homogeneous space locally
compact, dropping the Baire category hypothesis? (Relates to Hrusak-Zamora Aviles and
Fitzpatrick-Zhou's programme on Baireness and local compactness of analytic/sigma-compact CDH
spaces.) -/
def SharpnessSigmaCompactSecondCountableT2CdhLocallyCompactNoBaire : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      SigmaCompactSpace X →
      SecondCountableTopology X →
      T2Space X →
      TopologyByExample.CountableDenseHomogeneousSpace X →
      LocallyCompactSpace X

/-- Does every Polish space with a dispersion point have dimension at most one? [steen-seebach-2e,
Polish spaces implication miner: completely-metrizable, separable, has-dispersion-point =>
dim-at-most-one; Type A (ZFC)]. Does every completely metrizable, separable space with a
dispersion point have covering dimension at most one? -/
def ImplicationPolishDispersionPointDimAtMostOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      TopologyByExample.HasDispersionPoint X →
      TopologyByExample.DimAtMostOneSpace X

/-- Is every totally path disconnected Polish space with a countable dispersion set punctiform?
[steen-seebach-2e, Polish spaces implication miner: completely-metrizable, separable,
totally-path-disconnected, has-countable-dispersion-set => punctiform; Type A (ZFC)]. Is every
completely metrizable, separable, totally path disconnected space with a countable dispersion set
punctiform? -/
def ImplicationPolishTotallyPathDiscCountableDispersionPunctiform : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      TopologyByExample.TotallyPathDisconnectedSpace X →
      TopologyByExample.HasCountableDispersionSet X →
      TopologyByExample.PunctiformSpace X

/-- Is every compact totally path disconnected metrizable space weakly infinite-dimensional?
[steen-seebach-2e, Polish spaces implication miner: completely-metrizable, separable,
totally-path-disconnected, compact => weakly-infinite-dimensional; Type A (ZFC)]. Is every
compact, completely metrizable, separable, totally path disconnected space weakly
infinite-dimensional? (Equivalently, does there exist a strongly infinite-dimensional totally path
disconnected compact metrizable space?) -/
def ImplicationPolishCompactTotallyPathDiscWeaklyInfiniteDim : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologicalSpace.IsCompletelyMetrizableSpace X →
      TopologicalSpace.SeparableSpace X →
      TopologyByExample.TotallyPathDisconnectedSpace X →
      CompactSpace X →
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Does every compact T₁ space have a compact-open topological homeomorphism group?
[steen-seebach-2e, Homeomorphism groups implication miner: t0, t1, compact =>
compact-open-homeo-group; Type A (ZFC)]. Does every compact T₁ (and T₀) space have a compact-open
topological homeomorphism group, dropping the Hausdorff hypothesis from Arens's theorem? -/
def ImplicationCompactT1CompactOpenHomeoGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      T0Space X →
      T1Space X →
      CompactSpace X →
      TopologyByExample.CompactOpenHomeoGroup X

/-- Is every T₀ countable dense homogeneous topological group strongly locally homogeneous?
[steen-seebach-2e, Homeomorphism groups implication miner: t0, countable-dense-homogeneous,
admits-topological-group-structure => strongly-locally-homogeneous; Type A (ZFC)]. Is every T₀,
countable dense homogeneous space that admits a topological group structure necessarily strongly
locally homogeneous? -/
def ImplicationT0CdhGroupStronglyLocallyHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      T0Space X →
      TopologyByExample.CountableDenseHomogeneousSpace X →
      TopologyByExample.AdmitsTopologicalGroupStructure X →
      TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- Is every compact T₀ homogeneous space bihomogeneous? [steen-seebach-2e, Homeomorphism groups
implication miner: t0, homogeneous, compact => bihomogeneous; Type A (ZFC)]. Is every compact, T₀,
homogeneous topological space bihomogeneous? (Knaster's 1922 problem in compact homogeneity,
resolved negatively by Kuperberg's 1990 continuum.) -/
def ImplicationCompactT0HomogeneousBihomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      T0Space X →
      TopologyByExample.HomogeneousSpace X →
      CompactSpace X →
      TopologyByExample.BihomogeneousSpace X

/-- Is every T₀ homogeneous space with the homeomorphism fixed-point property bihomogeneous?
[steen-seebach-2e, Homeomorphism groups implication miner: t0, homogeneous,
homeomorphism-fixed-point-property => bihomogeneous; Type A (ZFC)]. Is every T₀ homogeneous space
in which every autohomeomorphism has a fixed point necessarily bihomogeneous? -/
def ImplicationT0HomogeneousHfppBihomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      T0Space X →
      TopologyByExample.HomogeneousSpace X →
      TopologyByExample.HomeomorphismFixedPointProperty X →
      TopologyByExample.BihomogeneousSpace X

/-- Does every T₀ uniquely homogeneous space have an abelian homeomorphism group?
[steen-seebach-2e, Homeomorphism groups implication miner: t0, uniquely-homogeneous =>
abelian-homeomorphism-group; Type A (ZFC)]. Does every T₀ space on which the autohomeomorphism
group acts sharply transitively necessarily have an abelian homeomorphism group? -/
def ImplicationT0UniquelyHomogeneousAbelianHomeo : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      T0Space X →
      TopologyByExample.UniquelyHomogeneousSpace X →
      TopologyByExample.AbelianHomeomorphismGroup X

/-- Is every T₀ homogeneous space with a compact-open topological homeomorphism group necessarily
T₁? [steen-seebach-2e, Homeomorphism groups implication miner: t0, compact-open-homeo-group,
homogeneous => t1; Type A (ZFC)]. Is every T₀ homogeneous space whose autohomeomorphism group is a
topological group in the compact-open topology necessarily T₁? -/
def ImplicationT0HomogeneousCompactOpenHomeoGroupT1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      T0Space X →
      TopologyByExample.CompactOpenHomeoGroup X →
      TopologyByExample.HomogeneousSpace X →
      T1Space X

/-- Does the one-point compactification preserve unique sequential limits? [steen-seebach-2e,
Unary operator transfer miner: one-point-compactification preserves unique-sequential-limits; Type
A (ZFC)]. If a topological space X has unique sequential limits (is US), must its one-point
compactification X^+ also have unique sequential limits? -/
def TransferOnePointUniqueSequentialLimits : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologyByExample.UniqueSequentialLimitsSpace X →
      TopologyByExample.UniqueSequentialLimitsSpace (OnePoint X)

/-- Does the one-point compactification preserve radiality? [steen-seebach-2e, Unary operator
transfer miner: one-point-compactification preserves radial; Type A (ZFC)]. If a topological space
X is radial, must its one-point compactification X^+ also be radial? -/
def TransferOnePointRadial : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologyByExample.RadialSpace X →
      TopologyByExample.RadialSpace (OnePoint X)

/-- Does a countable power preserve coherence? [steen-seebach-2e, Unary operator transfer miner:
countable-power preserves coherent; Type A (ZFC)]. If a topological space X is coherent (the
intersection of any two compact saturated sets is compact), must its countable power X^ℕ also be
coherent? -/
def TransferCountablePowerCoherent : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologyByExample.CoherentSpace X →
      TopologyByExample.CoherentSpace (ℕ → X)

/-- Is the countable power of every Baire space necessarily a Baire space? [steen-seebach-2e,
Unary operator transfer miner: countable-power preserves baire; Type A (ZFC)]. If X is a Baire
space, must its countable product X^ℕ be a Baire space? (Oxtoby–Cohen–Fleissner–Kunen problem on
productivity of the Baire property.) -/
def TransferCountablePowerBaire : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      BaireSpace X →
      BaireSpace (ℕ → X)

/-- Is the countable power of every countably paracompact space countably paracompact?
[steen-seebach-2e, Unary operator transfer miner: countable-power preserves countably-paracompact;
Type A (ZFC)]. If X is a countably paracompact space, must its countable product X^ℕ be countably
paracompact? (Zenor–Nagami productivity theory for countable paracompactness.) -/
def TransferCountablePowerCountablyParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologyByExample.CountablyParacompactSpace X →
      TopologyByExample.CountablyParacompactSpace (ℕ → X)

/-- Does a countable power reflect arc-connectedness? [steen-seebach-2e, Unary operator transfer
miner: countable-power reflects arc-connected; Type A (ZFC)]. If the countable power X^ℕ of a
topological space X is arc-connected, must X itself be arc-connected? -/
def TransferCountablePowerReflectsArcConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
      TopologyByExample.ArcConnectedSpace (ℕ → X) →
      TopologyByExample.ArcConnectedSpace X

/-- Is the binary product of two Baire spaces necessarily a Baire space? [steen-seebach-2e, Binary
operator transfer miner: product preserves baire; Type A (ZFC)]. If X and Y are Baire spaces, must
their product X × Y be a Baire space? (Oxtoby–Cohen–Fleissner–Kunen problem on binary products of
Baire spaces.) -/
def TransferProductBaire : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      BaireSpace X → BaireSpace Y → BaireSpace (X × Y)

/-- Does the binary product preserve having a compact-open topological homeomorphism group?
[steen-seebach-2e, Binary operator transfer miner: product preserves compact-open-homeo-group;
Type A (ZFC)]. If X and Y both have compact-open topological homeomorphism groups, must their
product X × Y also have a compact-open topological homeomorphism group? -/
def TransferProductCompactOpenHomeoGroup : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      TopologyByExample.CompactOpenHomeoGroup X →
      TopologyByExample.CompactOpenHomeoGroup Y →
      TopologyByExample.CompactOpenHomeoGroup (X × Y)

/-- Is the binary product of two countably metacompact spaces necessarily countably metacompact?
[steen-seebach-2e, Binary operator transfer miner: product preserves countably-metacompact; Type A
(ZFC)]. If X and Y are countably metacompact spaces, must their product X × Y be countably
metacompact? -/
def TransferProductCountablyMetacompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      TopologyByExample.CountablyMetacompactSpace X →
      TopologyByExample.CountablyMetacompactSpace Y →
      TopologyByExample.CountablyMetacompactSpace (X × Y)

/-- Does the disjoint sum preserve having a compact-open topological homeomorphism group?
[steen-seebach-2e, Binary operator transfer miner: sum preserves compact-open-homeo-group; Type A
(ZFC)]. If X and Y both have compact-open topological homeomorphism groups, must their disjoint
sum X ⊕ Y also have a compact-open topological homeomorphism group without invariant-summand
assumptions? -/
def TransferSumCompactOpenHomeoGroup : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      TopologyByExample.CompactOpenHomeoGroup X →
      TopologyByExample.CompactOpenHomeoGroup Y →
      TopologyByExample.CompactOpenHomeoGroup (X ⊕ Y)

/-- Does the disjoint sum reflect having open homeomorphism orbits? [steen-seebach-2e, Binary
operator transfer miner: sum reflects open-orbits; Type A (ZFC)]. If the disjoint sum X ⊕ Y has
open homeomorphism orbits, must X necessarily have open homeomorphism orbits? -/
def TransferSumReflectsOpenOrbits : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      TopologyByExample.OpenOrbitsSpace (X ⊕ Y) →
      TopologyByExample.OpenOrbitsSpace X

/-- Metacompactness of the countable box product of the real line [steen-seebach-2e,
content/problems/real-box-covering-properties.md (metacompact); Type A (ZFC)]. Is the countable
box product of the real line metacompact in ZFC? (Known to hold under CH by M. E. Rudin's
paracompactness theorem; strictly weaker than paracompactness, unresolved in ZFC.) -/
def BoxRealPowerMetacompact : Prop :=
  TopologyByExample.MetacompactSpace TopologyByExample.BoxRealPower.Space

/-- Countable paracompactness of the countable box product of the real line [steen-seebach-2e,
content/problems/real-box-covering-properties.md (countably-paracompact); Type A (ZFC)]. Is the
countable box product of the real line countably paracompact in ZFC? (Known to hold under CH by M.
E. Rudin's paracompactness theorem; strictly weaker than paracompactness, unresolved in ZFC.) -/
def BoxRealPowerCountablyParacompact : Prop :=
  TopologyByExample.CountablyParacompactSpace TopologyByExample.BoxRealPower.Space

/-- Compact Hausdorff space of cardinality at most continuum that is not sequentially compact
[steen-seebach-2e, Compact Hausdorff frontier (size 2): cardinality-at-most-c,
~sequentially-compact; Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff topological
space of cardinality at most 𝔠 that is not sequentially compact? -/
def CompactHausdorffFrontierCardAtMostCNotSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧
      Cardinal.mk X ≤ Cardinal.continuum ∧ ¬ SeqCompactSpace X

/-- Non-separable perfectly normal compact Hausdorff space in ZFC [steen-seebach-2e, Compact
Hausdorff frontier (size 2): perfectly-normal, ~separable; Type C (Consistency)]. Does there exist
in ZFC a non-separable perfectly normal compact Hausdorff space? (Known to exist under Suslin's
hypothesis failing, e.g. from a Suslin line under ♢, and to fail under MA + ¬CH / PFA.) -/
def CompactHausdorffFrontierNotSeparablePerfectlyNormal : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧
      PerfectlyNormalSpace X ∧ ¬ TopologicalSpace.SeparableSpace X

/-- Non-separable ccc compact Hausdorff space without a copy of beta N [steen-seebach-2e, Compact
Hausdorff frontier (size 3): ~separable, countable-chain-condition, ~contains-beta-nat; Type A
(ZFC)]. Does there exist in ZFC a non-separable compact Hausdorff space satisfying the countable
chain condition that does not contain a topological copy of βℕ? -/
def CompactHausdorffFrontierNotSeparableCccNotContainsBetaNat : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧
      ¬ TopologicalSpace.SeparableSpace X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
      ¬ TopologyByExample.ContainsBetaNat X

/-- Polish space with a dispersion point failing the fixed-point property [steen-seebach-2e,
Polish spaces frontier (size 2): has-dispersion-point, ~fixed-point-property; Type A (ZFC)]. Does
there exist a Polish (completely metrizable, separable) space with a dispersion point that fails
the fixed-point property? -/
def PolishSpacesFrontierDispersionPointNotFpp : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.HasDispersionPoint X ∧
      ¬ TopologyByExample.FixedPointProperty X

/-- T₀ strongly 2-homogeneous space that is not strongly locally homogeneous [steen-seebach-2e,
Homeomorphism groups frontier (size 2): strongly-2-homogeneous, ~strongly-locally-homogeneous;
Type A (ZFC)]. Does there exist a T₀ strongly 2-homogeneous space that is not strongly locally
homogeneous? -/
def HomeomorphismGroupsFrontierStrongly2HomNotSlh : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      ¬ TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- Is the binary product of two Hausdorff countably metacompact spaces necessarily countably
metacompact? (Hausdorff follow-up to `TBE-OP-4939`) [steen-seebach-2e, Binary operator transfer
miner: product preserves countably-metacompact (Hausdorff); Type A (ZFC)]. If X and Y are
Hausdorff countably metacompact spaces, must their product X × Y be countably metacompact? -/
def TransferProductHausdorffCountablyMetacompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      T2Space X → T2Space Y →
      TopologyByExample.CountablyMetacompactSpace X →
      TopologyByExample.CountablyMetacompactSpace Y →
      TopologyByExample.CountablyMetacompactSpace (X × Y)

/-- Is the binary product of two Tychonoff countably metacompact spaces necessarily countably
metacompact? (Tychonoff follow-up to `TBE-OP-4939`) [steen-seebach-2e, Binary operator transfer
miner: product preserves countably-metacompact (Tychonoff); Type A (ZFC)]. If X and Y are
Tychonoff countably metacompact spaces, must their product X × Y be countably metacompact? -/
def TransferProductTychonoffCountablyMetacompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      T35Space X → T35Space Y →
      TopologyByExample.CountablyMetacompactSpace X →
      TopologyByExample.CountablyMetacompactSpace Y →
      TopologyByExample.CountablyMetacompactSpace (X × Y)

/-- Compact connected CW-complexes Open Row Frontier (size 2): not admits an h-space structure,
not dimension at most one [steen-seebach-2e, Compact connected CW-complexes minimal unrealised
assignment (size 2, 576 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected
compact topological space that is not admits an h-space structure, not dimension at most one? -/
def CompactConnectedCwComplexesRowMUA2x001NotHSpaceAndNotDimAtMostOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      ¬(TopologyByExample.AdmitsHSpaceStructure X)

/-- Compact connected CW-complexes Open Row Frontier (size 1): not finitely many homeomorphism
orbits [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 1,
393 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological
space that is not finitely many homeomorphism orbits? -/
def CompactConnectedCwComplexesRowMUA1x002NotFinitelyManyOrbits : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): not abelian fundamental group, not
dimension at most one [steen-seebach-2e, Compact connected CW-complexes minimal unrealised
assignment (size 2, 372 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected
compact topological space that is not abelian fundamental group, not dimension at most one? -/
def CompactConnectedCwComplexesRowMUA2x003NotAbelianFundamentalGroupAndNotDimHE0557E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianFundamentalGroupSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): aspherical, not torsion-free
homology [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 2,
264 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological
space that is aspherical, not torsion-free homology? -/
def CompactConnectedCwComplexesRowMUA2x004AsphericalAndNotTorsionFreeHomology : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AsphericalSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.TorsionFreeHomologySpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): torsion-free fundamental group, not
torsion-free homology [steen-seebach-2e, Compact connected CW-complexes minimal unrealised
assignment (size 2, 228 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected
compact topological space that is torsion-free fundamental group, not torsion-free homology? -/
def CompactConnectedCwComplexesRowMUA2x005TorsionFreeFundamentalGroupAndNotToH3894A4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.TorsionFreeFundamentalGroupSpace X ∧
      ¬(TopologyByExample.TorsionFreeHomologySpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): not aspherical, not admits an
h-space structure [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment
(size 2, 288 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact
topological space that is not aspherical, not admits an h-space structure? -/
def CompactConnectedCwComplexesRowMUA2x006NotAsphericalAndNotHSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AsphericalSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.AdmitsHSpaceStructure X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): rationally acyclic, not fixed-point
property [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 2,
167 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological
space that is rationally acyclic, not fixed-point property? -/
def CompactConnectedCwComplexesRowMUA2x007RationallyAcyclicAndNotFixedPointProperty : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.RationallyAcyclicSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 2): not rationally acyclic, fixed-point
property [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 2,
184 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological
space that is not rationally acyclic, fixed-point property? -/
def CompactConnectedCwComplexesRowMUA2x008NotRationallyAcyclicAndFixedPointProperty : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.RationallyAcyclicSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): not contractible, admits an h-space
structure, not vanishing euler characteristic [steen-seebach-2e, Compact connected CW-complexes
minimal unrealised assignment (size 3, 34 open rows); Type A (ZFC)]. Does there exist in ZFC a
cw-complex connected compact topological space that is not contractible, admits an h-space
structure, not vanishing euler characteristic? -/
def CompactConnectedCwComplexesRowMUA3x009NotContractibleAndHSpaceAndNotEulerH93CE36 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.EulerCharacteristicZeroSpace X) ∧
      TopologyByExample.AdmitsHSpaceStructure X

/-- Compact connected CW-complexes Open Row Frontier (size 3): admits an h-space structure, not
acyclic, not vanishing euler characteristic [steen-seebach-2e, Compact connected CW-complexes
minimal unrealised assignment (size 3, 33 open rows); Type A (ZFC)]. Does there exist in ZFC a
cw-complex connected compact topological space that is admits an h-space structure, not acyclic,
not vanishing euler characteristic? -/
def CompactConnectedCwComplexesRowMUA3x010HSpaceAndNotAcyclicAndNotEulerCharaH57C081 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AcyclicSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.EulerCharacteristicZeroSpace X) ∧
      TopologyByExample.AdmitsHSpaceStructure X

/-- Compact connected CW-complexes Open Row Frontier (size 2): not torsion-free fundamental group,
aspherical [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size
2, 198 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact
topological space that is not torsion-free fundamental group, aspherical? -/
def CompactConnectedCwComplexesRowMUA2x011NotTorsionFreeFundamentalGroupAndAsH6C95BB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AsphericalSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): not contractible, acyclic
[steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 2, 62 open
rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological space
that is not contractible, acyclic? -/
def CompactConnectedCwComplexesRowMUA2x012NotContractibleAndAcyclic : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AcyclicSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.CWComplexSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 2): not finite fundamental group,
fixed-point property [steen-seebach-2e, Compact connected CW-complexes minimal unrealised
assignment (size 2, 152 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected
compact topological space that is not finite fundamental group, fixed-point property? -/
def CompactConnectedCwComplexesRowMUA2x013NotFiniteFundamentalGroupAndFixedPoH8DCB8F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
      TopologyByExample.FixedPointProperty X

/-- Compact connected CW-complexes Open Row Frontier (size 3): admits an h-space structure,
homogeneous, not admits a topological group structure [steen-seebach-2e, Compact connected
CW-complexes minimal unrealised assignment (size 3, 25 open rows); Type A (ZFC)]. Does there exist
in ZFC a cw-complex connected compact topological space that is admits an h-space structure,
homogeneous, not admits a topological group structure? -/
def CompactConnectedCwComplexesRowMUA3x014HSpaceAndHomogeneousAndNotAdmitsTopH956207 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.AdmitsHSpaceStructure X ∧
      TopologyByExample.HomogeneousSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 2): trivial first homology, not
torsion-free homology [steen-seebach-2e, Compact connected CW-complexes minimal unrealised
assignment (size 2, 186 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected
compact topological space that is trivial first homology, not torsion-free homology? -/
def CompactConnectedCwComplexesRowMUA2x015TrivialFirstHomologyAndNotTorsionFrH879AE5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.TorsionFreeHomologySpace X) ∧
      TopologyByExample.TrivialFirstHomologySpace X

/-- Compact connected CW-complexes Open Row Frontier (size 3): not finite fundamental group, not
aspherical, not admits a topological group structure [steen-seebach-2e, Compact connected
CW-complexes minimal unrealised assignment (size 3, 16 open rows); Type A (ZFC)]. Does there exist
in ZFC a cw-complex connected compact topological space that is not finite fundamental group, not
aspherical, not admits a topological group structure? -/
def CompactConnectedCwComplexesRowMUA3x016NotFiniteFundamentalGroupAndNotAsphHCA4E0C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.AsphericalSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FiniteFundamentalGroupSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): rationally acyclic, not
homeomorphism fixed-point property [steen-seebach-2e, Compact connected CW-complexes minimal
unrealised assignment (size 2, 89 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex
connected compact topological space that is rationally acyclic, not homeomorphism fixed-point
property? -/
def CompactConnectedCwComplexesRowMUA2x017RationallyAcyclicAndNotHomeomorphisH3744E9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      TopologyByExample.RationallyAcyclicSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 2): simply connected, not admits an
h-space structure [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment
(size 2, 72 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact
topological space that is simply connected, not admits an h-space structure? -/
def CompactConnectedCwComplexesRowMUA2x018SimplyConnectedAndNotHSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.AdmitsHSpaceStructure X) ∧
      SimplyConnectedSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 2): vanishing euler characteristic,
fixed-point property [steen-seebach-2e, Compact connected CW-complexes minimal unrealised
assignment (size 2, 92 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected
compact topological space that is vanishing euler characteristic, fixed-point property? -/
def CompactConnectedCwComplexesRowMUA2x019EulerCharacteristicZeroAndFixedPoinH99F1BC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.EulerCharacteristicZeroSpace X ∧
      TopologyByExample.FixedPointProperty X

/-- Compact connected CW-complexes Open Row Frontier (size 3): not contractible, simply connected,
aspherical [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size
3, 10 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact
topological space that is not contractible, simply connected, aspherical? -/
def CompactConnectedCwComplexesRowMUA3x020NotContractibleAndSimplyConnectedAnH573429 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AsphericalSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.CWComplexSpace X ∧
      SimplyConnectedSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 3): abelian fundamental group, not
finite fundamental group, not admits an h-space structure [steen-seebach-2e, Compact connected
CW-complexes minimal unrealised assignment (size 3, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a cw-complex connected compact topological space that is abelian fundamental group, not
finite fundamental group, not admits an h-space structure? -/
def CompactConnectedCwComplexesRowMUA3x021AbelianFundamentalGroupAndNotFiniteH1F3BC7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AbelianFundamentalGroupSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
      ¬(TopologyByExample.AdmitsHSpaceStructure X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): not aspherical, not homogeneous,
not homeomorphism fixed-point property [steen-seebach-2e, Compact connected CW-complexes minimal
unrealised assignment (size 3, 8 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex
connected compact topological space that is not aspherical, not homogeneous, not homeomorphism
fixed-point property? -/
def CompactConnectedCwComplexesRowMUA3x022NotAsphericalAndNotHomogeneousAndNoH52F309 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AsphericalSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): not finite fundamental group,
rationally acyclic [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment
(size 2, 124 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact
topological space that is not finite fundamental group, rationally acyclic? -/
def CompactConnectedCwComplexesRowMUA2x023NotFiniteFundamentalGroupAndRationaH987B9B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
      TopologyByExample.RationallyAcyclicSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 3): abelian fundamental group, not
admits an h-space structure, not trivial first homology [steen-seebach-2e, Compact connected
CW-complexes minimal unrealised assignment (size 3, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a cw-complex connected compact topological space that is abelian fundamental group, not
admits an h-space structure, not trivial first homology? -/
def CompactConnectedCwComplexesRowMUA3x024AbelianFundamentalGroupAndNotHSpaceH4F6701 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AbelianFundamentalGroupSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.AdmitsHSpaceStructure X) ∧
      ¬(TopologyByExample.TrivialFirstHomologySpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): not rationally acyclic,
homogeneous, homeomorphism fixed-point property [steen-seebach-2e, Compact connected CW-complexes
minimal unrealised assignment (size 3, 12 open rows); Type A (ZFC)]. Does there exist in ZFC a
cw-complex connected compact topological space that is not rationally acyclic, homogeneous,
homeomorphism fixed-point property? -/
def CompactConnectedCwComplexesRowMUA3x025NotRationallyAcyclicAndHomogeneousAH0865BE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.RationallyAcyclicSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): finite fundamental group, not
homogeneous, not homeomorphism fixed-point property [steen-seebach-2e, Compact connected
CW-complexes minimal unrealised assignment (size 3, 6 open rows); Type A (ZFC)]. Does there exist
in ZFC a cw-complex connected compact topological space that is finite fundamental group, not
homogeneous, not homeomorphism fixed-point property? -/
def CompactConnectedCwComplexesRowMUA3x026FiniteFundamentalGroupAndNotHomogenHAA4273 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.FiniteFundamentalGroupSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 2): not aspherical, acyclic
[steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 2, 31 open
rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological space
that is not aspherical, acyclic? -/
def CompactConnectedCwComplexesRowMUA2x027NotAsphericalAndAcyclic : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AcyclicSpace X ∧
      ¬(TopologyByExample.AsphericalSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 2): acyclic, not fixed-point property
[steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 2, 47 open
rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological space
that is acyclic, not fixed-point property? -/
def CompactConnectedCwComplexesRowMUA2x028AcyclicAndNotFixedPointProperty : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AcyclicSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): not finite fundamental group, not
aspherical, not homogeneous [steen-seebach-2e, Compact connected CW-complexes minimal unrealised
assignment (size 3, 8 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected
compact topological space that is not finite fundamental group, not aspherical, not homogeneous?
-/
def CompactConnectedCwComplexesRowMUA3x029NotFiniteFundamentalGroupAndNotAsphHB56800 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AsphericalSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): simply connected, aspherical, not
acyclic [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 3,
10 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological
space that is simply connected, aspherical, not acyclic? -/
def CompactConnectedCwComplexesRowMUA3x030SimplyConnectedAndAsphericalAndNotAcyclic : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AcyclicSpace X) ∧
      TopologyByExample.AsphericalSpace X ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      SimplyConnectedSpace X

/-- Compact connected CW-complexes Open Row Frontier (size 2): not abelian fundamental group, not
homeomorphism fixed-point property [steen-seebach-2e, Compact connected CW-complexes minimal
unrealised assignment (size 2, 125 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex
connected compact topological space that is not abelian fundamental group, not homeomorphism
fixed-point property? -/
def CompactConnectedCwComplexesRowMUA2x031NotAbelianFundamentalGroupAndNotHomH26ACCB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianFundamentalGroupSpace X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): dimension at most one, not
homogeneous, not homeomorphism fixed-point property [steen-seebach-2e, Compact connected
CW-complexes minimal unrealised assignment (size 3, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a cw-complex connected compact topological space that is dimension at most one, not
homogeneous, not homeomorphism fixed-point property? -/
def CompactConnectedCwComplexesRowMUA3x032DimAtMostOneAndNotHomogeneousAndNotHC8CAF7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): not torsion-free fundamental group,
not admits a topological group structure, not homeomorphism fixed-point property
[steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment (size 3, 8 open
rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact topological space
that is not torsion-free fundamental group, not admits a topological group structure, not
homeomorphism fixed-point property? -/
def CompactConnectedCwComplexesRowMUA3x033NotTorsionFreeFundamentalGroupAndNoHFD997C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): contractible, not at most one
point, homogeneous [steen-seebach-2e, Compact connected CW-complexes minimal unrealised assignment
(size 3, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a cw-complex connected compact
topological space that is contractible, not at most one point, homogeneous? -/
def CompactConnectedCwComplexesRowMUA3x034ContractibleAndNotSubsingletonAndHoH052892 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(Subsingleton X)

/-- Compact connected CW-complexes Open Row Frontier (size 3): not finite fundamental group,
homogeneous, not admits a topological group structure [steen-seebach-2e, Compact connected
CW-complexes minimal unrealised assignment (size 3, 11 open rows); Type A (ZFC)]. Does there exist
in ZFC a cw-complex connected compact topological space that is not finite fundamental group,
homogeneous, not admits a topological group structure? -/
def CompactConnectedCwComplexesRowMUA3x035NotFiniteFundamentalGroupAndHomogenH8D8AF4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CWComplexSpace X ∧
      ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
      TopologyByExample.HomogeneousSpace X

/-- Compact Hausdorff spaces Open Row Frontier (size 2): not perfectly normal, hereditarily
separable [pearl-2007-open-problems-ii, Compact Hausdorff spaces minimal unrealised assignment
(size 2, 11 open rows); Type A (ZFC)]. Does there exist in ZFC a compact hausdorff topological
space that is not perfectly normal, hereditarily separable? -/
def CompactHausdorffRowMUA2x001NotPerfectlyNormalAndHereditarilySeparable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologyByExample.HereditarilySeparableSpace X ∧
      ¬(PerfectlyNormalSpace X) ∧
      T2Space X

/-- Compact Hausdorff spaces Open Row Frontier (size 3): countable chain condition, not has a
nontrivial convergent sequence, not zero-dimensional [pearl-2007-open-problems-ii, Compact
Hausdorff spaces minimal unrealised assignment (size 3, 6 open rows); Type A (ZFC)]. Does there
exist in ZFC a compact hausdorff topological space that is countable chain condition, not has a
nontrivial convergent sequence, not zero-dimensional? -/
def CompactHausdorffRowMUA3x003CountableChainConditionAndNotHasNontrivialConvH737D2F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      T2Space X ∧
      ¬(ZeroDimensionalSpace X)

/-- Compact Hausdorff spaces Open Row Frontier (size 3): not cardinality at most $\mathfrak{c}$,
separable, sequentially compact [pearl-2007-open-problems-ii, Compact Hausdorff spaces minimal
unrealised assignment (size 3, 6 open rows); Type A (ZFC)]. Does there exist in ZFC a compact
hausdorff topological space that is not cardinality at most $\mathfrak{c}$, separable,
sequentially compact? -/
def CompactHausdorffRowMUA3x004NotCardinalityAtMostCAndSeparableAndSequentialH231FE0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      CompactSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      SeqCompactSpace X ∧
      T2Space X

/-- Compact Hausdorff spaces Open Row Frontier (size 3): not metrizable, not contains a copy of
$\beta\mathbb{N}$, dyadic [pearl-2007-open-problems-ii, Compact Hausdorff spaces minimal
unrealised assignment (size 3, 6 open rows); Type A (ZFC)]. Does there exist in ZFC a compact
hausdorff topological space that is not metrizable, not contains a copy of $\beta\mathbb{N}$,
dyadic? -/
def CompactHausdorffRowMUA3x005NotMetrizableAndNotContainsBetaNatAndDyadic : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologyByExample.ContainsBetaNat X) ∧
      TopologyByExample.DyadicSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      T2Space X

/-- Compact Hausdorff spaces Open Row Frontier (size 2): perfectly normal, not hereditarily
separable [pearl-2007-open-problems-ii, Compact Hausdorff spaces minimal unrealised assignment
(size 2, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a compact hausdorff topological
space that is perfectly normal, not hereditarily separable? -/
def CompactHausdorffRowMUA2x006PerfectlyNormalAndNotHereditarilySeparable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
      PerfectlyNormalSpace X ∧
      T2Space X

/-- Compact Hausdorff spaces Open Row Frontier (size 4): hereditarily paracompact, not eberlein
compact, corson compact, connected [pearl-2007-open-problems-ii, Compact Hausdorff spaces minimal
unrealised assignment (size 4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a compact
hausdorff topological space that is hereditarily paracompact, not eberlein compact, corson
compact, connected? -/
def CompactHausdorffRowMUA4x007HereditarilyParacompactAndNotEberleinCompactAnHE82895 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CorsonCompactSpace X ∧
      ¬(TopologyByExample.EberleinCompactSpace X) ∧
      TopologyByExample.HereditarilyParacompactSpace X ∧
      T2Space X

/-- Compact Hausdorff spaces Open Row Frontier (size 3): not cardinality at most $\mathfrak{c}$,
countable chain condition, not contains a copy of $\beta\mathbb{N}$ [pearl-2007-open-problems-ii,
Compact Hausdorff spaces minimal unrealised assignment (size 3, 6 open rows); Type A (ZFC)]. Does
there exist in ZFC a compact hausdorff topological space that is not cardinality at most
$\mathfrak{c}$, countable chain condition, not contains a copy of $\beta\mathbb{N}$? -/
def CompactHausdorffRowMUA3x008NotCardinalityAtMostCAndCountableChainConditioHA74C5B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
      CompactSpace X ∧
      ¬(TopologyByExample.ContainsBetaNat X) ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      T2Space X

/-- Compact Hausdorff spaces Open Row Frontier (size 3): not first countable, sequentially
compact, dyadic [pearl-2007-open-problems-ii, Compact Hausdorff spaces minimal unrealised
assignment (size 3, 6 open rows); Type A (ZFC)]. Does there exist in ZFC a compact hausdorff
topological space that is not first countable, sequentially compact, dyadic? -/
def CompactHausdorffRowMUA3x009NotFirstCountableAndSequentiallyCompactAndDyadic : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologyByExample.DyadicSpace X ∧
      ¬(FirstCountableTopology X) ∧
      SeqCompactSpace X ∧
      T2Space X

/-- Compact Hausdorff spaces Open Row Frontier (size 4): completely normal, not eberlein compact,
corson compact, connected [pearl-2007-open-problems-ii, Compact Hausdorff spaces minimal
unrealised assignment (size 4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a compact
hausdorff topological space that is completely normal, not eberlein compact, corson compact,
connected? -/
def CompactHausdorffRowMUA4x010CompletelyNormalAndNotEberleinCompactAndCorsonH2C8EDE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CorsonCompactSpace X ∧
      ¬(TopologyByExample.EberleinCompactSpace X) ∧
      T2Space X

/-- Compact Hausdorff spaces Open Row Frontier (size 3): separable, not has a nontrivial
convergent sequence, not zero-dimensional [pearl-2007-open-problems-ii, Compact Hausdorff spaces
minimal unrealised assignment (size 3, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a
compact hausdorff topological space that is separable, not has a nontrivial convergent sequence,
not zero-dimensional? -/
def CompactHausdorffRowMUA3x011SeparableAndNotHasNontrivialConvergentSequenceHE26D13 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologyByExample.HasNontrivialConvergentSequence X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T2Space X ∧
      ¬(ZeroDimensionalSpace X)

/-- Compact Hausdorff spaces Open Row Frontier (size 3): weight at most $\mathfrak{c}$, not
countable chain condition, extremally disconnected [pearl-2007-open-problems-ii, Compact Hausdorff
spaces minimal unrealised assignment (size 3, 1 open rows); Type A (ZFC)]. Does there exist in ZFC
a compact hausdorff topological space that is weight at most $\mathfrak{c}$, not countable chain
condition, extremally disconnected? -/
def CompactHausdorffRowMUA3x012WeightAtMostCAndNotCountableChainConditionAndEH8B2163 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable)) ∧
      ExtremallyDisconnected X ∧
      T2Space X ∧
      TopologyByExample.WeightAtMostContinuum X

/-- Compact Hausdorff spaces Open Row Frontier (size 4): separable, first countable, not perfectly
normal, zero-dimensional [pearl-2007-open-problems-ii, Compact Hausdorff spaces minimal unrealised
assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a compact hausdorff
topological space that is separable, first countable, not perfectly normal, zero-dimensional? -/
def CompactHausdorffRowMUA4x013SeparableAndFirstCountableAndNotPerfectlyNormaHE3E3D4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      FirstCountableTopology X ∧
      ¬(PerfectlyNormalSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T2Space X ∧
      ZeroDimensionalSpace X

/-- Compact Hausdorff spaces Open Row Frontier (size 4): countable chain condition, first
countable, not hereditarily paracompact, zero-dimensional [pearl-2007-open-problems-ii, Compact
Hausdorff spaces minimal unrealised assignment (size 4, 1 open rows); Type A (ZFC)]. Does there
exist in ZFC a compact hausdorff topological space that is countable chain condition, first
countable, not hereditarily paracompact, zero-dimensional? -/
def CompactHausdorffRowMUA4x014CountableChainConditionAndFirstCountableAndNotH8570DF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
        ∧
      FirstCountableTopology X ∧
      ¬(TopologyByExample.HereditarilyParacompactSpace X) ∧
      T2Space X ∧
      ZeroDimensionalSpace X

/-- Connectedness under separation and covering conditions Open Row Frontier (size 4): perfectly
normal, locally connected, not locally path connected, compact [steen-seebach-2e, Connectedness
under separation and covering conditions minimal unrealised assignment (size 4, 6 open rows); Type
A (ZFC)]. Does there exist in ZFC a topological space that is perfectly normal, locally connected,
not locally path connected, compact? -/
def ConnectednessSeparationCoveringRowMUA4x001PerfectlyNormalAndLocallyConnecHD38729 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      PerfectlyNormalSpace X

/-- Connectedness under separation and covering conditions Open Row Frontier (size 4): not path
connected, biconnected, not has a dispersion point, metrizable [steen-seebach-2e, Connectedness
under separation and covering conditions minimal unrealised assignment (size 4, 2 open rows); Type
A (ZFC)]. Does there exist in ZFC a topological space that is not path connected, biconnected, not
has a dispersion point, metrizable? -/
def ConnectednessSeparationCoveringRowMUA4x002NotPathConnectedAndBiconnectedAH2C7F2A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BiconnectedSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X)

/-- Connectedness under separation and covering conditions Open Row Frontier (size 5): t₀,
perfectly normal, locally connected, not metrizable, compact [steen-seebach-2e, Connectedness
under separation and covering conditions minimal unrealised assignment (size 5, 1 open rows); Type
A (ZFC)]. Does there exist in ZFC a topological space that is t₀, perfectly normal, locally
connected, not metrizable, compact? -/
def ConnectednessSeparationCoveringRowMUA5x004T0AndPerfectlyNormalAndLocallyCH0BD0E0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      PerfectlyNormalSpace X ∧
      T0Space X

/-- Connectedness under separation and covering conditions Open Row Frontier (size 5): t₁,
perfectly normal, locally path connected, not completely metrizable, compact [steen-seebach-2e,
Connectedness under separation and covering conditions minimal unrealised assignment (size 5, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₁, perfectly
normal, locally path connected, not completely metrizable, compact? -/
def ConnectednessSeparationCoveringRowMUA5x005T1AndPerfectlyNormalAndLocallyPH1D43BF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) ∧
      LocallyPathConnectedSpace X ∧
      PerfectlyNormalSpace X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 2): not finite homeomorphism group, torsion
homeomorphism group [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 2, 2430 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not finite homeomorphism group, torsion homeomorphism group? -/
def HomeomorphismGroupsRowMUA2x001NotFiniteHomeomorphismGroupAndTorsionHomeomH011D50 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∧
      T0Space X ∧
      TopologyByExample.TorsionHomeomorphismGroup X

/-- Homeomorphism groups Open Row Frontier (size 2): not countable homeomorphism group, torsion
homeomorphism group [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 2, 1448 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not countable homeomorphism group, torsion homeomorphism group? -/
def HomeomorphismGroupsRowMUA2x002NotCountableHomeomorphismGroupAndTorsionHomHF29C61 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      T0Space X ∧
      TopologyByExample.TorsionHomeomorphismGroup X

/-- Homeomorphism groups Open Row Frontier (size 3): not finite homeomorphism group, countable
homeomorphism group, not abelian homeomorphism group [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 530 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not finite homeomorphism group, countable
homeomorphism group, not abelian homeomorphism group? -/
def HomeomorphismGroupsRowMUA3x003NotFiniteHomeomorphismGroupAndCountableHomeHF6FACD : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): countable homeomorphism group, not abelian
homeomorphism group, not torsion homeomorphism group [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 530 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is countable homeomorphism group, not abelian
homeomorphism group, not torsion homeomorphism group? -/
def HomeomorphismGroupsRowMUA3x004CountableHomeomorphismGroupAndNotAbelianHomH1D3651 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      T0Space X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X)

/-- Homeomorphism groups Open Row Frontier (size 2): torsion homeomorphism group, not compact-open
topological homeomorphism group [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 2, 1090 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is torsion homeomorphism group, not compact-open topological homeomorphism
group? -/
def HomeomorphismGroupsRowMUA2x005TorsionHomeomorphismGroupAndNotCompactOpenHHCD1428 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      T0Space X ∧
      TopologyByExample.TorsionHomeomorphismGroup X

/-- Homeomorphism groups Open Row Frontier (size 2): not countable homeomorphism group, abelian
homeomorphism group [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 2, 765 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not countable homeomorphism group, abelian homeomorphism group? -/
def HomeomorphismGroupsRowMUA2x006NotCountableHomeomorphismGroupAndAbelianHomHD788B1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not abelian homeomorphism group, not strongly
locally homogeneous, countable dense homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 415 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not abelian homeomorphism group, not strongly
locally homogeneous, countable dense homogeneous? -/
def HomeomorphismGroupsRowMUA3x007NotAbelianHomeomorphismGroupAndNotStronglyLH54D9A8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 2): not compact-open topological homeomorphism
group, not finitely many homeomorphism orbits [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 2, 576 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not compact-open topological homeomorphism group, not finitely
many homeomorphism orbits? -/
def HomeomorphismGroupsRowMUA2x008NotCompactOpenHomeoGroupAndNotFinitelyManyOrbits : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not countable homeomorphism group, not
strongly locally homogeneous, countable dense homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 279 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not countable homeomorphism group, not strongly
locally homogeneous, countable dense homogeneous? -/
def HomeomorphismGroupsRowMUA3x009NotCountableHomeomorphismGroupAndNotStronglHF9ADD9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 2): not finitely many homeomorphism orbits, open
homeomorphism orbits [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 2, 396 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not finitely many homeomorphism orbits, open homeomorphism orbits? -/
def HomeomorphismGroupsRowMUA2x010NotFinitelyManyOrbitsAndOpenOrbits : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not finite homeomorphism group, countable
homeomorphism group, compact-open topological homeomorphism group
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
472 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not finite
homeomorphism group, countable homeomorphism group, compact-open topological homeomorphism group?
-/
def HomeomorphismGroupsRowMUA3x011NotFiniteHomeomorphismGroupAndCountableHomeH478E3B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): abelian homeomorphism group, not torsion
homeomorphism group, compact-open topological homeomorphism group
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
163 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is abelian
homeomorphism group, not torsion homeomorphism group, compact-open topological homeomorphism
group? -/
def HomeomorphismGroupsRowMUA3x012AbelianHomeomorphismGroupAndNotTorsionHomeoH331AF2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      T0Space X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X)

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, not strongly 2-homogeneous,
not admits a topological group structure [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 241 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is bihomogeneous, not strongly 2-homogeneous, not admits a topological
group structure? -/
def HomeomorphismGroupsRowMUA3x013BihomogeneousAndNotStrongly2HomogeneousAndNH07069E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): open homeomorphism orbits, homeomorphism
fixed-point property, not hausdorff [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 223 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is open homeomorphism orbits, homeomorphism fixed-point property, not
hausdorff? -/
def HomeomorphismGroupsRowMUA3x014OpenOrbitsAndHomeomorphismFixedPointPropertH421487 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): strongly locally homogeneous, hausdorff, not
metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment
(size 3, 137 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is
strongly locally homogeneous, hausdorff, not metrizable? -/
def HomeomorphismGroupsRowMUA3x015StronglyLocallyHomogeneousAndT2AndNotMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not connected, not metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 175 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not compact-open topological homeomorphism group, not connected, not
metrizable? -/
def HomeomorphismGroupsRowMUA3x016NotCompactOpenHomeoGroupAndNotConnectedAndNHC278E7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not strongly locally homogeneous, t₁ [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 202 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not compact-open topological homeomorphism group, not strongly
locally homogeneous, t₁? -/
def HomeomorphismGroupsRowMUA3x017NotCompactOpenHomeoGroupAndNotStronglyLocalHC95CF8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 3): countable homeomorphism group, not
homogeneous, countable dense homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 293 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is countable homeomorphism group, not homogeneous, countable dense
homogeneous? -/
def HomeomorphismGroupsRowMUA3x018CountableHomeomorphismGroupAndNotHomogeneouHB48020 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): finite homeomorphism group, t₁, not
metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment
(size 3, 80 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is
finite homeomorphism group, t₁, not metrizable? -/
def HomeomorphismGroupsRowMUA3x019FiniteHomeomorphismGroupAndT1AndNotMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.FiniteHomeomorphismGroup X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 3): open homeomorphism orbits, not strongly
locally homogeneous, not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 247 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is open homeomorphism orbits, not strongly locally homogeneous, not
connected? -/
def HomeomorphismGroupsRowMUA3x020OpenOrbitsAndNotStronglyLocallyHomogeneousAHD322EA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): homeomorphism fixed-point property, strongly
locally homogeneous, not metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 160 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is homeomorphism fixed-point property, strongly locally homogeneous, not
metrizable? -/
def HomeomorphismGroupsRowMUA3x021HomeomorphismFixedPointPropertyAndStronglyLH7E57D6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not countable homeomorphism group, not
abelian homeomorphism group, uniquely homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 107 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not countable homeomorphism group, not abelian
homeomorphism group, uniquely homogeneous? -/
def HomeomorphismGroupsRowMUA3x022NotCountableHomeomorphismGroupAndNotAbelianHD1A568 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      T0Space X ∧
      TopologyByExample.UniquelyHomogeneousSpace X

/-- Homeomorphism groups Open Row Frontier (size 3): countable homeomorphism group, t₁, not
metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment
(size 3, 286 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is
countable homeomorphism group, t₁, not metrizable? -/
def HomeomorphismGroupsRowMUA3x023CountableHomeomorphismGroupAndT1AndNotMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not countable homeomorphism group, not
torsion homeomorphism group, uniquely homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 107 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not countable homeomorphism group, not torsion
homeomorphism group, uniquely homogeneous? -/
def HomeomorphismGroupsRowMUA3x024NotCountableHomeomorphismGroupAndNotTorsionHDF11B9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      T0Space X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X) ∧
      TopologyByExample.UniquelyHomogeneousSpace X

/-- Homeomorphism groups Open Row Frontier (size 3): abelian homeomorphism group, not uniquely
homogeneous, countable dense homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 132 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is abelian homeomorphism group, not uniquely homogeneous, countable dense
homogeneous? -/
def HomeomorphismGroupsRowMUA3x025AbelianHomeomorphismGroupAndNotUniquelyHomoH115A0F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      T0Space X ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X)

/-- Homeomorphism groups Open Row Frontier (size 3): not countable homeomorphism group, strongly
2-homogeneous, not strongly locally homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 71 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not countable homeomorphism group, strongly 2-homogeneous, not
strongly locally homogeneous? -/
def HomeomorphismGroupsRowMUA3x026NotCountableHomeomorphismGroupAndStrongly2HHF4216B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 2): not finitely many homeomorphism orbits,
strongly locally homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 2, 132 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not finitely many homeomorphism orbits, strongly locally homogeneous? -/
def HomeomorphismGroupsRowMUA2x027NotFinitelyManyOrbitsAndStronglyLocallyHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, not admits a topological group
structure, not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 166 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is bihomogeneous, not admits a topological group structure, not connected?
-/
def HomeomorphismGroupsRowMUA3x028BihomogeneousAndNotAdmitsTopologicalGroupStH93F7CA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(PreconnectedSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not homogeneous, open homeomorphism orbits,
not countable dense homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 144 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not homogeneous, open homeomorphism orbits, not countable dense
homogeneous? -/
def HomeomorphismGroupsRowMUA3x029NotHomogeneousAndOpenOrbitsAndNotCountableDH142ED2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): homogeneous, not bihomogeneous, metrizable
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
50 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is homogeneous,
not bihomogeneous, metrizable? -/
def HomeomorphismGroupsRowMUA3x030HomogeneousAndNotBihomogeneousAndMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, not strongly 2-homogeneous,
not metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 208 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is bihomogeneous, not strongly 2-homogeneous, not metrizable? -/
def HomeomorphismGroupsRowMUA3x031BihomogeneousAndNotStrongly2HomogeneousAndNH048B5E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): strongly 2-homogeneous, hausdorff, not
metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment
(size 3, 65 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is
strongly 2-homogeneous, hausdorff, not metrizable? -/
def HomeomorphismGroupsRowMUA3x032Strongly2HomogeneousAndT2AndNotMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not strongly 2-homogeneous, countable dense homogeneous
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
177 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not
compact-open topological homeomorphism group, not strongly 2-homogeneous, countable dense
homogeneous? -/
def HomeomorphismGroupsRowMUA3x033NotCompactOpenHomeoGroupAndNotStrongly2HomoH5815B7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not finitely many homeomorphism orbits, not
homeomorphism fixed-point property, not metrizable [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 98 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not finitely many homeomorphism orbits, not
homeomorphism fixed-point property, not metrizable? -/
def HomeomorphismGroupsRowMUA3x034NotFinitelyManyOrbitsAndNotHomeomorphismFixHE148E5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not countable homeomorphism group, not
strongly locally homogeneous, t₁, not metrizable [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 4, 20 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not countable homeomorphism group, not strongly
locally homogeneous, t₁, not metrizable? -/
def HomeomorphismGroupsRowMUA4x035NotCountableHomeomorphismGroupAndNotStronglH3810D5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 3): compact-open topological homeomorphism group,
countable dense homogeneous, not hausdorff [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 220 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is compact-open topological homeomorphism group, countable dense
homogeneous, not hausdorff? -/
def HomeomorphismGroupsRowMUA3x036CompactOpenHomeoGroupAndCountableDenseHomogH7ABCA2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, homeomorphism fixed-point
property, not countable dense homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 118 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is bihomogeneous, homeomorphism fixed-point property, not
countable dense homogeneous? -/
def HomeomorphismGroupsRowMUA3x037BihomogeneousAndHomeomorphismFixedPointPropHFAFAC7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not finitely many homeomorphism orbits, not
hausdorff, not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 68 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not finitely many homeomorphism orbits, not hausdorff, not connected? -/
def HomeomorphismGroupsRowMUA3x038NotFinitelyManyOrbitsAndNotT2AndNotConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 4): not countable homeomorphism group, not
homeomorphism fixed-point property, not strongly locally homogeneous, not metrizable
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4,
18 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not countable
homeomorphism group, not homeomorphism fixed-point property, not strongly locally homogeneous, not
metrizable? -/
def HomeomorphismGroupsRowMUA4x039NotCountableHomeomorphismGroupAndNotHomeomoHEE0411 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): open homeomorphism orbits, not t₁, compact
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
80 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is open
homeomorphism orbits, not t₁, compact? -/
def HomeomorphismGroupsRowMUA3x040OpenOrbitsAndNotT1AndCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): not finitely many homeomorphism orbits, not
homeomorphism fixed-point property, connected [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 65 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not finitely many homeomorphism orbits, not homeomorphism
fixed-point property, connected? -/
def HomeomorphismGroupsRowMUA3x041NotFinitelyManyOrbitsAndNotHomeomorphismFixHF6291A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not homeomorphism fixed-point property, compact [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 73 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not compact-open topological homeomorphism
group, not homeomorphism fixed-point property, compact? -/
def HomeomorphismGroupsRowMUA3x042NotCompactOpenHomeoGroupAndNotHomeomorphismHB3F264 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, homeomorphism fixed-point property, t₁ [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 186 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not compact-open topological homeomorphism group, homeomorphism
fixed-point property, t₁? -/
def HomeomorphismGroupsRowMUA3x043NotCompactOpenHomeoGroupAndHomeomorphismFixHAC9257 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 3): rigid, not bihomogeneous, countable dense
homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 14 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is rigid, not bihomogeneous, countable dense homogeneous? -/
def HomeomorphismGroupsRowMUA3x044RigidAndNotBihomogeneousAndCountableDenseHoHF05ED2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.RigidSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not open homeomorphism orbits, not homeomorphism fixed-point property
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
72 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not
compact-open topological homeomorphism group, not open homeomorphism orbits, not homeomorphism
fixed-point property? -/
def HomeomorphismGroupsRowMUA3x045NotCompactOpenHomeoGroupAndNotOpenOrbitsAndHC30900 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): homeomorphism fixed-point property, t₁, not
hausdorff [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment
(size 3, 213 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is
homeomorphism fixed-point property, t₁, not hausdorff? -/
def HomeomorphismGroupsRowMUA3x046HomeomorphismFixedPointPropertyAndT1AndNotT2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T0Space X ∧
      T1Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 4): not countable homeomorphism group,
compact-open topological homeomorphism group, not connected, not metrizable
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4,
14 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not countable
homeomorphism group, compact-open topological homeomorphism group, not connected, not metrizable?
-/
def HomeomorphismGroupsRowMUA4x047NotCountableHomeomorphismGroupAndCompactOpeH268821 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): compact-open topological homeomorphism group,
strongly locally homogeneous, not countable dense homogeneous, hausdorff
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4, 9
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is compact-open
topological homeomorphism group, strongly locally homogeneous, not countable dense homogeneous,
hausdorff? -/
def HomeomorphismGroupsRowMUA4x048CompactOpenHomeoGroupAndStronglyLocallyHomoH1F7774 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 3): abelian homeomorphism group, not t₁, not
connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment
(size 3, 33 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is
abelian homeomorphism group, not t₁, not connected? -/
def HomeomorphismGroupsRowMUA3x049AbelianHomeomorphismGroupAndNotT1AndNotConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(PreconnectedSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): homogeneous, not strongly locally
homogeneous, not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 137 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is homogeneous, not strongly locally homogeneous, not connected? -/
def HomeomorphismGroupsRowMUA3x050HomogeneousAndNotStronglyLocallyHomogeneousH837679 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): compact-open topological homeomorphism group,
strongly locally homogeneous, not countable dense homogeneous, metrizable
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4, 9
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is compact-open
topological homeomorphism group, strongly locally homogeneous, not countable dense homogeneous,
metrizable? -/
def HomeomorphismGroupsRowMUA4x051CompactOpenHomeoGroupAndStronglyLocallyHomoHC5FB9C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): compact-open topological homeomorphism group,
strongly locally homogeneous, not t₁ [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 40 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is compact-open topological homeomorphism group, strongly locally
homogeneous, not t₁? -/
def HomeomorphismGroupsRowMUA3x052CompactOpenHomeoGroupAndStronglyLocallyHomoH0D1E82 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): homeomorphism fixed-point property, strongly
locally homogeneous, not countable dense homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 123 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is homeomorphism fixed-point property, strongly
locally homogeneous, not countable dense homogeneous? -/
def HomeomorphismGroupsRowMUA3x053HomeomorphismFixedPointPropertyAndStronglyLH10B532 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not rigid, not finitely many homeomorphism
orbits, t₁, connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 4, 7 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not rigid, not finitely many homeomorphism orbits, t₁, connected? -/
def HomeomorphismGroupsRowMUA4x054NotRigidAndNotFinitelyManyOrbitsAndT1AndConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, not strongly locally
homogeneous, not compact [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 152 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is bihomogeneous, not strongly locally homogeneous, not compact? -/
def HomeomorphismGroupsRowMUA3x055BihomogeneousAndNotStronglyLocallyHomogeneoH09EA65 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): open homeomorphism orbits, homeomorphism
fixed-point property, not strongly locally homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 212 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is open homeomorphism orbits, homeomorphism
fixed-point property, not strongly locally homogeneous? -/
def HomeomorphismGroupsRowMUA3x056OpenOrbitsAndHomeomorphismFixedPointPropertHD3CEB2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not homogeneous, open homeomorphism orbits,
not metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 224 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not homogeneous, open homeomorphism orbits, not metrizable? -/
def HomeomorphismGroupsRowMUA3x057NotHomogeneousAndOpenOrbitsAndNotMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not rigid, not finitely many homeomorphism
orbits, hausdorff, connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 4, 6 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not rigid, not finitely many homeomorphism orbits, hausdorff, connected?
-/
def HomeomorphismGroupsRowMUA4x058NotRigidAndNotFinitelyManyOrbitsAndT2AndConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not abelian homeomorphism group, not
bihomogeneous, t₁, not hausdorff [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 4, 11 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not abelian homeomorphism group, not bihomogeneous, t₁, not hausdorff?
-/
def HomeomorphismGroupsRowMUA4x059NotAbelianHomeomorphismGroupAndNotBihomogenHBE116B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      T0Space X ∧
      T1Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): finite homeomorphism group, not homogeneous,
countable dense homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 70 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is finite homeomorphism group, not homogeneous, countable dense
homogeneous? -/
def HomeomorphismGroupsRowMUA3x060FiniteHomeomorphismGroupAndNotHomogeneousAnH205E21 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.FiniteHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, bihomogeneous, not strongly 2-homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 140 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not compact-open topological homeomorphism
group, bihomogeneous, not strongly 2-homogeneous? -/
def HomeomorphismGroupsRowMUA3x061NotCompactOpenHomeoGroupAndBihomogeneousAndHBB2BE5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): strongly 2-homogeneous, not admits a
topological group structure, not connected [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 34 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is strongly 2-homogeneous, not admits a topological group
structure, not connected? -/
def HomeomorphismGroupsRowMUA3x062Strongly2HomogeneousAndNotAdmitsTopologicalH64B678 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): bihomogeneous, not countable dense
homogeneous, not compact, connected [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 4, 7 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is bihomogeneous, not countable dense homogeneous, not compact, connected?
-/
def HomeomorphismGroupsRowMUA4x063BihomogeneousAndNotCountableDenseHomogeneouH29D96E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): compact-open topological homeomorphism group,
not strongly 2-homogeneous, strongly locally homogeneous, connected
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4, 6
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is compact-open
topological homeomorphism group, not strongly 2-homogeneous, strongly locally homogeneous,
connected? -/
def HomeomorphismGroupsRowMUA4x064CompactOpenHomeoGroupAndNotStrongly2HomogenHE19E47 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CompactOpenHomeoGroup X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not compact-open topological homeomorphism
group, strongly 2-homogeneous, hausdorff, connected [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not compact-open topological homeomorphism
group, strongly 2-homogeneous, hausdorff, connected? -/
def HomeomorphismGroupsRowMUA4x065NotCompactOpenHomeoGroupAndStrongly2HomogenH9C1694 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      PreconnectedSpace X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not abelian homeomorphism group, compact-open
topological homeomorphism group, not homeomorphism fixed-point property, not t₁
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4, 6
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not abelian
homeomorphism group, compact-open topological homeomorphism group, not homeomorphism fixed-point
property, not t₁? -/
def HomeomorphismGroupsRowMUA4x066NotAbelianHomeomorphismGroupAndCompactOpenHH857A1E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not hausdorff, not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 134 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not compact-open topological homeomorphism group, not hausdorff, not
connected? -/
def HomeomorphismGroupsRowMUA3x067NotCompactOpenHomeoGroupAndNotT2AndNotConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(PreconnectedSpace X) ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): not finitely many homeomorphism orbits, not
t₁, not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 34 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not finitely many homeomorphism orbits, not t₁, not connected? -/
def HomeomorphismGroupsRowMUA3x068NotFinitelyManyOrbitsAndNotT1AndNotConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Homeomorphism groups Open Row Frontier (size 4): not countable homeomorphism group, not
finitely many homeomorphism orbits, hausdorff, compact [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 4, 5 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not countable homeomorphism group, not finitely
many homeomorphism orbits, hausdorff, compact? -/
def HomeomorphismGroupsRowMUA4x069NotCountableHomeomorphismGroupAndNotFinitelH8EA109 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not countable homeomorphism group, strongly
2-homogeneous, homeomorphism fixed-point property [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 60 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not countable homeomorphism group, strongly
2-homogeneous, homeomorphism fixed-point property? -/
def HomeomorphismGroupsRowMUA3x070NotCountableHomeomorphismGroupAndStrongly2HH2D3268 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableHomeomorphismGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): homeomorphism fixed-point property, not
connected, finite [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is homeomorphism fixed-point property, not connected, finite? -/
def HomeomorphismGroupsRowMUA3x071HomeomorphismFixedPointPropertyAndNotConnecH83A94F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      Finite X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, not strongly locally
homogeneous, not admits a topological group structure [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 188 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is bihomogeneous, not strongly locally homogeneous,
not admits a topological group structure? -/
def HomeomorphismGroupsRowMUA3x072BihomogeneousAndNotStronglyLocallyHomogeneoHF8B5A3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not strongly 2-homogeneous, strongly locally
homogeneous, t₁, connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 4, 5 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not strongly 2-homogeneous, strongly locally homogeneous, t₁, connected?
-/
def HomeomorphismGroupsRowMUA4x073NotStrongly2HomogeneousAndStronglyLocallyHoH4CA8ED : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not bihomogeneous, countable dense homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 145 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not compact-open topological homeomorphism
group, not bihomogeneous, countable dense homogeneous? -/
def HomeomorphismGroupsRowMUA3x074NotCompactOpenHomeoGroupAndNotBihomogeneousH1879BD : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, open homeomorphism orbits, compact [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 97 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not compact-open topological homeomorphism group, open
homeomorphism orbits, compact? -/
def HomeomorphismGroupsRowMUA3x075NotCompactOpenHomeoGroupAndOpenOrbitsAndCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not homogeneous, strongly locally
homogeneous, not countable dense homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 56 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not homogeneous, strongly locally homogeneous, not countable
dense homogeneous? -/
def HomeomorphismGroupsRowMUA3x076NotHomogeneousAndStronglyLocallyHomogeneousH0967E9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): finite homeomorphism group, not homogeneous,
open homeomorphism orbits [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 6 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is finite homeomorphism group, not homogeneous, open homeomorphism orbits?
-/
def HomeomorphismGroupsRowMUA3x077FiniteHomeomorphismGroupAndNotHomogeneousAnHC090CA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.FiniteHomeomorphismGroup X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.OpenOrbitsSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): torsion homeomorphism group, not
bihomogeneous, strongly locally homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 2 open rows); Type A (ZFC)]. Does there exist in ZFC
a t₀ topological space that is torsion homeomorphism group, not bihomogeneous, strongly locally
homogeneous? -/
def HomeomorphismGroupsRowMUA3x078TorsionHomeomorphismGroupAndNotBihomogeneouHEC3690 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
      T0Space X ∧
      TopologyByExample.TorsionHomeomorphismGroup X

/-- Homeomorphism groups Open Row Frontier (size 4): bihomogeneous, not admits a topological group
structure, not compact, metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is bihomogeneous, not admits a topological group structure, not compact,
metrizable? -/
def HomeomorphismGroupsRowMUA4x079BihomogeneousAndNotAdmitsTopologicalGroupStH92BAF0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): finitely many homeomorphism orbits, not open
homeomorphism orbits, not homeomorphism fixed-point property, not connected
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4, 2
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is finitely many
homeomorphism orbits, not open homeomorphism orbits, not homeomorphism fixed-point property, not
connected? -/
def HomeomorphismGroupsRowMUA4x080FinitelyManyOrbitsAndNotOpenOrbitsAndNotHomH33B117 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 5): not rigid, finite homeomorphism group,
homeomorphism fixed-point property, t₁, not compact [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 5, 2 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not rigid, finite homeomorphism group,
homeomorphism fixed-point property, t₁, not compact? -/
def HomeomorphismGroupsRowMUA5x081NotRigidAndFiniteHomeomorphismGroupAndHomeoH5EA7D9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologyByExample.FiniteHomeomorphismGroup X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not abelian homeomorphism group, homogeneous,
not bihomogeneous, not strongly locally homogeneous [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 4, 6 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not abelian homeomorphism group, homogeneous,
not bihomogeneous, not strongly locally homogeneous? -/
def HomeomorphismGroupsRowMUA4x082NotAbelianHomeomorphismGroupAndHomogeneousAHF9BA82 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not abelian homeomorphism group, not open
homeomorphism orbits, hausdorff, not metrizable [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 4, 12 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not abelian homeomorphism group, not open homeomorphism orbits,
hausdorff, not metrizable? -/
def HomeomorphismGroupsRowMUA4x083NotAbelianHomeomorphismGroupAndNotOpenOrbitHD222CE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not abelian homeomorphism group, not open
homeomorphism orbits, not t₁, not connected [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC
a t₀ topological space that is not abelian homeomorphism group, not open homeomorphism orbits, not
t₁, not connected? -/
def HomeomorphismGroupsRowMUA4x084NotAbelianHomeomorphismGroupAndNotOpenOrbitHBC8751 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): homogeneous, homeomorphism fixed-point
property, not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 136 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is homogeneous, homeomorphism fixed-point property, not connected? -/
def HomeomorphismGroupsRowMUA3x085HomogeneousAndHomeomorphismFixedPointProperHF3C4D3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, homeomorphism fixed-point
property, not compact [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 124 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is bihomogeneous, homeomorphism fixed-point property, not compact? -/
def HomeomorphismGroupsRowMUA3x086BihomogeneousAndHomeomorphismFixedPointPropH322326 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): compact-open topological homeomorphism group,
strongly 2-homogeneous, not admits a topological group structure, not compact
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4, 3
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is compact-open
topological homeomorphism group, strongly 2-homogeneous, not admits a topological group structure,
not compact? -/
def HomeomorphismGroupsRowMUA4x087CompactOpenHomeoGroupAndStrongly2HomogeneouHAB93C1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(CompactSpace X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, hausdorff, not metrizable [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 85 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not compact-open topological homeomorphism group, hausdorff, not
metrizable? -/
def HomeomorphismGroupsRowMUA3x088NotCompactOpenHomeoGroupAndT2AndNotMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not finite homeomorphism group, not finitely
many homeomorphism orbits, t₁, compact [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not finite homeomorphism group, not finitely many homeomorphism orbits,
t₁, compact? -/
def HomeomorphismGroupsRowMUA4x089NotFiniteHomeomorphismGroupAndNotFinitelyMaH77A1A0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∧
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not abelian homeomorphism group, not open
homeomorphism orbits, not homeomorphism fixed-point property, not hausdorff
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4,
10 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not abelian
homeomorphism group, not open homeomorphism orbits, not homeomorphism fixed-point property, not
hausdorff? -/
def HomeomorphismGroupsRowMUA4x090NotAbelianHomeomorphismGroupAndNotOpenOrbitH537D2E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.OpenOrbitsSpace X) ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 5): not rigid, torsion homeomorphism group,
homeomorphism fixed-point property, hausdorff, not compact [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 5, 2 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not rigid, torsion homeomorphism group,
homeomorphism fixed-point property, hausdorff, not compact? -/
def HomeomorphismGroupsRowMUA5x091NotRigidAndTorsionHomeomorphismGroupAndHomeH112FE7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      T0Space X ∧
      T2Space X ∧
      TopologyByExample.TorsionHomeomorphismGroup X

/-- Homeomorphism groups Open Row Frontier (size 3): homogeneous, homeomorphism fixed-point
property, not strongly locally homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 130 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is homogeneous, homeomorphism fixed-point property, not strongly
locally homogeneous? -/
def HomeomorphismGroupsRowMUA3x092HomogeneousAndHomeomorphismFixedPointProperH24AD42 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not compact-open topological homeomorphism
group, not strongly 2-homogeneous, admits a topological group structure
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
14 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not
compact-open topological homeomorphism group, not strongly 2-homogeneous, admits a topological
group structure? -/
def HomeomorphismGroupsRowMUA3x093NotCompactOpenHomeoGroupAndNotStrongly2HomoH86B25A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not finitely many homeomorphism orbits, t₁,
not hausdorff [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 68 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is not finitely many homeomorphism orbits, t₁, not hausdorff? -/
def HomeomorphismGroupsRowMUA3x094NotFinitelyManyOrbitsAndT1AndNotT2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.FinitelyManyOrbitsSpace X) ∧
      T0Space X ∧
      T1Space X ∧
      ¬(T2Space X)

/-- Homeomorphism groups Open Row Frontier (size 4): finitely many homeomorphism orbits, not
homeomorphism fixed-point property, not strongly locally homogeneous, not connected
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 4, 2
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is finitely many
homeomorphism orbits, not homeomorphism fixed-point property, not strongly locally homogeneous,
not connected? -/
def HomeomorphismGroupsRowMUA4x095FinitelyManyOrbitsAndNotHomeomorphismFixedPHA08CB4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.FinitelyManyOrbitsSpace X ∧
      ¬(TopologyByExample.HomeomorphismFixedPointProperty X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not finite homeomorphism group, countable
homeomorphism group, hausdorff [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal
unrealised assignment (size 3, 190 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not finite homeomorphism group, countable homeomorphism group,
hausdorff? -/
def HomeomorphismGroupsRowMUA3x096NotFiniteHomeomorphismGroupAndCountableHomeH6EBDB2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CountableHomeomorphismGroup X ∧
      ¬(TopologyByExample.FiniteHomeomorphismGroup X) ∧
      T0Space X ∧
      T2Space X

/-- Homeomorphism groups Open Row Frontier (size 5): compact-open topological homeomorphism group,
strongly 2-homogeneous, not compact, not connected, not discrete
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 5, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is compact-open
topological homeomorphism group, strongly 2-homogeneous, not compact, not connected, not discrete?
-/
def HomeomorphismGroupsRowMUA5x097CompactOpenHomeoGroupAndStrongly2HomogeneouH895F9F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologyByExample.CompactOpenHomeoGroup X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(DiscreteTopology X) ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not compact-open topological homeomorphism
group, strongly 2-homogeneous, not countable dense homogeneous, not admits a topological group
structure [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment
(size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not
compact-open topological homeomorphism group, strongly 2-homogeneous, not countable dense
homogeneous, not admits a topological group structure? -/
def HomeomorphismGroupsRowMUA4x098NotCompactOpenHomeoGroupAndStrongly2HomogenH9D875C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not abelian homeomorphism group, admits a
topological group structure, not metrizable [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 62 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not abelian homeomorphism group, admits a topological group
structure, not metrizable? -/
def HomeomorphismGroupsRowMUA3x099NotAbelianHomeomorphismGroupAndAdmitsTopoloHF94D1C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 4): not compact-open topological homeomorphism
group, not uniquely homogeneous, connected, metrizable [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not compact-open topological homeomorphism
group, not uniquely homogeneous, connected, metrizable? -/
def HomeomorphismGroupsRowMUA4x100NotCompactOpenHomeoGroupAndNotUniquelyHomogH848AE1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CompactOpenHomeoGroup X) ∧
      PreconnectedSpace X ∧
      TopologicalSpace.MetrizableSpace X ∧
      T0Space X ∧
      ¬(TopologyByExample.UniquelyHomogeneousSpace X)

/-- Homeomorphism groups Open Row Frontier (size 3): homogeneous, not t₁, compact
[van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised assignment (size 3,
57 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is homogeneous,
not t₁, compact? -/
def HomeomorphismGroupsRowMUA3x101HomogeneousAndNotT1AndCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Homeomorphism groups Open Row Frontier (size 3): not strongly locally homogeneous, admits a
topological group structure, not compact [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 19 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not strongly locally homogeneous, admits a topological group structure,
not compact? -/
def HomeomorphismGroupsRowMUA3x102NotStronglyLocallyHomogeneousAndAdmitsTopolH333EA5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      ¬(CompactSpace X) ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): bihomogeneous, not strongly 2-homogeneous,
homeomorphism fixed-point property [van-mill-2001-infinite-dimensional, Homeomorphism groups
minimal unrealised assignment (size 3, 108 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is bihomogeneous, not strongly 2-homogeneous, homeomorphism fixed-point
property? -/
def HomeomorphismGroupsRowMUA3x103BihomogeneousAndNotStrongly2HomogeneousAndHH5DE226 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      ¬(TopologyByExample.StronglyTwoHomogeneousSpace X) ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): not torsion homeomorphism group, strongly
2-homogeneous, not strongly locally homogeneous [van-mill-2001-infinite-dimensional, Homeomorphism
groups minimal unrealised assignment (size 3, 86 open rows); Type A (ZFC)]. Does there exist in
ZFC a t₀ topological space that is not torsion homeomorphism group, strongly 2-homogeneous, not
strongly locally homogeneous? -/
def HomeomorphismGroupsRowMUA3x104NotTorsionHomeomorphismGroupAndStrongly2HomH4DBD1B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      ¬(TopologyByExample.StronglyLocallyHomogeneousSpace X) ∧
      T0Space X ∧
      ¬(TopologyByExample.TorsionHomeomorphismGroup X)

/-- Homeomorphism groups Open Row Frontier (size 3): not abelian homeomorphism group, strongly
2-homogeneous, homeomorphism fixed-point property [van-mill-2001-infinite-dimensional,
Homeomorphism groups minimal unrealised assignment (size 3, 80 open rows); Type A (ZFC)]. Does
there exist in ZFC a t₀ topological space that is not abelian homeomorphism group, strongly
2-homogeneous, homeomorphism fixed-point property? -/
def HomeomorphismGroupsRowMUA3x105NotAbelianHomeomorphismGroupAndStrongly2HomHE677D2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AbelianHomeomorphismGroup X) ∧
      TopologyByExample.HomeomorphismFixedPointProperty X ∧
      TopologyByExample.StronglyTwoHomogeneousSpace X ∧
      T0Space X

/-- Homeomorphism groups Open Row Frontier (size 3): abelian homeomorphism group, not hausdorff,
not connected [van-mill-2001-infinite-dimensional, Homeomorphism groups minimal unrealised
assignment (size 3, 58 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀ topological space
that is abelian homeomorphism group, not hausdorff, not connected? -/
def HomeomorphismGroupsRowMUA3x106AbelianHomeomorphismGroupAndNotT2AndNotConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AbelianHomeomorphismGroup X ∧
      ¬(PreconnectedSpace X) ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not $C$-space,
core-compact, not has a basis of compact open sets, countable
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
unrealised assignment (size 4, 112 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not $C$-space, core-compact, not has a basis of compact open sets,
countable? -/
def NonHausdorffDomainTheoryRowMUA4x001NotCSpaceAndCoreCompactAndNotCompactOpHB310F8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CSpace X) ∧
      ¬(PrespectralSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      Countable X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not $C$-space, locally
compact, not has a basis of compact open sets, countable
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
unrealised assignment (size 4, 112 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not $C$-space, locally compact, not has a basis of compact open sets,
countable? -/
def NonHausdorffDomainTheoryRowMUA4x002NotCSpaceAndLocallyCompactAndNotCompacHA6B520 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CSpace X) ∧
      ¬(PrespectralSpace X) ∧
      Countable X ∧
      LocallyCompactSpace X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): $d$-space, core-compact,
not locally compact, not countable [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff
topology and domain theory minimal unrealised assignment (size 4, 72 open rows); Type A (ZFC)].
Does there exist in ZFC a t₀ topological space that is $d$-space, core-compact, not locally
compact, not countable? -/
def NonHausdorffDomainTheoryRowMUA4x003DSpaceAndCoreCompactAndNotLocallyCompaHA10CBC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      ¬(Countable X) ∧
      TopologyByExample.DSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): $d$-space, not
well-filtered, scott topology, core-compact [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 88 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is $d$-space, not
well-filtered, scott topology, core-compact? -/
def NonHausdorffDomainTheoryRowMUA4x004DSpaceAndNotWellFilteredAndScottAndCorH1F63BF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      TopologyByExample.DSpace X ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): $d$-space, not sober,
scott topology, locally compact [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff
topology and domain theory minimal unrealised assignment (size 4, 88 open rows); Type A (ZFC)].
Does there exist in ZFC a t₀ topological space that is $d$-space, not sober, scott topology,
locally compact? -/
def NonHausdorffDomainTheoryRowMUA4x005DSpaceAndNotSoberAndScottAndLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.DSpace X ∧
      LocallyCompactSpace X ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): $T_D$, core-compact, not
locally compact, not countable [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff
topology and domain theory minimal unrealised assignment (size 4, 72 open rows); Type A (ZFC)].
Does there exist in ZFC a t₀ topological space that is $T_D$, core-compact, not locally compact,
not countable? -/
def NonHausdorffDomainTheoryRowMUA4x006TDAndCoreCompactAndNotLocallyCompactAnH3333A7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      ¬(Countable X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.TDSpace X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not well-filtered, scott
topology, not core-compact, first countable [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 48 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is not well-filtered, scott
topology, not core-compact, first countable? -/
def NonHausdorffDomainTheoryRowMUA4x007NotWellFilteredAndScottAndNotCoreCompaHECCBE8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      FirstCountableTopology X ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): scott topology, not
locally compact, not countable, first countable [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 48 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is scott topology, not locally
compact, not countable, first countable? -/
def NonHausdorffDomainTheoryRowMUA4x008ScottAndNotLocallyCompactAndNotCountabHDB031C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(Countable X) ∧
      FirstCountableTopology X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): t₁, not well-filtered,
first countable, baire [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and
domain theory minimal unrealised assignment (size 4, 44 open rows); Type A (ZFC)]. Does there
exist in ZFC a t₀ topological space that is t₁, not well-filtered, first countable, baire? -/
def NonHausdorffDomainTheoryRowMUA4x009T1AndNotWellFilteredAndFirstCountableAndBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      BaireSpace X ∧
      FirstCountableTopology X ∧
      T0Space X ∧
      T1Space X ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): well-filtered, scott
topology, not core-compact, not countable [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 32 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is well-filtered, scott
topology, not core-compact, not countable? -/
def NonHausdorffDomainTheoryRowMUA4x010WellFilteredAndScottAndNotCoreCompactAHAA8FCF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      ¬(Countable X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): scott topology, not has a
basis of compact open sets, countable, first countable
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
unrealised assignment (size 4, 47 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is scott topology, not has a basis of compact open sets, countable, first
countable? -/
def NonHausdorffDomainTheoryRowMUA4x012ScottAndNotCompactOpenBasisAndCountablHEE2630 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PrespectralSpace X) ∧
      Countable X ∧
      FirstCountableTopology X ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): well-filtered, scott
topology, not core-compact, countable [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 24 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is well-filtered, scott
topology, not core-compact, countable? -/
def NonHausdorffDomainTheoryRowMUA4x013WellFilteredAndScottAndNotCoreCompactAH99D4CB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      Countable X ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not $T_D$, $d$-space,
core-compact, not locally compact [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff
topology and domain theory minimal unrealised assignment (size 4, 24 open rows); Type A (ZFC)].
Does there exist in ZFC a t₀ topological space that is not $T_D$, $d$-space, core-compact, not
locally compact? -/
def NonHausdorffDomainTheoryRowMUA4x014NotTDAndDSpaceAndCoreCompactAndNotLocaHF31EFB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      TopologyByExample.DSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      ¬(TopologyByExample.TDSpace X) ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): $T_D$, not t₁,
core-compact, not locally compact [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff
topology and domain theory minimal unrealised assignment (size 4, 48 open rows); Type A (ZFC)].
Does there exist in ZFC a t₀ topological space that is $T_D$, not t₁, core-compact, not locally
compact? -/
def NonHausdorffDomainTheoryRowMUA4x015TDAndNotT1AndCoreCompactAndNotLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.TDSpace X ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): t₁, not core-compact,
compact, first countable [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology
and domain theory minimal unrealised assignment (size 4, 24 open rows); Type A (ZFC)]. Does there
exist in ZFC a t₀ topological space that is t₁, not core-compact, compact, first countable? -/
def NonHausdorffDomainTheoryRowMUA4x016T1AndNotCoreCompactAndCompactAndFirstCH27F3F3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologyByExample.CoreCompactSpace X) ∧
      FirstCountableTopology X ∧
      T0Space X ∧
      T1Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): t₁, compact, not locally
compact, first countable [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology
and domain theory minimal unrealised assignment (size 4, 32 open rows); Type A (ZFC)]. Does there
exist in ZFC a t₀ topological space that is t₁, compact, not locally compact, first countable? -/
def NonHausdorffDomainTheoryRowMUA4x017T1AndCompactAndNotLocallyCompactAndFirHDAE1EB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      FirstCountableTopology X ∧
      ¬(LocallyCompactSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): well-filtered, scott
topology, not locally compact, coherent [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 28 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is well-filtered, scott
topology, not locally compact, coherent? -/
def NonHausdorffDomainTheoryRowMUA4x018WellFilteredAndScottAndNotLocallyCompaH8EBF62 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoherentSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): well-filtered, scott
topology, not locally compact, not coherent [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 28 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is well-filtered, scott
topology, not locally compact, not coherent? -/
def NonHausdorffDomainTheoryRowMUA4x019WellFilteredAndScottAndNotLocallyCompaH5762F4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.CoherentSpace X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): t₁, not sober, countable,
baire [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory
minimal unrealised assignment (size 4, 29 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is t₁, not sober, countable, baire? -/
def NonHausdorffDomainTheoryRowMUA4x020T1AndNotSoberAndCountableAndBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      BaireSpace X ∧
      Countable X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X ∧
      T1Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): scott topology,
core-compact, countable, not first countable [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 36 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is scott topology,
core-compact, countable, not first countable? -/
def NonHausdorffDomainTheoryRowMUA4x021ScottAndCoreCompactAndCountableAndNotFHB176F0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoreCompactSpace X ∧
      Countable X ∧
      ¬(FirstCountableTopology X) ∧
      TopologyByExample.ScottTopologySpace X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): scott topology, locally
compact, countable, not second countable [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 4, 36 open rows);
Type A (ZFC)]. Does there exist in ZFC a t₀ topological space that is scott topology, locally
compact, countable, not second countable? -/
def NonHausdorffDomainTheoryRowMUA4x022ScottAndLocallyCompactAndCountableAndNHCBE7AB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      Countable X ∧
      LocallyCompactSpace X ∧
      TopologyByExample.ScottTopologySpace X ∧
      ¬(SecondCountableTopology X) ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not scott topology,
core-compact, not has a basis of compact open sets, countable
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory minimal
unrealised assignment (size 4, 88 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is not scott topology, core-compact, not has a basis of compact open sets,
countable? -/
def NonHausdorffDomainTheoryRowMUA4x023NotScottAndCoreCompactAndNotCompactOpeHF5C9BF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PrespectralSpace X) ∧
      TopologyByExample.CoreCompactSpace X ∧
      Countable X ∧
      ¬(TopologyByExample.ScottTopologySpace X) ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): t₁, well-filtered, not
sober, compact [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain
theory minimal unrealised assignment (size 4, 8 open rows); Type A (ZFC)]. Does there exist in ZFC
a t₀ topological space that is t₁, well-filtered, not sober, compact? -/
def NonHausdorffDomainTheoryRowMUA4x024T1AndWellFilteredAndNotSoberAndCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X ∧
      T1Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not $B$-space, $C$-space,
not compact, countable [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and
domain theory minimal unrealised assignment (size 4, 8 open rows); Type A (ZFC)]. Does there exist
in ZFC a t₀ topological space that is not $B$-space, $C$-space, not compact, countable? -/
def NonHausdorffDomainTheoryRowMUA4x025NotBSpaceAndCSpaceAndNotCompactAndCountable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BSpace X) ∧
      TopologyByExample.CSpace X ∧
      ¬(CompactSpace X) ∧
      Countable X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): t₁, not well-filtered,
countable, baire [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and
domain theory minimal unrealised assignment (size 4, 24 open rows); Type A (ZFC)]. Does there
exist in ZFC a t₀ topological space that is t₁, not well-filtered, countable, baire? -/
def NonHausdorffDomainTheoryRowMUA4x026T1AndNotWellFilteredAndCountableAndBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      BaireSpace X ∧
      Countable X ∧
      T0Space X ∧
      T1Space X ∧
      ¬(TopologyByExample.WellFilteredSpace X)

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 5): t₁, not kc,
well-filtered, coherent, first countable [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Non-Hausdorff topology and domain theory minimal unrealised assignment (size 5, 6 open rows); Type
A (ZFC)]. Does there exist in ZFC a t₀ topological space that is t₁, not kc, well-filtered,
coherent, first countable? -/
def NonHausdorffDomainTheoryRowMUA5x027T1AndNotKcSpaceAndWellFilteredAndCoherHE40CF9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.CoherentSpace X ∧
      FirstCountableTopology X ∧
      ¬(TopologyByExample.KCSpace X) ∧
      T0Space X ∧
      T1Space X ∧
      TopologyByExample.WellFilteredSpace X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not $B$-space, $C$-space,
not coherent, countable [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology
and domain theory minimal unrealised assignment (size 4, 8 open rows); Type A (ZFC)]. Does there
exist in ZFC a t₀ topological space that is not $B$-space, $C$-space, not coherent, countable? -/
def NonHausdorffDomainTheoryRowMUA4x029NotBSpaceAndCSpaceAndNotCoherentAndCountable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BSpace X) ∧
      TopologyByExample.CSpace X ∧
      ¬(TopologyByExample.CoherentSpace X) ∧
      Countable X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): $d$-space, noetherian,
not countable, first countable [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff
topology and domain theory minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)].
Does there exist in ZFC a t₀ topological space that is $d$-space, noetherian, not countable, first
countable? -/
def NonHausdorffDomainTheoryRowMUA4x030DSpaceAndNoetherianAndNotCountableAndFH1AA3FF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(Countable X) ∧
      TopologyByExample.DSpace X ∧
      FirstCountableTopology X ∧
      TopologicalSpace.NoetherianSpace X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not $B$-space, $C$-space,
countable, not baire [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and
domain theory minimal unrealised assignment (size 4, 8 open rows); Type A (ZFC)]. Does there exist
in ZFC a t₀ topological space that is not $B$-space, $C$-space, countable, not baire? -/
def NonHausdorffDomainTheoryRowMUA4x031NotBSpaceAndCSpaceAndCountableAndNotBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BSpace X) ∧
      ¬(BaireSpace X) ∧
      TopologyByExample.CSpace X ∧
      Countable X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): not $B$-space, $C$-space,
countable, baire [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and
domain theory minimal unrealised assignment (size 4, 8 open rows); Type A (ZFC)]. Does there exist
in ZFC a t₀ topological space that is not $B$-space, $C$-space, countable, baire? -/
def NonHausdorffDomainTheoryRowMUA4x032NotBSpaceAndCSpaceAndCountableAndBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BSpace X) ∧
      BaireSpace X ∧
      TopologyByExample.CSpace X ∧
      Countable X ∧
      T0Space X

/-- Non-Hausdorff topology and domain theory Open Row Frontier (size 4): kc, not sober, countable,
baire [gierz-hofmann-keimel-lawson-mislove-scott-2003, Non-Hausdorff topology and domain theory
minimal unrealised assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a t₀
topological space that is kc, not sober, countable, baire? -/
def NonHausdorffDomainTheoryRowMUA4x034KcSpaceAndNotSoberAndCountableAndBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      BaireSpace X ∧
      Countable X ∧
      TopologyByExample.KCSpace X ∧
      ¬(TopologyByExample.SoberSpace X) ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, completely normal, not perfectly normal, separable [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 280 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
regular, completely normal, not perfectly normal, separable? -/
def OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(PerfectlyNormalSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): completely normal, not perfectly normal, countably compact, not weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 131 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, not perfectly normal, countably compact, not weakly
locally compact? -/
def OtherPropertiesRowMUA4x003CompletelyNormalAndNotPerfectlyNormalAndCountabH2ECEA0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      CountablyCompactSpace X ∧
      ¬(PerfectlyNormalSpace X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): completely normal, not perfectly normal, sequentially compact, not weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 4, 128 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is completely normal, not perfectly normal, sequentially
compact, not weakly locally compact? -/
def OtherPropertiesRowMUA4x004CompletelyNormalAndNotPerfectlyNormalAndSequentHE411A6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(PerfectlyNormalSpace X) ∧
      SeqCompactSpace X ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, not totally separated, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 83 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not completely regular, not totally separated, countably
compact? -/
def OtherPropertiesRowMUA4x005RegularAndNotCompletelyRegularAndNotTotallySepaHFBE8AF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      CountablyCompactSpace X ∧
      RegularSpace X ∧
      ¬(TotallySeparatedSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): not regular, normal, connected, not path connected, not sequentially compact, weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 80 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is not regular, normal, connected, not path connected, not
sequentially compact, weakly locally compact? -/
def OtherPropertiesRowMUA6x006NotRegularAndNormalAndConnectedAndNotPathConnecH16148C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, not totally disconnected, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 78 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not completely regular, not totally disconnected, countably
compact? -/
def OtherPropertiesRowMUA4x008RegularAndNotCompletelyRegularAndNotTotallyDiscHC1AD5B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      CountablyCompactSpace X ∧
      RegularSpace X ∧
      ¬(TotallyDisconnectedSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, normal, locally connected, separable, not lindelöf [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 5, 76 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
regular, normal, locally connected, separable, not lindelöf? -/
def OtherPropertiesRowMUA5x009RegularAndNormalAndLocallyConnectedAndSeparableH99CCED : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, locally connected, not locally path connected, separable, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 5, 73 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is regular, locally connected, not locally path connected,
separable, weakly locally compact? -/
def OtherPropertiesRowMUA5x010RegularAndLocallyConnectedAndNotLocallyPathConnH8D6418 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): t₁, locally connected, separable, not compact, countably compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 5, 66 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is t₁, locally connected, separable, not compact, countably compact? -/
def OtherPropertiesRowMUA5x011T1AndLocallyConnectedAndSeparableAndNotCompactAHF96708 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CountablyCompactSpace X ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      T1Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): t₁, locally path connected, not separable, lindelöf, not sequentially compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 52 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is t₁, locally path connected, not separable, lindelöf, not sequentially
compact? -/
def OtherPropertiesRowMUA5x013T1AndLocallyPathConnectedAndNotSeparableAndLindH0E7556 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      T1Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely normal, connected, not locally path connected, separable, not lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 48 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, connected, not locally path connected, separable, not
lindelöf? -/
def OtherPropertiesRowMUA5x014CompletelyNormalAndConnectedAndNotLocallyPathCoH5F00C1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): t₁, not completely normal, locally path connected, not separable, lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 48 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is t₁, not completely normal, locally path connected, not separable,
lindelöf? -/
def OtherPropertiesRowMUA5x015T1AndNotCompletelyNormalAndLocallyPathConnectedHFA0ED8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T1Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): hausdorff, not completely regular, locally connected, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 65 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is hausdorff, not completely regular, locally connected, countably compact?
-/
def OtherPropertiesRowMUA4x018T2AndNotCompletelyRegularAndLocallyConnectedAndH5A2145 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      CountablyCompactSpace X ∧
      LocallyConnectedSpace X ∧
      T2Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, not separable, lindelöf, not compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 40 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
perfectly normal, not separable, lindelöf, not compact? -/
def OtherPropertiesRowMUA4x019PerfectlyNormalAndNotSeparableAndLindelofAndNotCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      LindelofSpace X ∧
      PerfectlyNormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely normal, connected, separable, not lindelöf, not countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 40 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, connected, separable, not lindelöf, not countably
compact? -/
def OtherPropertiesRowMUA5x020CompletelyNormalAndConnectedAndSeparableAndNotLHBCBFA6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      ¬(LindelofSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, not separable, lindelöf, not σ-compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 40 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
perfectly normal, not separable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA4x021PerfectlyNormalAndNotSeparableAndLindelofAndNotH8F5961 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LindelofSpace X ∧
      PerfectlyNormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SigmaCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): hausdorff, not regular, locally connected, countably compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 40 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
hausdorff, not regular, locally connected, countably compact? -/
def OtherPropertiesRowMUA4x022T2AndNotRegularAndLocallyConnectedAndCountablyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(RegularSpace X) ∧
      T2Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, separable, not sequentially compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 54 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is regular, not completely regular, separable, not sequentially compact? -/
def OtherPropertiesRowMUA4x023RegularAndNotCompletelyRegularAndSeparableAndNoH6EB51E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, not totally separated, first countable
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 51 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not completely regular, not totally separated, first countable?
-/
def OtherPropertiesRowMUA4x024RegularAndNotCompletelyRegularAndNotTotallySepaHD2C607 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      FirstCountableTopology X ∧
      RegularSpace X ∧
      ¬(TotallySeparatedSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): not regular, normal, connected, not path connected, locally connected, not lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 6, 52 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is not regular, normal, connected, not path connected, locally connected,
not lindelöf? -/
def OtherPropertiesRowMUA6x025NotRegularAndNormalAndConnectedAndNotPathConnecH04DDEA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, locally connected, not locally path connected, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 34 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is perfectly normal, locally connected, not locally path connected,
σ-compact? -/
def OtherPropertiesRowMUA4x027PerfectlyNormalAndLocallyConnectedAndNotLocallyH3B335A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      PerfectlyNormalSpace X ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): not t₀, regular, locally path connected, not separable, lindelöf [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 5, 34 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is not t₀, regular, locally path connected, not separable, lindelöf? -/
def OtherPropertiesRowMUA5x028NotT0AndRegularAndLocallyPathConnectedAndNotSepH81D864 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      RegularSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(T0Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, totally disconnected, not zero-dimensional, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 36 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, totally disconnected, not zero-dimensional, countably compact?
-/
def OtherPropertiesRowMUA4x030RegularAndTotallyDisconnectedAndNotZeroDimensioH44ECBF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      RegularSpace X ∧
      TotallyDisconnectedSpace X ∧
      ¬(ZeroDimensionalSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): urysohn, not regular, locally connected, σ-compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 4, 25
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is urysohn, not
regular, locally connected, σ-compact? -/
def OtherPropertiesRowMUA4x031UrysohnAndNotRegularAndLocallyConnectedAndSigmaCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(RegularSpace X) ∧
      SigmaCompactSpace X ∧
      T25Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): normal, connected, not first countable, separable, not lindelöf, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 6, 35 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is normal, connected, not first countable, separable, not lindelöf, weakly
locally compact? -/
def OtherPropertiesRowMUA6x032NormalAndConnectedAndNotFirstCountableAndSeparaH062151 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not normal, connected, first countable, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 28 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not normal, connected, first countable, weakly locally compact?
-/
def OtherPropertiesRowMUA5x033RegularAndNotNormalAndConnectedAndFirstCountablHE06EAB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      ¬(NormalSpace X) ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not normal, locally path connected, sequentially compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 36 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is regular, not normal, locally path connected, sequentially compact? -/
def OtherPropertiesRowMUA4x036RegularAndNotNormalAndLocallyPathConnectedAndSeH71679C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyPathConnectedSpace X ∧
      ¬(NormalSpace X) ∧
      RegularSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): normal, connected, not path connected, locally connected, separable, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 6, 38 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is normal, connected, not path connected, locally connected, separable,
σ-compact? -/
def OtherPropertiesRowMUA6x037NormalAndConnectedAndNotPathConnectedAndLocallyH5D0F06 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, path connected, separable, not lindelöf, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 44 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, path connected, separable, not lindelöf, weakly locally
compact? -/
def OtherPropertiesRowMUA5x038RegularAndPathConnectedAndSeparableAndNotLindelHFA04BF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(LindelofSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): completely regular, not normal, locally path connected, sequentially compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 24 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely regular, not normal, locally path connected, sequentially
compact? -/
def OtherPropertiesRowMUA4x039CompletelyRegularAndNotNormalAndLocallyPathConnH7D51C6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      LocallyPathConnectedSpace X ∧
      ¬(NormalSpace X) ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, locally connected, not locally path connected, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 22 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is perfectly normal, locally connected, not locally path connected, weakly
locally compact? -/
def OtherPropertiesRowMUA4x040PerfectlyNormalAndLocallyConnectedAndNotLocallyH506100 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      PerfectlyNormalSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): completely regular, totally disconnected, not zero-dimensional, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 26 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely regular, totally disconnected, not zero-dimensional,
countably compact? -/
def OtherPropertiesRowMUA4x041CompletelyRegularAndTotallyDisconnectedAndNotZeH267D00 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      CountablyCompactSpace X ∧
      TotallyDisconnectedSpace X ∧
      ¬(ZeroDimensionalSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, first countable, not separable [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 36 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
regular, not completely regular, first countable, not separable? -/
def OtherPropertiesRowMUA4x043RegularAndNotCompletelyRegularAndFirstCountableHE41737 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      FirstCountableTopology X ∧
      RegularSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, not first countable, separable [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 54 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
regular, not completely regular, not first countable, separable? -/
def OtherPropertiesRowMUA4x044RegularAndNotCompletelyRegularAndNotFirstCountaH78AA18 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): not completely normal, zero-dimensional, first countable, lindelöf [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 16 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is not completely normal, zero-dimensional, first countable, lindelöf? -/
def OtherPropertiesRowMUA4x046NotCompletelyNormalAndZeroDimensionalAndFirstCoH458E46 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ZeroDimensionalSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): hausdorff, not urysohn, not locally connected, countably compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 16 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is hausdorff, not urysohn, not locally connected, countably compact? -/
def OtherPropertiesRowMUA4x047T2AndNotUrysohnAndNotLocallyConnectedAndCountabHF0293C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      T2Space X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): totally disconnected, first countable, not separable, lindelöf, not compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 16 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is totally disconnected, first countable, not separable, lindelöf, not
compact? -/
def OtherPropertiesRowMUA5x048TotallyDisconnectedAndFirstCountableAndNotSeparH0EDA18 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      TotallyDisconnectedSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): regular, completely normal, not perfectly normal, path connected, first countable,
lindelöf [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 16 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is regular, completely normal, not perfectly normal, path
connected, first countable, lindelöf? -/
def OtherPropertiesRowMUA6x049RegularAndCompletelyNormalAndNotPerfectlyNormalHCB66CF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(PerfectlyNormalSpace X) ∧
      RegularSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): completely regular, completely normal, path connected, first countable, not separable,
lindelöf [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 16 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is completely regular, completely normal, path connected,
first countable, not separable, lindelöf? -/
def OtherPropertiesRowMUA6x050CompletelyRegularAndCompletelyNormalAndPathConnHA47DDE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      CompletelyRegularSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): hausdorff, not urysohn, not locally path connected, countably compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 28 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is hausdorff, not urysohn, not locally path connected, countably compact? -/
def OtherPropertiesRowMUA4x051T2AndNotUrysohnAndNotLocallyPathConnectedAndCouH1377C0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      T2Space X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not completely normal, locally path connected, not first countable,
sequentially compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 5, 19 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is regular, not completely normal, locally path connected,
not first countable, sequentially compact? -/
def OtherPropertiesRowMUA5x053RegularAndNotCompletelyNormalAndLocallyPathConnHBD5457 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LocallyPathConnectedSpace X ∧
      RegularSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): connected, not path connected, not locally connected, not separable, lindelöf, not
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 14 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is connected, not path connected, not locally
connected, not separable, lindelöf, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x054ConnectedAndNotPathConnectedAndNotLocallyConnecHAA2E6C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      LindelofSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely normal, connected, not first countable, separable, not lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 30 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, connected, not first countable, separable, not
lindelöf? -/
def OtherPropertiesRowMUA5x055CompletelyNormalAndConnectedAndNotFirstCountablHCC34AF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, locally connected, not locally path connected, separable, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 42 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, locally connected, not locally path connected, separable,
σ-compact? -/
def OtherPropertiesRowMUA5x057RegularAndLocallyConnectedAndNotLocallyPathConnH9DC603 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): not regular, normal, connected, not path connected, countably compact, not weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 24 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is not regular, normal, connected, not path connected,
countably compact, not weakly locally compact? -/
def OtherPropertiesRowMUA6x058NotRegularAndNormalAndConnectedAndNotPathConnecHFB69D6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely regular, locally path connected, not first countable, not lindelöf,
sequentially compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 5, 12 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is completely regular, locally path connected, not first
countable, not lindelöf, sequentially compact? -/
def OtherPropertiesRowMUA5x059CompletelyRegularAndLocallyPathConnectedAndNotFH5E38E1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      LocallyPathConnectedSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): hausdorff, locally path connected, not separable, lindelöf, not compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 35 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is hausdorff, locally path connected, not separable, lindelöf, not compact?
-/
def OtherPropertiesRowMUA5x060T2AndLocallyPathConnectedAndNotSeparableAndLindH3282F1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T2Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): not completely normal, zero-dimensional, first countable, σ-compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 12 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is not completely normal, zero-dimensional, first countable, σ-compact? -/
def OtherPropertiesRowMUA4x061NotCompletelyNormalAndZeroDimensionalAndFirstCoH34F989 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      FirstCountableTopology X ∧
      SigmaCompactSpace X ∧
      ZeroDimensionalSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): normal, connected, not path connected, locally connected, separable, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 36 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is normal, connected, not path connected, locally connected,
separable, weakly locally compact? -/
def OtherPropertiesRowMUA6x064NormalAndConnectedAndNotPathConnectedAndLocallyHB148BD : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, connected, not separable, weakly locally compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 10 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is perfectly normal, connected, not separable, weakly locally compact? -/
def OtherPropertiesRowMUA4x065PerfectlyNormalAndConnectedAndNotSeparableAndWeH096B96 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      PerfectlyNormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not normal, locally connected, separable, countably compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 5, 23 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is regular, not normal, locally connected, separable, countably compact? -/
def OtherPropertiesRowMUA5x066RegularAndNotNormalAndLocallyConnectedAndSeparaHD7319C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(NormalSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): t₁, connected, separable, not lindelöf, countably compact, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 6, 10 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is t₁, connected, separable, not lindelöf, countably compact, weakly
locally compact? -/
def OtherPropertiesRowMUA6x067T1AndConnectedAndSeparableAndNotLindelofAndCounH9646D6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T1Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely regular, locally connected, separable, not lindelöf, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 47 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely regular, locally connected, separable, not lindelöf,
countably compact? -/
def OtherPropertiesRowMUA5x068CompletelyRegularAndLocallyConnectedAndSeparablHAC05C3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not normal, locally connected, first countable, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 25 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not normal, locally connected, first countable, weakly locally
compact? -/
def OtherPropertiesRowMUA5x070RegularAndNotNormalAndLocallyConnectedAndFirstCHC09C5E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      ¬(NormalSpace X) ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): not regular, normal, connected, not path connected, locally connected, not compact,
σ-compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 7, 8 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is not regular, normal, connected, not path connected, locally
connected, not compact, σ-compact? -/
def OtherPropertiesRowMUA7x071NotRegularAndNormalAndConnectedAndNotPathConnecHC1238F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely regular, not normal, locally connected, first countable, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 12 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely regular, not normal, locally connected, first countable,
countably compact? -/
def OtherPropertiesRowMUA5x072CompletelyRegularAndNotNormalAndLocallyConnecteH835956 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      CountablyCompactSpace X ∧
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      ¬(NormalSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, first countable, separable, not lindelöf, countably compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 5, 18 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is regular, first countable, separable, not lindelöf, countably compact? -/
def OtherPropertiesRowMUA5x074RegularAndFirstCountableAndSeparableAndNotLindeH463865 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): not t₀, normal, not completely normal, connected, separable, not lindelöf, weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 7, 7 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is not t₀, normal, not completely normal, connected, separable,
not lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA7x075NotT0AndNormalAndNotCompletelyNormalAndConnecteH68DC72 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(T0Space X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): regular, completely normal, connected, not locally connected, not first countable, not
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 9 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is regular, completely normal, connected, not
locally connected, not first countable, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x076RegularAndCompletelyNormalAndConnectedAndNotLocH9B5D6F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LocallyConnectedSpace X) ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely regular, first countable, separable, not compact, sequentially compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 8 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely regular, first countable, separable, not compact,
sequentially compact? -/
def OtherPropertiesRowMUA5x077CompletelyRegularAndFirstCountableAndSeparableAH2084BB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyRegularSpace X ∧
      FirstCountableTopology X ∧
      TopologicalSpace.SeparableSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): t₁, not completely normal, locally path connected, not separable, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 32 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is t₁, not completely normal, locally path connected, not separable,
σ-compact? -/
def OtherPropertiesRowMUA5x078T1AndNotCompletelyNormalAndLocallyPathConnectedH6B5BEB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      LocallyPathConnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      T1Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): normal, connected, not path connected, countably compact, not sequentially compact, not
weakly locally compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 6, 14 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is normal, connected, not path connected, countably compact,
not sequentially compact, not weakly locally compact? -/
def OtherPropertiesRowMUA6x081NormalAndConnectedAndNotPathConnectedAndCountabH9E4AAB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): not regular, normal, connected, not lindelöf, countably compact, not sequentially
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 6 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is not regular, normal, connected, not lindelöf,
countably compact, not sequentially compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x082NotRegularAndNormalAndConnectedAndNotLindelofAnHEA97E4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      ¬(RegularSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): connected, not path connected, first countable, not second countable, separable,
lindelöf, not compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 6 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is connected, not path connected,
first countable, not second countable, separable, lindelöf, not compact, weakly locally compact?
-/
def OtherPropertiesRowMUA8x083ConnectedAndNotPathConnectedAndFirstCountableAnHFDF924 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, completely normal, not connected, locally connected, not locally path connected, not
second countable, separable, σ-compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 6 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, completely normal, not
connected, locally connected, not locally path connected, not second countable, separable,
σ-compact? -/
def OtherPropertiesRowMUA8x084T0AndCompletelyNormalAndNotConnectedAndLocallyCH75A8F4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(PreconnectedSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): normal, connected, not path connected, locally connected, countably compact, not weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 18 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is normal, connected, not path connected, locally connected,
countably compact, not weakly locally compact? -/
def OtherPropertiesRowMUA6x085NormalAndConnectedAndNotPathConnectedAndLocallyH899754 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): not completely regular, normal, path connected, not compact, countably compact, not
sequentially compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 7, 6 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is not completely regular, normal,
path connected, not compact, countably compact, not sequentially compact, weakly locally compact?
-/
def OtherPropertiesRowMUA7x086NotCompletelyRegularAndNormalAndPathConnectedAnH9B5FEB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      ¬(CompletelyRegularSpace X) ∧
      CountablyCompactSpace X ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(SeqCompactSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not normal, locally connected, first countable, sequentially compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 12 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not normal, locally connected, first countable, sequentially
compact? -/
def OtherPropertiesRowMUA5x087RegularAndNotNormalAndLocallyConnectedAndFirstCH300F82 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      ¬(NormalSpace X) ∧
      RegularSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, connected, not lindelöf, weakly locally compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 10 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is perfectly normal, connected, not lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA4x088PerfectlyNormalAndConnectedAndNotLindelofAndWeaHA3C0E1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      PerfectlyNormalSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): completely normal, connected, not path connected, locally connected, separable,
σ-compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 18 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is completely normal, connected, not path connected, locally
connected, separable, σ-compact? -/
def OtherPropertiesRowMUA6x091CompletelyNormalAndConnectedAndNotPathConnectedHEB38F3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, completely normal, not path connected, locally connected, not locally path
connected, not second countable, separable, σ-compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 6
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, completely
normal, not path connected, locally connected, not locally path connected, not second countable,
separable, σ-compact? -/
def OtherPropertiesRowMUA8x092T0AndCompletelyNormalAndNotPathConnectedAndLocaHBE83CC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): urysohn, not regular, locally connected, second countable [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 10 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
urysohn, not regular, locally connected, second countable? -/
def OtherPropertiesRowMUA4x093UrysohnAndNotRegularAndLocallyConnectedAndSeconH45C320 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(RegularSpace X) ∧
      SecondCountableTopology X ∧
      T25Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): connected, locally connected, not locally path connected, first countable, not second
countable, separable, lindelöf, not compact, weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 9, 5 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
connected, locally connected, not locally path connected, first countable, not second countable,
separable, lindelöf, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA9x094ConnectedAndLocallyConnectedAndNotLocallyPathCoH791BBF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not connected, locally path connected, not first countable, sequentially
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 5, 13 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is regular, not connected, locally path connected, not first
countable, sequentially compact? -/
def OtherPropertiesRowMUA5x095RegularAndNotConnectedAndLocallyPathConnectedAnH858FDA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LocallyPathConnectedSpace X ∧
      RegularSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): path connected, locally connected, not locally path connected, first countable, not
second countable, separable, σ-compact, not countably compact, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 9, 5 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is path connected, locally connected, not locally path connected, first
countable, not second countable, separable, σ-compact, not countably compact, weakly locally
compact? -/
def OtherPropertiesRowMUA9x096PathConnectedAndLocallyConnectedAndNotLocallyPaH76474A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, locally connected, not second countable, compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 8 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is perfectly normal, locally connected, not second countable, compact? -/
def OtherPropertiesRowMUA4x098PerfectlyNormalAndLocallyConnectedAndNotSecondCHC85853 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      LocallyConnectedSpace X ∧
      PerfectlyNormalSpace X ∧
      ¬(SecondCountableTopology X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): hausdorff, totally disconnected, not totally separated, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 26 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is hausdorff, totally disconnected, not totally separated, countably
compact? -/
def OtherPropertiesRowMUA4x099T2AndTotallyDisconnectedAndNotTotallySeparatedAHEAC8E0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      T2Space X ∧
      TotallyDisconnectedSpace X ∧
      ¬(TotallySeparatedSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not normal, path connected, sequentially compact, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 11 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not normal, path connected, sequentially compact, weakly
locally compact? -/
def OtherPropertiesRowMUA5x100RegularAndNotNormalAndPathConnectedAndSequentiaH9C8D38 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(NormalSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      RegularSpace X ∧
      SeqCompactSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): not t₀, not perfectly normal, zero-dimensional, first countable, lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is not t₀, not perfectly normal, zero-dimensional, first countable,
lindelöf? -/
def OtherPropertiesRowMUA5x101NotT0AndNotPerfectlyNormalAndZeroDimensionalAndH03935B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(PerfectlyNormalSpace X) ∧
      ¬(T0Space X) ∧
      ZeroDimensionalSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): perfectly normal, locally connected, not second countable, separable, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 5, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is perfectly normal, locally connected, not second countable,
separable, weakly locally compact? -/
def OtherPropertiesRowMUA5x102PerfectlyNormalAndLocallyConnectedAndNotSecondCHB7EDCA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      PerfectlyNormalSpace X ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): not regular, completely normal, connected, not path connected, not lindelöf, weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 16 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is not regular, completely normal, connected, not path
connected, not lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA6x103NotRegularAndCompletelyNormalAndConnectedAndNotH21B16B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): regular, not normal, path connected, not locally path connected, not countably compact,
weakly locally compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 6, 4 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is regular, not normal, path connected, not locally path
connected, not countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA6x104RegularAndNotNormalAndPathConnectedAndNotLocallHCE0D66 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CountablyCompactSpace X) ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(NormalSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): regular, completely normal, locally path connected, not first countable, not lindelöf,
weakly locally compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 6, 4 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is regular, completely normal, locally path connected, not
first countable, not lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA6x105RegularAndCompletelyNormalAndLocallyPathConnectHCEED2C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      LocallyPathConnectedSpace X ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): t₁, not hausdorff, not connected, locally connected, sequentially compact, not weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is t₁, not hausdorff, not connected, locally connected,
sequentially compact, not weakly locally compact? -/
def OtherPropertiesRowMUA6x106T1AndNotT2AndNotConnectedAndLocallyConnectedAndH2977DF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      LocallyConnectedSpace X ∧
      SeqCompactSpace X ∧
      T1Space X ∧
      ¬(T2Space X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, not completely normal, locally path connected, first countable, not separable,
lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is normal, not completely normal, locally path
connected, first countable, not separable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA7x107NormalAndNotCompletelyNormalAndLocallyPathConneHCDEA7A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SigmaCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): not regular, normal, connected, not path connected, not separable, not lindelöf,
countably compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is not regular, normal, connected, not path connected, not
separable, not lindelöf, countably compact? -/
def OtherPropertiesRowMUA7x108NotRegularAndNormalAndConnectedAndNotPathConnecH9069A3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, connected, not path connected, first countable, separable, not lindelöf, not
countably compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is normal, connected, not path connected, first countable,
separable, not lindelöf, not countably compact? -/
def OtherPropertiesRowMUA7x109NormalAndConnectedAndNotPathConnectedAndFirstCoH746E32 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, connected, not path connected, not locally connected, not first countable, not
countably compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 7, 10 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is normal, connected, not path
connected, not locally connected, not first countable, not countably compact, weakly locally
compact? -/
def OtherPropertiesRowMUA7x110NormalAndConnectedAndNotPathConnectedAndNotLocaH44DBC2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, not completely normal, connected, not path connected, locally connected, not
lindelöf, sequentially compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is normal, not completely normal, connected, not
path connected, locally connected, not lindelöf, sequentially compact? -/
def OtherPropertiesRowMUA7x111NormalAndNotCompletelyNormalAndConnectedAndNotPHD5F8B6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): regular, completely normal, path connected, locally connected, not locally path
connected, first countable, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 7, 4
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is regular, completely
normal, path connected, locally connected, not locally path connected, first countable, weakly
locally compact? -/
def OtherPropertiesRowMUA7x112RegularAndCompletelyNormalAndPathConnectedAndLoH2A5AED : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): completely normal, connected, locally connected, not locally path connected, not second
countable, separable, not compact, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 4
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is completely normal,
connected, locally connected, not locally path connected, not second countable, separable, not
compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x113CompletelyNormalAndConnectedAndLocallyConnectedH004B13 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): normal, not completely normal, connected, not path connected, locally connected, not
lindelöf, not countably compact, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 4
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is normal, not
completely normal, connected, not path connected, locally connected, not lindelöf, not countably
compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x114NormalAndNotCompletelyNormalAndConnectedAndNotPH727ABF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₁, not urysohn, connected, not path connected, first countable, not separable,
lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 4 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₁, not urysohn, connected, not path
connected, first countable, not separable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA8x115T1AndNotUrysohnAndConnectedAndNotPathConnectedAH9489FB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SigmaCompactSpace X) ∧
      T1Space X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): not regular, normal, not completely normal, not connected, locally connected, not
locally path connected, not first countable, lindelöf, not σ-compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 9, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is not
regular, normal, not completely normal, not connected, locally connected, not locally path
connected, not first countable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA9x116NotRegularAndNormalAndNotCompletelyNormalAndNotHD80E38 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(RegularSpace X) ∧
      ¬(SigmaCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not t₁, normal, not connected, locally connected, not locally path connected, not
separable, σ-compact, not weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 4
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not t₁, normal,
not connected, locally connected, not locally path connected, not separable, σ-compact, not weakly
locally compact? -/
def OtherPropertiesRowMUA9x117T0AndNotT1AndNormalAndNotConnectedAndLocallyConHDCDDAD : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      T0Space X ∧
      ¬(T1Space X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, not completely normal, connected, not path connected, separable, not countably
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is normal, not completely normal, connected, not
path connected, separable, not countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x118NormalAndNotCompletelyNormalAndConnectedAndNotPH2CEE77 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not t₁, normal, not connected, locally connected, not locally path connected, not
first countable, lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 9, 4 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not t₁, normal, not
connected, locally connected, not locally path connected, not first countable, lindelöf, not
σ-compact? -/
def OtherPropertiesRowMUA9x119T0AndNotT1AndNormalAndNotConnectedAndLocallyConH9FBD09 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(SigmaCompactSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): perfectly normal, locally path connected, not second countable, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is perfectly normal, locally path connected, not second countable,
countably compact? -/
def OtherPropertiesRowMUA4x120PerfectlyNormalAndLocallyPathConnectedAndNotSecH6E8FD5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      LocallyPathConnectedSpace X ∧
      PerfectlyNormalSpace X ∧
      ¬(SecondCountableTopology X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): not completely regular, completely normal, connected, not path connected, not compact,
countably compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 8 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is not completely regular, completely normal, connected, not path
connected, not compact, countably compact? -/
def OtherPropertiesRowMUA6x121NotCompletelyRegularAndCompletelyNormalAndConneHD5F89B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(CompletelyRegularSpace X) ∧
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely normal, path connected, separable, not lindelöf, not sequentially compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 24 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, path connected, separable, not lindelöf, not
sequentially compact? -/
def OtherPropertiesRowMUA5x122CompletelyNormalAndPathConnectedAndSeparableAndH9BE540 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(LindelofSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): not t₁, zero-dimensional, first countable, not separable, lindelöf [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 5, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is not t₁, zero-dimensional, first countable, not separable, lindelöf? -/
def OtherPropertiesRowMUA5x123NotT1AndZeroDimensionalAndFirstCountableAndNotSH6A99F3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(T1Space X) ∧
      ZeroDimensionalSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): perfectly normal, locally path connected, not second countable, lindelöf, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 5, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is perfectly normal, locally path connected, not second countable,
lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA5x124PerfectlyNormalAndLocallyPathConnectedAndNotSecH0310F6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      PerfectlyNormalSpace X ∧
      ¬(SecondCountableTopology X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): not regular, normal, connected, not path connected, not separable, not compact,
sequentially compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is not regular, normal, connected, not path connected, not
separable, not compact, sequentially compact? -/
def OtherPropertiesRowMUA7x125NotRegularAndNormalAndConnectedAndNotPathConnecH1897A8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): urysohn, totally disconnected, not totally separated, countably compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 22 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is urysohn, totally disconnected, not totally separated, countably compact?
-/
def OtherPropertiesRowMUA4x126UrysohnAndTotallyDisconnectedAndNotTotallySeparHFBC84A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      TotallyDisconnectedSpace X ∧
      ¬(TotallySeparatedSpace X) ∧
      T25Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): completely normal, path connected, locally connected, not locally path connected, not
second countable, separable, not countably compact, weakly locally compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 8, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is completely normal, path connected, locally connected, not locally path connected, not second
countable, separable, not countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x127CompletelyNormalAndPathConnectedAndLocallyConneH7861C5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not hausdorff, normal, not path connected, locally connected, not locally path
connected, not separable, σ-compact, not weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 9, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not
hausdorff, normal, not path connected, locally connected, not locally path connected, not
separable, σ-compact, not weakly locally compact? -/
def OtherPropertiesRowMUA9x128T0AndNotT2AndNormalAndNotPathConnectedAndLocallH4D295C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      T0Space X ∧
      ¬(T2Space X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely normal, connected, not path connected, separable, not lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 24 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, connected, not path connected, separable, not
lindelöf? -/
def OtherPropertiesRowMUA5x129CompletelyNormalAndConnectedAndNotPathConnectedHB7CFA7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely normal, path connected, not locally path connected, separable, not lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 24 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, path connected, not locally path connected,
separable, not lindelöf? -/
def OtherPropertiesRowMUA5x130CompletelyNormalAndPathConnectedAndNotLocallyPaH4047DC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): normal, connected, not path connected, locally connected, sequentially compact, not
weakly locally compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 6, 12 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is normal, connected, not path connected, locally connected,
sequentially compact, not weakly locally compact? -/
def OtherPropertiesRowMUA6x132NormalAndConnectedAndNotPathConnectedAndLocallyHB82033 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      SeqCompactSpace X ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): regular, completely normal, locally path connected, not first countable, not compact,
weakly locally compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 6, 4 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is regular, completely normal, locally path connected, not
first countable, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA6x134RegularAndCompletelyNormalAndLocallyPathConnectHA93F0C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(FirstCountableTopology X) ∧
      LocallyPathConnectedSpace X ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): t₁, not urysohn, not connected, locally connected, sequentially compact, not weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 4 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is t₁, not urysohn, not connected, locally connected, sequentially
compact, not weakly locally compact? -/
def OtherPropertiesRowMUA6x135T1AndNotUrysohnAndNotConnectedAndLocallyConnectHA86D58 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      LocallyConnectedSpace X ∧
      SeqCompactSpace X ∧
      T1Space X ∧
      ¬(T25Space X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₁, completely normal, connected, not locally connected, not first countable, not
lindelöf, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₁, completely normal, connected, not locally
connected, not first countable, not lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA7x140T1AndCompletelyNormalAndConnectedAndNotLocallyCHE8BB93 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      T1Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): hausdorff, completely normal, connected, not locally connected, not first countable, not
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 6 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is hausdorff, completely normal, connected, not
locally connected, not first countable, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x141T2AndCompletelyNormalAndConnectedAndNotLocallyCH0A1A7F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyNormalSpace X ∧
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LocallyConnectedSpace X) ∧
      T2Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): locally connected, not locally path connected, metrizable, σ-compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is locally connected, not locally path connected, metrizable, σ-compact? -/
def OtherPropertiesRowMUA4x142LocallyConnectedAndNotLocallyPathConnectedAndMeH640FAB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologicalSpace.MetrizableSpace X ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not normal, locally connected, separable, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 29 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not normal, locally connected, separable, weakly locally
compact? -/
def OtherPropertiesRowMUA5x143RegularAndNotNormalAndLocallyConnectedAndSeparaHF53372 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(NormalSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, locally path connected, first countable, not separable, lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 24 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, locally path connected, first countable, not separable,
lindelöf? -/
def OtherPropertiesRowMUA5x144RegularAndLocallyPathConnectedAndFirstCountableH14BBCE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      RegularSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, not completely normal, totally disconnected, first countable, lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not completely normal, totally disconnected, first countable,
lindelöf? -/
def OtherPropertiesRowMUA5x145RegularAndNotCompletelyNormalAndTotallyDisconneHE79DA9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      RegularSpace X ∧
      TotallyDisconnectedSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): regular, not normal, connected, separable, countably compact, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 6, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, not normal, connected, separable, countably compact, weakly
locally compact? -/
def OtherPropertiesRowMUA6x146RegularAndNotNormalAndConnectedAndSeparableAndCH65A47B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(NormalSpace X) ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): regular, normal, connected, separable, not lindelöf, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 6, 8 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, normal, connected, separable, not lindelöf, weakly locally
compact? -/
def OtherPropertiesRowMUA6x147RegularAndNormalAndConnectedAndSeparableAndNotLH006B3C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      RegularSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): perfectly normal, connected, not path connected, not second countable, not compact,
weakly locally compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 6, 2 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is perfectly normal, connected, not path connected, not
second countable, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA6x148PerfectlyNormalAndConnectedAndNotPathConnectedAH5B38AA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      PerfectlyNormalSpace X ∧
      ¬(SecondCountableTopology X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): hausdorff, not urysohn, locally path connected, not first countable, lindelöf, not
σ-compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 2 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is hausdorff, not urysohn, locally path connected, not first
countable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA6x149T2AndNotUrysohnAndLocallyPathConnectedAndNotFirH2894D5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      ¬(SigmaCompactSpace X) ∧
      T2Space X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, connected, not path connected, not locally connected, not lindelöf, countably
compact, not sequentially compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is normal, connected, not path connected, not
locally connected, not lindelöf, countably compact, not sequentially compact? -/
def OtherPropertiesRowMUA7x150NormalAndConnectedAndNotPathConnectedAndNotLocaH4A82E8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(SeqCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₀, completely normal, locally connected, not locally path connected, separable, not
lindelöf, countably compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₀, completely normal, locally connected, not
locally path connected, separable, not lindelöf, countably compact? -/
def OtherPropertiesRowMUA7x151T0AndCompletelyNormalAndLocallyConnectedAndNotLHFB1B27 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₁, normal, not totally disconnected, separable, not lindelöf, countably compact, weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is t₁, normal, not totally disconnected, separable, not lindelöf,
countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x152T1AndNormalAndNotTotallyDisconnectedAndSeparablHFAFDFE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      T1Space X ∧
      ¬(TotallyDisconnectedSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₀, perfectly normal, connected, not path connected, first countable, not separable, not
metrizable [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is t₀, perfectly normal, connected, not path connected, first
countable, not separable, not metrizable? -/
def OtherPropertiesRowMUA7x153T0AndPerfectlyNormalAndConnectedAndNotPathConneHA42841 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      PerfectlyNormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): not regular, normal, not completely normal, connected, not path connected, not first
countable, not separable, not lindelöf [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is not regular, normal, not
completely normal, connected, not path connected, not first countable, not separable, not
lindelöf? -/
def OtherPropertiesRowMUA8x154NotRegularAndNormalAndNotCompletelyNormalAndConHAD8189 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): regular, not completely normal, connected, not locally connected, first countable,
lindelöf, not compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is regular, not completely normal,
connected, not locally connected, first countable, lindelöf, not compact, weakly locally compact?
-/
def OtherPropertiesRowMUA8x155RegularAndNotCompletelyNormalAndConnectedAndNotHDD9431 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): normal, path connected, locally connected, not locally path connected, not lindelöf,
countably compact, not sequentially compact, weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 8, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is normal,
path connected, locally connected, not locally path connected, not lindelöf, countably compact,
not sequentially compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x156NormalAndPathConnectedAndLocallyConnectedAndNotH0A017D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(SeqCompactSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): regular, not completely normal, path connected, locally connected, not first countable,
not lindelöf, sequentially compact, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 2
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is regular, not
completely normal, path connected, locally connected, not first countable, not lindelöf,
sequentially compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x157RegularAndNotCompletelyNormalAndPathConnectedAnHF54334 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      RegularSpace X ∧
      SeqCompactSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₁, connected, not locally connected, first countable, not separable, lindelöf, not
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₁, connected, not locally connected, first
countable, not separable, lindelöf, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x158T1AndConnectedAndNotLocallyConnectedAndFirstCouHFAA57D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T1Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): hausdorff, not urysohn, connected, not path connected, locally connected, not first
countable, lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is hausdorff, not urysohn, connected, not path
connected, locally connected, not first countable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA8x159T2AndNotUrysohnAndConnectedAndNotPathConnectedAH148641 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(SigmaCompactSpace X) ∧
      T2Space X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): not regular, normal, not completely normal, not connected, locally path connected, first
countable, not second countable, lindelöf, not σ-compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 2
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is not regular,
normal, not completely normal, not connected, locally path connected, first countable, not second
countable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA9x160NotRegularAndNormalAndNotCompletelyNormalAndNotHEAE1E6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      NormalSpace X ∧
      ¬(RegularSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      ¬(SigmaCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): regular, normal, not completely normal, path connected, locally connected, not locally
path connected, not first countable, not lindelöf, weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 9, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is regular,
normal, not completely normal, path connected, locally connected, not locally path connected, not
first countable, not lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA9x161RegularAndNormalAndNotCompletelyNormalAndPathCoH16DA35 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      RegularSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not t₁, connected, not path connected, not locally connected, first countable, not
separable, not lindelöf, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 9, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not t₁, connected, not path
connected, not locally connected, first countable, not separable, not lindelöf, weakly locally
compact? -/
def OtherPropertiesRowMUA9x162T0AndNotT1AndConnectedAndNotPathConnectedAndNotH7DE5CC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T0Space X ∧
      ¬(T1Space X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): not regular, normal, not completely normal, not connected, locally connected, first
countable, not second countable, separable, lindelöf, not σ-compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 10, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is not
regular, normal, not completely normal, not connected, locally connected, first countable, not
second countable, separable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA10x163NotRegularAndNormalAndNotCompletelyNormalAndNoH33070D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(RegularSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): hausdorff, not completely normal, connected, not locally connected, first countable,
σ-compact, not countably compact, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 2
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is hausdorff, not
completely normal, connected, not locally connected, first countable, σ-compact, not countably
compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x164T2AndNotCompletelyNormalAndConnectedAndNotLocalH5718C8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      SigmaCompactSpace X ∧
      T2Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not hausdorff, completely normal, not connected, locally connected, not locally path
connected, not second countable, separable, lindelöf [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 2
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not hausdorff,
completely normal, not connected, locally connected, not locally path connected, not second
countable, separable, lindelöf? -/
def OtherPropertiesRowMUA9x165T0AndNotT2AndCompletelyNormalAndNotConnectedAndH93A595 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(PreconnectedSpace X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₀, completely normal, locally connected, not first countable, separable, not compact,
sequentially compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is t₀, completely normal, locally connected, not first
countable, separable, not compact, sequentially compact? -/
def OtherPropertiesRowMUA7x166T0AndCompletelyNormalAndLocallyConnectedAndNotFH3CC9A9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyNormalSpace X ∧
      ¬(FirstCountableTopology X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      SeqCompactSpace X ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): t₁, not path connected, locally path connected, not separable, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 22 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is t₁, not path connected, locally path connected, not separable,
σ-compact? -/
def OtherPropertiesRowMUA5x167T1AndNotPathConnectedAndLocallyPathConnectedAndHA93020 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyPathConnectedSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      T1Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): t₀, not t₁, normal, not completely normal, not connected, locally connected, not
locally path connected, not second countable, lindelöf, not σ-compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 10, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not
t₁, normal, not completely normal, not connected, locally connected, not locally path connected,
not second countable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA10x168T0AndNotT1AndNormalAndNotCompletelyNormalAndNoH1630CC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(SecondCountableTopology X) ∧
      ¬(SigmaCompactSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not t₁, connected, not path connected, not locally connected, first countable, not
separable, not compact, countably compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 9, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not t₁, connected, not path
connected, not locally connected, first countable, not separable, not compact, countably compact?
-/
def OtherPropertiesRowMUA9x169T0AndNotT1AndConnectedAndNotPathConnectedAndNotH06714F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely regular, locally connected, not first countable, separable, sequentially
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 5, 21 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is completely regular, locally connected, not first
countable, separable, sequentially compact? -/
def OtherPropertiesRowMUA5x170CompletelyRegularAndLocallyConnectedAndNotFirstH473236 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      ¬(FirstCountableTopology X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely regular, locally path connected, separable, not lindelöf, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 5, 14 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is completely regular, locally path connected, separable,
not lindelöf, weakly locally compact? -/
def OtherPropertiesRowMUA5x171CompletelyRegularAndLocallyPathConnectedAndSepaH3BC22A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyPathConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, not connected, countably compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 40 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is regular, not completely regular, not connected, countably compact? -/
def OtherPropertiesRowMUA4x172RegularAndNotCompletelyRegularAndNotConnectedAnHAC2248 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      CountablyCompactSpace X ∧
      RegularSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): completely regular, connected, first countable, separable, not σ-compact, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 2 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is completely regular, connected, first countable, separable, not
σ-compact, weakly locally compact? -/
def OtherPropertiesRowMUA6x173CompletelyRegularAndConnectedAndFirstCountableAH41CD68 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): regular, locally path connected, not first countable, not compact, sequentially compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 16 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is regular, locally path connected, not first countable, not compact,
sequentially compact? -/
def OtherPropertiesRowMUA5x175RegularAndLocallyPathConnectedAndNotFirstCountaHD6C27A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LocallyPathConnectedSpace X ∧
      RegularSpace X ∧
      SeqCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): regular, not completely regular, not connected, first countable [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 4, 24 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is
regular, not completely regular, not connected, first countable? -/
def OtherPropertiesRowMUA4x176RegularAndNotCompletelyRegularAndNotConnectedAnH6E1D19 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      FirstCountableTopology X ∧
      RegularSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): regular, not perfectly normal, connected, not locally connected, first countable,
σ-compact, not countably compact, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 2
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is regular, not
perfectly normal, connected, not locally connected, first countable, σ-compact, not countably
compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x177RegularAndNotPerfectlyNormalAndConnectedAndNotLH4A5548 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(PerfectlyNormalSpace X) ∧
      RegularSpace X ∧
      SigmaCompactSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): completely regular, connected, separable, not lindelöf, countably compact, weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 6, 6 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is completely regular, connected, separable, not lindelöf,
countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA6x178CompletelyRegularAndConnectedAndSeparableAndNotHE20DC0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): completely regular, not completely normal, path connected, locally connected, not
locally path connected, not first countable, not σ-compact, not countably compact, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 9, 2 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is completely regular, not completely normal, path connected,
locally connected, not locally path connected, not first countable, not σ-compact, not countably
compact, weakly locally compact? -/
def OtherPropertiesRowMUA9x179CompletelyRegularAndNotCompletelyNormalAndPathCH8A822F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      CompletelyRegularSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(SigmaCompactSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₁, perfectly normal, connected, not path connected, first countable, not lindelöf, not
metrizable [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)]. Does there exist
in ZFC a topological space that is t₁, perfectly normal, connected, not path connected, first
countable, not lindelöf, not metrizable? -/
def OtherPropertiesRowMUA7x180T1AndPerfectlyNormalAndConnectedAndNotPathConneH16EF2D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      PerfectlyNormalSpace X ∧
      T1Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely normal, path connected, not first countable, separable, not lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 18 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely normal, path connected, not first countable, separable, not
lindelöf? -/
def OtherPropertiesRowMUA5x183CompletelyNormalAndPathConnectedAndNotFirstCounH1D2856 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): hausdorff, not urysohn, connected, not path connected, locally connected, not separable,
lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is hausdorff, not urysohn, connected, not path
connected, locally connected, not separable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA8x185T2AndNotUrysohnAndConnectedAndNotPathConnectedAH472BC8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SigmaCompactSpace X) ∧
      T2Space X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): normal, connected, not path connected, locally connected, second countable, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 6, 12 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is normal, connected, not path connected, locally connected, second
countable, σ-compact? -/
def OtherPropertiesRowMUA6x186NormalAndConnectedAndNotPathConnectedAndLocallyHD28A81 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      SecondCountableTopology X ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 6): perfectly normal, connected, not path connected, not second countable, not countably
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 6, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is perfectly normal, connected, not path
connected, not second countable, not countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA6x187PerfectlyNormalAndConnectedAndNotPathConnectedAH52540F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      PerfectlyNormalSpace X ∧
      ¬(SecondCountableTopology X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, not perfectly normal, connected, not path connected, separable, not countably
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 4 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is normal, not perfectly normal, connected, not
path connected, separable, not countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x189NormalAndNotPerfectlyNormalAndConnectedAndNotPaHA4D176 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(PerfectlyNormalSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₁, not hausdorff, connected, not path connected, first countable, not separable,
lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₁, not hausdorff, connected, not path
connected, first countable, not separable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA8x192T1AndNotT2AndConnectedAndNotPathConnectedAndFirH5C03BB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SigmaCompactSpace X) ∧
      T1Space X ∧
      ¬(T2Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): locally connected, zero-dimensional, not second countable, separable [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is locally connected, zero-dimensional, not second countable, separable? -/
def OtherPropertiesRowMUA4x194LocallyConnectedAndZeroDimensionalAndNotSecondCHF2381B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ZeroDimensionalSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): not hausdorff, totally disconnected, first countable, not separable, lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is not hausdorff, totally disconnected, first countable, not separable,
lindelöf? -/
def OtherPropertiesRowMUA5x195NotT2AndTotallyDisconnectedAndFirstCountableAndH6EA5B9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(T2Space X) ∧
      TotallyDisconnectedSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): t₀, perfectly normal, locally connected, not metrizable, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is t₀, perfectly normal, locally connected, not metrizable, weakly locally
compact? -/
def OtherPropertiesRowMUA5x196T0AndPerfectlyNormalAndLocallyConnectedAndNotMeHDB3D7A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyConnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      PerfectlyNormalSpace X ∧
      T0Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, connected, not locally connected, separable, not lindelöf, not countably
compact, weakly locally compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is normal, connected, not locally connected,
separable, not lindelöf, not countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x197NormalAndConnectedAndNotLocallyConnectedAndSepaHA13DFC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): hausdorff, not regular, connected, not path connected, separable, countably compact, not
sequentially compact [steen-seebach-2e, Other properties: countability, compactness, separation,
and connectedness minimal unrealised assignment (size 7, 1 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is hausdorff, not regular, connected, not path connected,
separable, countably compact, not sequentially compact? -/
def OtherPropertiesRowMUA7x198T2AndNotRegularAndConnectedAndNotPathConnectedAH025303 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      T2Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, not t₁, connected, not path connected, not locally connected, not separable,
compact, not sequentially compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 1 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₀, not t₁, connected, not path connected, not
locally connected, not separable, compact, not sequentially compact? -/
def OtherPropertiesRowMUA8x199T0AndNotT1AndConnectedAndNotPathConnectedAndNotH9CDE57 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      PreconnectedSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SeqCompactSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, normal, not connected, not locally connected, first countable, separable, countably
compact, not weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 1 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, normal, not connected, not
locally connected, first countable, separable, countably compact, not weakly locally compact? -/
def OtherPropertiesRowMUA8x200T0AndNormalAndNotConnectedAndNotLocallyConnecteHDC6D97 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      CountablyCompactSpace X ∧
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, normal, not connected, locally path connected, first countable, separable, countably
compact, not weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 1 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, normal, not connected,
locally path connected, first countable, separable, countably compact, not weakly locally compact?
-/
def OtherPropertiesRowMUA8x201T0AndNormalAndNotConnectedAndLocallyPathConnectH27D6F5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      CountablyCompactSpace X ∧
      FirstCountableTopology X ∧
      LocallyPathConnectedSpace X ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): normal, connected, locally connected, not locally path connected, separable, not
lindelöf, countably compact, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is normal, connected,
locally connected, not locally path connected, separable, not lindelöf, countably compact, weakly
locally compact? -/
def OtherPropertiesRowMUA8x202NormalAndConnectedAndLocallyConnectedAndNotLocaHE61756 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, completely normal, not connected, locally connected, not locally path connected, not
first countable, separable, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 3
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, completely
normal, not connected, locally connected, not locally path connected, not first countable,
separable, weakly locally compact? -/
def OtherPropertiesRowMUA8x203T0AndCompletelyNormalAndNotConnectedAndLocallyCHE1A354 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): urysohn, not regular, connected, not path connected, locally connected, not first
countable, separable, lindelöf [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 1 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is urysohn, not regular, connected, not path
connected, locally connected, not first countable, separable, lindelöf? -/
def OtherPropertiesRowMUA8x204UrysohnAndNotRegularAndConnectedAndNotPathConneHDFFA3E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(RegularSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T25Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₁, normal, not connected, not totally disconnected, separable, not lindelöf, countably
compact, not sequentially compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 1 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₁, normal, not connected, not totally
disconnected, separable, not lindelöf, countably compact, not sequentially compact? -/
def OtherPropertiesRowMUA8x205T1AndNormalAndNotConnectedAndNotTotallyDisconneH993ED7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      T1Space X ∧
      ¬(TotallyDisconnectedSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): not t₀, normal, connected, locally connected, not locally path connected, separable, not
lindelöf, countably compact, not sequentially compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is not t₀, normal,
connected, locally connected, not locally path connected, separable, not lindelöf, countably
compact, not sequentially compact? -/
def OtherPropertiesRowMUA9x206NotT0AndNormalAndConnectedAndLocallyConnectedAnHC91058 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(LindelofSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      ¬(T0Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not t₁, not connected, locally connected, not locally path connected, not first
countable, separable, lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 9, 3 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not t₁, not connected,
locally connected, not locally path connected, not first countable, separable, lindelöf, not
σ-compact? -/
def OtherPropertiesRowMUA9x207T0AndNotT1AndNotConnectedAndLocallyConnectedAndH8C64C8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X) ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, normal, not connected, locally connected, not locally path connected, first
countable, not second countable, separable, compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, normal, not
connected, locally connected, not locally path connected, first countable, not second countable,
separable, compact? -/
def OtherPropertiesRowMUA9x208T0AndNormalAndNotConnectedAndLocallyConnectedAnH42FD0A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      ¬(PreconnectedSpace X) ∧
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, normal, not completely normal, not connected, locally path connected, not first
countable, not separable, σ-compact, not weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 9, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀,
normal, not completely normal, not connected, locally path connected, not first countable, not
separable, σ-compact, not weakly locally compact? -/
def OtherPropertiesRowMUA9x209T0AndNormalAndNotCompletelyNormalAndNotConnecteH25B84B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LocallyPathConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      T0Space X ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not t₁, normal, connected, not locally connected, first countable, separable, not
lindelöf, not countably compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 9, 1 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₀, not t₁, normal, connected, not locally
connected, first countable, separable, not lindelöf, not countably compact? -/
def OtherPropertiesRowMUA9x210T0AndNotT1AndNormalAndConnectedAndNotLocallyConH30EE17 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      ¬(T1Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₁, not hausdorff, connected, not path connected, not locally connected, first
countable, not separable, lindelöf, not compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 9, 1 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₁, not hausdorff, connected,
not path connected, not locally connected, first countable, not separable, lindelöf, not compact?
-/
def OtherPropertiesRowMUA9x211T1AndNotT2AndConnectedAndNotPathConnectedAndNotH25F65B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T1Space X ∧
      ¬(T2Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): not regular, normal, not completely normal, not connected, locally connected, not
locally path connected, not first countable, not separable, lindelöf, not weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 10, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is not regular, normal, not completely normal, not connected, locally
connected, not locally path connected, not first countable, not separable, lindelöf, not weakly
locally compact? -/
def OtherPropertiesRowMUA10x212NotRegularAndNormalAndNotCompletelyNormalAndNoHB74309 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(RegularSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): not t₀, normal, not completely normal, connected, locally path connected, first
countable, not separable, lindelöf, not compact, weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 10, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is not t₀,
normal, not completely normal, connected, locally path connected, first countable, not separable,
lindelöf, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA10x213NotT0AndNormalAndNotCompletelyNormalAndConnectHA6BC03 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(T0Space X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): t₀, not t₁, normal, not completely normal, not connected, not locally connected, first
countable, separable, not lindelöf, not weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 10, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not
t₁, normal, not completely normal, not connected, not locally connected, first countable,
separable, not lindelöf, not weakly locally compact? -/
def OtherPropertiesRowMUA10x214T0AndNotT1AndNormalAndNotCompletelyNormalAndNoH79242D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      ¬(T1Space X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 11): not t₀, not regular, normal, not completely normal, connected, locally connected, first
countable, not separable, lindelöf, not compact, weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 11, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is not t₀,
not regular, normal, not completely normal, connected, locally connected, first countable, not
separable, lindelöf, not compact, weakly locally compact? -/
def OtherPropertiesRowMUA11x215NotT0AndNotRegularAndNormalAndNotCompletelyNorHE5D74C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      ¬(CompletelyNormalSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(RegularSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(T0Space X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 4): locally path connected, zero-dimensional, not second countable, lindelöf
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is locally path connected, zero-dimensional, not second countable,
lindelöf? -/
def OtherPropertiesRowMUA4x216LocallyPathConnectedAndZeroDimensionalAndNotSecH4AA794 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LindelofSpace X ∧
      LocallyPathConnectedSpace X ∧
      ¬(SecondCountableTopology X) ∧
      ZeroDimensionalSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): hausdorff, not perfectly normal, connected, not locally path connected, first countable,
separable, not compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 1 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is hausdorff, not perfectly
normal, connected, not locally path connected, first countable, separable, not compact, weakly
locally compact? -/
def OtherPropertiesRowMUA8x217T2AndNotPerfectlyNormalAndConnectedAndNotLocallHC83F5B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(PerfectlyNormalSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T2Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): normal, path connected, not locally connected, separable, not σ-compact, not
sequentially compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 7, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is normal, path connected, not
locally connected, separable, not σ-compact, not sequentially compact, weakly locally compact? -/
def OtherPropertiesRowMUA7x218NormalAndPathConnectedAndNotLocallyConnectedAndHE4CD55 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      ¬(SigmaCompactSpace X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₀, completely normal, locally path connected, not first countable, separable, not
lindelöf, countably compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 1 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₀, completely normal, locally path connected,
not first countable, separable, not lindelöf, countably compact? -/
def OtherPropertiesRowMUA7x219T0AndCompletelyNormalAndLocallyPathConnectedAndHCF5FEB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      CountablyCompactSpace X ∧
      ¬(FirstCountableTopology X) ∧
      ¬(LindelofSpace X) ∧
      LocallyPathConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): completely regular, locally path connected, first countable, not separable, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 14 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is completely regular, locally path connected, first countable, not
separable, σ-compact? -/
def OtherPropertiesRowMUA5x220CompletelyRegularAndLocallyPathConnectedAndFirsH3B800E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyRegularSpace X ∧
      FirstCountableTopology X ∧
      LocallyPathConnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): not urysohn, totally disconnected, first countable, not separable, σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is not urysohn, totally disconnected, first countable, not separable,
σ-compact? -/
def OtherPropertiesRowMUA5x221NotUrysohnAndTotallyDisconnectedAndFirstCountabHD63D43 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      TotallyDisconnectedSpace X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 5): t₁, perfectly normal, locally path connected, not metrizable, weakly locally compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 5, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is t₁, perfectly normal, locally path connected, not metrizable, weakly
locally compact? -/
def OtherPropertiesRowMUA5x222T1AndPerfectlyNormalAndLocallyPathConnectedAndNHC20CAC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyPathConnectedSpace X ∧
      ¬(TopologicalSpace.MetrizableSpace X) ∧
      PerfectlyNormalSpace X ∧
      T1Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): normal, path connected, locally connected, not locally path connected, separable, not
compact, sequentially compact, weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is normal, path
connected, locally connected, not locally path connected, separable, not compact, sequentially
compact, weakly locally compact? -/
def OtherPropertiesRowMUA8x223NormalAndPathConnectedAndLocallyConnectedAndNotHE772D9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      SeqCompactSpace X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₁, path connected, not locally connected, first countable, not separable, σ-compact,
not countably compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 8, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₁, path connected, not locally
connected, first countable, not separable, σ-compact, not countably compact, weakly locally
compact? -/
def OtherPropertiesRowMUA8x224T1AndPathConnectedAndNotLocallyConnectedAndFirsH7E711D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      T1Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₁, normal, not path connected, not totally separated, separable, not compact, countably
compact, not sequentially compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 1 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₁, normal, not path connected, not totally
separated, separable, not compact, countably compact, not sequentially compact? -/
def OtherPropertiesRowMUA8x225T1AndNormalAndNotPathConnectedAndNotTotallySepaH283B6F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CountablyCompactSpace X ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      T1Space X ∧
      ¬(TotallySeparatedSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 11): not t₀, not completely regular, normal, not completely normal, path connected, locally
connected, first countable, not separable, σ-compact, not countably compact, weakly locally
compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 11, 1 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is not t₀, not completely regular, normal, not completely
normal, path connected, locally connected, first countable, not separable, σ-compact, not
countably compact, weakly locally compact? -/
def OtherPropertiesRowMUA11x226NotT0AndNotCompletelyRegularAndNormalAndNotComH4FD19A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(CompletelyRegularSpace X) ∧
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      ¬(T0Space X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not hausdorff, normal, path connected, not locally connected, first countable,
separable, not lindelöf, not sequentially compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not hausdorff,
normal, path connected, not locally connected, first countable, separable, not lindelöf, not
sequentially compact? -/
def OtherPropertiesRowMUA9x227T0AndNotT2AndNormalAndPathConnectedAndNotLocallHA3CA25 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not hausdorff, completely normal, not connected, locally connected, not locally path
connected, not first countable, lindelöf, not weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 9, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not
hausdorff, completely normal, not connected, locally connected, not locally path connected, not
first countable, lindelöf, not weakly locally compact? -/
def OtherPropertiesRowMUA9x228T0AndNotT2AndCompletelyNormalAndNotConnectedAndHF78155 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      T0Space X ∧
      ¬(T2Space X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): not completely regular, normal, not completely normal, not path connected, locally
connected, not locally path connected, not first countable, not separable, σ-compact, not weakly
locally compact [steen-seebach-2e, Other properties: countability, compactness, separation, and
connectedness minimal unrealised assignment (size 10, 1 open rows); Type A (ZFC)]. Does there
exist in ZFC a topological space that is not completely regular, normal, not completely normal,
not path connected, locally connected, not locally path connected, not first countable, not
separable, σ-compact, not weakly locally compact? -/
def OtherPropertiesRowMUA10x229NotCompletelyRegularAndNormalAndNotCompletelyNH06CFD3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(CompletelyRegularSpace X) ∧
      ¬(FirstCountableTopology X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): t₀, not hausdorff, normal, not completely normal, not connected, locally connected,
first countable, not separable, lindelöf, not σ-compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 10, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not hausdorff,
normal, not completely normal, not connected, locally connected, first countable, not separable,
lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA10x231T0AndNotT2AndNormalAndNotCompletelyNormalAndNoH3204C1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      NormalSpace X ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SigmaCompactSpace X) ∧
      T0Space X ∧
      ¬(T2Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): t₀, completely normal, locally connected, not locally path connected, separable, not
compact, sequentially compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is t₀, completely normal, locally connected, not
locally path connected, separable, not compact, sequentially compact? -/
def OtherPropertiesRowMUA7x232T0AndCompletelyNormalAndLocallyConnectedAndNotLH9E6AC0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CompletelyNormalSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SeqCompactSpace X ∧
      T0Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 7): urysohn, not completely regular, connected, not path connected, separable, countably
compact, not sequentially compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 7, 1 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is urysohn, not completely regular, connected,
not path connected, separable, countably compact, not sequentially compact? -/
def OtherPropertiesRowMUA7x233UrysohnAndNotCompletelyRegularAndConnectedAndNoH78013B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyRegularSpace X) ∧
      PreconnectedSpace X ∧
      CountablyCompactSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      T25Space X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, normal, not path connected, not locally connected, first countable, separable,
sequentially compact, not weakly locally compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 8, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, normal, not
path connected, not locally connected, first countable, separable, sequentially compact, not
weakly locally compact? -/
def OtherPropertiesRowMUA8x234T0AndNormalAndNotPathConnectedAndNotLocallyConnH2DA195 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SeqCompactSpace X ∧
      T0Space X ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): not t₀, normal, path connected, locally connected, not locally path connected,
separable, not compact, countably compact, not sequentially compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 9, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is not t₀,
normal, path connected, locally connected, not locally path connected, separable, not compact,
countably compact, not sequentially compact? -/
def OtherPropertiesRowMUA9x236NotT0AndNormalAndPathConnectedAndLocallyConnectH325D8E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      CountablyCompactSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SeqCompactSpace X) ∧
      ¬(T0Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₁, not hausdorff, connected, not path connected, not locally connected, first
countable, not separable, σ-compact, not countably compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₁, not hausdorff,
connected, not path connected, not locally connected, first countable, not separable, σ-compact,
not countably compact? -/
def OtherPropertiesRowMUA9x238T1AndNotT2AndConnectedAndNotPathConnectedAndNotHA97F99 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      ¬(CountablyCompactSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      SigmaCompactSpace X ∧
      T1Space X ∧
      ¬(T2Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): not completely regular, normal, not completely normal, not connected, locally
connected, not locally path connected, not second countable, separable, lindelöf, not σ-compact
[steen-seebach-2e, Other properties: countability, compactness, separation, and connectedness
minimal unrealised assignment (size 10, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a
topological space that is not completely regular, normal, not completely normal, not connected,
locally connected, not locally path connected, not second countable, separable, lindelöf, not
σ-compact? -/
def OtherPropertiesRowMUA10x239NotCompletelyRegularAndNormalAndNotCompletelyNH0391EA : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      ¬(CompletelyRegularSpace X) ∧
      ¬(PreconnectedSpace X) ∧
      LindelofSpace X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 10): t₀, not hausdorff, normal, not completely normal, not path connected, not locally
connected, first countable, separable, not lindelöf, not weakly locally compact [steen-seebach-2e,
Other properties: countability, compactness, separation, and connectedness minimal unrealised
assignment (size 10, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that
is t₀, not hausdorff, normal, not completely normal, not path connected, not locally connected,
first countable, separable, not lindelöf, not weakly locally compact? -/
def OtherPropertiesRowMUA10x240T0AndNotT2AndNormalAndNotCompletelyNormalAndNoHB9B0C7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompletelyNormalSpace X) ∧
      FirstCountableTopology X ∧
      ¬(LindelofSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      ¬(T2Space X) ∧
      ¬(WeaklyLocallyCompactSpace X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): t₀, completely normal, not path connected, locally connected, not locally path
connected, not first countable, separable, weakly locally compact [steen-seebach-2e, Other
properties: countability, compactness, separation, and connectedness minimal unrealised assignment
(size 8, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀,
completely normal, not path connected, locally connected, not locally path connected, not first
countable, separable, weakly locally compact? -/
def OtherPropertiesRowMUA8x241T0AndCompletelyNormalAndNotPathConnectedAndLocaH3A7D1F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompletelyNormalSpace X ∧
      ¬(FirstCountableTopology X) ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 8): hausdorff, not urysohn, connected, not path connected, first countable, not separable,
lindelöf, not σ-compact [steen-seebach-2e, Other properties: countability, compactness,
separation, and connectedness minimal unrealised assignment (size 8, 2 open rows); Type A (ZFC)].
Does there exist in ZFC a topological space that is hausdorff, not urysohn, connected, not path
connected, first countable, not separable, lindelöf, not σ-compact? -/
def OtherPropertiesRowMUA8x242T2AndNotUrysohnAndConnectedAndNotPathConnectedAH6EA13B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      LindelofSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      ¬(SigmaCompactSpace X) ∧
      T2Space X ∧
      ¬(T25Space X)

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, not t₁, connected, not path connected, not locally connected, first countable, not
separable, not compact, weakly locally compact [steen-seebach-2e, Other properties: countability,
compactness, separation, and connectedness minimal unrealised assignment (size 9, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, not t₁, connected, not path
connected, not locally connected, first countable, not separable, not compact, weakly locally
compact? -/
def OtherPropertiesRowMUA9x244T0AndNotT1AndConnectedAndNotPathConnectedAndNotH3983AE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      PreconnectedSpace X ∧
      FirstCountableTopology X ∧
      ¬(LocallyConnectedSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(TopologicalSpace.SeparableSpace X) ∧
      T0Space X ∧
      ¬(T1Space X) ∧
      WeaklyLocallyCompactSpace X

/-- Other properties: countability, compactness, separation, and connectedness Open Row Frontier
(size 9): t₀, normal, not path connected, locally connected, not locally path connected, first
countable, not second countable, separable, compact [steen-seebach-2e, Other properties:
countability, compactness, separation, and connectedness minimal unrealised assignment (size 9, 1
open rows); Type A (ZFC)]. Does there exist in ZFC a topological space that is t₀, normal, not
path connected, locally connected, not locally path connected, first countable, not second
countable, separable, compact? -/
def OtherPropertiesRowMUA9x245T0AndNormalAndNotPathConnectedAndLocallyConnectH4B3CEC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      FirstCountableTopology X ∧
      LocallyConnectedSpace X ∧
      ¬(LocallyPathConnectedSpace X) ∧
      NormalSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      ¬(SecondCountableTopology X) ∧
      TopologicalSpace.SeparableSpace X ∧
      T0Space X

/-- Polish spaces Open Row Frontier (size 3): connected, not finite-dimensional, weakly
infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 540 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is connected, not finite-dimensional, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x001ConnectedAndNotFiniteDimensionalAndWeaklyInfiniteDHBB8CAF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, not dimension at most
one, weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 448 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is totally path disconnected, not dimension at most one, weakly
infinite-dimensional? -/
def PolishSpacesRowMUA3x002TotallyPathDisconnectedAndNotDimAtMostOneAndWeaklyH14E460 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, not finite-dimensional, weakly
infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 352 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is path connected, not finite-dimensional, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x003PathConnectedAndNotFiniteDimensionalAndWeaklyInfinHAC314C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, not dimension at most
one, countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 306 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is totally path disconnected, not dimension at most one,
countable-dimensional? -/
def PolishSpacesRowMUA3x004TotallyPathDisconnectedAndNotDimAtMostOneAndCountaHD5B607 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): not punctiform, has a countable dispersion set,
nowhere locally compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 314 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not punctiform, has a countable dispersion set, nowhere locally compact?
-/
def PolishSpacesRowMUA3x005NotPunctiformAndHasCountableDispersionSetAndNowherHA347E9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      ¬(TopologyByExample.PunctiformSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally connected, not contractible, rigid
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 240 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not locally connected, not contractible, rigid? -/
def PolishSpacesRowMUA3x006NotLocallyConnectedAndNotContractibleAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, not σ-compact, finite-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 200 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
path connected, not σ-compact, finite-dimensional? -/
def PolishSpacesRowMUA3x007PathConnectedAndNotSigmaCompactAndFiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Polish spaces Open Row Frontier (size 3): not compact, homogeneous, not countable dense
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 237
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is not compact, homogeneous, not countable dense homogeneous? -/
def PolishSpacesRowMUA3x008NotCompactAndHomogeneousAndNotCountableDenseHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has a countable dispersion set, fixed-point
property, not compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 246 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not has a countable dispersion set, fixed-point property, not compact?
-/
def PolishSpacesRowMUA3x009NotHasCountableDispersionSetAndFixedPointPropertyAHF557BD : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally connected, not fixed-point property,
rigid [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 220 open
rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space
that is not locally connected, not fixed-point property, rigid? -/
def PolishSpacesRowMUA3x010NotLocallyConnectedAndNotFixedPointPropertyAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, not zero-dimensional,
bihomogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
264 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is totally path disconnected, not zero-dimensional, bihomogeneous? -/
def PolishSpacesRowMUA3x011TotallyPathDisconnectedAndNotZeroDimensionalAndBihH6A04AE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X ∧
      ¬(ZeroDimensionalSpace X)

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, not has an isolated
point, not finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 277 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is has a countable dispersion set, not has an isolated point, not
finite-dimensional? -/
def PolishSpacesRowMUA3x012HasCountableDispersionSetAndNotHasIsolatedPointAndH32937D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): bihomogeneous, not countable dense homogeneous, not
admits a topological group structure [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 179 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is bihomogeneous, not countable dense homogeneous, not admits a
topological group structure? -/
def PolishSpacesRowMUA3x013BihomogeneousAndNotCountableDenseHomogeneousAndNotHFED566 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, countable dense
homogeneous, not linearly orderable [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 198 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is totally path disconnected, countable dense homogeneous, not
linearly orderable? -/
def PolishSpacesRowMUA3x014TotallyPathDisconnectedAndCountableDenseHomogeneouH493E7D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): locally connected, not σ-compact, finite-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 164 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
locally connected, not σ-compact, finite-dimensional? -/
def PolishSpacesRowMUA3x015LocallyConnectedAndNotSigmaCompactAndFiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Polish spaces Open Row Frontier (size 3): not path connected, totally path disconnected, rigid
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 222 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not path connected, totally path disconnected, rigid? -/
def PolishSpacesRowMUA3x016NotPathConnectedAndTotallyPathDisconnectedAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, homogeneous, not countable dense
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 252
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is path connected, homogeneous, not countable dense homogeneous? -/
def PolishSpacesRowMUA3x017PathConnectedAndHomogeneousAndNotCountableDenseHomH415EAB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally connected, fixed-point property, not
dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 221 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not locally connected, fixed-point property, not dimension at most one?
-/
def PolishSpacesRowMUA3x018NotLocallyConnectedAndFixedPointPropertyAndNotDimAH9C2BD5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): locally connected, not has a countable dispersion
set, dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 105 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is locally connected, not has a countable dispersion set,
dimension at most one? -/
def PolishSpacesRowMUA3x019LocallyConnectedAndNotHasCountableDispersionSetAndH2B7D97 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not connected, homogeneous, not finite-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 112 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not connected, homogeneous, not finite-dimensional? -/
def PolishSpacesRowMUA3x020NotConnectedAndHomogeneousAndNotFiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): locally connected, has a countable dispersion set,
not locally compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
3, 217 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is locally connected, has a countable dispersion set, not locally compact?
-/
def PolishSpacesRowMUA3x021LocallyConnectedAndHasCountableDispersionSetAndNotHA047A4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(LocallyCompactSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): countable dense homogeneous, not finite-dimensional,
weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 120 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is countable dense homogeneous, not finite-dimensional, weakly
infinite-dimensional? -/
def PolishSpacesRowMUA3x022CountableDenseHomogeneousAndNotFiniteDimensionalAnH0708CE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, not has a countable dispersion set,
dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 126 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is path connected, not has a countable dispersion set, dimension at most
one? -/
def PolishSpacesRowMUA3x023PathConnectedAndNotHasCountableDispersionSetAndDimHB83742 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has an isolated point, not
countable-dimensional, weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 3, 206 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is not has an isolated point, not
countable-dimensional, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x026NotHasIsolatedPointAndNotCountableDimensionalAndWeH1A47B8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): not punctiform, nowhere locally compact,
finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
3, 163 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not punctiform, nowhere locally compact, finite-dimensional? -/
def PolishSpacesRowMUA3x027NotPunctiformAndNowhereLocallyCompactAndFiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      ¬(TopologyByExample.PunctiformSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally compact, rigid, weakly
infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 138 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not locally compact, rigid, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x028NotLocallyCompactAndRigidAndWeaklyInfiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, bihomogeneous, not
countable dense homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 180 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is totally path disconnected, bihomogeneous, not countable dense
homogeneous? -/
def PolishSpacesRowMUA3x029TotallyPathDisconnectedAndBihomogeneousAndNotCountH2ABE74 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): not path connected, bihomogeneous, not admits a
topological group structure [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 154 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not path connected, bihomogeneous, not admits a topological
group structure? -/
def PolishSpacesRowMUA3x030NotPathConnectedAndBihomogeneousAndNotAdmitsTopoloH4BAB66 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 2): biconnected, not finite-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 2, 27 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
biconnected, not finite-dimensional? -/
def PolishSpacesRowMUA2x031BiconnectedAndNotFiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BiconnectedSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not biconnected, fixed-point property, not σ-compact
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 136 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not biconnected, fixed-point property, not σ-compact? -/
def PolishSpacesRowMUA3x032NotBiconnectedAndFixedPointPropertyAndNotSigmaCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Polish spaces Open Row Frontier (size 3): contractible, not fixed-point property, compact
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 60 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
contractible, not fixed-point property, compact? -/
def PolishSpacesRowMUA3x033ContractibleAndNotFixedPointPropertyAndCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, has a countable dispersion set, not
locally compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
266 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is path connected, has a countable dispersion set, not locally compact? -/
def PolishSpacesRowMUA3x034PathConnectedAndHasCountableDispersionSetAndNotLocHC7D2E9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not path connected, not has an isolated point, rigid
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 177 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not path connected, not has an isolated point, rigid? -/
def PolishSpacesRowMUA3x035NotPathConnectedAndNotHasIsolatedPointAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not contractible, not compact, locally
compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 4, 18 open
rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space
that is connected, not contractible, not compact, locally compact? -/
def PolishSpacesRowMUA4x036ConnectedAndNotContractibleAndNotCompactAndLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(ContractibleSpace X) ∧
      LocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has a countable dispersion set, countable dense
homogeneous, dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 55 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not has a countable dispersion set, countable dense
homogeneous, dimension at most one? -/
def PolishSpacesRowMUA3x037NotHasCountableDispersionSetAndCountableDenseHomogH0E7278 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 2): biconnected, not countable-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 2, 18 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
biconnected, not countable-dimensional? -/
def PolishSpacesRowMUA2x038BiconnectedAndNotCountableDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BiconnectedSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): locally connected, not countable-dimensional, weakly
infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 146 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is locally connected, not countable-dimensional, weakly
infinite-dimensional? -/
def PolishSpacesRowMUA3x039LocallyConnectedAndNotCountableDimensionalAndWeaklH2D1F34 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): not connected, bihomogeneous, not countable dense
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 102
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is not connected, bihomogeneous, not countable dense homogeneous? -/
def PolishSpacesRowMUA3x040NotConnectedAndBihomogeneousAndNotCountableDenseHoH54448E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, not dimension at
most one, weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 3, 278 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is has a countable dispersion set, not dimension at
most one, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x041HasCountableDispersionSetAndNotDimAtMostOneAndWeakH659DB0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): not path connected, biconnected, not has a
dispersion point [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
14 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not path connected, biconnected, not has a dispersion point? -/
def PolishSpacesRowMUA3x042NotPathConnectedAndBiconnectedAndNotHasDispersionPoint : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BiconnectedSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HasDispersionPoint X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): countable dense homogeneous, not finite-dimensional,
countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 61 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is countable dense homogeneous, not finite-dimensional,
countable-dimensional? -/
def PolishSpacesRowMUA3x043CountableDenseHomogeneousAndNotFiniteDimensionalAnH6742F3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): path connected, not fixed-point property, locally
compact, not finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 13 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is path connected, not fixed-point property, locally compact, not
finite-dimensional? -/
def PolishSpacesRowMUA4x045PathConnectedAndNotFixedPointPropertyAndLocallyComH84B380 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      LocallyCompactSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not path connected, totally path
disconnected, not fixed-point property [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 4, 12 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is connected, not path connected, totally path
disconnected, not fixed-point property? -/
def PolishSpacesRowMUA4x046ConnectedAndNotPathConnectedAndTotallyPathDisconneH35F2D0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): not compact, homogeneous, not admits a topological
group structure [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
205 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not compact, homogeneous, not admits a topological group structure? -/
def PolishSpacesRowMUA3x047NotCompactAndHomogeneousAndNotAdmitsTopologicalGroH0BF429 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, fixed-point property, not
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 96
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is totally path disconnected, fixed-point property, not homogeneous? -/
def PolishSpacesRowMUA3x048TotallyPathDisconnectedAndFixedPointPropertyAndNotHF7DC85 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not biconnected, totally path
disconnected, not homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 12 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not biconnected, totally path disconnected, not
homogeneous? -/
def PolishSpacesRowMUA4x049ConnectedAndNotBiconnectedAndTotallyPathDisconnectH7E5E79 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, not has an isolated
point, not countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 175 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is has a countable dispersion set, not has an isolated point, not
countable-dimensional? -/
def PolishSpacesRowMUA3x050HasCountableDispersionSetAndNotHasIsolatedPointAndH619B8F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally compact, σ-compact, rigid
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 104 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not locally compact, σ-compact, rigid? -/
def PolishSpacesRowMUA3x051NotLocallyCompactAndSigmaCompactAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not locally connected, not dimension at
most one, finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 10 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not locally connected, not dimension at most one,
finite-dimensional? -/
def PolishSpacesRowMUA4x052ConnectedAndNotLocallyConnectedAndNotDimAtMostOneAHBEDAF2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has a countable dispersion set, nowhere locally
compact, finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 94 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not has a countable dispersion set, nowhere locally compact,
finite-dimensional? -/
def PolishSpacesRowMUA3x053NotHasCountableDispersionSetAndNowhereLocallyCompaH5DD7D1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not connected, not has an isolated point, rigid
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 95 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not connected, not has an isolated point, rigid? -/
def PolishSpacesRowMUA3x054NotConnectedAndNotHasIsolatedPointAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not connected, totally path disconnected, not
punctiform, has a countable dispersion set [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 4, 9 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is not connected, totally path disconnected, not
punctiform, has a countable dispersion set? -/
def PolishSpacesRowMUA4x055NotConnectedAndTotallyPathDisconnectedAndNotPunctiH0513E4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.PunctiformSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): totally path disconnected, not punctiform, has a
countable dispersion set, not fixed-point property [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 4, 9 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is totally path disconnected, not
punctiform, has a countable dispersion set, not fixed-point property? -/
def PolishSpacesRowMUA4x056TotallyPathDisconnectedAndNotPunctiformAndHasCountH3B791E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      ¬(TopologyByExample.PunctiformSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): path connected, not fixed-point property, locally
compact, not countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 13 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is path connected, not fixed-point property, locally compact, not
countable-dimensional? -/
def PolishSpacesRowMUA4x057PathConnectedAndNotFixedPointPropertyAndLocallyComH722DF3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      LocallyCompactSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally connected, not linearly orderable,
embeddable in the real line [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 8 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not locally connected, not linearly orderable, embeddable in
the real line? -/
def PolishSpacesRowMUA3x058NotLocallyConnectedAndNotLinearlyOrderableAndEmbedHA6A0DB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.EmbeddableInRealLine X ∧
      (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): locally connected, nowhere locally compact, not
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 110
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is locally connected, nowhere locally compact, not homogeneous? -/
def PolishSpacesRowMUA3x059LocallyConnectedAndNowhereLocallyCompactAndNotHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally connected, rigid, weakly
infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 182 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not locally connected, rigid, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x060NotLocallyConnectedAndRigidAndWeaklyInfiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 4): path connected, not contractible, not compact,
finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
4, 9 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is path connected, not contractible, not compact, finite-dimensional? -/
def PolishSpacesRowMUA4x061PathConnectedAndNotContractibleAndNotCompactAndFinHEFBAB3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not countable dense homogeneous, not linearly
orderable, embeddable in the real line [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 3, 8 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is not countable dense homogeneous, not linearly
orderable, embeddable in the real line? -/
def PolishSpacesRowMUA3x062NotCountableDenseHomogeneousAndNotLinearlyOrderablHD28C62 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.EmbeddableInRealLine X ∧
      (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not compact, bihomogeneous, not admits a topological
group structure [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
167 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not compact, bihomogeneous, not admits a topological group structure? -/
def PolishSpacesRowMUA3x063NotCompactAndBihomogeneousAndNotAdmitsTopologicalGH45FE3B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, fixed-point property, not
bihomogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 96
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is totally path disconnected, fixed-point property, not bihomogeneous? -/
def PolishSpacesRowMUA3x064TotallyPathDisconnectedAndFixedPointPropertyAndNotHA0F084 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, nowhere locally compact, not
bihomogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
160 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is path connected, nowhere locally compact, not bihomogeneous? -/
def PolishSpacesRowMUA3x065PathConnectedAndNowhereLocallyCompactAndNotBihomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, not finite-dimensional,
weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 292 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is totally path disconnected, not finite-dimensional, weakly
infinite-dimensional? -/
def PolishSpacesRowMUA3x066TotallyPathDisconnectedAndNotFiniteDimensionalAndWH7F8D1A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not locally connected, not dimension at
most one, countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 10 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not locally connected, not dimension at most one,
countable-dimensional? -/
def PolishSpacesRowMUA4x067ConnectedAndNotLocallyConnectedAndNotDimAtMostOneAH98DBEE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 5): locally connected, locally compact, not has an
isolated point, not homogeneous, countable dense homogeneous [kechris-1995-classical-dst, Polish
spaces minimal unrealised assignment (size 5, 6 open rows); Type A (ZFC)]. Does there exist in ZFC
a completely metrizable separable topological space that is locally connected, locally compact,
not has an isolated point, not homogeneous, countable dense homogeneous? -/
def PolishSpacesRowMUA5x068LocallyConnectedAndLocallyCompactAndNotHasIsolatedH3C675B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      LocallyCompactSpace X ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not contractible, fixed-point property, not
finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
3, 149 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not contractible, fixed-point property, not finite-dimensional? -/
def PolishSpacesRowMUA3x069NotContractibleAndFixedPointPropertyAndNotFiniteDiH6C066C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, not countable dense
homogeneous, admits a topological group structure [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 3, 45 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is has a countable dispersion set, not
countable dense homogeneous, admits a topological group structure? -/
def PolishSpacesRowMUA3x070HasCountableDispersionSetAndNotCountableDenseHomogH3A2065 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.AdmitsTopologicalGroupStructure X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not connected, bihomogeneous, not
countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 58 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not connected, bihomogeneous, not countable-dimensional? -/
def PolishSpacesRowMUA3x071NotConnectedAndBihomogeneousAndNotCountableDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 5): locally connected, σ-compact, not has an isolated
point, not bihomogeneous, countable dense homogeneous [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 5, 6 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is locally connected, σ-compact, not has an
isolated point, not bihomogeneous, countable dense homogeneous? -/
def PolishSpacesRowMUA5x072LocallyConnectedAndSigmaCompactAndNotHasIsolatedPoHD1954A : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, not dimension at
most one, countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 211 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is has a countable dispersion set, not dimension at most one,
countable-dimensional? -/
def PolishSpacesRowMUA3x073HasCountableDispersionSetAndNotDimAtMostOneAndCounHB697C6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): connected, not finite-dimensional,
countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 270 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is connected, not finite-dimensional, countable-dimensional? -/
def PolishSpacesRowMUA3x074ConnectedAndNotFiniteDimensionalAndCountableDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, not locally compact, dimension at
most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 132
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is path connected, not locally compact, dimension at most one? -/
def PolishSpacesRowMUA3x075PathConnectedAndNotLocallyCompactAndDimAtMostOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): path connected, not biconnected, not contractible,
rigid [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 4, 5 open
rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space
that is path connected, not biconnected, not contractible, rigid? -/
def PolishSpacesRowMUA4x076PathConnectedAndNotBiconnectedAndNotContractibleAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): rigid, not finite-dimensional, weakly
infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 106 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is rigid, not finite-dimensional, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x077RigidAndNotFiniteDimensionalAndWeaklyInfiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): totally disconnected, not totally separated, not
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 45
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is totally disconnected, not totally separated, not homogeneous? -/
def PolishSpacesRowMUA3x078TotallyDisconnectedAndNotTotallySeparatedAndNotHomHE4BAD9 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TotallyDisconnectedSpace X ∧
      ¬(TotallySeparatedSpace X)

/-- Polish spaces Open Row Frontier (size 3): not path connected, biconnected, fixed-point
property [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 10 open
rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space
that is not path connected, biconnected, fixed-point property? -/
def PolishSpacesRowMUA3x079NotPathConnectedAndBiconnectedAndFixedPointProperty : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BiconnectedSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not connected, not locally connected, not totally
path disconnected, homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not connected, not locally connected, not totally path
disconnected, homogeneous? -/
def PolishSpacesRowMUA4x080NotConnectedAndNotLocallyConnectedAndNotTotallyPatHBB0DB5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 4): not totally path disconnected, not locally compact,
not countable dense homogeneous, linearly orderable [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is not totally path disconnected, not
locally compact, not countable dense homogeneous, linearly orderable? -/
def PolishSpacesRowMUA4x081NotTotallyPathDisconnectedAndNotLocallyCompactAndNH8DCF00 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 4): not connected, totally path disconnected, locally
compact, not dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not connected, totally path disconnected, locally compact, not
dimension at most one? -/
def PolishSpacesRowMUA4x082NotConnectedAndTotallyPathDisconnectedAndLocallyCoHA4A5E0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      LocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): punctiform, not has a countable dispersion set,
weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 30 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is punctiform, not has a countable dispersion set, weakly
infinite-dimensional? -/
def PolishSpacesRowMUA3x083PunctiformAndNotHasCountableDispersionSetAndWeaklyH2686FE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): not connected, homogeneous, not admits a topological
group structure [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
125 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not connected, homogeneous, not admits a topological group structure? -/
def PolishSpacesRowMUA3x084NotConnectedAndHomogeneousAndNotAdmitsTopologicalGH10236B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): contractible, fixed-point property, not compact
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 121 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
contractible, fixed-point property, not compact? -/
def PolishSpacesRowMUA3x085ContractibleAndFixedPointPropertyAndNotCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not totally disconnected, not locally compact, not
countable dense homogeneous, embeddable in the real line [kechris-1995-classical-dst, Polish
spaces minimal unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC
a completely metrizable separable topological space that is not totally disconnected, not locally
compact, not countable dense homogeneous, embeddable in the real line? -/
def PolishSpacesRowMUA4x086NotTotallyDisconnectedAndNotLocallyCompactAndNotCoH4FED55 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.EmbeddableInRealLine X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TotallyDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 3): not compact, bihomogeneous, not countable dense
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 198
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is not compact, bihomogeneous, not countable dense homogeneous? -/
def PolishSpacesRowMUA3x087NotCompactAndBihomogeneousAndNotCountableDenseHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally disconnected, not totally separated, not
bihomogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 45
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is totally disconnected, not totally separated, not bihomogeneous? -/
def PolishSpacesRowMUA3x088TotallyDisconnectedAndNotTotallySeparatedAndNotBihH2AB7AF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TotallyDisconnectedSpace X ∧
      ¬(TotallySeparatedSpace X)

/-- Polish spaces Open Row Frontier (size 3): locally connected, not locally compact, dimension at
most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 106
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is locally connected, not locally compact, dimension at most one? -/
def PolishSpacesRowMUA3x089LocallyConnectedAndNotLocallyCompactAndDimAtMostOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, bihomogeneous, not countable dense
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 252
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is path connected, bihomogeneous, not countable dense homogeneous? -/
def PolishSpacesRowMUA3x091PathConnectedAndBihomogeneousAndNotCountableDenseHHEA3D55 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not connected, not locally connected, not totally
disconnected, homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not connected, not locally connected, not totally disconnected,
homogeneous? -/
def PolishSpacesRowMUA4x092NotConnectedAndNotLocallyConnectedAndNotTotallyDisH8938C2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TotallyDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 4): totally path disconnected, not fixed-point property,
locally compact, not dimension at most one [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is totally path disconnected, not fixed-point
property, locally compact, not dimension at most one? -/
def PolishSpacesRowMUA4x093TotallyPathDisconnectedAndNotFixedPointPropertyAndH8F8C2E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      LocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not path connected, not compact, locally
compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 4, 5 open
rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space
that is connected, not path connected, not compact, locally compact? -/
def PolishSpacesRowMUA4x094ConnectedAndNotPathConnectedAndNotCompactAndLocallHCC537D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      LocallyCompactSpace X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not has a countable dispersion set, not compact,
locally compact, rigid [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 4, 4 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not has a countable dispersion set, not compact, locally compact, rigid?
-/
def PolishSpacesRowMUA4x095NotHasCountableDispersionSetAndNotCompactAndLocallHB238D2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      LocallyCompactSpace X ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 5): not locally connected, not totally path
disconnected, not compact, locally compact, linearly orderable [kechris-1995-classical-dst, Polish
spaces minimal unrealised assignment (size 5, 3 open rows); Type A (ZFC)]. Does there exist in ZFC
a completely metrizable separable topological space that is not locally connected, not totally
path disconnected, not compact, locally compact, linearly orderable? -/
def PolishSpacesRowMUA5x096NotLocallyConnectedAndNotTotallyPathDisconnectedAnHC6CAD6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
      LocallyCompactSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 5): connected, not path connected, not fixed-point
property, compact, not homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 5, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not path connected, not fixed-point property,
compact, not homogeneous? -/
def PolishSpacesRowMUA5x097ConnectedAndNotPathConnectedAndNotFixedPointProperH533203 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): nowhere locally compact, not dimension at most one,
weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 217 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is nowhere locally compact, not dimension at most one, weakly
infinite-dimensional? -/
def PolishSpacesRowMUA3x098NowhereLocallyCompactAndNotDimAtMostOneAndWeaklyInHFE4232 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): not contractible, fixed-point property, rigid
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 101 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not contractible, fixed-point property, rigid? -/
def PolishSpacesRowMUA3x099NotContractibleAndFixedPointPropertyAndRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not compact, σ-compact, rigid, not dimension at most
one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 4, 4 open
rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space
that is not compact, σ-compact, rigid, not dimension at most one? -/
def PolishSpacesRowMUA4x100NotCompactAndSigmaCompactAndRigidAndNotDimAtMostOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not totally path disconnected, not
contractible, rigid [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
4, 7 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is connected, not totally path disconnected, not contractible, rigid? -/
def PolishSpacesRowMUA4x101ConnectedAndNotTotallyPathDisconnectedAndNotContraH544DD8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 3): not locally connected, not has a countable
dispersion set, rigid [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 225 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not locally connected, not has a countable dispersion set, rigid? -/
def PolishSpacesRowMUA3x102NotLocallyConnectedAndNotHasCountableDispersionSetH78D32E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): countable dense homogeneous, not
countable-dimensional, weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 3, 60 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is countable dense homogeneous, not
countable-dimensional, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x103CountableDenseHomogeneousAndNotCountableDimensionaH0195CF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): not connected, homogeneous, not countable dense
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 119
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is not connected, homogeneous, not countable dense homogeneous? -/
def PolishSpacesRowMUA3x104NotConnectedAndHomogeneousAndNotCountableDenseHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): locally connected, has a countable dispersion set,
not σ-compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
205 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is locally connected, has a countable dispersion set, not σ-compact? -/
def PolishSpacesRowMUA3x105LocallyConnectedAndHasCountableDispersionSetAndNotHD1C4D4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Polish spaces Open Row Frontier (size 5): connected, not path connected, not fixed-point
property, compact, not bihomogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 5, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not path connected, not fixed-point property,
compact, not bihomogeneous? -/
def PolishSpacesRowMUA5x106ConnectedAndNotPathConnectedAndNotFixedPointProperHF68965 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      CompactSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally path disconnected, not punctiform, nowhere
locally compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
140 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is totally path disconnected, not punctiform, nowhere locally compact? -/
def PolishSpacesRowMUA3x107TotallyPathDisconnectedAndNotPunctiformAndNowhereLH466978 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      ¬(TopologyByExample.PunctiformSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 3): connected, not biconnected, punctiform
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 70 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
connected, not biconnected, punctiform? -/
def PolishSpacesRowMUA3x108ConnectedAndNotBiconnectedAndPunctiform : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not connected, totally path disconnected, σ-compact,
not dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not connected, totally path disconnected, σ-compact, not dimension at
most one? -/
def PolishSpacesRowMUA4x109NotConnectedAndTotallyPathDisconnectedAndSigmaCompH8DB798 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): locally connected, compact, not finite-dimensional,
countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is locally connected, compact, not finite-dimensional,
countable-dimensional? -/
def PolishSpacesRowMUA4x110LocallyConnectedAndCompactAndNotFiniteDimensionalAH18F385 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not biconnected, not σ-compact,
finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is connected, not biconnected, not σ-compact, finite-dimensional? -/
def PolishSpacesRowMUA4x111ConnectedAndNotBiconnectedAndNotSigmaCompactAndFinH8FF899 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Polish spaces Open Row Frontier (size 4): connected, not contractible, nowhere locally
compact, not finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not contractible, nowhere locally compact, not
finite-dimensional? -/
def PolishSpacesRowMUA4x112ConnectedAndNotContractibleAndNowhereLocallyCompacH330CBF : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(ContractibleSpace X) ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): locally connected, not contractible, fixed-point
property, not homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is locally connected, not contractible, fixed-point property, not
homogeneous? -/
def PolishSpacesRowMUA4x113LocallyConnectedAndNotContractibleAndFixedPointProH52C819 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not biconnected, has a countable dispersion set,
fixed-point property, homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not biconnected, has a countable dispersion set, fixed-point
property, homogeneous? -/
def PolishSpacesRowMUA4x114NotBiconnectedAndHasCountableDispersionSetAndFixedH5F9328 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 5): locally connected, has a countable dispersion set,
contractible, not rigid, not linearly orderable [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 5, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is locally connected, has a countable dispersion set,
contractible, not rigid, not linearly orderable? -/
def PolishSpacesRowMUA5x115LocallyConnectedAndHasCountableDispersionSetAndConH784A5C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧
      LocallyConnectedSpace X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not has a countable dispersion set, not
compact, dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not has a countable dispersion set, not compact,
dimension at most one? -/
def PolishSpacesRowMUA4x116ConnectedAndNotHasCountableDispersionSetAndNotCompH0DC9A5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): has a countable dispersion set, contractible,
bihomogeneous, not linearly orderable [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is has a countable dispersion set, contractible,
bihomogeneous, not linearly orderable? -/
def PolishSpacesRowMUA4x117HasCountableDispersionSetAndContractibleAndBihomogH4212D7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 5): not totally disconnected, locally compact, not
homogeneous, countable dense homogeneous, linearly orderable [kechris-1995-classical-dst, Polish
spaces minimal unrealised assignment (size 5, 2 open rows); Type A (ZFC)]. Does there exist in ZFC
a completely metrizable separable topological space that is not totally disconnected, locally
compact, not homogeneous, countable dense homogeneous, linearly orderable? -/
def PolishSpacesRowMUA5x118NotTotallyDisconnectedAndLocallyCompactAndNotHomogHE785A3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
      LocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TotallyDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 5): not locally connected, not totally disconnected, not
compact, σ-compact, embeddable in the real line [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 5, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is not locally connected, not totally disconnected,
not compact, σ-compact, embeddable in the real line? -/
def PolishSpacesRowMUA5x119NotLocallyConnectedAndNotTotallyDisconnectedAndNotH9EBDC3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.EmbeddableInRealLine X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X ∧
      ¬(TotallyDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 2): has a dispersion point, not finite-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 2, 6 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
has a dispersion point, not finite-dimensional? -/
def PolishSpacesRowMUA2x120HasDispersionPointAndNotFiniteDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.HasDispersionPoint X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): totally path disconnected, not fixed-point property,
σ-compact, not finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is totally path disconnected, not fixed-point property,
σ-compact, not finite-dimensional? -/
def PolishSpacesRowMUA4x121TotallyPathDisconnectedAndNotFixedPointPropertyAndH2CDB16 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      TopologicalSpace.SeparableSpace X ∧
      SigmaCompactSpace X ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): locally connected, not contractible, fixed-point
property, dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is locally connected, not contractible, fixed-point property,
dimension at most one? -/
def PolishSpacesRowMUA4x122LocallyConnectedAndNotContractibleAndFixedPointProH9F4910 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 5): locally connected, contractible, not rigid, not
embeddable in the real line, dimension at most one [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 5, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is locally connected, contractible, not
rigid, not embeddable in the real line, dimension at most one? -/
def PolishSpacesRowMUA5x123LocallyConnectedAndContractibleAndNotRigidAndNotEmH59C79F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.EmbeddableInRealLine X) ∧
      LocallyConnectedSpace X ∧
      ¬(TopologyByExample.RigidSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): rigid, not finite-dimensional, countable-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 55 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
rigid, not finite-dimensional, countable-dimensional? -/
def PolishSpacesRowMUA3x124RigidAndNotFiniteDimensionalAndCountableDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has a countable dispersion set, rigid, dimension
at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 60
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is not has a countable dispersion set, rigid, dimension at most one? -/
def PolishSpacesRowMUA3x125NotHasCountableDispersionSetAndRigidAndDimAtMostOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has an isolated point, not linearly orderable,
embeddable in the real line [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 5 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not has an isolated point, not linearly orderable, embeddable
in the real line? -/
def PolishSpacesRowMUA3x126NotHasIsolatedPointAndNotLinearlyOrderableAndEmbedH3BEF3F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.EmbeddableInRealLine X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): punctiform, not has a countable dispersion set,
countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 24 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is punctiform, not has a countable dispersion set, countable-dimensional?
-/
def PolishSpacesRowMUA3x127PunctiformAndNotHasCountableDispersionSetAndCountaH580848 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not connected, locally connected, nowhere locally
compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 70 open
rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space
that is not connected, locally connected, nowhere locally compact? -/
def PolishSpacesRowMUA3x128NotConnectedAndLocallyConnectedAndNowhereLocallyCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(PreconnectedSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not contractible, fixed-point property, not
countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 95 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not contractible, fixed-point property, not countable-dimensional? -/
def PolishSpacesRowMUA3x129NotContractibleAndFixedPointPropertyAndNotCountablHD924BE : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has a countable dispersion set, fixed-point
property, not locally compact [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 176 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not has a countable dispersion set, fixed-point property, not
locally compact? -/
def PolishSpacesRowMUA3x130NotHasCountableDispersionSetAndFixedPointPropertyAH3369A1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): path connected, not locally connected, nowhere
locally compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
140 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is path connected, not locally connected, nowhere locally compact? -/
def PolishSpacesRowMUA3x131PathConnectedAndNotLocallyConnectedAndNowhereLocalH6E32C1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not has a countable dispersion set, contractible,
dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 60 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not has a countable dispersion set, contractible, dimension at most one?
-/
def PolishSpacesRowMUA3x132NotHasCountableDispersionSetAndContractibleAndDimAH5DC970 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): locally connected, compact, not finite-dimensional,
weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is locally connected, compact, not finite-dimensional, weakly
infinite-dimensional? -/
def PolishSpacesRowMUA4x133LocallyConnectedAndCompactAndNotFiniteDimensionalAH0DE195 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not contractible, nowhere locally
compact, not countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not contractible, nowhere locally compact, not
countable-dimensional? -/
def PolishSpacesRowMUA4x134ConnectedAndNotContractibleAndNowhereLocallyCompacH26C540 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(ContractibleSpace X) ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, countable dense
homogeneous, not dimension at most one [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 3, 82 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is has a countable dispersion set, countable dense
homogeneous, not dimension at most one? -/
def PolishSpacesRowMUA3x135HasCountableDispersionSetAndCountableDenseHomogeneHD91CF7 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally disconnected, nowhere locally compact, not
homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 26
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is totally disconnected, nowhere locally compact, not homogeneous? -/
def PolishSpacesRowMUA3x136TotallyDisconnectedAndNowhereLocallyCompactAndNotHH6D7F01 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TotallyDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): totally path disconnected, not totally disconnected,
has a countable dispersion set, not finite-dimensional [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is totally path disconnected, not totally
disconnected, has a countable dispersion set, not finite-dimensional? -/
def PolishSpacesRowMUA4x137TotallyPathDisconnectedAndNotTotallyDisconnectedAnHCD7A06 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TotallyDisconnectedSpace X) ∧
      TopologyByExample.TotallyPathDisconnectedSpace X

/-- Polish spaces Open Row Frontier (size 4): totally disconnected, not zero-dimensional, not
nowhere locally compact, not has an isolated point [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is totally disconnected, not
zero-dimensional, not nowhere locally compact, not has an isolated point? -/
def PolishSpacesRowMUA4x138TotallyDisconnectedAndNotZeroDimensionalAndNotNowhHEB808C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TotallyDisconnectedSpace X ∧
      ¬(ZeroDimensionalSpace X)

/-- Polish spaces Open Row Frontier (size 4): locally connected, not homogeneous, countable dense
homogeneous, linearly orderable [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is locally connected, not homogeneous, countable dense
homogeneous, linearly orderable? -/
def PolishSpacesRowMUA4x139LocallyConnectedAndNotHomogeneousAndCountableDenseH6C4CC2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
      LocallyConnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): path connected, not locally connected, not compact,
finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
4, 7 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is path connected, not locally connected, not compact, finite-dimensional?
-/
def PolishSpacesRowMUA4x140PathConnectedAndNotLocallyConnectedAndNotCompactAnH5E433C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): contractible, homogeneous, not admits a topological
group structure, finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is contractible, homogeneous, not admits a topological group
structure, finite-dimensional? -/
def PolishSpacesRowMUA4x141ContractibleAndHomogeneousAndNotAdmitsTopologicalGHB7372F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not biconnected, has a countable dispersion set,
homogeneous, not admits a topological group structure [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is not biconnected, has a countable
dispersion set, homogeneous, not admits a topological group structure? -/
def PolishSpacesRowMUA4x142NotBiconnectedAndHasCountableDispersionSetAndHomogHEA0BAC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      ¬(TopologyByExample.BiconnectedSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 6): not locally connected, not compact, locally compact,
not has an isolated point, not finite-dimensional, countable-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 6, 1 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not locally connected, not compact, locally compact, not has an isolated point, not
finite-dimensional, countable-dimensional? -/
def PolishSpacesRowMUA6x143NotLocallyConnectedAndNotCompactAndLocallyCompactAHE5AC4C : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      LocallyCompactSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not totally separated, punctiform, has a countable
dispersion set, not countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is not totally separated, punctiform, has a countable
dispersion set, not countable-dimensional? -/
def PolishSpacesRowMUA4x144NotTotallySeparatedAndPunctiformAndHasCountableDisHE69F99 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDimensionalSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TotallySeparatedSpace X)

/-- Polish spaces Open Row Frontier (size 4): totally separated, not has an isolated point, not
homogeneous, not linearly orderable [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is totally separated, not has an isolated point, not homogeneous,
not linearly orderable? -/
def PolishSpacesRowMUA4x145TotallySeparatedAndNotHasIsolatedPointAndNotHomogeH471DCD : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      ¬(TopologyByExample.HomogeneousSpace X) ∧
      (¬(∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)) ∧
      TopologicalSpace.SeparableSpace X ∧
      TotallySeparatedSpace X

/-- Polish spaces Open Row Frontier (size 4): not locally connected, contractible, not fixed-point
property, countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is not locally connected, contractible, not fixed-point property,
countable-dimensional? -/
def PolishSpacesRowMUA4x146NotLocallyConnectedAndContractibleAndNotFixedPointH5E5455 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.FixedPointProperty X) ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): not totally path disconnected, bihomogeneous, not
admits a topological group structure, dimension at most one [kechris-1995-classical-dst, Polish
spaces minimal unrealised assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC
a completely metrizable separable topological space that is not totally path disconnected,
bihomogeneous, not admits a topological group structure, dimension at most one? -/
def PolishSpacesRowMUA4x147NotTotallyPathDisconnectedAndBihomogeneousAndNotAdHB9EF4D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 4): contractible, homogeneous, not embeddable in the
real line, dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is contractible, homogeneous, not embeddable in the real line,
dimension at most one? -/
def PolishSpacesRowMUA4x148ContractibleAndHomogeneousAndNotEmbeddableInRealLiH2D28B0 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.EmbeddableInRealLine X) ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): nowhere locally compact, not finite-dimensional,
countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 69 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is nowhere locally compact, not finite-dimensional, countable-dimensional?
-/
def PolishSpacesRowMUA3x149NowhereLocallyCompactAndNotFiniteDimensionalAndCouHD7F2FC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): totally separated, nowhere locally compact, not
bihomogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 10
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is totally separated, nowhere locally compact, not bihomogeneous? -/
def PolishSpacesRowMUA3x150TotallySeparatedAndNowhereLocallyCompactAndNotBihoH31F8DB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.NowhereLocallyCompactSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      TotallySeparatedSpace X

/-- Polish spaces Open Row Frontier (size 3): contractible, not σ-compact, weakly
infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 127 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is contractible, not σ-compact, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x151ContractibleAndNotSigmaCompactAndWeaklyInfiniteDimH82E463 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X) ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 5): not locally connected, not totally path
disconnected, locally compact, countable dense homogeneous, embeddable in the real line
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 5, 2 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not locally connected, not totally path disconnected, locally compact, countable dense
homogeneous, embeddable in the real line? -/
def PolishSpacesRowMUA5x152NotLocallyConnectedAndNotTotallyPathDisconnectedAnH7EB9B5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      TopologyByExample.EmbeddableInRealLine X ∧
      LocallyCompactSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- Polish spaces Open Row Frontier (size 4): connected, not σ-compact, not nowhere locally
compact, countable-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 3 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is connected, not σ-compact, not nowhere locally compact,
countable-dimensional? -/
def PolishSpacesRowMUA4x153ConnectedAndNotSigmaCompactAndNotNowhereLocallyComHF374A1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(TopologyByExample.NowhereLocallyCompactSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Polish spaces Open Row Frontier (size 4): not contractible, fixed-point property, not
bihomogeneous, not dimension at most one [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is not contractible, fixed-point property, not
bihomogeneous, not dimension at most one? -/
def PolishSpacesRowMUA4x154NotContractibleAndFixedPointPropertyAndNotBihomogeH1D646B : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.BihomogeneousSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): contractible, bihomogeneous, not admits a
topological group structure, countable-dimensional [kechris-1995-classical-dst, Polish spaces
minimal unrealised assignment (size 4, 1 open rows); Type A (ZFC)]. Does there exist in ZFC a
completely metrizable separable topological space that is contractible, bihomogeneous, not admits
a topological group structure, countable-dimensional? -/
def PolishSpacesRowMUA4x155ContractibleAndBihomogeneousAndNotAdmitsTopologicaH419A3E : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
      TopologyByExample.BihomogeneousSpace X ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ContractibleSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally connected, rigid, countable-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 158 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not locally connected, rigid, countable-dimensional? -/
def PolishSpacesRowMUA3x156NotLocallyConnectedAndRigidAndCountableDimensional : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDimensionalSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologyByExample.RigidSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, not
finite-dimensional, weakly infinite-dimensional [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 3, 155 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is has a countable dispersion set, not
finite-dimensional, weakly infinite-dimensional? -/
def PolishSpacesRowMUA3x157HasCountableDispersionSetAndNotFiniteDimensionalAnH7E196D : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, countable dense
homogeneous, not finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 54 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is has a countable dispersion set, countable dense homogeneous,
not finite-dimensional? -/
def PolishSpacesRowMUA3x158HasCountableDispersionSetAndCountableDenseHomogeneH675AE5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): has a countable dispersion set, homogeneous, not
countable dense homogeneous [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 3, 143 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is has a countable dispersion set, homogeneous, not countable
dense homogeneous? -/
def PolishSpacesRowMUA3x159HasCountableDispersionSetAndHomogeneousAndNotCountH5C64D5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.CountableDenseHomogeneousSpace X) ∧
      TopologyByExample.HasCountableDispersionSet X ∧
      TopologyByExample.HomogeneousSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not path connected, fixed-point property, not
σ-compact [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3, 80
open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological
space that is not path connected, fixed-point property, not σ-compact? -/
def PolishSpacesRowMUA3x160NotPathConnectedAndFixedPointPropertyAndNotSigmaCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      ¬(SigmaCompactSpace X)

/-- Polish spaces Open Row Frontier (size 3): not path connected, fixed-point property, not
dimension at most one [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment
(size 3, 116 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not path connected, fixed-point property, not dimension at most one? -/
def PolishSpacesRowMUA3x161NotPathConnectedAndFixedPointPropertyAndNotDimAtMostOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.DimAtMostOneSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(TopologyByExample.PathPreconnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): not locally connected, fixed-point property, not
finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size
3, 152 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is not locally connected, fixed-point property, not finite-dimensional? -/
def PolishSpacesRowMUA3x162NotLocallyConnectedAndFixedPointPropertyAndNotFiniHA117B4 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      TopologyByExample.FixedPointProperty X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 3): connected, punctiform, not has a countable
dispersion set [kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 3,
35 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable
topological space that is connected, punctiform, not has a countable dispersion set? -/
def PolishSpacesRowMUA3x163ConnectedAndPunctiformAndNotHasCountableDispersionSet : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      TopologyByExample.PunctiformSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): connected, not has a countable dispersion set, not
locally compact, dimension at most one [kechris-1995-classical-dst, Polish spaces minimal
unrealised assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely
metrizable separable topological space that is connected, not has a countable dispersion set, not
locally compact, dimension at most one? -/
def PolishSpacesRowMUA4x165ConnectedAndNotHasCountableDispersionSetAndNotLocaHAE4376 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      PreconnectedSpace X ∧
      TopologyByExample.DimAtMostOneSpace X ∧
      ¬(TopologyByExample.HasCountableDispersionSet X) ∧
      ¬(LocallyCompactSpace X) ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 4): path connected, not contractible, not locally
compact, finite-dimensional [kechris-1995-classical-dst, Polish spaces minimal unrealised
assignment (size 4, 2 open rows); Type A (ZFC)]. Does there exist in ZFC a completely metrizable
separable topological space that is path connected, not contractible, not locally compact,
finite-dimensional? -/
def PolishSpacesRowMUA4x166PathConnectedAndNotContractibleAndNotLocallyCompacHF17B4F : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(ContractibleSpace X) ∧
      TopologyByExample.FiniteDimensionalSpace X ∧
      ¬(LocallyCompactSpace X) ∧
      TopologyByExample.PathPreconnectedSpace X ∧
      TopologicalSpace.SeparableSpace X

/-- Polish spaces Open Row Frontier (size 6): not locally connected, not compact, locally compact,
not has an isolated point, not finite-dimensional, weakly infinite-dimensional
[kechris-1995-classical-dst, Polish spaces minimal unrealised assignment (size 6, 1 open rows);
Type A (ZFC)]. Does there exist in ZFC a completely metrizable separable topological space that is
not locally connected, not compact, locally compact, not has an isolated point, not
finite-dimensional, weakly infinite-dimensional? -/
def PolishSpacesRowMUA6x167NotLocallyConnectedAndNotCompactAndLocallyCompactAH504CC8 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
      ¬(CompactSpace X) ∧
      TopologicalSpace.IsCompletelyMetrizableSpace X ∧
      ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
      ¬(TopologyByExample.HasIsolatedPoint X) ∧
      LocallyCompactSpace X ∧
      ¬(LocallyConnectedSpace X) ∧
      TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- Is Appert space abelian homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (appert-space / abelian-homeomorphism-group); Type A (ZFC)]. Does the
Appert space have the property 'abelian homeomorphism group' in ZFC? Resolving this undetermined
cell tests whether Appert space witnesses an open monograph row. -/
def PartialMatchAppertSpaceHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Appert

/-- Is Appert space compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (appert-space /
compact-open-homeo-group); Type A (ZFC)]. Does the Appert space have the property 'compact-open
topological homeomorphism group' in ZFC? Resolving this undetermined cell tests whether Appert
space witnesses an open monograph row. -/
def PartialMatchAppertSpaceHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Appert

/-- Is Appert space countable homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (appert-space / countable-homeomorphism-group); Type A (ZFC)]. Does the
Appert space have the property 'countable homeomorphism group' in ZFC? Resolving this undetermined
cell tests whether Appert space witnesses an open monograph row. -/
def PartialMatchAppertSpaceHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Appert

/-- Is Appert space finite homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (appert-space / finite-homeomorphism-group); Type A (ZFC)]. Does the Appert space have
the property 'finite homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Appert space witnesses an open monograph row. -/
def PartialMatchAppertSpaceHasFiniteHomeomorphismGroup : Prop :=
  TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Appert

/-- Is Appert space torsion homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (appert-space / torsion-homeomorphism-group); Type A (ZFC)]. Does the
Appert space have the property 'torsion homeomorphism group' in ZFC? Resolving this undetermined
cell tests whether Appert space witnesses an open monograph row. -/
def PartialMatchAppertSpaceHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Appert

/-- Is Arcless hereditarily decomposable continuum admits a topological group structure?
[kechris-1995-classical-dst, Partial-match space cell (arcless-hereditarily-decomposable-continuum
/ admits-topological-group-structure); Type A (ZFC)]. Does the Arcless hereditarily decomposable
continuum have the property 'admits a topological group structure' in ZFC? Resolving this
undetermined cell tests whether Arcless hereditarily decomposable continuum witnesses an open
monograph row. -/
def PartialMatchArclessHereditarilyDecomposableContinuumHasAdmitsTopologicalGH5A1093 : Prop :=
  TopologyByExample.AdmitsTopologicalGroupStructure
    TopologyByExample.SineInsertionConstruction.Space

/-- Is Arcless hereditarily decomposable continuum fixed-point property?
[kechris-1995-classical-dst, Partial-match space cell (arcless-hereditarily-decomposable-continuum
/ fixed-point-property); Type A (ZFC)]. Does the Arcless hereditarily decomposable continuum have
the property 'fixed-point property' in ZFC? Resolving this undetermined cell tests whether Arcless
hereditarily decomposable continuum witnesses an open monograph row. -/
def PartialMatchArclessHereditarilyDecomposableContinuumHasFixedPointProperty : Prop :=
  TopologyByExample.FixedPointProperty TopologyByExample.SineInsertionConstruction.Space

/-- Is Arcless hereditarily decomposable continuum homogeneous? [kechris-1995-classical-dst,
Partial-match space cell (arcless-hereditarily-decomposable-continuum / homogeneous); Type A
(ZFC)]. Does the Arcless hereditarily decomposable continuum have the property 'homogeneous' in
ZFC? Resolving this undetermined cell tests whether Arcless hereditarily decomposable continuum
witnesses an open monograph row. -/
def PartialMatchArclessHereditarilyDecomposableContinuumHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.SineInsertionConstruction.Space

/-- Is Arcless hereditarily decomposable continuum rigid? [kechris-1995-classical-dst,
Partial-match space cell (arcless-hereditarily-decomposable-continuum / rigid); Type A (ZFC)].
Does the Arcless hereditarily decomposable continuum have the property 'rigid' in ZFC? Resolving
this undetermined cell tests whether Arcless hereditarily decomposable continuum witnesses an open
monograph row. -/
def PartialMatchArclessHereditarilyDecomposableContinuumHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.SineInsertionConstruction.Space

/-- Is Arens space open homeomorphism orbits? [van-mill-2001-infinite-dimensional, Partial-match
space cell (arens-space / open-orbits); Type A (ZFC)]. Does the Arens space have the property
'open homeomorphism orbits' in ZFC? Resolving this undetermined cell tests whether Arens space
witnesses an open monograph row. -/
def PartialMatchArensSpaceHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace TopologyByExample.ArensSpace

/-- Is Arens space strongly locally homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (arens-space / strongly-locally-homogeneous); Type A (ZFC)]. Does the
Arens space have the property 'strongly locally homogeneous' in ZFC? Resolving this undetermined
cell tests whether Arens space witnesses an open monograph row. -/
def PartialMatchArensSpaceHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ArensSpace

/-- Is Arens square bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match space cell
(arens-square / bihomogeneous); Type A (ZFC)]. Does the Arens square have the property
'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Arens square witnesses an
open monograph row. -/
def PartialMatchArensSquareHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.ArensSquare

/-- Is Knaster–Kuratowski fan with an attached open point scott topology?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell (attached-dispersion-fan
/ scott); Type A (ZFC)]. Does the Knaster–Kuratowski fan with an attached open point have the
property 'scott topology' in ZFC? Resolving this undetermined cell tests whether
Knaster–Kuratowski fan with an attached open point witnesses an open monograph row. -/
def PartialMatchAttachedDispersionFanHasScott : Prop :=
  TopologyByExample.ScottTopologySpace TopologyByExample.AttachedDispersionFan

/-- Is Knaster–Kuratowski bouquet over $\omega_1$ with an attached open point countably compact?
[steen-seebach-2e, Partial-match space cell (attached-knaster-omega-one-bouquet /
countably-compact); Type A (ZFC)]. Does the Knaster–Kuratowski bouquet over $\omega_1$ with an
attached open point have the property 'countably compact' in ZFC? Resolving this undetermined cell
tests whether Knaster–Kuratowski bouquet over $\omega_1$ with an attached open point witnesses an
open monograph row. -/
def PartialMatchAttachedKnasterOmegaOneBouquetHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.AttachedKnasterOmegaOneBouquet

/-- Is Knaster–Kuratowski bouquet over $\omega_1$ with an attached open point weakly locally
compact? [steen-seebach-2e, Partial-match space cell (attached-knaster-omega-one-bouquet /
weakly-locally-compact); Type A (ZFC)]. Does the Knaster–Kuratowski bouquet over $\omega_1$ with
an attached open point have the property 'weakly locally compact' in ZFC? Resolving this
undetermined cell tests whether Knaster–Kuratowski bouquet over $\omega_1$ with an attached open
point witnesses an open monograph row. -/
def PartialMatchAttachedKnasterOmegaOneBouquetHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.AttachedKnasterOmegaOneBouquet

/-- Is Countable power of an uncountable discrete space abelian homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (baire-metric-c /
abelian-homeomorphism-group); Type A (ZFC)]. Does the Countable power of an uncountable discrete
space have the property 'abelian homeomorphism group' in ZFC? Resolving this undetermined cell
tests whether Countable power of an uncountable discrete space witnesses an open monograph row. -/
def PartialMatchBaireMetricCHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)

/-- Is Countable power of an uncountable discrete space strongly locally homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (baire-metric-c /
strongly-locally-homogeneous); Type A (ZFC)]. Does the Countable power of an uncountable discrete
space have the property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell
tests whether Countable power of an uncountable discrete space witnesses an open monograph row. -/
def PartialMatchBaireMetricCHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → WithDiscreteTopology ℝ)

/-- Is Complete arc space over Balogh’s Dowker space separable? [steen-seebach-2e, Partial-match
space cell (balogh-arc-space / separable); Type A (ZFC)]. Does the Complete arc space over
Balogh’s Dowker space have the property 'separable' in ZFC? Resolving this undetermined cell tests
whether Complete arc space over Balogh’s Dowker space witnesses an open monograph row. -/
def PartialMatchBaloghArcSpaceHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.Balogh.Arcs

/-- Is Balogh’s Dowker space separable? [steen-seebach-2e, Partial-match space cell (balogh-dowker
/ separable); Type A (ZFC)]. Does the Balogh’s Dowker space have the property 'separable' in ZFC?
Resolving this undetermined cell tests whether Balogh’s Dowker space witnesses an open monograph
row. -/
def PartialMatchBaloghDowkerHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.Balogh.Space

/-- Is Complete arc space over Bing’s Example H countably compact? [steen-seebach-2e,
Partial-match space cell (bing-h-arc-space / countably-compact); Type A (ZFC)]. Does the Complete
arc space over Bing’s Example H have the property 'countably compact' in ZFC? Resolving this
undetermined cell tests whether Complete arc space over Bing’s Example H witnesses an open
monograph row. -/
def PartialMatchBingHArcSpaceHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.BingHArcSpace

/-- Is Complete arc space over Bing’s Example H weakly locally compact? [steen-seebach-2e,
Partial-match space cell (bing-h-arc-space / weakly-locally-compact); Type A (ZFC)]. Does the
Complete arc space over Bing’s Example H have the property 'weakly locally compact' in ZFC?
Resolving this undetermined cell tests whether Complete arc space over Bing’s Example H witnesses
an open monograph row. -/
def PartialMatchBingHArcSpaceHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.BingHArcSpace

/-- Is Complete Bernstein space over Bing’s Example H first countable? [steen-seebach-2e,
Partial-match space cell (bing-h-bernstein-space / first-countable); Type A (ZFC)]. Does the
Complete Bernstein space over Bing’s Example H have the property 'first countable' in ZFC?
Resolving this undetermined cell tests whether Complete Bernstein space over Bing’s Example H
witnesses an open monograph row. -/
def PartialMatchBingHBernsteinSpaceHasFirstCountable : Prop :=
  FirstCountableTopology TopologyByExample.BingHBernsteinSpace

/-- Is Complete Bernstein space over Bing’s Example H weakly locally compact? [steen-seebach-2e,
Partial-match space cell (bing-h-bernstein-space / weakly-locally-compact); Type A (ZFC)]. Does
the Complete Bernstein space over Bing’s Example H have the property 'weakly locally compact' in
ZFC? Resolving this undetermined cell tests whether Complete Bernstein space over Bing’s Example H
witnesses an open monograph row. -/
def PartialMatchBingHBernsteinSpaceHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.BingHBernsteinSpace

/-- Is Ultrafilter bridge tree over Balogh’s Dowker space separable? [steen-seebach-2e,
Partial-match space cell (bridge-tree-balogh / separable); Type A (ZFC)]. Does the Ultrafilter
bridge tree over Balogh’s Dowker space have the property 'separable' in ZFC? Resolving this
undetermined cell tests whether Ultrafilter bridge tree over Balogh’s Dowker space witnesses an
open monograph row. -/
def PartialMatchBridgeTreeBaloghHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.BaloghOnly

/-- Is Ultrafilter bridge tree over Bing’s Example H first countable? [steen-seebach-2e,
Partial-match space cell (bridge-tree-bing-h / first-countable); Type A (ZFC)]. Does the
Ultrafilter bridge tree over Bing’s Example H have the property 'first countable' in ZFC?
Resolving this undetermined cell tests whether Ultrafilter bridge tree over Bing’s Example H
witnesses an open monograph row. -/
def PartialMatchBridgeTreeBingHHasFirstCountable : Prop :=
  FirstCountableTopology TopologyByExample.BridgeProfiles.BingH

/-- Is Ultrafilter bridge tree over Bing’s Example H separable? [steen-seebach-2e, Partial-match
space cell (bridge-tree-bing-h / separable); Type A (ZFC)]. Does the Ultrafilter bridge tree over
Bing’s Example H have the property 'separable' in ZFC? Resolving this undetermined cell tests
whether Ultrafilter bridge tree over Bing’s Example H witnesses an open monograph row. -/
def PartialMatchBridgeTreeBingHHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.BingH

/-- Is Ultrafilter bridge tree over the Tychonoff corkscrew countably compact? [steen-seebach-2e,
Partial-match space cell (bridge-tree-corkscrew / countably-compact); Type A (ZFC)]. Does the
Ultrafilter bridge tree over the Tychonoff corkscrew have the property 'countably compact' in ZFC?
Resolving this undetermined cell tests whether Ultrafilter bridge tree over the Tychonoff
corkscrew witnesses an open monograph row. -/
def PartialMatchBridgeTreeCorkscrewHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.BridgeProfiles.Corkscrew

/-- Is Ultrafilter bridge tree over the Tychonoff corkscrew first countable? [steen-seebach-2e,
Partial-match space cell (bridge-tree-corkscrew / first-countable); Type A (ZFC)]. Does the
Ultrafilter bridge tree over the Tychonoff corkscrew have the property 'first countable' in ZFC?
Resolving this undetermined cell tests whether Ultrafilter bridge tree over the Tychonoff
corkscrew witnesses an open monograph row. -/
def PartialMatchBridgeTreeCorkscrewHasFirstCountable : Prop :=
  FirstCountableTopology TopologyByExample.BridgeProfiles.Corkscrew

/-- Is Ultrafilter bridge tree over the countable ordinals countably compact? [steen-seebach-2e,
Partial-match space cell (bridge-tree-ordinal / countably-compact); Type A (ZFC)]. Does the
Ultrafilter bridge tree over the countable ordinals have the property 'countably compact' in ZFC?
Resolving this undetermined cell tests whether Ultrafilter bridge tree over the countable ordinals
witnesses an open monograph row. -/
def PartialMatchBridgeTreeOrdinalHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.BridgeProfiles.OrdinalSeed

/-- Is Ultrafilter bridge tree over the countable ordinals sequentially compact?
[steen-seebach-2e, Partial-match space cell (bridge-tree-ordinal / sequentially-compact); Type A
(ZFC)]. Does the Ultrafilter bridge tree over the countable ordinals have the property
'sequentially compact' in ZFC? Resolving this undetermined cell tests whether Ultrafilter bridge
tree over the countable ordinals witnesses an open monograph row. -/
def PartialMatchBridgeTreeOrdinalHasSequentiallyCompact : Prop :=
  SeqCompactSpace TopologyByExample.BridgeProfiles.OrdinalSeed

/-- Is Bucket-handle continuum finitely many homeomorphism orbits?
[van-mill-2001-infinite-dimensional, Partial-match space cell (bucket-handle /
finitely-many-orbits); Type A (ZFC)]. Does the Bucket-handle continuum have the property 'finitely
many homeomorphism orbits' in ZFC? Resolving this undetermined cell tests whether Bucket-handle
continuum witnesses an open monograph row. -/
def PartialMatchBucketHandleHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.BucketHandle.Space

/-- Is Cantor cube of weight $\aleph_1$ contains a copy of $\beta\mathbb{N}$?
[pearl-2007-open-problems-ii, Partial-match space cell (cantor-cube-omega-one /
contains-beta-nat); Type A (ZFC)]. Does the Cantor cube of weight $\aleph_1$ have the property
'contains a copy of $\beta\mathbb{N}$' in ZFC? Resolving this undetermined cell tests whether
Cantor cube of weight $\aleph_1$ witnesses an open monograph row. -/
def PartialMatchCantorCubeOmegaOneHasContainsBetaNat : Prop :=
  TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space

/-- Is Cantor cube of weight $\aleph_1$ sequentially compact? [pearl-2007-open-problems-ii,
Partial-match space cell (cantor-cube-omega-one / sequentially-compact); Type A (ZFC)]. Does the
Cantor cube of weight $\aleph_1$ have the property 'sequentially compact' in ZFC? Resolving this
undetermined cell tests whether Cantor cube of weight $\aleph_1$ witnesses an open monograph row.
-/
def PartialMatchCantorCubeOmegaOneHasSequentiallyCompact : Prop :=
  SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space

/-- Is Product of the circle and real projective 3-space countable dense homogeneous?
[kechris-1995-classical-dst, Partial-match space cell (circle-cross-rp3 /
countable-dense-homogeneous); Type A (ZFC)]. Does the Product of the circle and real projective
3-space have the property 'countable dense homogeneous' in ZFC? Resolving this undetermined cell
tests whether Product of the circle and real projective 3-space witnesses an open monograph row.
-/
def PartialMatchCircleCrossRp3HasCountableDenseHomogeneous : Prop :=
  TopologyByExample.CountableDenseHomogeneousSpace (Circle ×
    TopologyByExample.RealProjectiveThreeSpace)

/-- Is Circle with a doubled convergent sequence separable? [steen-seebach-2e, Partial-match space
cell (circle-doubled-sequence / separable); Type A (ZFC)]. Does the Circle with a doubled
convergent sequence have the property 'separable' in ZFC? Resolving this undetermined cell tests
whether Circle with a doubled convergent sequence witnesses an open monograph row. -/
def PartialMatchCircleDoubledSequenceHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.CircleDoubledSequence

/-- Is Clopen dispersion tree countable-dimensional? [kechris-1995-classical-dst, Partial-match
space cell (clopen-dispersion-tree / countable-dimensional); Type A (ZFC)]. Does the Clopen
dispersion tree have the property 'countable-dimensional' in ZFC? Resolving this undetermined cell
tests whether Clopen dispersion tree witnesses an open monograph row. -/
def PartialMatchClopenDispersionTreeHasCountableDimensional : Prop :=
  TopologyByExample.CountableDimensionalSpace TopologyByExample.ClopenDispersionTree.Space

/-- Is Clopen dispersion tree finite-dimensional? [kechris-1995-classical-dst, Partial-match space
cell (clopen-dispersion-tree / finite-dimensional); Type A (ZFC)]. Does the Clopen dispersion tree
have the property 'finite-dimensional' in ZFC? Resolving this undetermined cell tests whether
Clopen dispersion tree witnesses an open monograph row. -/
def PartialMatchClopenDispersionTreeHasFiniteDimensional : Prop :=
  TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClopenDispersionTree.Space

/-- Is Clopen dispersion tree fixed-point property? [kechris-1995-classical-dst, Partial-match
space cell (clopen-dispersion-tree / fixed-point-property); Type A (ZFC)]. Does the Clopen
dispersion tree have the property 'fixed-point property' in ZFC? Resolving this undetermined cell
tests whether Clopen dispersion tree witnesses an open monograph row. -/
def PartialMatchClopenDispersionTreeHasFixedPointProperty : Prop :=
  TopologyByExample.FixedPointProperty TopologyByExample.ClopenDispersionTree.Space

/-- Is Clopen dispersion tree rigid? [kechris-1995-classical-dst, Partial-match space cell
(clopen-dispersion-tree / rigid); Type A (ZFC)]. Does the Clopen dispersion tree have the property
'rigid' in ZFC? Resolving this undetermined cell tests whether Clopen dispersion tree witnesses an
open monograph row. -/
def PartialMatchClopenDispersionTreeHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.ClopenDispersionTree.Space

/-- Is Closed long ray bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match space
cell (closed-long-ray / bihomogeneous); Type A (ZFC)]. Does the Closed long ray have the property
'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Closed long ray witnesses
an open monograph row. -/
def PartialMatchClosedLongRayHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace (OnePoint TopologyByExample.LongRay)

/-- Is Closed-ray topology on a set with a least element in which every countable subset is
bounded rigid? [van-mill-2001-infinite-dimensional, Partial-match space cell (closed-ray-omega-one
/ rigid); Type A (ZFC)]. Does the Closed-ray topology on a set with a least element in which every
countable subset is bounded have the property 'rigid' in ZFC? Resolving this undetermined cell
tests whether Closed-ray topology on a set with a least element in which every countable subset is
bounded witnesses an open monograph row. -/
def PartialMatchClosedRayOmegaOneHasRigid : Prop :=
  TopologyByExample.RigidSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)

/-- Is Collapsed Bernstein set separable? [steen-seebach-2e, Partial-match space cell
(collapsed-bernstein-set / separable); Type A (ZFC)]. Does the Collapsed Bernstein set have the
property 'separable' in ZFC? Resolving this undetermined cell tests whether Collapsed Bernstein
set witnesses an open monograph row. -/
def PartialMatchCollapsedBernsteinSetHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.CollapsedBernstein.Space

/-- Is Collapsed Bernstein set σ-compact? [steen-seebach-2e, Partial-match space cell
(collapsed-bernstein-set / sigma-compact); Type A (ZFC)]. Does the Collapsed Bernstein set have
the property 'σ-compact' in ZFC? Resolving this undetermined cell tests whether Collapsed
Bernstein set witnesses an open monograph row. -/
def PartialMatchCollapsedBernsteinSetHasSigmaCompact : Prop :=
  SigmaCompactSpace TopologyByExample.CollapsedBernstein.Space

/-- Is Collapsed Bernstein set weakly locally compact? [steen-seebach-2e, Partial-match space cell
(collapsed-bernstein-set / weakly-locally-compact); Type A (ZFC)]. Does the Collapsed Bernstein
set have the property 'weakly locally compact' in ZFC? Resolving this undetermined cell tests
whether Collapsed Bernstein set witnesses an open monograph row. -/
def PartialMatchCollapsedBernsteinSetHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.CollapsedBernstein.Space

/-- Is Comb space finitely many homeomorphism orbits? [van-mill-2001-infinite-dimensional,
Partial-match space cell (comb-space / finitely-many-orbits); Type A (ZFC)]. Does the Comb space
have the property 'finitely many homeomorphism orbits' in ZFC? Resolving this undetermined cell
tests whether Comb space witnesses an open monograph row. -/
def PartialMatchCombSpaceHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CombSpace

/-- Is Compact-transversal Cantor strip bihomogeneous? [kechris-1995-classical-dst, Partial-match
space cell (compact-clopen-transversal / bihomogeneous); Type A (ZFC)]. Does the
Compact-transversal Cantor strip have the property 'bihomogeneous' in ZFC? Resolving this
undetermined cell tests whether Compact-transversal Cantor strip witnesses an open monograph row.
-/
def PartialMatchCompactClopenTransversalHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.ClopenTransversalSeed.Space

/-- Is Compact-transversal Cantor strip homogeneous? [kechris-1995-classical-dst, Partial-match
space cell (compact-clopen-transversal / homogeneous); Type A (ZFC)]. Does the Compact-transversal
Cantor strip have the property 'homogeneous' in ZFC? Resolving this undetermined cell tests
whether Compact-transversal Cantor strip witnesses an open monograph row. -/
def PartialMatchCompactClopenTransversalHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.ClopenTransversalSeed.Space

/-- Is Compact complement topology core-compact? [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Partial-match space cell (compact-complement / core-compact); Type A (ZFC)]. Does the Compact
complement topology have the property 'core-compact' in ZFC? Resolving this undetermined cell
tests whether Compact complement topology witnesses an open monograph row. -/
def PartialMatchCompactComplementHasCoreCompact : Prop :=
  TopologyByExample.CoreCompactSpace TopologyByExample.CompactComplement

/-- Is Compact complement topology locally compact?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell (compact-complement /
locally-compact); Type A (ZFC)]. Does the Compact complement topology have the property 'locally
compact' in ZFC? Resolving this undetermined cell tests whether Compact complement topology
witnesses an open monograph row. -/
def PartialMatchCompactComplementHasLocallyCompact : Prop :=
  LocallyCompactSpace TopologyByExample.CompactComplement

/-- Is Compact $T_1$ non-compact-open homeomorphism space finitely many homeomorphism orbits?
[van-mill-2001-infinite-dimensional, Partial-match space cell
(compact-t1-non-compact-open-homeo-space / finitely-many-orbits); Type A (ZFC)]. Does the Compact
$T_1$ non-compact-open homeomorphism space have the property 'finitely many homeomorphism orbits'
in ZFC? Resolving this undetermined cell tests whether Compact $T_1$ non-compact-open
homeomorphism space witnesses an open monograph row. -/
def PartialMatchCompactT1NonCompactOpenHomeoSpaceHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace
    TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point

/-- Is Compact $T_1$ non-compact-open homeomorphism space homeomorphism fixed-point property?
[van-mill-2001-infinite-dimensional, Partial-match space cell
(compact-t1-non-compact-open-homeo-space / homeomorphism-fixed-point-property); Type A (ZFC)].
Does the Compact $T_1$ non-compact-open homeomorphism space have the property 'homeomorphism
fixed-point property' in ZFC? Resolving this undetermined cell tests whether Compact $T_1$
non-compact-open homeomorphism space witnesses an open monograph row. -/
def PartialMatchCompactT1NonCompactOpenHomeoSpaceHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty
    TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point

/-- Is Compact $T_1$ non-compact-open homeomorphism space open homeomorphism orbits?
[van-mill-2001-infinite-dimensional, Partial-match space cell
(compact-t1-non-compact-open-homeo-space / open-orbits); Type A (ZFC)]. Does the Compact $T_1$
non-compact-open homeomorphism space have the property 'open homeomorphism orbits' in ZFC?
Resolving this undetermined cell tests whether Compact $T_1$ non-compact-open homeomorphism space
witnesses an open monograph row. -/
def PartialMatchCompactT1NonCompactOpenHomeoSpaceHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace
    TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point

/-- Is Compact $T_1$ non-compact-open homeomorphism space torsion homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell
(compact-t1-non-compact-open-homeo-space / torsion-homeomorphism-group); Type A (ZFC)]. Does the
Compact $T_1$ non-compact-open homeomorphism space have the property 'torsion homeomorphism group'
in ZFC? Resolving this undetermined cell tests whether Compact $T_1$ non-compact-open
homeomorphism space witnesses an open monograph row. -/
def PartialMatchCompactT1NonCompactOpenHomeoSpaceHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup
    TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point

/-- Is Complete Erdős space bihomogeneous? [kechris-1995-classical-dst, Partial-match space cell
(complete-erdos-space / bihomogeneous); Type A (ZFC)]. Does the Complete Erdős space have the
property 'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Complete Erdős
space witnesses an open monograph row. -/
def PartialMatchCompleteErdosSpaceHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.CompleteErdos

/-- Is Complete Erdős space countable dense homogeneous? [kechris-1995-classical-dst,
Partial-match space cell (complete-erdos-space / countable-dense-homogeneous); Type A (ZFC)]. Does
the Complete Erdős space have the property 'countable dense homogeneous' in ZFC? Resolving this
undetermined cell tests whether Complete Erdős space witnesses an open monograph row. -/
def PartialMatchCompleteErdosSpaceHasCountableDenseHomogeneous : Prop :=
  TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompleteErdos

/-- Is Complete Erdős space homogeneous? [kechris-1995-classical-dst, Partial-match space cell
(complete-erdos-space / homogeneous); Type A (ZFC)]. Does the Complete Erdős space have the
property 'homogeneous' in ZFC? Resolving this undetermined cell tests whether Complete Erdős space
witnesses an open monograph row. -/
def PartialMatchCompleteErdosSpaceHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.CompleteErdos

/-- Is Connected Eberlein comb locally path connected? [steen-seebach-2e, Partial-match space cell
(connected-eberlein-comb / locally-path-connected); Type A (ZFC)]. Does the Connected Eberlein
comb have the property 'locally path connected' in ZFC? Resolving this undetermined cell tests
whether Connected Eberlein comb witnesses an open monograph row. -/
def PartialMatchConnectedEberleinCombHasLocallyPathConnected : Prop :=
  LocallyPathConnectedSpace TopologyByExample.ConnectedEberleinComb.Space

/-- Is Connected Eberlein comb path connected? [steen-seebach-2e, Partial-match space cell
(connected-eberlein-comb / path-connected); Type A (ZFC)]. Does the Connected Eberlein comb have
the property 'path connected' in ZFC? Resolving this undetermined cell tests whether Connected
Eberlein comb witnesses an open monograph row. -/
def PartialMatchConnectedEberleinCombHasPathConnected : Prop :=
  TopologyByExample.PathPreconnectedSpace TopologyByExample.ConnectedEberleinComb.Space

/-- Is Convergent sequence of non-Hausdorff compact spaces sober?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell
(converging-sequence-non-hausdorff / sober); Type A (ZFC)]. Does the Convergent sequence of
non-Hausdorff compact spaces have the property 'sober' in ZFC? Resolving this undetermined cell
tests whether Convergent sequence of non-Hausdorff compact spaces witnesses an open monograph row.
-/
def PartialMatchConvergingSequenceNonHausdorffHasSober : Prop :=
  TopologyByExample.SoberSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))

/-- Is Convergent sequence of non-Hausdorff compact spaces well-filtered?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell
(converging-sequence-non-hausdorff / well-filtered); Type A (ZFC)]. Does the Convergent sequence
of non-Hausdorff compact spaces have the property 'well-filtered' in ZFC? Resolving this
undetermined cell tests whether Convergent sequence of non-Hausdorff compact spaces witnesses an
open monograph row. -/
def PartialMatchConvergingSequenceNonHausdorffHasWellFiltered : Prop :=
  TopologyByExample.WellFilteredSpace (OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ))

/-- Is Countable metric hedgehog bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match
space cell (countable-metric-hedgehog / bihomogeneous); Type A (ZFC)]. Does the Countable metric
hedgehog have the property 'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether
Countable metric hedgehog witnesses an open monograph row. -/
def PartialMatchCountableMetricHedgehogHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog

/-- Is Countable metric hedgehog contractible? [kechris-1995-classical-dst, Partial-match space
cell (countable-metric-hedgehog / contractible); Type A (ZFC)]. Does the Countable metric hedgehog
have the property 'contractible' in ZFC? Resolving this undetermined cell tests whether Countable
metric hedgehog witnesses an open monograph row. -/
def PartialMatchCountableMetricHedgehogHasContractible : Prop :=
  ContractibleSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog

/-- Is Countable metric hedgehog dimension at most one? [kechris-1995-classical-dst, Partial-match
space cell (countable-metric-hedgehog / dim-at-most-one); Type A (ZFC)]. Does the Countable metric
hedgehog have the property 'dimension at most one' in ZFC? Resolving this undetermined cell tests
whether Countable metric hedgehog witnesses an open monograph row. -/
def PartialMatchCountableMetricHedgehogHasDimAtMostOne : Prop :=
  TopologyByExample.DimAtMostOneSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog

/-- Is Countable metric hedgehog has a countable dispersion set? [kechris-1995-classical-dst,
Partial-match space cell (countable-metric-hedgehog / has-countable-dispersion-set); Type A
(ZFC)]. Does the Countable metric hedgehog have the property 'has a countable dispersion set' in
ZFC? Resolving this undetermined cell tests whether Countable metric hedgehog witnesses an open
monograph row. -/
def PartialMatchCountableMetricHedgehogHasHasCountableDispersionSet : Prop :=
  TopologyByExample.HasCountableDispersionSet
    TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog

/-- Is Countable metric hedgehog homogeneous? [kechris-1995-classical-dst, Partial-match space
cell (countable-metric-hedgehog / homogeneous); Type A (ZFC)]. Does the Countable metric hedgehog
have the property 'homogeneous' in ZFC? Resolving this undetermined cell tests whether Countable
metric hedgehog witnesses an open monograph row. -/
def PartialMatchCountableMetricHedgehogHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog

/-- Is Countable metric hedgehog σ-compact? [kechris-1995-classical-dst, Partial-match space cell
(countable-metric-hedgehog / sigma-compact); Type A (ZFC)]. Does the Countable metric hedgehog
have the property 'σ-compact' in ZFC? Resolving this undetermined cell tests whether Countable
metric hedgehog witnesses an open monograph row. -/
def PartialMatchCountableMetricHedgehogHasSigmaCompact : Prop :=
  SigmaCompactSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog

/-- Is Countable power of the cofinite topology on the natural numbers compact-open topological
homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match space cell
(countable-power-cofinite-naturals / compact-open-homeo-group); Type A (ZFC)]. Does the Countable
power of the cofinite topology on the natural numbers have the property 'compact-open topological
homeomorphism group' in ZFC? Resolving this undetermined cell tests whether Countable power of the
cofinite topology on the natural numbers witnesses an open monograph row. -/
def PartialMatchCountablePowerCofiniteNaturalsHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup (ℕ → CofiniteTopology ℕ)

/-- Is Countable power of the cofinite topology on the natural numbers homeomorphism fixed-point
property? [van-mill-2001-infinite-dimensional, Partial-match space cell
(countable-power-cofinite-naturals / homeomorphism-fixed-point-property); Type A (ZFC)]. Does the
Countable power of the cofinite topology on the natural numbers have the property 'homeomorphism
fixed-point property' in ZFC? Resolving this undetermined cell tests whether Countable power of
the cofinite topology on the natural numbers witnesses an open monograph row. -/
def PartialMatchCountablePowerCofiniteNaturalsHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty (ℕ → CofiniteTopology ℕ)

/-- Is Countable power of the pseudo-arc bihomogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (countable-power-pseudo-arc / bihomogeneous); Type A (ZFC)]. Does the
Countable power of the pseudo-arc have the property 'bihomogeneous' in ZFC? Resolving this
undetermined cell tests whether Countable power of the pseudo-arc witnesses an open monograph row.
-/
def PartialMatchCountablePowerPseudoArcHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)

/-- Is Countable power of the pseudo-arc fixed-point property? [kechris-1995-classical-dst,
Partial-match space cell (countable-power-pseudo-arc / fixed-point-property); Type A (ZFC)]. Does
the Countable power of the pseudo-arc have the property 'fixed-point property' in ZFC? Resolving
this undetermined cell tests whether Countable power of the pseudo-arc witnesses an open monograph
row. -/
def PartialMatchCountablePowerPseudoArcHasFixedPointProperty : Prop :=
  TopologyByExample.FixedPointProperty (ℕ → TopologyByExample.PseudoArcConstruction.Space)

/-- Is Countable star countably compact? [steen-seebach-2e, Partial-match space cell
(countable-star / countably-compact); Type A (ZFC)]. Does the Countable star have the property
'countably compact' in ZFC? Resolving this undetermined cell tests whether Countable star
witnesses an open monograph row. -/
def PartialMatchCountableStarHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.CountableStar

/-- Is Hjalmar Ekdal topology compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (countable-sum-sierpinski /
compact-open-homeo-group); Type A (ZFC)]. Does the Hjalmar Ekdal topology have the property
'compact-open topological homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether Hjalmar Ekdal topology witnesses an open monograph row. -/
def PartialMatchCountableSumSierpinskiHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup (ℕ × Prop)

/-- Is Hjalmar Ekdal topology open homeomorphism orbits? [van-mill-2001-infinite-dimensional,
Partial-match space cell (countable-sum-sierpinski / open-orbits); Type A (ZFC)]. Does the Hjalmar
Ekdal topology have the property 'open homeomorphism orbits' in ZFC? Resolving this undetermined
cell tests whether Hjalmar Ekdal topology witnesses an open monograph row. -/
def PartialMatchCountableSumSierpinskiHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace (ℕ × Prop)

/-- Is Product of discrete naturals and their one-point compactification open homeomorphism
orbits? [van-mill-2001-infinite-dimensional, Partial-match space cell
(discrete-naturals-times-opc-discrete-naturals / open-orbits); Type A (ZFC)]. Does the Product of
discrete naturals and their one-point compactification have the property 'open homeomorphism
orbits' in ZFC? Resolving this undetermined cell tests whether Product of discrete naturals and
their one-point compactification witnesses an open monograph row. -/
def PartialMatchDiscreteNaturalsTimesOpcDiscreteNaturalsHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ)

/-- Is Two-point Erdős dispersion double fixed-point property? [kechris-1995-classical-dst,
Partial-match space cell (dispersion-point-double / fixed-point-property); Type A (ZFC)]. Does the
Two-point Erdős dispersion double have the property 'fixed-point property' in ZFC? Resolving this
undetermined cell tests whether Two-point Erdős dispersion double witnesses an open monograph row.
-/
def PartialMatchDispersionPointDoubleHasFixedPointProperty : Prop :=
  TopologyByExample.FixedPointProperty TopologyByExample.DispersionDouble.Space

/-- Is Double arrow space bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match space
cell (double-arrow / bihomogeneous); Type A (ZFC)]. Does the Double arrow space have the property
'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Double arrow space
witnesses an open monograph row. -/
def PartialMatchDoubleArrowHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.DoubleArrow

/-- Is Double arrow space countable homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (double-arrow / countable-homeomorphism-group); Type A (ZFC)]. Does the
Double arrow space have the property 'countable homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Double arrow space witnesses an open monograph row. -/
def PartialMatchDoubleArrowHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DoubleArrow

/-- Is Double arrow space strongly 2-homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (double-arrow / strongly-2-homogeneous); Type A (ZFC)]. Does the Double
arrow space have the property 'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell
tests whether Double arrow space witnesses an open monograph row. -/
def PartialMatchDoubleArrowHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DoubleArrow

/-- Is Double of the Solomon space with repeated isolated levels countably compact?
[steen-seebach-2e, Partial-match space cell (double-solomon-repeated-isolated-levels /
countably-compact); Type A (ZFC)]. Does the Double of the Solomon space with repeated isolated
levels have the property 'countably compact' in ZFC? Resolving this undetermined cell tests
whether Double of the Solomon space with repeated isolated levels witnesses an open monograph row.
-/
def PartialMatchDoubleSolomonRepeatedIsolatedLevelsHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.SolomonVariantDouble.Space

/-- Is Either–or topology abelian homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (either-or / abelian-homeomorphism-group); Type A (ZFC)]. Does the
Either–or topology have the property 'abelian homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Either–or topology witnesses an open monograph row. -/
def PartialMatchEitherOrHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension
    (WithDiscreteTopology ℝ) ⊕ Bool)

/-- Is Either–or topology compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (either-or /
compact-open-homeo-group); Type A (ZFC)]. Does the Either–or topology have the property
'compact-open topological homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether Either–or topology witnesses an open monograph row. -/
def PartialMatchEitherOrHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (WithDiscreteTopology
    ℝ) ⊕ Bool)

/-- Is Either–or topology countable homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (either-or / countable-homeomorphism-group); Type A (ZFC)]. Does the
Either–or topology have the property 'countable homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Either–or topology witnesses an open monograph row. -/
def PartialMatchEitherOrHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension
    (WithDiscreteTopology ℝ) ⊕ Bool)

/-- Is Either–or topology finite homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (either-or / finite-homeomorphism-group); Type A (ZFC)]. Does the
Either–or topology have the property 'finite homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Either–or topology witnesses an open monograph row. -/
def PartialMatchEitherOrHasFiniteHomeomorphismGroup : Prop :=
  TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension
    (WithDiscreteTopology ℝ) ⊕ Bool)

/-- Is Either–or topology finitely many homeomorphism orbits? [van-mill-2001-infinite-dimensional,
Partial-match space cell (either-or / finitely-many-orbits); Type A (ZFC)]. Does the Either–or
topology have the property 'finitely many homeomorphism orbits' in ZFC? Resolving this
undetermined cell tests whether Either–or topology witnesses an open monograph row. -/
def PartialMatchEitherOrHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology
    ℝ) ⊕ Bool)

/-- Is Erdős norm-graph extension bihomogeneous? [kechris-1995-classical-dst, Partial-match space
cell (erdos-norm-extension / bihomogeneous); Type A (ZFC)]. Does the Erdős norm-graph extension
have the property 'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Erdős
norm-graph extension witnesses an open monograph row. -/
def PartialMatchErdosNormExtensionHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.ErdosNormExtension

/-- Is Erdős norm-graph extension countable dense homogeneous? [kechris-1995-classical-dst,
Partial-match space cell (erdos-norm-extension / countable-dense-homogeneous); Type A (ZFC)]. Does
the Erdős norm-graph extension have the property 'countable dense homogeneous' in ZFC? Resolving
this undetermined cell tests whether Erdős norm-graph extension witnesses an open monograph row.
-/
def PartialMatchErdosNormExtensionHasCountableDenseHomogeneous : Prop :=
  TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ErdosNormExtension

/-- Is Erdős norm-graph extension countable-dimensional? [kechris-1995-classical-dst,
Partial-match space cell (erdos-norm-extension / countable-dimensional); Type A (ZFC)]. Does the
Erdős norm-graph extension have the property 'countable-dimensional' in ZFC? Resolving this
undetermined cell tests whether Erdős norm-graph extension witnesses an open monograph row. -/
def PartialMatchErdosNormExtensionHasCountableDimensional : Prop :=
  TopologyByExample.CountableDimensionalSpace TopologyByExample.ErdosNormExtension

/-- Is Erdős norm-graph extension homogeneous? [kechris-1995-classical-dst, Partial-match space
cell (erdos-norm-extension / homogeneous); Type A (ZFC)]. Does the Erdős norm-graph extension have
the property 'homogeneous' in ZFC? Resolving this undetermined cell tests whether Erdős norm-graph
extension witnesses an open monograph row. -/
def PartialMatchErdosNormExtensionHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.ErdosNormExtension

/-- Is Erdős norm-graph extension rigid? [kechris-1995-classical-dst, Partial-match space cell
(erdos-norm-extension / rigid); Type A (ZFC)]. Does the Erdős norm-graph extension have the
property 'rigid' in ZFC? Resolving this undetermined cell tests whether Erdős norm-graph extension
witnesses an open monograph row. -/
def PartialMatchErdosNormExtensionHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.ErdosNormExtension

/-- Is Figure-eight has a countable dispersion set? [kechris-1995-classical-dst, Partial-match
space cell (figure-eight / has-countable-dispersion-set); Type A (ZFC)]. Does the Figure-eight
have the property 'has a countable dispersion set' in ZFC? Resolving this undetermined cell tests
whether Figure-eight witnesses an open monograph row. -/
def PartialMatchFigureEightHasHasCountableDispersionSet : Prop :=
  TopologyByExample.HasCountableDispersionSet TopologyByExample.FigureEight

/-- Is Fort space of cardinality $2^{\mathfrak{c}}$ countable homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (fort-two-to-c /
countable-homeomorphism-group); Type A (ZFC)]. Does the Fort space of cardinality
$2^{\mathfrak{c}}$ have the property 'countable homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Fort space of cardinality $2^{\mathfrak{c}}$ witnesses an open
monograph row. -/
def PartialMatchFortTwoToCHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FortTwoToC.Space

/-- Is Fortissimo space glued to Sierpiński space abelian homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (fortissimo-sierpinski /
abelian-homeomorphism-group); Type A (ZFC)]. Does the Fortissimo space glued to Sierpiński space
have the property 'abelian homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether Fortissimo space glued to Sierpiński space witnesses an open monograph row. -/
def PartialMatchFortissimoSierpinskiHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FortissimoSierpinski

/-- Is Fortissimo space glued to Sierpiński space finitely many homeomorphism orbits?
[van-mill-2001-infinite-dimensional, Partial-match space cell (fortissimo-sierpinski /
finitely-many-orbits); Type A (ZFC)]. Does the Fortissimo space glued to Sierpiński space have the
property 'finitely many homeomorphism orbits' in ZFC? Resolving this undetermined cell tests
whether Fortissimo space glued to Sierpiński space witnesses an open monograph row. -/
def PartialMatchFortissimoSierpinskiHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FortissimoSierpinski

/-- Is Complement of the fourteen-set example homogeneous? [kechris-1995-classical-dst,
Partial-match space cell (fourteen-set-complement / homogeneous); Type A (ZFC)]. Does the
Complement of the fourteen-set example have the property 'homogeneous' in ZFC? Resolving this
undetermined cell tests whether Complement of the fourteen-set example witnesses an open monograph
row. -/
def PartialMatchFourteenSetComplementHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.ClosureComplementSubsets.ComplementSpace

/-- Is Countable power of the Franklin–Rajagopalan space first countable? [steen-seebach-2e,
Partial-match space cell (franklin-rajagopalan-power / first-countable); Type A (ZFC)]. Does the
Countable power of the Franklin–Rajagopalan space have the property 'first countable' in ZFC?
Resolving this undetermined cell tests whether Countable power of the Franklin–Rajagopalan space
witnesses an open monograph row. -/
def PartialMatchFranklinRajagopalanPowerHasFirstCountable : Prop :=
  FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)

/-- Is Franklin–Rajagopalan space first countable? [steen-seebach-2e, Partial-match space cell
(franklin-rajagopalan-space / first-countable); Type A (ZFC)]. Does the Franklin–Rajagopalan space
have the property 'first countable' in ZFC? Resolving this undetermined cell tests whether
Franklin–Rajagopalan space witnesses an open monograph row. -/
def PartialMatchFranklinRajagopalanSpaceHasFirstCountable : Prop :=
  FirstCountableTopology TopologyByExample.FranklinRajagopalan

/-- Is Golomb space bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match space cell
(golomb-space / bihomogeneous); Type A (ZFC)]. Does the Golomb space have the property
'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Golomb space witnesses an
open monograph row. -/
def PartialMatchGolombSpaceHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.GolombSpace

/-- Is Half-disc topology compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (half-disc /
compact-open-homeo-group); Type A (ZFC)]. Does the Half-disc topology have the property
'compact-open topological homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether Half-disc topology witnesses an open monograph row. -/
def PartialMatchHalfDiscHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.HalfDisc

/-- Is Half-disc topology strongly 2-homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (half-disc / strongly-2-homogeneous); Type A (ZFC)]. Does the Half-disc
topology have the property 'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests
whether Half-disc topology witnesses an open monograph row. -/
def PartialMatchHalfDiscHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.HalfDisc

/-- Is Hart's modified cocountable topology core-compact?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell
(hart-modified-cocountable / core-compact); Type A (ZFC)]. Does the Hart's modified cocountable
topology have the property 'core-compact' in ZFC? Resolving this undetermined cell tests whether
Hart's modified cocountable topology witnesses an open monograph row. -/
def PartialMatchHartModifiedCocountableHasCoreCompact : Prop :=
  TopologyByExample.CoreCompactSpace TopologyByExample.HartModifiedCocountable

/-- Is Helly space modulo the double arrow locally connected? [steen-seebach-2e, Partial-match
space cell (helly-mod-double-arrow / locally-connected); Type A (ZFC)]. Does the Helly space
modulo the double arrow have the property 'locally connected' in ZFC? Resolving this undetermined
cell tests whether Helly space modulo the double arrow witnesses an open monograph row. -/
def PartialMatchHellyModDoubleArrowHasLocallyConnected : Prop :=
  LocallyConnectedSpace TopologyByExample.HellyModDoubleArrow.Space

/-- Is Helly space modulo the double arrow locally path connected? [steen-seebach-2e,
Partial-match space cell (helly-mod-double-arrow / locally-path-connected); Type A (ZFC)]. Does
the Helly space modulo the double arrow have the property 'locally path connected' in ZFC?
Resolving this undetermined cell tests whether Helly space modulo the double arrow witnesses an
open monograph row. -/
def PartialMatchHellyModDoubleArrowHasLocallyPathConnected : Prop :=
  LocallyPathConnectedSpace TopologyByExample.HellyModDoubleArrow.Space

/-- Is Hewitt's condensed Bernstein TPD corkscrew countably compact? [steen-seebach-2e,
Partial-match space cell (hewitt-bernstein-tpd / countably-compact); Type A (ZFC)]. Does the
Hewitt's condensed Bernstein TPD corkscrew have the property 'countably compact' in ZFC? Resolving
this undetermined cell tests whether Hewitt's condensed Bernstein TPD corkscrew witnesses an open
monograph row. -/
def PartialMatchHewittBernsteinTpdHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.HewittBernsteinTPD.Space

/-- Is Hewitt's condensed Bernstein TPD corkscrew first countable? [steen-seebach-2e,
Partial-match space cell (hewitt-bernstein-tpd / first-countable); Type A (ZFC)]. Does the
Hewitt's condensed Bernstein TPD corkscrew have the property 'first countable' in ZFC? Resolving
this undetermined cell tests whether Hewitt's condensed Bernstein TPD corkscrew witnesses an open
monograph row. -/
def PartialMatchHewittBernsteinTpdHasFirstCountable : Prop :=
  FirstCountableTopology TopologyByExample.HewittBernsteinTPD.Space

/-- Is Hewitt's condensed connected long-plank corkscrew countably compact? [steen-seebach-2e,
Partial-match space cell (hewitt-condensed-long-plank / countably-compact); Type A (ZFC)]. Does
the Hewitt's condensed connected long-plank corkscrew have the property 'countably compact' in
ZFC? Resolving this undetermined cell tests whether Hewitt's condensed connected long-plank
corkscrew witnesses an open monograph row. -/
def PartialMatchHewittCondensedLongPlankHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.HewittCondensedLongPlank.Space

/-- Is Hewitt condensation of the complete arc space over Rudin’s Dowker space separable?
[steen-seebach-2e, Partial-match space cell (hewitt-condensed-rudin-arc / separable); Type A
(ZFC)]. Does the Hewitt condensation of the complete arc space over Rudin’s Dowker space have the
property 'separable' in ZFC? Resolving this undetermined cell tests whether Hewitt condensation of
the complete arc space over Rudin’s Dowker space witnesses an open monograph row. -/
def PartialMatchHewittCondensedRudinArcHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.HewittCondensedRudinArc

/-- Is Hewitt star indiscrete loop sequentially compact? [steen-seebach-2e, Partial-match space
cell (hewitt-star-indiscrete-loop / sequentially-compact); Type A (ZFC)]. Does the Hewitt star
indiscrete loop have the property 'sequentially compact' in ZFC? Resolving this undetermined cell
tests whether Hewitt star indiscrete loop witnesses an open monograph row. -/
def PartialMatchHewittStarIndiscreteLoopHasSequentiallyCompact : Prop :=
  SeqCompactSpace TopologyByExample.HewittStarIndiscreteLoop

/-- Is Hewitt star indiscrete tail sequentially compact? [steen-seebach-2e, Partial-match space
cell (hewitt-star-indiscrete-tail / sequentially-compact); Type A (ZFC)]. Does the Hewitt star
indiscrete tail have the property 'sequentially compact' in ZFC? Resolving this undetermined cell
tests whether Hewitt star indiscrete tail witnesses an open monograph row. -/
def PartialMatchHewittStarIndiscreteTailHasSequentiallyCompact : Prop :=
  SeqCompactSpace TopologyByExample.HewittStarIndiscreteTail

/-- Is Hewitt TPD condensation over Rudin's Bernstein space separable? [steen-seebach-2e,
Partial-match space cell (hewitt-tpd-rudin-bernstein / separable); Type A (ZFC)]. Does the Hewitt
TPD condensation over Rudin's Bernstein space have the property 'separable' in ZFC? Resolving this
undetermined cell tests whether Hewitt TPD condensation over Rudin's Bernstein space witnesses an
open monograph row. -/
def PartialMatchHewittTpdRudinBernsteinHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.HewittTPDRudinBernstein.Space

/-- Is High-dimensional dispersion Polish space countable-dimensional?
[kechris-1995-classical-dst, Partial-match space cell (high-dim-dispersion-polish-space /
countable-dimensional); Type A (ZFC)]. Does the High-dimensional dispersion Polish space have the
property 'countable-dimensional' in ZFC? Resolving this undetermined cell tests whether
High-dimensional dispersion Polish space witnesses an open monograph row. -/
def PartialMatchHighDimDispersionPolishSpaceHasCountableDimensional : Prop :=
  TopologyByExample.CountableDimensionalSpace
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space

/-- Is High-dimensional dispersion Polish space finite-dimensional? [kechris-1995-classical-dst,
Partial-match space cell (high-dim-dispersion-polish-space / finite-dimensional); Type A (ZFC)].
Does the High-dimensional dispersion Polish space have the property 'finite-dimensional' in ZFC?
Resolving this undetermined cell tests whether High-dimensional dispersion Polish space witnesses
an open monograph row. -/
def PartialMatchHighDimDispersionPolishSpaceHasFiniteDimensional : Prop :=
  TopologyByExample.FiniteDimensionalSpace
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space

/-- Is High-dimensional dispersion Polish space fixed-point property? [kechris-1995-classical-dst,
Partial-match space cell (high-dim-dispersion-polish-space / fixed-point-property); Type A (ZFC)].
Does the High-dimensional dispersion Polish space have the property 'fixed-point property' in ZFC?
Resolving this undetermined cell tests whether High-dimensional dispersion Polish space witnesses
an open monograph row. -/
def PartialMatchHighDimDispersionPolishSpaceHasFixedPointProperty : Prop :=
  TopologyByExample.FixedPointProperty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space

/-- Is High-dimensional dispersion Polish space weakly infinite-dimensional?
[kechris-1995-classical-dst, Partial-match space cell (high-dim-dispersion-polish-space /
weakly-infinite-dimensional); Type A (ZFC)]. Does the High-dimensional dispersion Polish space
have the property 'weakly infinite-dimensional' in ZFC? Resolving this undetermined cell tests
whether High-dimensional dispersion Polish space witnesses an open monograph row. -/
def PartialMatchHighDimDispersionPolishSpaceHasWeaklyInfiniteDimensional : Prop :=
  TopologyByExample.WeaklyInfiniteDimensionalSpace
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space

/-- Is Hilbert cube strongly 2-homogeneous? [van-mill-2001-infinite-dimensional, Partial-match
space cell (hilbert-cube / strongly-2-homogeneous); Type A (ZFC)]. Does the Hilbert cube have the
property 'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Hilbert
cube witnesses an open monograph row. -/
def PartialMatchHilbertCubeHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → unitInterval)

/-- Is Hilbert cube strongly locally homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (hilbert-cube / strongly-locally-homogeneous); Type A (ZFC)]. Does the
Hilbert cube have the property 'strongly locally homogeneous' in ZFC? Resolving this undetermined
cell tests whether Hilbert cube witnesses an open monograph row. -/
def PartialMatchHilbertCubeHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → unitInterval)

/-- Is Infinite cage compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (infinite-cage /
compact-open-homeo-group); Type A (ZFC)]. Does the Infinite cage have the property 'compact-open
topological homeomorphism group' in ZFC? Resolving this undetermined cell tests whether Infinite
cage witnesses an open monograph row. -/
def PartialMatchInfiniteCageHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.InfiniteCage

/-- Is Infinite cage rigid? [kechris-1995-classical-dst, Partial-match space cell (infinite-cage /
rigid); Type A (ZFC)]. Does the Infinite cage have the property 'rigid' in ZFC? Resolving this
undetermined cell tests whether Infinite cage witnesses an open monograph row. -/
def PartialMatchInfiniteCageHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.InfiniteCage

/-- Is Integer broom homogeneous? [van-mill-2001-infinite-dimensional, Partial-match space cell
(integer-broom / homogeneous); Type A (ZFC)]. Does the Integer broom have the property
'homogeneous' in ZFC? Resolving this undetermined cell tests whether Integer broom witnesses an
open monograph row. -/
def PartialMatchIntegerBroomHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.IntegerBroom

/-- Is Integer broom open homeomorphism orbits? [van-mill-2001-infinite-dimensional, Partial-match
space cell (integer-broom / open-orbits); Type A (ZFC)]. Does the Integer broom have the property
'open homeomorphism orbits' in ZFC? Resolving this undetermined cell tests whether Integer broom
witnesses an open monograph row. -/
def PartialMatchIntegerBroomHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace TopologyByExample.IntegerBroom

/-- Is Plane with rational pairs removed bihomogeneous? [kechris-1995-classical-dst, Partial-match
space cell (irrational-coordinate-plane / bihomogeneous); Type A (ZFC)]. Does the Plane with
rational pairs removed have the property 'bihomogeneous' in ZFC? Resolving this undetermined cell
tests whether Plane with rational pairs removed witnesses an open monograph row. -/
def PartialMatchIrrationalCoordinatePlaneHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.IrrationalCoordinatePlane

/-- Is Plane with rational pairs removed dimension at most one? [kechris-1995-classical-dst,
Partial-match space cell (irrational-coordinate-plane / dim-at-most-one); Type A (ZFC)]. Does the
Plane with rational pairs removed have the property 'dimension at most one' in ZFC? Resolving this
undetermined cell tests whether Plane with rational pairs removed witnesses an open monograph row.
-/
def PartialMatchIrrationalCoordinatePlaneHasDimAtMostOne : Prop :=
  TopologyByExample.DimAtMostOneSpace TopologyByExample.IrrationalCoordinatePlane

/-- Is Plane with rational pairs removed finite-dimensional? [kechris-1995-classical-dst,
Partial-match space cell (irrational-coordinate-plane / finite-dimensional); Type A (ZFC)]. Does
the Plane with rational pairs removed have the property 'finite-dimensional' in ZFC? Resolving
this undetermined cell tests whether Plane with rational pairs removed witnesses an open monograph
row. -/
def PartialMatchIrrationalCoordinatePlaneHasFiniteDimensional : Prop :=
  TopologyByExample.FiniteDimensionalSpace TopologyByExample.IrrationalCoordinatePlane

/-- Is Plane with rational pairs removed homogeneous? [kechris-1995-classical-dst, Partial-match
space cell (irrational-coordinate-plane / homogeneous); Type A (ZFC)]. Does the Plane with
rational pairs removed have the property 'homogeneous' in ZFC? Resolving this undetermined cell
tests whether Plane with rational pairs removed witnesses an open monograph row. -/
def PartialMatchIrrationalCoordinatePlaneHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.IrrationalCoordinatePlane

/-- Is K-modified Hewitt condensed Bernstein–Niemytzki corkscrew countably compact?
[steen-seebach-2e, Partial-match space cell (k-modified-hewitt-corkscrew / countably-compact);
Type A (ZFC)]. Does the K-modified Hewitt condensed Bernstein–Niemytzki corkscrew have the
property 'countably compact' in ZFC? Resolving this undetermined cell tests whether K-modified
Hewitt condensed Bernstein–Niemytzki corkscrew witnesses an open monograph row. -/
def PartialMatchKModifiedHewittCorkscrewHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.KModifiedHewittCorkscrew.Space

/-- Is K-modified Hewitt condensed Bernstein–Niemytzki corkscrew second countable?
[steen-seebach-2e, Partial-match space cell (k-modified-hewitt-corkscrew / second-countable); Type
A (ZFC)]. Does the K-modified Hewitt condensed Bernstein–Niemytzki corkscrew have the property
'second countable' in ZFC? Resolving this undetermined cell tests whether K-modified Hewitt
condensed Bernstein–Niemytzki corkscrew witnesses an open monograph row. -/
def PartialMatchKModifiedHewittCorkscrewHasSecondCountable : Prop :=
  SecondCountableTopology TopologyByExample.KModifiedHewittCorkscrew.Space

/-- Is K-modified Hewitt condensed Bernstein–Niemytzki corkscrew σ-compact? [steen-seebach-2e,
Partial-match space cell (k-modified-hewitt-corkscrew / sigma-compact); Type A (ZFC)]. Does the
K-modified Hewitt condensed Bernstein–Niemytzki corkscrew have the property 'σ-compact' in ZFC?
Resolving this undetermined cell tests whether K-modified Hewitt condensed Bernstein–Niemytzki
corkscrew witnesses an open monograph row. -/
def PartialMatchKModifiedHewittCorkscrewHasSigmaCompact : Prop :=
  SigmaCompactSpace TopologyByExample.KModifiedHewittCorkscrew.Space

/-- Is K-topology on the real line abelian homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (k-topology /
abelian-homeomorphism-group); Type A (ZFC)]. Does the K-topology on the real line have the
property 'abelian homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
K-topology on the real line witnesses an open monograph row. -/
def PartialMatchKTopologyHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.KTopology

/-- Is K-topology on the real line compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (k-topology /
compact-open-homeo-group); Type A (ZFC)]. Does the K-topology on the real line have the property
'compact-open topological homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether K-topology on the real line witnesses an open monograph row. -/
def PartialMatchKTopologyHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.KTopology

/-- Is K-topology on the real line countable homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (k-topology /
countable-homeomorphism-group); Type A (ZFC)]. Does the K-topology on the real line have the
property 'countable homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
K-topology on the real line witnesses an open monograph row. -/
def PartialMatchKTopologyHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.KTopology

/-- Is Kirch space bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match space cell
(kirch-space / bihomogeneous); Type A (ZFC)]. Does the Kirch space have the property
'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Kirch space witnesses an
open monograph row. -/
def PartialMatchKirchSpaceHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.KirchSpace

/-- Is Knaster–Kuratowski bouquet over the countable non-Urysohn space countably compact?
[steen-seebach-2e, Partial-match space cell (knaster-non-urysohn-bouquet / countably-compact);
Type A (ZFC)]. Does the Knaster–Kuratowski bouquet over the countable non-Urysohn space have the
property 'countably compact' in ZFC? Resolving this undetermined cell tests whether
Knaster–Kuratowski bouquet over the countable non-Urysohn space witnesses an open monograph row.
-/
def PartialMatchKnasterNonUrysohnBouquetHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.KnasterNonUrysohnBouquet

/-- Is Knaster–Kuratowski bouquet over the first uncountable ordinal sequentially compact?
[steen-seebach-2e, Partial-match space cell (knaster-omega-one-bouquet / sequentially-compact);
Type A (ZFC)]. Does the Knaster–Kuratowski bouquet over the first uncountable ordinal have the
property 'sequentially compact' in ZFC? Resolving this undetermined cell tests whether
Knaster–Kuratowski bouquet over the first uncountable ordinal witnesses an open monograph row. -/
def PartialMatchKnasterOmegaOneBouquetHasSequentiallyCompact : Prop :=
  SeqCompactSpace TopologyByExample.KnasterOmegaOneBouquet

/-- Is Long line strongly 2-homogeneous? [van-mill-2001-infinite-dimensional, Partial-match space
cell (long-line / strongly-2-homogeneous); Type A (ZFC)]. Does the Long line have the property
'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Long line
witnesses an open monograph row. -/
def PartialMatchLongLineHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.LongLine

/-- Is Long ray countable homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (long-ray / countable-homeomorphism-group); Type A (ZFC)]. Does the Long ray have the
property 'countable homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Long ray witnesses an open monograph row. -/
def PartialMatchLongRayHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.LongRay

/-- Is Long ray finite homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (long-ray / finite-homeomorphism-group); Type A (ZFC)]. Does the Long ray have the
property 'finite homeomorphism group' in ZFC? Resolving this undetermined cell tests whether Long
ray witnesses an open monograph row. -/
def PartialMatchLongRayHasFiniteHomeomorphismGroup : Prop :=
  TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.LongRay

/-- Is Long ray strongly 2-homogeneous? [van-mill-2001-infinite-dimensional, Partial-match space
cell (long-ray / strongly-2-homogeneous); Type A (ZFC)]. Does the Long ray have the property
'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Long ray witnesses
an open monograph row. -/
def PartialMatchLongRayHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.LongRay

/-- Is Long ray strongly locally homogeneous? [van-mill-2001-infinite-dimensional, Partial-match
space cell (long-ray / strongly-locally-homogeneous); Type A (ZFC)]. Does the Long ray have the
property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests whether
Long ray witnesses an open monograph row. -/
def PartialMatchLongRayHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.LongRay

/-- Is Metric fan compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (metric-fan /
compact-open-homeo-group); Type A (ZFC)]. Does the Metric fan have the property 'compact-open
topological homeomorphism group' in ZFC? Resolving this undetermined cell tests whether Metric fan
witnesses an open monograph row. -/
def PartialMatchMetricFanHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MetricFan

/-- Is Metric fan finite homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (metric-fan / finite-homeomorphism-group); Type A (ZFC)]. Does the Metric fan have the
property 'finite homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Metric fan witnesses an open monograph row. -/
def PartialMatchMetricFanHasFiniteHomeomorphismGroup : Prop :=
  TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.MetricFan

/-- Is Metric fan torsion homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (metric-fan / torsion-homeomorphism-group); Type A (ZFC)]. Does the Metric fan have the
property 'torsion homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Metric fan witnesses an open monograph row. -/
def PartialMatchMetricFanHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.MetricFan

/-- Is Michael line strongly 2-homogeneous? [van-mill-2001-infinite-dimensional, Partial-match
space cell (michael-line / strongly-2-homogeneous); Type A (ZFC)]. Does the Michael line have the
property 'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Michael
line witnesses an open monograph row. -/
def PartialMatchMichaelLineHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.MichaelLine

/-- Is Michael line times the irrationals finitely many homeomorphism orbits?
[van-mill-2001-infinite-dimensional, Partial-match space cell (michael-line-times-irrationals /
finitely-many-orbits); Type A (ZFC)]. Does the Michael line times the irrationals have the
property 'finitely many homeomorphism orbits' in ZFC? Resolving this undetermined cell tests
whether Michael line times the irrationals witnesses an open monograph row. -/
def PartialMatchMichaelLineTimesIrrationalsHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.MichaelLine × (ℕ → ℕ))

/-- Is Misra’s $E_0$ abelian homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (misra-e0 / abelian-homeomorphism-group); Type A (ZFC)]. Does the Misra’s
$E_0$ have the property 'abelian homeomorphism group' in ZFC? Resolving this undetermined cell
tests whether Misra’s $E_0$ witnesses an open monograph row. -/
def PartialMatchMisraE0HasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.MisraE0

/-- Is Misra’s $E_0$ compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (misra-e0 /
compact-open-homeo-group); Type A (ZFC)]. Does the Misra’s $E_0$ have the property 'compact-open
topological homeomorphism group' in ZFC? Resolving this undetermined cell tests whether Misra’s
$E_0$ witnesses an open monograph row. -/
def PartialMatchMisraE0HasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MisraE0

/-- Is Misra’s $E_0$ countable homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (misra-e0 / countable-homeomorphism-group); Type A (ZFC)]. Does the
Misra’s $E_0$ have the property 'countable homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Misra’s $E_0$ witnesses an open monograph row. -/
def PartialMatchMisraE0HasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.MisraE0

/-- Is Misra’s $E_0$ finite homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (misra-e0 / finite-homeomorphism-group); Type A (ZFC)]. Does the Misra’s
$E_0$ have the property 'finite homeomorphism group' in ZFC? Resolving this undetermined cell
tests whether Misra’s $E_0$ witnesses an open monograph row. -/
def PartialMatchMisraE0HasFiniteHomeomorphismGroup : Prop :=
  TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.MisraE0

/-- Is Misra’s $E_0$ open homeomorphism orbits? [van-mill-2001-infinite-dimensional, Partial-match
space cell (misra-e0 / open-orbits); Type A (ZFC)]. Does the Misra’s $E_0$ have the property 'open
homeomorphism orbits' in ZFC? Resolving this undetermined cell tests whether Misra’s $E_0$
witnesses an open monograph row. -/
def PartialMatchMisraE0HasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace TopologyByExample.MisraE0

/-- Is Misra’s $E_0$ strongly locally homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (misra-e0 / strongly-locally-homogeneous); Type A (ZFC)]. Does the
Misra’s $E_0$ have the property 'strongly locally homogeneous' in ZFC? Resolving this undetermined
cell tests whether Misra’s $E_0$ witnesses an open monograph row. -/
def PartialMatchMisraE0HasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.MisraE0

/-- Is Modified Fort space abelian homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (modified-fort / abelian-homeomorphism-group); Type A (ZFC)]. Does the
Modified Fort space have the property 'abelian homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Modified Fort space witnesses an open monograph row. -/
def PartialMatchModifiedFortHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.ModifiedFort ℝ)

/-- Is Modified Fort space compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (modified-fort /
compact-open-homeo-group); Type A (ZFC)]. Does the Modified Fort space have the property
'compact-open topological homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether Modified Fort space witnesses an open monograph row. -/
def PartialMatchModifiedFortHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ModifiedFort ℝ)

/-- Is Modified Fort space finitely many homeomorphism orbits?
[van-mill-2001-infinite-dimensional, Partial-match space cell (modified-fort /
finitely-many-orbits); Type A (ZFC)]. Does the Modified Fort space have the property 'finitely
many homeomorphism orbits' in ZFC? Resolving this undetermined cell tests whether Modified Fort
space witnesses an open monograph row. -/
def PartialMatchModifiedFortHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.ModifiedFort ℝ)

/-- Is Modified Fort space homeomorphism fixed-point property?
[van-mill-2001-infinite-dimensional, Partial-match space cell (modified-fort /
homeomorphism-fixed-point-property); Type A (ZFC)]. Does the Modified Fort space have the property
'homeomorphism fixed-point property' in ZFC? Resolving this undetermined cell tests whether
Modified Fort space witnesses an open monograph row. -/
def PartialMatchModifiedFortHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ModifiedFort ℝ)

/-- Is Modified telophase space bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match
space cell (modified-telophase / bihomogeneous); Type A (ZFC)]. Does the Modified telophase space
have the property 'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Modified
telophase space witnesses an open monograph row. -/
def PartialMatchModifiedTelophaseHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.ModifiedTelophase

/-- Is Modified telophase space sober? [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Partial-match space cell (modified-telophase / sober); Type A (ZFC)]. Does the Modified telophase
space have the property 'sober' in ZFC? Resolving this undetermined cell tests whether Modified
telophase space witnesses an open monograph row. -/
def PartialMatchModifiedTelophaseHasSober : Prop :=
  TopologyByExample.SoberSpace TopologyByExample.ModifiedTelophase

/-- Is Modified telophase space well-filtered? [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Partial-match space cell (modified-telophase / well-filtered); Type A (ZFC)]. Does the Modified
telophase space have the property 'well-filtered' in ZFC? Resolving this undetermined cell tests
whether Modified telophase space witnesses an open monograph row. -/
def PartialMatchModifiedTelophaseHasWellFiltered : Prop :=
  TopologyByExample.WellFilteredSpace TopologyByExample.ModifiedTelophase

/-- Is Nested angles rigid? [kechris-1995-classical-dst, Partial-match space cell (nested-angles /
rigid); Type A (ZFC)]. Does the Nested angles have the property 'rigid' in ZFC? Resolving this
undetermined cell tests whether Nested angles witnesses an open monograph row. -/
def PartialMatchNestedAnglesHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.NestedAngles

/-- Is Nested rectangles embeddable in the real line? [kechris-1995-classical-dst, Partial-match
space cell (nested-rectangles / embeddable-in-real-line); Type A (ZFC)]. Does the Nested
rectangles have the property 'embeddable in the real line' in ZFC? Resolving this undetermined
cell tests whether Nested rectangles witnesses an open monograph row. -/
def PartialMatchNestedRectanglesHasEmbeddableInRealLine : Prop :=
  TopologyByExample.EmbeddableInRealLine TopologyByExample.NestedRectangles

/-- Is Nested rectangles homogeneous? [kechris-1995-classical-dst, Partial-match space cell
(nested-rectangles / homogeneous); Type A (ZFC)]. Does the Nested rectangles have the property
'homogeneous' in ZFC? Resolving this undetermined cell tests whether Nested rectangles witnesses
an open monograph row. -/
def PartialMatchNestedRectanglesHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.NestedRectangles

/-- Is Nested rectangles linearly orderable? [kechris-1995-classical-dst, Partial-match space cell
(nested-rectangles / linearly-orderable); Type A (ZFC)]. Does the Nested rectangles have the
property 'linearly orderable' in ZFC? Resolving this undetermined cell tests whether Nested
rectangles witnesses an open monograph row. -/
def PartialMatchNestedRectanglesHasLinearlyOrderable : Prop :=
  ∃ o : LinearOrder TopologyByExample.NestedRectangles, @OrderTopology
    TopologyByExample.NestedRectangles _ o.toPreorder

/-- Is Nested rectangles rigid? [kechris-1995-classical-dst, Partial-match space cell
(nested-rectangles / rigid); Type A (ZFC)]. Does the Nested rectangles have the property 'rigid'
in ZFC? Resolving this undetermined cell tests whether Nested rectangles witnesses an open
monograph row. -/
def PartialMatchNestedRectanglesHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.NestedRectangles

/-- Is First uncountable ordinal compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (omega-one /
compact-open-homeo-group); Type A (ZFC)]. Does the First uncountable ordinal have the property
'compact-open topological homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether First uncountable ordinal witnesses an open monograph row. -/
def PartialMatchOmegaOneHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OmegaOne

/-- Is First uncountable ordinal homeomorphism fixed-point property?
[van-mill-2001-infinite-dimensional, Partial-match space cell (omega-one /
homeomorphism-fixed-point-property); Type A (ZFC)]. Does the First uncountable ordinal have the
property 'homeomorphism fixed-point property' in ZFC? Resolving this undetermined cell tests
whether First uncountable ordinal witnesses an open monograph row. -/
def PartialMatchOmegaOneHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOne

/-- Is First uncountable ordinal open homeomorphism orbits? [van-mill-2001-infinite-dimensional,
Partial-match space cell (omega-one / open-orbits); Type A (ZFC)]. Does the First uncountable
ordinal have the property 'open homeomorphism orbits' in ZFC? Resolving this undetermined cell
tests whether First uncountable ordinal witnesses an open monograph row. -/
def PartialMatchOmegaOneHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace TopologyByExample.OmegaOne

/-- Is First uncountable ordinal strongly locally homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (omega-one /
strongly-locally-homogeneous); Type A (ZFC)]. Does the First uncountable ordinal have the property
'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests whether First
uncountable ordinal witnesses an open monograph row. -/
def PartialMatchOmegaOneHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OmegaOne

/-- Is Closed extension of the first uncountable ordinal compact-open topological homeomorphism
group? [van-mill-2001-infinite-dimensional, Partial-match space cell (omega-one-closed-extension /
compact-open-homeo-group); Type A (ZFC)]. Does the Closed extension of the first uncountable
ordinal have the property 'compact-open topological homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Closed extension of the first uncountable ordinal witnesses an
open monograph row. -/
def PartialMatchOmegaOneClosedExtensionHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.ClosedExtension
    TopologyByExample.OmegaOne)

/-- Is $\omega_1$ tail extension of the Bernstein connected set separable? [steen-seebach-2e,
Partial-match space cell (omega-one-tail-bernstein / separable); Type A (ZFC)]. Does the
$\omega_1$ tail extension of the Bernstein connected set have the property 'separable' in ZFC?
Resolving this undetermined cell tests whether $\omega_1$ tail extension of the Bernstein
connected set witnesses an open monograph row. -/
def PartialMatchOmegaOneTailBernsteinHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailBernstein

/-- Is $\omega_1$ tail extension of the comb space separable? [steen-seebach-2e, Partial-match
space cell (omega-one-tail-comb / separable); Type A (ZFC)]. Does the $\omega_1$ tail extension of
the comb space have the property 'separable' in ZFC? Resolving this undetermined cell tests
whether $\omega_1$ tail extension of the comb space witnesses an open monograph row. -/
def PartialMatchOmegaOneTailCombHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailComb

/-- Is $\omega_1$ tail extension of the comb space weakly locally compact? [steen-seebach-2e,
Partial-match space cell (omega-one-tail-comb / weakly-locally-compact); Type A (ZFC)]. Does the
$\omega_1$ tail extension of the comb space have the property 'weakly locally compact' in ZFC?
Resolving this undetermined cell tests whether $\omega_1$ tail extension of the comb space
witnesses an open monograph row. -/
def PartialMatchOmegaOneTailCombHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailComb

/-- Is $\omega_1$ tail extension of the long circle separable? [steen-seebach-2e, Partial-match
space cell (omega-one-tail-long-circle / separable); Type A (ZFC)]. Does the $\omega_1$ tail
extension of the long circle have the property 'separable' in ZFC? Resolving this undetermined
cell tests whether $\omega_1$ tail extension of the long circle witnesses an open monograph row.
-/
def PartialMatchOmegaOneTailLongCircleHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailLongCircle

/-- Is One-point compactification of the Hewitt star condensation over the telophase space
separable? [steen-seebach-2e, Partial-match space cell (opc-hewitt-telophase / separable); Type A
(ZFC)]. Does the One-point compactification of the Hewitt star condensation over the telophase
space have the property 'separable' in ZFC? Resolving this undetermined cell tests whether
One-point compactification of the Hewitt star condensation over the telophase space witnesses an
open monograph row. -/
def PartialMatchOpcHewittTelophaseHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.OpcHewittTelophase

/-- Is One-point compactification of the rationals abelian homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (opc-rationals /
abelian-homeomorphism-group); Type A (ZFC)]. Does the One-point compactification of the rationals
have the property 'abelian homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether One-point compactification of the rationals witnesses an open monograph row. -/
def PartialMatchOpcRationalsHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℚ)

/-- Is Open long ray strongly locally homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (open-long-ray / strongly-locally-homogeneous); Type A (ZFC)]. Does the
Open long ray have the property 'strongly locally homogeneous' in ZFC? Resolving this undetermined
cell tests whether Open long ray witnesses an open monograph row. -/
def PartialMatchOpenLongRayHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenLongRay

/-- Is Oscillatory punctiform graph countable-dimensional? [kechris-1995-classical-dst,
Partial-match space cell (oscillatory-punctiform-graph / countable-dimensional); Type A (ZFC)].
Does the Oscillatory punctiform graph have the property 'countable-dimensional' in ZFC? Resolving
this undetermined cell tests whether Oscillatory punctiform graph witnesses an open monograph row.
-/
def PartialMatchOscillatoryPunctiformGraphHasCountableDimensional : Prop :=
  TopologyByExample.CountableDimensionalSpace TopologyByExample.OscillatoryGraph.Space

/-- Is Oscillatory punctiform graph finite-dimensional? [kechris-1995-classical-dst, Partial-match
space cell (oscillatory-punctiform-graph / finite-dimensional); Type A (ZFC)]. Does the
Oscillatory punctiform graph have the property 'finite-dimensional' in ZFC? Resolving this
undetermined cell tests whether Oscillatory punctiform graph witnesses an open monograph row. -/
def PartialMatchOscillatoryPunctiformGraphHasFiniteDimensional : Prop :=
  TopologyByExample.FiniteDimensionalSpace TopologyByExample.OscillatoryGraph.Space

/-- Is Oscillatory punctiform graph homogeneous? [kechris-1995-classical-dst, Partial-match space
cell (oscillatory-punctiform-graph / homogeneous); Type A (ZFC)]. Does the Oscillatory punctiform
graph have the property 'homogeneous' in ZFC? Resolving this undetermined cell tests whether
Oscillatory punctiform graph witnesses an open monograph row. -/
def PartialMatchOscillatoryPunctiformGraphHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.OscillatoryGraph.Space

/-- Is Oscillatory punctiform graph locally compact? [kechris-1995-classical-dst, Partial-match
space cell (oscillatory-punctiform-graph / locally-compact); Type A (ZFC)]. Does the Oscillatory
punctiform graph have the property 'locally compact' in ZFC? Resolving this undetermined cell
tests whether Oscillatory punctiform graph witnesses an open monograph row. -/
def PartialMatchOscillatoryPunctiformGraphHasLocallyCompact : Prop :=
  LocallyCompactSpace TopologyByExample.OscillatoryGraph.Space

/-- Is Oscillatory punctiform graph punctiform? [kechris-1995-classical-dst, Partial-match space
cell (oscillatory-punctiform-graph / punctiform); Type A (ZFC)]. Does the Oscillatory punctiform
graph have the property 'punctiform' in ZFC? Resolving this undetermined cell tests whether
Oscillatory punctiform graph witnesses an open monograph row. -/
def PartialMatchOscillatoryPunctiformGraphHasPunctiform : Prop :=
  TopologyByExample.PunctiformSpace TopologyByExample.OscillatoryGraph.Space

/-- Is Euclidean plane strongly 2-homogeneous? [van-mill-2001-infinite-dimensional, Partial-match
space cell (plane / strongly-2-homogeneous); Type A (ZFC)]. Does the Euclidean plane have the
property 'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Euclidean
plane witnesses an open monograph row. -/
def PartialMatchPlaneHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace (ℝ × ℝ)

/-- Is Sum of a point and the Sierpiński space homeomorphism fixed-point property?
[van-mill-2001-infinite-dimensional, Partial-match space cell (point-plus-sierpinski /
homeomorphism-fixed-point-property); Type A (ZFC)]. Does the Sum of a point and the Sierpiński
space have the property 'homeomorphism fixed-point property' in ZFC? Resolving this undetermined
cell tests whether Sum of a point and the Sierpiński space witnesses an open monograph row. -/
def PartialMatchPointPlusSierpinskiHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty (Unit ⊕ Prop)

/-- Is Pseudo-arc bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match space cell
(pseudo-arc / bihomogeneous); Type A (ZFC)]. Does the Pseudo-arc have the property 'bihomogeneous'
in ZFC? Resolving this undetermined cell tests whether Pseudo-arc witnesses an open monograph row.
-/
def PartialMatchPseudoArcHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.PseudoArcConstruction.Space

/-- Is Pseudo-arc strongly 2-homogeneous? [van-mill-2001-infinite-dimensional, Partial-match space
cell (pseudo-arc / strongly-2-homogeneous); Type A (ZFC)]. Does the Pseudo-arc have the property
'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Pseudo-arc
witnesses an open monograph row. -/
def PartialMatchPseudoArcHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space

/-- Is Pseudo-arc strongly locally homogeneous? [van-mill-2001-infinite-dimensional, Partial-match
space cell (pseudo-arc / strongly-locally-homogeneous); Type A (ZFC)]. Does the Pseudo-arc have
the property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests whether
Pseudo-arc witnesses an open monograph row. -/
def PartialMatchPseudoArcHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space

/-- Is Pseudo-arc torsion homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (pseudo-arc / torsion-homeomorphism-group); Type A (ZFC)]. Does the Pseudo-arc have the
property 'torsion homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Pseudo-arc witnesses an open monograph row. -/
def PartialMatchPseudoArcHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.PseudoArcConstruction.Space

/-- Is Rational affine plane co-line space countable homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rational-affine-plane-co-line-space
/ countable-homeomorphism-group); Type A (ZFC)]. Does the Rational affine plane co-line space have
the property 'countable homeomorphism group' in ZFC? Resolving this undetermined cell tests
whether Rational affine plane co-line space witnesses an open monograph row. -/
def PartialMatchRationalAffinePlaneCoLineSpaceHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space

/-- Is Rational affine plane co-line space torsion homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rational-affine-plane-co-line-space
/ torsion-homeomorphism-group); Type A (ZFC)]. Does the Rational affine plane co-line space have
the property 'torsion homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Rational affine plane co-line space witnesses an open monograph row. -/
def PartialMatchRationalAffinePlaneCoLineSpaceHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space

/-- Is Rational open intervals upper-set space homeomorphism fixed-point property?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rational-intervals-upper-set-space
/ homeomorphism-fixed-point-property); Type A (ZFC)]. Does the Rational open intervals upper-set
space have the property 'homeomorphism fixed-point property' in ZFC? Resolving this undetermined
cell tests whether Rational open intervals upper-set space witnesses an open monograph row. -/
def PartialMatchRationalIntervalsUpperSetSpaceHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval

/-- Is Rational open intervals upper-set space strongly locally homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rational-intervals-upper-set-space
/ strongly-locally-homogeneous); Type A (ZFC)]. Does the Rational open intervals upper-set space
have the property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests
whether Rational open intervals upper-set space witnesses an open monograph row. -/
def PartialMatchRationalIntervalsUpperSetSpaceHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace
    TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.Interval

/-- Is Countable power of the rationals abelian homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rationals-power /
abelian-homeomorphism-group); Type A (ZFC)]. Does the Countable power of the rationals have the
property 'abelian homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Countable power of the rationals witnesses an open monograph row. -/
def PartialMatchRationalsPowerHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℚ)

/-- Is Countable power of the rationals strongly locally homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rationals-power /
strongly-locally-homogeneous); Type A (ZFC)]. Does the Countable power of the rationals have the
property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests whether
Countable power of the rationals witnesses an open monograph row. -/
def PartialMatchRationalsPowerHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℚ)

/-- Is Countable direct sum of real lines countably compact? [steen-seebach-2e, Partial-match
space cell (real-direct-sum / countably-compact); Type A (ZFC)]. Does the Countable direct sum of
real lines have the property 'countably compact' in ZFC? Resolving this undetermined cell tests
whether Countable direct sum of real lines witnesses an open monograph row. -/
def PartialMatchRealDirectSumHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.RealDirectSum

/-- Is Countable direct sum of real lines metrizable? [van-mill-2001-infinite-dimensional,
Partial-match space cell (real-direct-sum / metrizable); Type A (ZFC)]. Does the Countable direct
sum of real lines have the property 'metrizable' in ZFC? Resolving this undetermined cell tests
whether Countable direct sum of real lines witnesses an open monograph row. -/
def PartialMatchRealDirectSumHasMetrizable : Prop :=
  TopologicalSpace.MetrizableSpace TopologyByExample.RealDirectSum

/-- Is Countable direct sum of real lines strongly 2-homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (real-direct-sum /
strongly-2-homogeneous); Type A (ZFC)]. Does the Countable direct sum of real lines have the
property 'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Countable
direct sum of real lines witnesses an open monograph row. -/
def PartialMatchRealDirectSumHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RealDirectSum

/-- Is Countable direct sum of real lines torsion homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (real-direct-sum /
torsion-homeomorphism-group); Type A (ZFC)]. Does the Countable direct sum of real lines have the
property 'torsion homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Countable direct sum of real lines witnesses an open monograph row. -/
def PartialMatchRealDirectSumHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealDirectSum

/-- Is Real layered space abelian homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (real-layered-space / abelian-homeomorphism-group); Type A (ZFC)]. Does
the Real layered space have the property 'abelian homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Real layered space witnesses an open monograph row. -/
def PartialMatchRealLayeredSpaceHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X

/-- Is Real layered space metrizable? [van-mill-2001-infinite-dimensional, Partial-match space
cell (real-layered-space / metrizable); Type A (ZFC)]. Does the Real layered space have the
property 'metrizable' in ZFC? Resolving this undetermined cell tests whether Real layered space
witnesses an open monograph row. -/
def PartialMatchRealLayeredSpaceHasMetrizable : Prop :=
  TopologicalSpace.MetrizableSpace TopologyByExample.Spaces.RealLayeredSpace.X

/-- Is Real layered space torsion homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (real-layered-space / torsion-homeomorphism-group); Type A (ZFC)]. Does
the Real layered space have the property 'torsion homeomorphism group' in ZFC? Resolving this
undetermined cell tests whether Real layered space witnesses an open monograph row. -/
def PartialMatchRealLayeredSpaceHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X

/-- Is Countable power of the real line strongly 2-homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (real-power /
strongly-2-homogeneous); Type A (ZFC)]. Does the Countable power of the real line have the
property 'strongly 2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Countable
power of the real line witnesses an open monograph row. -/
def PartialMatchRealPowerHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℝ)

/-- Is Countable power of the real line strongly locally homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (real-power /
strongly-locally-homogeneous); Type A (ZFC)]. Does the Countable power of the real line have the
property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests whether
Countable power of the real line witnesses an open monograph row. -/
def PartialMatchRealPowerHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℝ)

/-- Is Countable power of the real line uniquely homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (real-power / uniquely-homogeneous); Type A (ZFC)]. Does the Countable
power of the real line have the property 'uniquely homogeneous' in ZFC? Resolving this
undetermined cell tests whether Countable power of the real line witnesses an open monograph row.
-/
def PartialMatchRealPowerHasUniquelyHomogeneous : Prop :=
  TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℝ)

/-- Is Real projective plane admits an h-space structure? [steen-seebach-2e, Partial-match space
cell (real-projective-plane / h-space); Type A (ZFC)]. Does the Real projective plane have the
property 'admits an h-space structure' in ZFC? Resolving this undetermined cell tests whether Real
projective plane witnesses an open monograph row. -/
def PartialMatchRealProjectivePlaneHasHSpace : Prop :=
  TopologyByExample.AdmitsHSpaceStructure TopologyByExample.RealProjectivePlane

/-- Is Real projective plane strongly 2-homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (real-projective-plane / strongly-2-homogeneous); Type A (ZFC)]. Does the
Real projective plane have the property 'strongly 2-homogeneous' in ZFC? Resolving this
undetermined cell tests whether Real projective plane witnesses an open monograph row. -/
def PartialMatchRealProjectivePlaneHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.RealProjectivePlane

/-- Is Real line with a cocountable point core-compact?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell (reals-cocountable-point
/ core-compact); Type A (ZFC)]. Does the Real line with a cocountable point have the property
'core-compact' in ZFC? Resolving this undetermined cell tests whether Real line with a cocountable
point witnesses an open monograph row. -/
def PartialMatchRealsCocountablePointHasCoreCompact : Prop :=
  TopologyByExample.CoreCompactSpace TopologyByExample.RealsCocountablePoint

/-- Is Continuum power of the real line abelian homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (reals-continuum-power /
abelian-homeomorphism-group); Type A (ZFC)]. Does the Continuum power of the real line have the
property 'abelian homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Continuum power of the real line witnesses an open monograph row. -/
def PartialMatchRealsContinuumPowerHasAbelianHomeomorphismGroup : Prop :=
  TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RealsContinuumPower

/-- Is Continuum power of the real line strongly locally homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (reals-continuum-power /
strongly-locally-homogeneous); Type A (ZFC)]. Does the Continuum power of the real line have the
property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests whether
Continuum power of the real line witnesses an open monograph row. -/
def PartialMatchRealsContinuumPowerHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealsContinuumPower

/-- Is Right order topology on rational interval $[0,1]\cap\mathbb{Q}$ baire?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell
(right-order-rational-unit-interval / baire); Type A (ZFC)]. Does the Right order topology on
rational interval $[0,1]\cap\mathbb{Q}$ have the property 'baire' in ZFC? Resolving this
undetermined cell tests whether Right order topology on rational interval $[0,1]\cap\mathbb{Q}$
witnesses an open monograph row. -/
def PartialMatchRightOrderRationalUnitIntervalHasBaire : Prop :=
  BaireSpace (Topology.WithUpper (Icc (0 : ℚ) 1))

/-- Is Right order topology on rational interval $[0,1]\cap\mathbb{Q}$ scott topology?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell
(right-order-rational-unit-interval / scott); Type A (ZFC)]. Does the Right order topology on
rational interval $[0,1]\cap\mathbb{Q}$ have the property 'scott topology' in ZFC? Resolving this
undetermined cell tests whether Right order topology on rational interval $[0,1]\cap\mathbb{Q}$
witnesses an open monograph row. -/
def PartialMatchRightOrderRationalUnitIntervalHasScott : Prop :=
  TopologyByExample.ScottTopologySpace (Topology.WithUpper (Icc (0 : ℚ) 1))

/-- Is Right order reals times the discrete reals compact-open topological homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell
(right-order-reals-times-discrete-reals / compact-open-homeo-group); Type A (ZFC)]. Does the Right
order reals times the discrete reals have the property 'compact-open topological homeomorphism
group' in ZFC? Resolving this undetermined cell tests whether Right order reals times the discrete
reals witnesses an open monograph row. -/
def PartialMatchRightOrderRealsTimesDiscreteRealsHasCompactOpenHomeoGroup : Prop :=
  TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ × WithDiscreteTopology ℝ)

/-- Is Rigid compact comb attachment countable-dimensional? [kechris-1995-classical-dst,
Partial-match space cell (rigid-compact-comb-attachment / countable-dimensional); Type A (ZFC)].
Does the Rigid compact comb attachment have the property 'countable-dimensional' in ZFC? Resolving
this undetermined cell tests whether Rigid compact comb attachment witnesses an open monograph
row. -/
def PartialMatchRigidCompactCombAttachmentHasCountableDimensional : Prop :=
  TopologyByExample.CountableDimensionalSpace
    TopologyByExample.Spaces.RigidCompactCombAttachment.Space

/-- Is Rigid compact comb attachment fixed-point property? [kechris-1995-classical-dst,
Partial-match space cell (rigid-compact-comb-attachment / fixed-point-property); Type A (ZFC)].
Does the Rigid compact comb attachment have the property 'fixed-point property' in ZFC? Resolving
this undetermined cell tests whether Rigid compact comb attachment witnesses an open monograph
row. -/
def PartialMatchRigidCompactCombAttachmentHasFixedPointProperty : Prop :=
  TopologyByExample.FixedPointProperty TopologyByExample.Spaces.RigidCompactCombAttachment.Space

/-- Is Rigid compact comb attachment has a countable dispersion set? [kechris-1995-classical-dst,
Partial-match space cell (rigid-compact-comb-attachment / has-countable-dispersion-set); Type A
(ZFC)]. Does the Rigid compact comb attachment have the property 'has a countable dispersion set'
in ZFC? Resolving this undetermined cell tests whether Rigid compact comb attachment witnesses an
open monograph row. -/
def PartialMatchRigidCompactCombAttachmentHasHasCountableDispersionSet : Prop :=
  TopologyByExample.HasCountableDispersionSet
    TopologyByExample.Spaces.RigidCompactCombAttachment.Space

/-- Is Rigid compact comb attachment weakly infinite-dimensional? [kechris-1995-classical-dst,
Partial-match space cell (rigid-compact-comb-attachment / weakly-infinite-dimensional); Type A
(ZFC)]. Does the Rigid compact comb attachment have the property 'weakly infinite-dimensional' in
ZFC? Resolving this undetermined cell tests whether Rigid compact comb attachment witnesses an
open monograph row. -/
def PartialMatchRigidCompactCombAttachmentHasWeaklyInfiniteDimensional : Prop :=
  TopologyByExample.WeaklyInfiniteDimensionalSpace
    TopologyByExample.Spaces.RigidCompactCombAttachment.Space

/-- Is Rigid nowhere locally compact Polish space connected? [kechris-1995-classical-dst,
Partial-match space cell (rigid-nowhere-locally-compact-polish / connected); Type A (ZFC)]. Does
the Rigid nowhere locally compact Polish space have the property 'connected' in ZFC? Resolving
this undetermined cell tests whether Rigid nowhere locally compact Polish space witnesses an open
monograph row. -/
def PartialMatchRigidNowhereLocallyCompactPolishHasConnected : Prop :=
  PreconnectedSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space

/-- Is Rigid nowhere locally compact Polish space locally connected? [kechris-1995-classical-dst,
Partial-match space cell (rigid-nowhere-locally-compact-polish / locally-connected); Type A
(ZFC)]. Does the Rigid nowhere locally compact Polish space have the property 'locally connected'
in ZFC? Resolving this undetermined cell tests whether Rigid nowhere locally compact Polish space
witnesses an open monograph row. -/
def PartialMatchRigidNowhereLocallyCompactPolishHasLocallyConnected : Prop :=
  LocallyConnectedSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space

/-- Is Rigid nowhere locally compact Polish space path connected? [kechris-1995-classical-dst,
Partial-match space cell (rigid-nowhere-locally-compact-polish / path-connected); Type A (ZFC)].
Does the Rigid nowhere locally compact Polish space have the property 'path connected' in ZFC?
Resolving this undetermined cell tests whether Rigid nowhere locally compact Polish space
witnesses an open monograph row. -/
def PartialMatchRigidNowhereLocallyCompactPolishHasPathConnected : Prop :=
  TopologyByExample.PathPreconnectedSpace
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space

/-- Is Rigid nowhere locally compact Polish space totally disconnected?
[kechris-1995-classical-dst, Partial-match space cell (rigid-nowhere-locally-compact-polish /
totally-disconnected); Type A (ZFC)]. Does the Rigid nowhere locally compact Polish space have the
property 'totally disconnected' in ZFC? Resolving this undetermined cell tests whether Rigid
nowhere locally compact Polish space witnesses an open monograph row. -/
def PartialMatchRigidNowhereLocallyCompactPolishHasTotallyDisconnected : Prop :=
  TotallyDisconnectedSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space

/-- Is Rigid nowhere locally compact Polish space totally separated? [kechris-1995-classical-dst,
Partial-match space cell (rigid-nowhere-locally-compact-polish / totally-separated); Type A
(ZFC)]. Does the Rigid nowhere locally compact Polish space have the property 'totally separated'
in ZFC? Resolving this undetermined cell tests whether Rigid nowhere locally compact Polish space
witnesses an open monograph row. -/
def PartialMatchRigidNowhereLocallyCompactPolishHasTotallySeparated : Prop :=
  TotallySeparatedSpace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space

/-- Is Rigid nowhere locally compact Polish space weakly infinite-dimensional?
[kechris-1995-classical-dst, Partial-match space cell (rigid-nowhere-locally-compact-polish /
weakly-infinite-dimensional); Type A (ZFC)]. Does the Rigid nowhere locally compact Polish space
have the property 'weakly infinite-dimensional' in ZFC? Resolving this undetermined cell tests
whether Rigid nowhere locally compact Polish space witnesses an open monograph row. -/
def PartialMatchRigidNowhereLocallyCompactPolishHasWeaklyInfiniteDimensional : Prop :=
  TopologyByExample.WeaklyInfiniteDimensionalSpace
    TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish.Space

/-- Is Real projective 3-space with an attached interval countable homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rp3-stick /
countable-homeomorphism-group); Type A (ZFC)]. Does the Real projective 3-space with an attached
interval have the property 'countable homeomorphism group' in ZFC? Resolving this undetermined
cell tests whether Real projective 3-space with an attached interval witnesses an open monograph
row. -/
def PartialMatchRp3StickHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RP3Stick

/-- Is Real projective 3-space with an attached interval torsion homeomorphism group?
[van-mill-2001-infinite-dimensional, Partial-match space cell (rp3-stick /
torsion-homeomorphism-group); Type A (ZFC)]. Does the Real projective 3-space with an attached
interval have the property 'torsion homeomorphism group' in ZFC? Resolving this undetermined cell
tests whether Real projective 3-space with an attached interval witnesses an open monograph row.
-/
def PartialMatchRp3StickHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RP3Stick

/-- Is Rubin-Schori-Walsh space open homeomorphism orbits? [van-mill-2001-infinite-dimensional,
Partial-match space cell (rsw-space / open-orbits); Type A (ZFC)]. Does the Rubin-Schori-Walsh
space have the property 'open homeomorphism orbits' in ZFC? Resolving this undetermined cell tests
whether Rubin-Schori-Walsh space witnesses an open monograph row. -/
def PartialMatchRswSpaceHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace TopologyByExample.RSWSpace

/-- Is Rubin-Schori-Walsh space strongly locally homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (rsw-space / strongly-locally-homogeneous); Type A (ZFC)]. Does the
Rubin-Schori-Walsh space have the property 'strongly locally homogeneous' in ZFC? Resolving this
undetermined cell tests whether Rubin-Schori-Walsh space witnesses an open monograph row. -/
def PartialMatchRswSpaceHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RSWSpace

/-- Is Complete arc space over Rudin’s Dowker space separable? [steen-seebach-2e, Partial-match
space cell (rudin-arc-space / separable); Type A (ZFC)]. Does the Complete arc space over Rudin’s
Dowker space have the property 'separable' in ZFC? Resolving this undetermined cell tests whether
Complete arc space over Rudin’s Dowker space witnesses an open monograph row. -/
def PartialMatchRudinArcSpaceHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.RudinArcSpace

/-- Is Complete Bernstein space over Rudin’s Dowker space weakly locally compact?
[steen-seebach-2e, Partial-match space cell (rudin-bernstein-space / weakly-locally-compact); Type
A (ZFC)]. Does the Complete Bernstein space over Rudin’s Dowker space have the property 'weakly
locally compact' in ZFC? Resolving this undetermined cell tests whether Complete Bernstein space
over Rudin’s Dowker space witnesses an open monograph row. -/
def PartialMatchRudinBernsteinSpaceHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.RudinBernsteinSpace

/-- Is Rudin’s Dowker space rigid? [van-mill-2001-infinite-dimensional, Partial-match space cell
(rudin-dowker-space / rigid); Type A (ZFC)]. Does the Rudin’s Dowker space have the property
'rigid' in ZFC? Resolving this undetermined cell tests whether Rudin’s Dowker space witnesses an
open monograph row. -/
def PartialMatchRudinDowkerSpaceHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.RudinDowker.Space

/-- Is Scattered product of $[0, 1]$ and $\omega_1$ separable? [steen-seebach-2e, Partial-match
space cell (scattered-omega-one-interval / separable); Type A (ZFC)]. Does the Scattered product
of $[0, 1]$ and $\omega_1$ have the property 'separable' in ZFC? Resolving this undetermined cell
tests whether Scattered product of $[0, 1]$ and $\omega_1$ witnesses an open monograph row. -/
def PartialMatchScatteredOmegaOneIntervalHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.ScatteredOmegaOneInterval

/-- Is Scattered product of $[0, 1]$ and $\omega_1$ sequentially compact? [steen-seebach-2e,
Partial-match space cell (scattered-omega-one-interval / sequentially-compact); Type A (ZFC)].
Does the Scattered product of $[0, 1]$ and $\omega_1$ have the property 'sequentially compact' in
ZFC? Resolving this undetermined cell tests whether Scattered product of $[0, 1]$ and $\omega_1$
witnesses an open monograph row. -/
def PartialMatchScatteredOmegaOneIntervalHasSequentiallyCompact : Prop :=
  SeqCompactSpace TopologyByExample.ScatteredOmegaOneInterval

/-- Is Scattered product of $[0, 1]$ and $\omega_1$ weakly locally compact? [steen-seebach-2e,
Partial-match space cell (scattered-omega-one-interval / weakly-locally-compact); Type A (ZFC)].
Does the Scattered product of $[0, 1]$ and $\omega_1$ have the property 'weakly locally compact'
in ZFC? Resolving this undetermined cell tests whether Scattered product of $[0, 1]$ and
$\omega_1$ witnesses an open monograph row. -/
def PartialMatchScatteredOmegaOneIntervalHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.ScatteredOmegaOneInterval

/-- Is Scattered product of $[0, 1]$ and $\omega_1$ with a natural tail weakly locally compact?
[steen-seebach-2e, Partial-match space cell (scattered-omega-one-nat-tail /
weakly-locally-compact); Type A (ZFC)]. Does the Scattered product of $[0, 1]$ and $\omega_1$ with
a natural tail have the property 'weakly locally compact' in ZFC? Resolving this undetermined cell
tests whether Scattered product of $[0, 1]$ and $\omega_1$ with a natural tail witnesses an open
monograph row. -/
def PartialMatchScatteredOmegaOneNatTailHasWeaklyLocallyCompact : Prop :=
  WeaklyLocallyCompactSpace TopologyByExample.ScatteredOmegaOneNatTail

/-- Is Complete Bernstein space over Scott’s modified Arens square countably compact?
[steen-seebach-2e, Partial-match space cell (scott-arens-bernstein-space / countably-compact);
Type A (ZFC)]. Does the Complete Bernstein space over Scott’s modified Arens square have the
property 'countably compact' in ZFC? Resolving this undetermined cell tests whether Complete
Bernstein space over Scott’s modified Arens square witnesses an open monograph row. -/
def PartialMatchScottArensBernsteinSpaceHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.ScottArensBernsteinSpace

/-- Is Complete Bernstein space over Scott’s modified Arens square second countable?
[steen-seebach-2e, Partial-match space cell (scott-arens-bernstein-space / second-countable); Type
A (ZFC)]. Does the Complete Bernstein space over Scott’s modified Arens square have the property
'second countable' in ZFC? Resolving this undetermined cell tests whether Complete Bernstein space
over Scott’s modified Arens square witnesses an open monograph row. -/
def PartialMatchScottArensBernsteinSpaceHasSecondCountable : Prop :=
  SecondCountableTopology TopologyByExample.ScottArensBernsteinSpace

/-- Is Complete Bernstein space over Scott’s modified Arens square σ-compact? [steen-seebach-2e,
Partial-match space cell (scott-arens-bernstein-space / sigma-compact); Type A (ZFC)]. Does the
Complete Bernstein space over Scott’s modified Arens square have the property 'σ-compact' in ZFC?
Resolving this undetermined cell tests whether Complete Bernstein space over Scott’s modified
Arens square witnesses an open monograph row. -/
def PartialMatchScottArensBernsteinSpaceHasSigmaCompact : Prop :=
  SigmaCompactSpace TopologyByExample.ScottArensBernsteinSpace

/-- Is Sharp layered space bihomogeneous? [van-mill-2001-infinite-dimensional, Partial-match space
cell (sharp-layered-space / bihomogeneous); Type A (ZFC)]. Does the Sharp layered space have the
property 'bihomogeneous' in ZFC? Resolving this undetermined cell tests whether Sharp layered
space witnesses an open monograph row. -/
def PartialMatchSharpLayeredSpaceHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X

/-- Is Sharp layered space countable homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (sharp-layered-space / countable-homeomorphism-group); Type A (ZFC)].
Does the Sharp layered space have the property 'countable homeomorphism group' in ZFC? Resolving
this undetermined cell tests whether Sharp layered space witnesses an open monograph row. -/
def PartialMatchSharpLayeredSpaceHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X

/-- Is Smyth powerdomain of the rationals coherent?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell
(smyth-powerdomain-rationals / coherent); Type A (ZFC)]. Does the Smyth powerdomain of the
rationals have the property 'coherent' in ZFC? Resolving this undetermined cell tests whether
Smyth powerdomain of the rationals witnesses an open monograph row. -/
def PartialMatchSmythPowerdomainRationalsHasCoherent : Prop :=
  TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ)

/-- Is Smyth powerdomain of the rationals countable?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell
(smyth-powerdomain-rationals / countable); Type A (ZFC)]. Does the Smyth powerdomain of the
rationals have the property 'countable' in ZFC? Resolving this undetermined cell tests whether
Smyth powerdomain of the rationals witnesses an open monograph row. -/
def PartialMatchSmythPowerdomainRationalsHasCountable : Prop :=
  Countable (TopologyByExample.SmythPowerdomain ℚ)

/-- Is Solomon space with repeated isolated levels countably compact? [steen-seebach-2e,
Partial-match space cell (solomon-repeated-isolated-levels / countably-compact); Type A (ZFC)].
Does the Solomon space with repeated isolated levels have the property 'countably compact' in ZFC?
Resolving this undetermined cell tests whether Solomon space with repeated isolated levels
witnesses an open monograph row. -/
def PartialMatchSolomonRepeatedIsolatedLevelsHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.SolomonVariant.Space

/-- Is Uncountable cofinite-plus-generic spectrum homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (spec-reals / homogeneous); Type A
(ZFC)]. Does the Uncountable cofinite-plus-generic spectrum have the property 'homogeneous' in
ZFC? Resolving this undetermined cell tests whether Uncountable cofinite-plus-generic spectrum
witnesses an open monograph row. -/
def PartialMatchSpecRealsHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.SpecRealSpace

/-- Is Uncountable cofinite-plus-generic spectrum open homeomorphism orbits?
[van-mill-2001-infinite-dimensional, Partial-match space cell (spec-reals / open-orbits); Type A
(ZFC)]. Does the Uncountable cofinite-plus-generic spectrum have the property 'open homeomorphism
orbits' in ZFC? Resolving this undetermined cell tests whether Uncountable cofinite-plus-generic
spectrum witnesses an open monograph row. -/
def PartialMatchSpecRealsHasOpenOrbits : Prop :=
  TopologyByExample.OpenOrbitsSpace TopologyByExample.SpecRealSpace

/-- Is Sphere admits an h-space structure? [steen-seebach-2e, Partial-match space cell (sphere /
h-space); Type A (ZFC)]. Does the Sphere have the property 'admits an h-space structure' in ZFC?
Resolving this undetermined cell tests whether Sphere witnesses an open monograph row. -/
def PartialMatchSphereHasHSpace : Prop :=
  TopologyByExample.AdmitsHSpaceStructure (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)

/-- Is Bouquet of pseudo-arcs over the split interval corson compact?
[pearl-2007-open-problems-ii, Partial-match space cell (split-interval-pseudo-arc /
corson-compact); Type A (ZFC)]. Does the Bouquet of pseudo-arcs over the split interval have the
property 'corson compact' in ZFC? Resolving this undetermined cell tests whether Bouquet of
pseudo-arcs over the split interval witnesses an open monograph row. -/
def PartialMatchSplitIntervalPseudoArcHasCorsonCompact : Prop :=
  TopologyByExample.CorsonCompactSpace TopologyByExample.SplitIntervalPseudoArc.Space

/-- Is Bouquet of pseudo-arcs over the split interval hereditarily separable?
[pearl-2007-open-problems-ii, Partial-match space cell (split-interval-pseudo-arc /
hereditarily-separable); Type A (ZFC)]. Does the Bouquet of pseudo-arcs over the split interval
have the property 'hereditarily separable' in ZFC? Resolving this undetermined cell tests whether
Bouquet of pseudo-arcs over the split interval witnesses an open monograph row. -/
def PartialMatchSplitIntervalPseudoArcHasHereditarilySeparable : Prop :=
  TopologyByExample.HereditarilySeparableSpace TopologyByExample.SplitIntervalPseudoArc.Space

/-- Is Bouquet of pseudo-arcs over the split interval separable? [steen-seebach-2e, Partial-match
space cell (split-interval-pseudo-arc / separable); Type A (ZFC)]. Does the Bouquet of pseudo-arcs
over the split interval have the property 'separable' in ZFC? Resolving this undetermined cell
tests whether Bouquet of pseudo-arcs over the split interval witnesses an open monograph row. -/
def PartialMatchSplitIntervalPseudoArcHasSeparable : Prop :=
  TopologicalSpace.SeparableSpace TopologyByExample.SplitIntervalPseudoArc.Space

/-- Is Stationary graph double-fibre quotient countably compact? [steen-seebach-2e, Partial-match
space cell (stationary-graph-double-quotient / countably-compact); Type A (ZFC)]. Does the
Stationary graph double-fibre quotient have the property 'countably compact' in ZFC? Resolving
this undetermined cell tests whether Stationary graph double-fibre quotient witnesses an open
monograph row. -/
def PartialMatchStationaryGraphDoubleQuotientHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.StationaryGraph.SpaceNotTS

/-- Is Stone–Čech compactification of discrete $\omega_1$ weight at most $\mathfrak{c}$?
[pearl-2007-open-problems-ii, Partial-match space cell (stone-cech-omega-one / weight-at-most-c);
Type A (ZFC)]. Does the Stone–Čech compactification of discrete $\omega_1$ have the property
'weight at most $\mathfrak{c}$' in ZFC? Resolving this undetermined cell tests whether Stone–Čech
compactification of discrete $\omega_1$ witnesses an open monograph row. -/
def PartialMatchStoneCechOmegaOneHasWeightAtMostC : Prop :=
  TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechOmegaOne.Space

/-- Is Global Swingle expansion with an Arens square summand countably compact? [steen-seebach-2e,
Partial-match space cell (swingle-arens-global / countably-compact); Type A (ZFC)]. Does the
Global Swingle expansion with an Arens square summand have the property 'countably compact' in
ZFC? Resolving this undetermined cell tests whether Global Swingle expansion with an Arens square
summand witnesses an open monograph row. -/
def PartialMatchSwingleArensGlobalHasCountablyCompact : Prop :=
  CountablyCompactSpace TopologyByExample.SwingleArensGlobal

/-- Is Tadpole countable homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (tadpole / countable-homeomorphism-group); Type A (ZFC)]. Does the Tadpole have the
property 'countable homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Tadpole witnesses an open monograph row. -/
def PartialMatchTadpoleHasCountableHomeomorphismGroup : Prop :=
  TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Tadpole

/-- Is Tadpole has a countable dispersion set? [kechris-1995-classical-dst, Partial-match space
cell (tadpole / has-countable-dispersion-set); Type A (ZFC)]. Does the Tadpole have the property
'has a countable dispersion set' in ZFC? Resolving this undetermined cell tests whether Tadpole
witnesses an open monograph row. -/
def PartialMatchTadpoleHasHasCountableDispersionSet : Prop :=
  TopologyByExample.HasCountableDispersionSet TopologyByExample.Tadpole

/-- Is Tadpole torsion homeomorphism group? [van-mill-2001-infinite-dimensional, Partial-match
space cell (tadpole / torsion-homeomorphism-group); Type A (ZFC)]. Does the Tadpole have the
property 'torsion homeomorphism group' in ZFC? Resolving this undetermined cell tests whether
Tadpole witnesses an open monograph row. -/
def PartialMatchTadpoleHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Tadpole

/-- Is Telophase space finitely many homeomorphism orbits? [van-mill-2001-infinite-dimensional,
Partial-match space cell (telophase / finitely-many-orbits); Type A (ZFC)]. Does the Telophase
space have the property 'finitely many homeomorphism orbits' in ZFC? Resolving this undetermined
cell tests whether Telophase space witnesses an open monograph row. -/
def PartialMatchTelophaseHasFinitelyManyOrbits : Prop :=
  TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Telophase

/-- Is Telophase space homeomorphism fixed-point property? [van-mill-2001-infinite-dimensional,
Partial-match space cell (telophase / homeomorphism-fixed-point-property); Type A (ZFC)]. Does the
Telophase space have the property 'homeomorphism fixed-point property' in ZFC? Resolving this
undetermined cell tests whether Telophase space witnesses an open monograph row. -/
def PartialMatchTelophaseHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Telophase

/-- Is Three-sphere countable dense homogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (three-sphere / countable-dense-homogeneous); Type A (ZFC)]. Does the
Three-sphere have the property 'countable dense homogeneous' in ZFC? Resolving this undetermined
cell tests whether Three-sphere witnesses an open monograph row. -/
def PartialMatchThreeSphereHasCountableDenseHomogeneous : Prop :=
  TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreeSphere

/-- Is Three-sphere torsion homeomorphism group? [van-mill-2001-infinite-dimensional,
Partial-match space cell (three-sphere / torsion-homeomorphism-group); Type A (ZFC)]. Does the
Three-sphere have the property 'torsion homeomorphism group' in ZFC? Resolving this undetermined
cell tests whether Three-sphere witnesses an open monograph row. -/
def PartialMatchThreeSphereHasTorsionHomeomorphismGroup : Prop :=
  TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreeSphere

/-- Is Topologist's sine curve chain bihomogeneous? [van-mill-2001-infinite-dimensional,
Partial-match space cell (topologists-sine-curve-chain / bihomogeneous); Type A (ZFC)]. Does the
Topologist's sine curve chain have the property 'bihomogeneous' in ZFC? Resolving this
undetermined cell tests whether Topologist's sine curve chain witnesses an open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasBihomogeneous : Prop :=
  TopologyByExample.BihomogeneousSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Topologist's sine curve chain contractible? [kechris-1995-classical-dst, Partial-match
space cell (topologists-sine-curve-chain / contractible); Type A (ZFC)]. Does the Topologist's
sine curve chain have the property 'contractible' in ZFC? Resolving this undetermined cell tests
whether Topologist's sine curve chain witnesses an open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasContractible : Prop :=
  ContractibleSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Topologist's sine curve chain dimension at most one? [kechris-1995-classical-dst,
Partial-match space cell (topologists-sine-curve-chain / dim-at-most-one); Type A (ZFC)]. Does the
Topologist's sine curve chain have the property 'dimension at most one' in ZFC? Resolving this
undetermined cell tests whether Topologist's sine curve chain witnesses an open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasDimAtMostOne : Prop :=
  TopologyByExample.DimAtMostOneSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Topologist's sine curve chain finite-dimensional? [kechris-1995-classical-dst,
Partial-match space cell (topologists-sine-curve-chain / finite-dimensional); Type A (ZFC)]. Does
the Topologist's sine curve chain have the property 'finite-dimensional' in ZFC? Resolving this
undetermined cell tests whether Topologist's sine curve chain witnesses an open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasFiniteDimensional : Prop :=
  TopologyByExample.FiniteDimensionalSpace
    TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Topologist's sine curve chain has a countable dispersion set? [kechris-1995-classical-dst,
Partial-match space cell (topologists-sine-curve-chain / has-countable-dispersion-set); Type A
(ZFC)]. Does the Topologist's sine curve chain have the property 'has a countable dispersion set'
in ZFC? Resolving this undetermined cell tests whether Topologist's sine curve chain witnesses an
open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasHasCountableDispersionSet : Prop :=
  TopologyByExample.HasCountableDispersionSet
    TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Topologist's sine curve chain homogeneous? [kechris-1995-classical-dst, Partial-match space
cell (topologists-sine-curve-chain / homogeneous); Type A (ZFC)]. Does the Topologist's sine curve
chain have the property 'homogeneous' in ZFC? Resolving this undetermined cell tests whether
Topologist's sine curve chain witnesses an open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasHomogeneous : Prop :=
  TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Topologist's sine curve chain path connected? [kechris-1995-classical-dst, Partial-match
space cell (topologists-sine-curve-chain / path-connected); Type A (ZFC)]. Does the Topologist's
sine curve chain have the property 'path connected' in ZFC? Resolving this undetermined cell tests
whether Topologist's sine curve chain witnesses an open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasPathConnected : Prop :=
  TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Topologist's sine curve chain strongly locally homogeneous?
[van-mill-2001-infinite-dimensional, Partial-match space cell (topologists-sine-curve-chain /
strongly-locally-homogeneous); Type A (ZFC)]. Does the Topologist's sine curve chain have the
property 'strongly locally homogeneous' in ZFC? Resolving this undetermined cell tests whether
Topologist's sine curve chain witnesses an open monograph row. -/
def PartialMatchTopologistsSineCurveChainHasStronglyLocallyHomogeneous : Prop :=
  TopologyByExample.StronglyLocallyHomogeneousSpace
    TopologyByExample.Spaces.TopologistsSineCurveChain.Space

/-- Is Torus strongly 2-homogeneous? [van-mill-2001-infinite-dimensional, Partial-match space cell
(torus / strongly-2-homogeneous); Type A (ZFC)]. Does the Torus have the property 'strongly
2-homogeneous' in ZFC? Resolving this undetermined cell tests whether Torus witnesses an open
monograph row. -/
def PartialMatchTorusHasStrongly2Homogeneous : Prop :=
  TopologyByExample.StronglyTwoHomogeneousSpace (Circle × Circle)

/-- Is Sum of two closed intervals homeomorphism fixed-point property?
[van-mill-2001-infinite-dimensional, Partial-match space cell (two-closed-intervals /
homeomorphism-fixed-point-property); Type A (ZFC)]. Does the Sum of two closed intervals have the
property 'homeomorphism fixed-point property' in ZFC? Resolving this undetermined cell tests
whether Sum of two closed intervals witnesses an open monograph row. -/
def PartialMatchTwoClosedIntervalsHasHomeomorphismFixedPointProperty : Prop :=
  TopologyByExample.HomeomorphismFixedPointProperty (unitInterval ⊕ unitInterval)

/-- Is Lattice with two limit points core-compact?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell (two-limit-lattice /
core-compact); Type A (ZFC)]. Does the Lattice with two limit points have the property
'core-compact' in ZFC? Resolving this undetermined cell tests whether Lattice with two limit
points witnesses an open monograph row. -/
def PartialMatchTwoLimitLatticeHasCoreCompact : Prop :=
  TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitLattice

/-- Is Lattice with two limit points locally compact?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell (two-limit-lattice /
locally-compact); Type A (ZFC)]. Does the Lattice with two limit points have the property 'locally
compact' in ZFC? Resolving this undetermined cell tests whether Lattice with two limit points
witnesses an open monograph row. -/
def PartialMatchTwoLimitLatticeHasLocallyCompact : Prop :=
  LocallyCompactSpace TopologyByExample.TwoLimitLattice

/-- Is Lattice with two limit points sober? [gierz-hofmann-keimel-lawson-mislove-scott-2003,
Partial-match space cell (two-limit-lattice / sober); Type A (ZFC)]. Does the Lattice with two
limit points have the property 'sober' in ZFC? Resolving this undetermined cell tests whether
Lattice with two limit points witnesses an open monograph row. -/
def PartialMatchTwoLimitLatticeHasSober : Prop :=
  TopologyByExample.SoberSpace TopologyByExample.TwoLimitLattice

/-- Is Lattice with two limit points well-filtered?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell (two-limit-lattice /
well-filtered); Type A (ZFC)]. Does the Lattice with two limit points have the property
'well-filtered' in ZFC? Resolving this undetermined cell tests whether Lattice with two limit
points witnesses an open monograph row. -/
def PartialMatchTwoLimitLatticeHasWellFiltered : Prop :=
  TopologyByExample.WellFilteredSpace TopologyByExample.TwoLimitLattice

/-- Is Tychonoff cube of weight $\aleph_1$ contains a copy of $\beta\mathbb{N}$?
[pearl-2007-open-problems-ii, Partial-match space cell (tychonoff-cube-omega-one /
contains-beta-nat); Type A (ZFC)]. Does the Tychonoff cube of weight $\aleph_1$ have the property
'contains a copy of $\beta\mathbb{N}$' in ZFC? Resolving this undetermined cell tests whether
Tychonoff cube of weight $\aleph_1$ witnesses an open monograph row. -/
def PartialMatchTychonoffCubeOmegaOneHasContainsBetaNat : Prop :=
  TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeOmegaOne.Space

/-- Is Tychonoff cube of weight $\aleph_1$ sequentially compact? [pearl-2007-open-problems-ii,
Partial-match space cell (tychonoff-cube-omega-one / sequentially-compact); Type A (ZFC)]. Does
the Tychonoff cube of weight $\aleph_1$ have the property 'sequentially compact' in ZFC? Resolving
this undetermined cell tests whether Tychonoff cube of weight $\aleph_1$ witnesses an open
monograph row. -/
def PartialMatchTychonoffCubeOmegaOneHasSequentiallyCompact : Prop :=
  SeqCompactSpace TopologyByExample.TychonoffCubeOmegaOne.Space

/-- Is Tychonoff cube of weight $2^{\mathfrak{c}}$ locally path connected? [steen-seebach-2e,
Partial-match space cell (tychonoff-cube-two-to-c / locally-path-connected); Type A (ZFC)]. Does
the Tychonoff cube of weight $2^{\mathfrak{c}}$ have the property 'locally path connected' in ZFC?
Resolving this undetermined cell tests whether Tychonoff cube of weight $2^{\mathfrak{c}}$
witnesses an open monograph row. -/
def PartialMatchTychonoffCubeTwoToCHasLocallyPathConnected : Prop :=
  LocallyPathConnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space

/-- Is Uncountable bouquet of circles lindelöf? [steen-seebach-2e, Partial-match space cell
(uncountable-bouquet / lindelof); Type A (ZFC)]. Does the Uncountable bouquet of circles have the
property 'lindelöf' in ZFC? Resolving this undetermined cell tests whether Uncountable bouquet of
circles witnesses an open monograph row. -/
def PartialMatchUncountableBouquetHasLindelof : Prop :=
  LindelofSpace TopologyByExample.UncountableBouquet

/-- Is Uncountable star lindelöf? [steen-seebach-2e, Partial-match space cell (uncountable-star /
lindelof); Type A (ZFC)]. Does the Uncountable star have the property 'lindelöf' in ZFC? Resolving
this undetermined cell tests whether Uncountable star witnesses an open monograph row. -/
def PartialMatchUncountableStarHasLindelof : Prop :=
  LindelofSpace TopologyByExample.UncountableStar

/-- Is Van Douwen's anti-Hausdorff Fréchet space sober?
[gierz-hofmann-keimel-lawson-mislove-scott-2003, Partial-match space cell (van-douwen-space /
sober); Type A (ZFC)]. Does the Van Douwen's anti-Hausdorff Fréchet space have the property
'sober' in ZFC? Resolving this undetermined cell tests whether Van Douwen's anti-Hausdorff Fréchet
space witnesses an open monograph row. -/
def PartialMatchVanDouwenSpaceHasSober : Prop :=
  TopologyByExample.SoberSpace (TopologyByExample.VanDouwen.Space
    TopologyByExample.MADSlicing.labelledFamily)

/-- Is Ważewski's universal dendrite rigid? [kechris-1995-classical-dst, Partial-match space cell
(wazewski-universal-dendrite / rigid); Type A (ZFC)]. Does the Ważewski's universal dendrite have
the property 'rigid' in ZFC? Resolving this undetermined cell tests whether Ważewski's universal
dendrite witnesses an open monograph row. -/
def PartialMatchWazewskiUniversalDendriteHasRigid : Prop :=
  TopologyByExample.RigidSpace TopologyByExample.UniversalDendriteConstruction.Space

/-- Countable dense homogeneous metric continua are strongly locally homogeneous
[hrusak-van-mill-2018-cdh-open-problems, §2, Problem 1′, and §3.1, Problem 7, Topology Appl. 241
(2018); Type A (ZFC)]. Is every countable dense homogeneous metrizable continuum (compact
connected metrizable space) strongly locally homogeneous? -/
def HrusakVanMillCDHMetricContinuumStronglyLocallyHomogeneous : Prop :=
  ∀ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X → ConnectedSpace X → TopologicalSpace.MetrizableSpace X →
      TopologyByExample.CountableDenseHomogeneousSpace X →
        TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- A connected separable metrizable countable dense homogeneous space that is not strongly
2-homogeneous [hrusak-van-mill-2018-cdh-open-problems, §3.1, Problem 8 (van Mill), Topology Appl.
241 (2018); Type A (ZFC)]. Is there a connected separable metrizable space that is countable dense
homogeneous but not strongly 2-homogeneous (some bijection between two-point subsets does not
extend to a homeomorphism)? -/
def VanMillConnectedSeparableMetrizableCDHNotStronglyTwoHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ConnectedSpace X ∧ TopologicalSpace.MetrizableSpace X ∧ TopologicalSpace.SeparableSpace X ∧
      TopologyByExample.CountableDenseHomogeneousSpace X ∧
        ¬ TopologyByExample.StronglyTwoHomogeneousSpace X

end TopologyByExample.OpenProblems.FrontierMined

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
David R. MacIver, who reviews it and is responsible for it.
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

end TopologyByExample.OpenProblems.FrontierMined

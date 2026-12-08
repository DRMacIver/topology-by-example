/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.NovakSpace

/-!
# Dataset-Mined Conjectures and Research Frontier Open Problems

This module formalizes the open problems arising directly from the *Topology by Example* research
frontier and dataset mining:

* The open problems curated in `content/problems/` (Nyikos's Problem 1, Vaughan's question,
  Ellentuck / van Douwen's `Ω` countable metacompactness, real box product covering/normality
  questions, and punctured `ℕ*` normality).
* Volume 1 (*Separation, Connectedness, and Covering*) ZFC-vs-conditional frontier boundaries and
  Lipham's Polish dispersion-free biconnected question.
* Volume 2 (*Compact Hausdorff Spaces*) 17 minimal size-2 ZFC-vs-conditional boundaries, all 49
  completely unresolved minimal size-3 frontier triples, and cardinal-invariant polytope questions.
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
    SeparableSpace X ∧ IsCompletelyMetrizableSpace X ∧
    BiconnectedSpace X ∧ ¬ HasDispersionPoint X

/-- Metrizable biconnected space without a dispersion point in ZFC [miller-1932, Monograph Vol.
1 Open Question 3; Miller 1932; Rudin 1995; Type A (ZFC)]. Does there exist in ZFC a
metrizable biconnected space with no dispersion point? -/
def Vol1ZfcMetrizableBiconnectedNoDispersion : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    MetrizableSpace X ∧ BiconnectedSpace X ∧ ¬ HasDispersionPoint X

/-- Completely metrizable biconnected space without a dispersion point in ZFC [lipham-2018,
Monograph Vol. 1 Open Question 3 & 4; Type A (ZFC)]. Does there exist in ZFC a completely
metrizable biconnected space with no dispersion point? -/
def Vol1ZfcCompletelyMetrizableBiconnectedNoDispersion : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsCompletelyMetrizableSpace X ∧ BiconnectedSpace X ∧ ¬ HasDispersionPoint X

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

/-- Compact Hausdorff ZFC Boundary #6: cardinality at most c, not sequentially compact
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary #6;
Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is cardinality at most
c, not sequentially compact? -/
def ChZfcBoundary06CardLeCAndNotSeqCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ SeqCompactSpace X

/-- Compact Hausdorff ZFC Boundary #7: not perfectly normal, hereditarily separable
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary #7;
Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is not perfectly
normal, hereditarily separable? -/
def ChZfcBoundary07NotT6AndHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ PerfectlyNormalSpace X ∧
    HereditarilySeparableSpace X

/-- Compact Hausdorff ZFC Boundary #8: not hereditarily paracompact, hereditarily separable
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary #8;
Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is not hereditarily
paracompact, hereditarily separable? -/
def ChZfcBoundary08NotHparAndHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ HereditarilyParacompactSpace X ∧
    HereditarilySeparableSpace X

/-- Compact Hausdorff ZFC Boundary #9: not first countable, hereditarily separable
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary #9;
Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is not first
countable, hereditarily separable? -/
def ChZfcBoundary09NotC1AndHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ FirstCountableTopology X ∧
    HereditarilySeparableSpace X

/-- Compact Hausdorff ZFC Boundary #10: not frechet urysohn, hereditarily separable
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary
#10; Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is not frechet
urysohn, hereditarily separable? -/
def ChZfcBoundary10NotFuAndHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ FrechetUrysohnSpace X ∧
    HereditarilySeparableSpace X

/-- Compact Hausdorff ZFC Boundary #11: not radial, hereditarily separable
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary
#11; Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is not radial,
hereditarily separable? -/
def ChZfcBoundary11NotRadialAndHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ RadialSpace X ∧
    HereditarilySeparableSpace X

/-- Compact Hausdorff ZFC Boundary #12: not sequential, hereditarily separable
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary
#12; Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is not
sequential, hereditarily separable? -/
def ChZfcBoundary12NotSequentialAndHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ SequentialSpace X ∧
    HereditarilySeparableSpace X

/-- Compact Hausdorff ZFC Boundary #13: not completely normal, hereditarily separable
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary
#13; Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is not completely
normal, hereditarily separable? -/
def ChZfcBoundary13NotT5AndHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ CompletelyNormalSpace X ∧
    HereditarilySeparableSpace X

/-- Compact Hausdorff ZFC Boundary #14: not sequentially compact, hereditarily separable
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary
#14; Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is not
sequentially compact, hereditarily separable? -/
def ChZfcBoundary14NotSeqCompactAndHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ SeqCompactSpace X ∧
    HereditarilySeparableSpace X

/-- Compact Hausdorff ZFC Boundary #15: not cardinality at most c, hereditarily separable
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary
#15; Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is not
cardinality at most c, hereditarily separable? -/
def ChZfcBoundary15NotCardLeCAndHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ CardinalityAtMostContinuum X ∧
    HereditarilySeparableSpace X

/-- Compact Hausdorff ZFC Boundary #16: perfectly normal, not hereditarily separable
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary
#16; Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is perfectly
normal, not hereditarily separable? -/
def ChZfcBoundary16T6AndNotHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    PerfectlyNormalSpace X ∧
    ¬ HereditarilySeparableSpace X

/-- Compact Hausdorff ZFC Boundary #17: not separable, perfectly normal
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal size-2 ZFC boundary
#17; Type A (ZFC)]. Does there exist in ZFC a compact Hausdorff space that is not separable,
perfectly normal? -/
def ChZfcBoundary17NotSeparableAndT6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ SeparableSpace X ∧
    PerfectlyNormalSpace X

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

/-- Compact Hausdorff Frontier Triple #4: not finite, cardinality at most c, not has nontrivial
convergent sequence [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #4; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is not finite, cardinality at most c, not has nontrivial convergent sequence? -/
def ChFrontier04NotFiniteAndCardLeCAndNotConvSeq : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ Finite X ∧
    CardinalityAtMostContinuum X ∧
    ¬ HasNontrivialConvergentSequence X

/-- Compact Hausdorff Frontier Triple #5: not countable, cardinality at most c, not has
nontrivial convergent sequence [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0
minimal unresolved size-3 triple #5; Type A (ZFC)]. Does there exist a compact Hausdorff
space that is not countable, cardinality at most c, not has nontrivial convergent sequence? -/
def ChFrontier05NotCountableAndCardLeCAndNotConvSeq : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ Countable X ∧
    CardinalityAtMostContinuum X ∧
    ¬ HasNontrivialConvergentSequence X

/-- Compact Hausdorff Frontier Triple #6: cardinality at most c, not metrizable, not has
nontrivial convergent sequence [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0
minimal unresolved size-3 triple #6; Type A (ZFC)]. Does there exist a compact Hausdorff
space that is cardinality at most c, not metrizable, not has nontrivial convergent sequence? -/
def ChFrontier06CardLeCAndNotMetrizableAndNotConvSeq : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ MetrizableSpace X ∧
    ¬ HasNontrivialConvergentSequence X

/-- Compact Hausdorff Frontier Triple #7: cardinality at most c, not first countable, not has
nontrivial convergent sequence [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0
minimal unresolved size-3 triple #7; Type A (ZFC)]. Does there exist a compact Hausdorff
space that is cardinality at most c, not first countable, not has nontrivial convergent
sequence? -/
def ChFrontier07CardLeCAndNotC1AndNotConvSeq : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ FirstCountableTopology X ∧
    ¬ HasNontrivialConvergentSequence X

/-- Compact Hausdorff Frontier Triple #8: cardinality at most c, not frechet urysohn, not has
nontrivial convergent sequence [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0
minimal unresolved size-3 triple #8; Type A (ZFC)]. Does there exist a compact Hausdorff
space that is cardinality at most c, not frechet urysohn, not has nontrivial convergent
sequence? -/
def ChFrontier08CardLeCAndNotFuAndNotConvSeq : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ FrechetUrysohnSpace X ∧
    ¬ HasNontrivialConvergentSequence X

/-- Compact Hausdorff Frontier Triple #9: cardinality at most c, not sequential, not has
nontrivial convergent sequence [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0
minimal unresolved size-3 triple #9; Type A (ZFC)]. Does there exist a compact Hausdorff
space that is cardinality at most c, not sequential, not has nontrivial convergent sequence? -/
def ChFrontier09CardLeCAndNotSequentialAndNotConvSeq : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ SequentialSpace X ∧
    ¬ HasNontrivialConvergentSequence X

/-- Compact Hausdorff Frontier Triple #10: cardinality at most c, not radial, not has nontrivial
convergent sequence [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #10; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is cardinality at most c, not radial, not has nontrivial convergent sequence? -/
def ChFrontier10CardLeCAndNotRadialAndNotConvSeq : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ RadialSpace X ∧
    ¬ HasNontrivialConvergentSequence X

/-- Compact Hausdorff Frontier Triple #11: cardinality at most c, not sequentially compact, not
has nontrivial convergent sequence [pearl-2007-open-problems-ii, Compact Hausdorff Study
v0.3.0 minimal unresolved size-3 triple #11; Type A (ZFC)]. Does there exist a compact
Hausdorff space that is cardinality at most c, not sequentially compact, not has nontrivial
convergent sequence? -/
def ChFrontier11CardLeCAndNotSeqCompactAndNotConvSeq : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ SeqCompactSpace X ∧
    ¬ HasNontrivialConvergentSequence X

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

/-- Compact Hausdorff Frontier Triple #13: cardinality at most c, not has nontrivial convergent
sequence, not perfectly normal [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0
minimal unresolved size-3 triple #13; Type A (ZFC)]. Does there exist a compact Hausdorff
space that is cardinality at most c, not has nontrivial convergent sequence, not perfectly
normal? -/
def ChFrontier13CardLeCAndNotConvSeqAndNotT6 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ HasNontrivialConvergentSequence X ∧
    ¬ PerfectlyNormalSpace X

/-- Compact Hausdorff Frontier Triple #14: cardinality at most c, not has nontrivial convergent
sequence, not hereditarily paracompact [pearl-2007-open-problems-ii, Compact Hausdorff Study
v0.3.0 minimal unresolved size-3 triple #14; Type A (ZFC)]. Does there exist a compact
Hausdorff space that is cardinality at most c, not has nontrivial convergent sequence, not
hereditarily paracompact? -/
def ChFrontier14CardLeCAndNotConvSeqAndNotHpar : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ HasNontrivialConvergentSequence X ∧
    ¬ HereditarilyParacompactSpace X

/-- Compact Hausdorff Frontier Triple #15: cardinality at most c, not has nontrivial convergent
sequence, not scattered [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #15; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is cardinality at most c, not has nontrivial convergent sequence, not scattered? -/
def ChFrontier15CardLeCAndNotConvSeqAndNotScattered : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ HasNontrivialConvergentSequence X ∧
    ¬ ScatteredSpace X

/-- Compact Hausdorff Frontier Triple #16: cardinality at most c, not has nontrivial convergent
sequence, not extremally disconnected [pearl-2007-open-problems-ii, Compact Hausdorff Study
v0.3.0 minimal unresolved size-3 triple #16; Type A (ZFC)]. Does there exist a compact
Hausdorff space that is cardinality at most c, not has nontrivial convergent sequence, not
extremally disconnected? -/
def ChFrontier16CardLeCAndNotConvSeqAndNotEd : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ HasNontrivialConvergentSequence X ∧
    ¬ ExtremallyDisconnected X

/-- Compact Hausdorff Frontier Triple #17: cardinality at most c, not has nontrivial convergent
sequence, not f space [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #17; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is cardinality at most c, not has nontrivial convergent sequence, not f space? -/
def ChFrontier17CardLeCAndNotConvSeqAndNotFSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ HasNontrivialConvergentSequence X ∧
    ¬ FSpace X

/-- Compact Hausdorff Frontier Triple #18: cardinality at most c, not has nontrivial convergent
sequence, not linearly orderable [pearl-2007-open-problems-ii, Compact Hausdorff Study
v0.3.0 minimal unresolved size-3 triple #18; Type A (ZFC)]. Does there exist a compact
Hausdorff space that is cardinality at most c, not has nontrivial convergent sequence, not
linearly orderable? -/
def ChFrontier18CardLeCAndNotConvSeqAndNotLo : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ HasNontrivialConvergentSequence X ∧
    ¬ (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)

/-- Compact Hausdorff Frontier Triple #19: cardinality at most c, not has nontrivial convergent
sequence, not dyadic [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #19; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is cardinality at most c, not has nontrivial convergent sequence, not dyadic? -/
def ChFrontier19CardLeCAndNotConvSeqAndNotDyadic : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ HasNontrivialConvergentSequence X ∧
    ¬ DyadicSpace X

/-- Compact Hausdorff Frontier Triple #20: cardinality at most c, not has nontrivial convergent
sequence, not eberlein compact [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0
minimal unresolved size-3 triple #20; Type A (ZFC)]. Does there exist a compact Hausdorff
space that is cardinality at most c, not has nontrivial convergent sequence, not eberlein
compact? -/
def ChFrontier20CardLeCAndNotConvSeqAndNotEberlein : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ HasNontrivialConvergentSequence X ∧
    ¬ EberleinCompactSpace X

/-- Compact Hausdorff Frontier Triple #21: cardinality at most c, not has nontrivial convergent
sequence, not corson compact [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0
minimal unresolved size-3 triple #21; Type A (ZFC)]. Does there exist a compact Hausdorff
space that is cardinality at most c, not has nontrivial convergent sequence, not corson
compact? -/
def ChFrontier21CardLeCAndNotConvSeqAndNotCorson : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ HasNontrivialConvergentSequence X ∧
    ¬ CorsonCompactSpace X

/-- Compact Hausdorff Frontier Triple #22: cardinality at most c, not has nontrivial convergent
sequence, not hereditarily separable [pearl-2007-open-problems-ii, Compact Hausdorff Study
v0.3.0 minimal unresolved size-3 triple #22; Type A (ZFC)]. Does there exist a compact
Hausdorff space that is cardinality at most c, not has nontrivial convergent sequence, not
hereditarily separable? -/
def ChFrontier22CardLeCAndNotConvSeqAndNotHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ HasNontrivialConvergentSequence X ∧
    ¬ HereditarilySeparableSpace X

/-- Compact Hausdorff Frontier Triple #23: cardinality at most c, not has nontrivial convergent
sequence, not zero dimensional [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0
minimal unresolved size-3 triple #23; Type A (ZFC)]. Does there exist a compact Hausdorff
space that is cardinality at most c, not has nontrivial convergent sequence, not zero
dimensional? -/
def ChFrontier23CardLeCAndNotConvSeqAndNotZd : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ HasNontrivialConvergentSequence X ∧
    ¬ ZeroDimensionalSpace X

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

/-- Compact Hausdorff Frontier Triple #25: cardinality at most c, not separable, not has
nontrivial convergent sequence [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0
minimal unresolved size-3 triple #25; Type A (ZFC)]. Does there exist a compact Hausdorff
space that is cardinality at most c, not separable, not has nontrivial convergent sequence? -/
def ChFrontier25CardLeCAndNotSeparableAndNotConvSeq : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ SeparableSpace X ∧
    ¬ HasNontrivialConvergentSequence X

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

/-- Compact Hausdorff Frontier Triple #27: separable, not countable tightness, completely normal
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal unresolved size-3
triple #27; Type A (ZFC)]. Does there exist a compact Hausdorff space that is separable, not
countable tightness, completely normal? -/
def ChFrontier27SeparableAndNotCountTightAndT5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    SeparableSpace X ∧
    ¬ CountablyTightSpace X ∧
    CompletelyNormalSpace X

/-- Compact Hausdorff Frontier Triple #28: cardinality at most c, not has nontrivial convergent
sequence, not completely normal [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0
minimal unresolved size-3 triple #28; Type A (ZFC)]. Does there exist a compact Hausdorff
space that is cardinality at most c, not has nontrivial convergent sequence, not completely
normal? -/
def ChFrontier28CardLeCAndNotConvSeqAndNotT5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ HasNontrivialConvergentSequence X ∧
    ¬ CompletelyNormalSpace X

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

/-- Compact Hausdorff Frontier Triple #30: cardinality at most c, not countable tightness, not
has nontrivial convergent sequence [pearl-2007-open-problems-ii, Compact Hausdorff Study
v0.3.0 minimal unresolved size-3 triple #30; Type A (ZFC)]. Does there exist a compact
Hausdorff space that is cardinality at most c, not countable tightness, not has nontrivial
convergent sequence? -/
def ChFrontier30CardLeCAndNotCountTightAndNotConvSeq : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ CountablyTightSpace X ∧
    ¬ HasNontrivialConvergentSequence X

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

/-- Compact Hausdorff Frontier Triple #34: cardinality at most c, not countable chain condition,
not has nontrivial convergent sequence [pearl-2007-open-problems-ii, Compact Hausdorff Study
v0.3.0 minimal unresolved size-3 triple #34; Type A (ZFC)]. Does there exist a compact
Hausdorff space that is cardinality at most c, not countable chain condition, not has
nontrivial convergent sequence? -/
def ChFrontier34CardLeCAndNotCccAndNotConvSeq : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    CardinalityAtMostContinuum X ∧
    ¬ (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    ¬ HasNontrivialConvergentSequence X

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

/-- Compact Hausdorff Frontier Triple #36: not weight at most c, countable chain condition, not
contains beta nat [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #36; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is not weight at most c, countable chain condition, not contains beta nat? -/
def ChFrontier36NotWeightLeCAndCccAndNotBetaNat : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ WeightAtMostContinuum X ∧
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    ¬ ContainsBetaNat X

/-- Compact Hausdorff Frontier Triple #37: countable chain condition, not perfectly normal,
corson compact [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #37; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is countable chain condition, not perfectly normal, corson compact? -/
def ChFrontier37CccAndNotT6AndCorson : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    ¬ PerfectlyNormalSpace X ∧
    CorsonCompactSpace X

/-- Compact Hausdorff Frontier Triple #38: countable chain condition, not hereditarily
paracompact, corson compact [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0
minimal unresolved size-3 triple #38; Type A (ZFC)]. Does there exist a compact Hausdorff
space that is countable chain condition, not hereditarily paracompact, corson compact? -/
def ChFrontier38CccAndNotHparAndCorson : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    ¬ HereditarilyParacompactSpace X ∧
    CorsonCompactSpace X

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

/-- Compact Hausdorff Frontier Triple #44: not weight at most c, countable chain condition,
completely normal [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #44; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is not weight at most c, countable chain condition, completely normal? -/
def ChFrontier44NotWeightLeCAndCccAndT5 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ WeightAtMostContinuum X ∧
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    CompletelyNormalSpace X

/-- Compact Hausdorff Frontier Triple #45: countable chain condition, not first countable,
corson compact [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #45; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is countable chain condition, not first countable, corson compact? -/
def ChFrontier45CccAndNotC1AndCorson : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    ¬ FirstCountableTopology X ∧
    CorsonCompactSpace X

/-- Compact Hausdorff Frontier Triple #46: countable chain condition, not completely normal,
corson compact [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal
unresolved size-3 triple #46; Type A (ZFC)]. Does there exist a compact Hausdorff space that
is countable chain condition, not completely normal, corson compact? -/
def ChFrontier46CccAndNotT5AndCorson : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    (∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    ¬ CompletelyNormalSpace X ∧
    CorsonCompactSpace X

/-- Compact Hausdorff Frontier Triple #47: not has nontrivial convergent sequence, not
completely normal, hereditarily separable [pearl-2007-open-problems-ii, Compact Hausdorff
Study v0.3.0 minimal unresolved size-3 triple #47; Type A (ZFC)]. Does there exist a compact
Hausdorff space that is not has nontrivial convergent sequence, not completely normal,
hereditarily separable? -/
def ChFrontier47NotConvSeqAndNotT5AndHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ HasNontrivialConvergentSequence X ∧
    ¬ CompletelyNormalSpace X ∧
    HereditarilySeparableSpace X

/-- Compact Hausdorff Frontier Triple #48: not frechet urysohn, sequential, hereditarily
separable [pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal unresolved
size-3 triple #48; Type A (ZFC)]. Does there exist a compact Hausdorff space that is not
frechet urysohn, sequential, hereditarily separable? -/
def ChFrontier48NotFuAndSequentialAndHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    ¬ FrechetUrysohnSpace X ∧
    SequentialSpace X ∧
    HereditarilySeparableSpace X

/-- Compact Hausdorff Frontier Triple #49: sequential, not radial, hereditarily separable
[pearl-2007-open-problems-ii, Compact Hausdorff Study v0.3.0 minimal unresolved size-3
triple #49; Type A (ZFC)]. Does there exist a compact Hausdorff space that is sequential,
not radial, hereditarily separable? -/
def ChFrontier49SequentialAndNotRadialAndHsep : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧
    T2Space X ∧
    SequentialSpace X ∧
    ¬ RadialSpace X ∧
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

/-- Compact Hausdorff ccc space of weight > c containing no copy of beta N
[juhasz-1980-cardinal, Compact Hausdorff Study cardinal-invariant polytope frontier; Type A
(ZFC)]. Does there exist in ZFC a compact Hausdorff ccc space of weight > c containing no
copy of beta N? -/
def PolytopeChCccWeightGtCNoBetaNat : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ topCellularity X ≤ ℵ₀ ∧
    𝔠 < topWeight X ∧ ¬ ContainsBetaNat X

/-- Non-separable perfectly normal compact Hausdorff space in ZFC [juhasz-1980-cardinal, Compact
Hausdorff Study cardinal-invariant polytope frontier; Type A (ZFC)]. Does there exist in ZFC
a non-separable perfectly normal compact Hausdorff space? (Independent: ST vs MA(aleph_1);
tests ZFC boundary.) -/
def PolytopeChNonseparablePerfectlyNormalCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ PerfectlyNormalSpace X ∧ ¬ SeparableSpace X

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

end TopologyByExample.OpenProblems.FrontierMined

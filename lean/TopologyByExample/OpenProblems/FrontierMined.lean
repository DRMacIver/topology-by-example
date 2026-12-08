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
# Research Frontier Open Problems

This module formalizes open problems arising directly from the *Topology by Example* research
frontier that are genuinely open in the topology literature (or direct variants of open problems
in the literature), together with the three literature problems already resolved in PR #1:

* The open problems curated in `content/problems/` (Nyikos's Problem 1, Vaughan's question,
  Ellentuck / van Douwen's `Ω` countable metacompactness, real box product covering/normality
  questions, and punctured `ℕ*` normality).
* Volume 1 (*Separation, Connectedness, and Covering*) open problems and ZFC scattered/biconnected
  frontier variants (Miller 1932, Solomon 1976, Rudin, Lipham 2018).
* Volume 2 (*Compact Hausdorff Spaces*, v0.8.0) genuinely open minimal size-3 frontier triples
  (Dow–Fremlin, non-tight Efimov, Arkhangel'skiĭ–Tall / Gruenhage–Koszmider, `T₅*` Efimov,
  Bella–Nyikos separable radial tightness, and Dow–Juhász 2021).
* Three literature problems resolved in ZFC in PR #1 (Duncan's space, Novak's space, and the
  countable power of the Franklin–Rajagopalan space).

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

/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# Compact Hausdorff spaces

These statements belong to the research frontier catalogue in `OpenProblems.FrontierMined`.

The original catalogue was written by Antigravity (Google's AI model) with additions by
Claude (Anthropic's AI model). Codex (OpenAI's AI model) separated the statements into
modules under the direction of David R. MacIver, who reviews them and is responsible for them.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.FrontierMined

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

/-- TBE-OP-11589 asks for a single model providing the inputs to the fourteen
small countably tight constructions in Volume 2. The injection records the
branch bound in Dow's construction. -/
def SmallEfimovWithSouslinTree : Prop :=
  SuslinLine.ExistsBinarySouslinTree ∧ 2 ^ (ℵ₁ : Cardinal.{0}) = 𝔠 ∧
  ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ Infinite X ∧
    Nonempty (X ↪ (OmegaOne → Bool)) ∧ ZeroDimensionalSpace X ∧ SeparableSpace X ∧
    CountablyTightSpace X ∧ ¬ HasNontrivialConvergentSequence X ∧ HereditarilySeparableSpace X

end TopologyByExample.OpenProblems.FrontierMined

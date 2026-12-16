/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.RealAndMetric.Bundle10
public import TopologyByExample.Spaces.General.Bundle14
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Spaces.SetTheoretic.Bundle04
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Selected problems from the literature and studies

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

/-- Realcompactness of every discrete space (Mackey–Ulam measurable cardinal problem)
[engelking-1989, Section 3.11; tools/sharpness.py candidate sharpening of
discrete-cardinality-c-implies-realcompact (drop cardinality-c); Type C (Consistency)]. Is
every discrete topological space realcompact? Equivalently (Mackey–Ulam), is there no
measurable cardinal? -/
def DiscreteSpacesRealcompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    DiscreteTopology X → TopologyByExample.RealcompactSpace X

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

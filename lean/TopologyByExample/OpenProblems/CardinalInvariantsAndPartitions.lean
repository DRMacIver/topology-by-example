/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Open Problems on Cardinal Invariants, Reflection, Scattered Spaces, and Partitions

This module formalizes genuinely open problems in set-theoretic and general topology concerning:

* **Classical cardinal bounds and inequalities**: Arhangel'skii's Lindelöf `G_δ`-point and
  first-countable `T₁` cardinality problems, Hajnal–Juhász spread bounds, normal extent vs.
  density, locally countable countably compact cardinality, linearly Lindelöf cardinality,
  and van Douwen's cellularity problem for compact homogeneous spaces.
* **`o(X)`, attainment (`sup = max`), and omitting cardinals**: de Groot's `o(X)^ω = o(X)`
  problem for compact and Hausdorff spaces, singular spread attainment, singular `π`-weight
  dense subspaces, omitting `ℵ₂` under GCH and in ZFC, and subbase-Lindelöf monotonicity.
* **Reflection of topological properties to `ℵ₁`**: Fleissner's collectionwise Hausdorff
  reflection, Hamburger's and Balogh's metrizability reflection, point-countable base
  reflection, Hajnal–Juhász / Weiss Lindelöf subspaces of size `ℵ₁`, and `ℵ₁`-paracompactness.
* **Thin-tall spaces, scattered height/width, and cardinal sequences**: Weiss's `ht(X) < ω₃`
  problem for compact scattered spaces of countable width, Bagaria / Juhász–Soukup–Weiss
  problems on LCS spaces of height `ω₃`, constant cardinal sequences, and universal LCS spaces.
* **Partition problems in topology and S/L-space descendants**: Todorčević's Conjecture (M)
  (Moore's Conjecture 4), cosmic-space questions, compact `hd` vs. `hL`, statement `(γ)`,
  `(S)` vs. Luzin spaces, Kunen's `2^{ℵ₀} < 2^{ℵ₁}` S-space question, and Weiss's
  topological arrow partition problems.
* **Chain conditions, precaliber, pointed ccc, and pseudoradial/monolithic spaces**: Tall's
  precaliber and `T₅` ccc questions, Juhász's pointed ccc productivity, perfectly normal
  compact products, finite productivity of compact pseudoradial spaces, and `C_p`-monotonicity.
* **Resolvability and dispersion character**: Malykhin, Comfort, and Pavlov questions on
  connected, Lindelöf, pseudocompact, countably compact, and singular-limit resolvability.

Every entry is stated as a pure Lean 4 `Prop` definition with explicit standing hypotheses.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions

/-! ### 1. Classical Cardinal Bounds and Inequalities -/

/-- Cardinality upper bound for regular Lindelöf spaces with `G_δ` points
[handbook-set-theoretic-topology, Ch. 2 §2, p. 74; juhasz-1980-cardinal, §2.27, p. 37;
Type A (ZFC)]. Does every regular `T₁` Lindelöf space with countable pseudocharacter have
cardinality at most `2^𝔠`? -/
def LindelofT3PointsGDeltaCardLeExpC : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → LindelofSpace X → topPseudocharacter X ≤ ℵ₀ →
    #X ≤ (2 : Cardinal.{0}) ^ 𝔠

/-- Hajnal–Juhász sharp spread bound for regular spaces [handbook-set-theoretic-topology,
Ch. 2 §2, p. 78; Type A (ZFC)]. Does every regular `T₁` space of countable spread have
cardinality at most `2^{ℵ₁}`? -/
def HajnalJuhaszCountableSpreadT3CardLeExpAlephOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → topSpread X ≤ ℵ₀ →
    #X ≤ (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0})

/-- Generalized Jones's lemma for normal spaces [encyclopedia-general-topology, j-2, p. 425;
Type B (Consistency)]. Does every normal `T₁` space satisfy `2^{e(X)} ≤ 2^{d(X)}`? -/
def NormalSpaceExpExtentLeExpDensity : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    NormalSpace X → T1Space X →
    (2 : Cardinal.{0}) ^ (topExtent X) ≤ (2 : Cardinal.{0}) ^ (topDensity X)

/-- Weiss's Question B1 on countably compact locally countable regular spaces
[van-mill-reed-1990-open-problems, Ch. 5, Question B1, p. 80; Type A (ZFC)]. Is there a cardinal
upper bound on the cardinality of countably compact, locally countable regular `T₁` spaces? -/
def CountablyCompactLocallyCountableRegularBounded : Prop :=
  ∃ κ : Cardinal.{0}, ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → CountablyCompactSpace X →
    (∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable) → #X ≤ κ

/-- Number of compact subsets bounded by pseudocharacter and spread
[handbook-set-theoretic-topology, Ch. 1 §9, p. 36; juhasz-1980-cardinal, §3.30, p. 87;
Type A (ZFC)]. Does every regular `T₁` space with countable pseudocharacter and countable spread
have at most `𝔠` compact subsets? -/
def CompactSubsetsBoundByExpPseudocharacterSpread : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → topPseudocharacter X ≤ ℵ₀ → topSpread X ≤ ℵ₀ →
    #{K : Set X | IsCompact K} ≤ 𝔠

/-- Arhangel'skii–Buzyakova cardinality bound for first-countable `ω₁`-Lindelöf `T₂` spaces
[pearl-2007-open-problems-ii, Ch. 26, Question 5, p. 229; Type A (ZFC)]. Does every
first-countable Hausdorff space in which every open cover of size at most `ℵ₁` has a countable
subcover have cardinality at most `𝔠`? -/
def FirstCountableOmegaOneLindelofT2CardLeC : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → FirstCountableTopology X →
    (∀ 𝒰 : Set (Set X), #𝒰 ≤ (Cardinal.aleph 1 : Cardinal.{0}) →
      (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ ⋃₀ 𝒱 = univ) →
    #X ≤ 𝔠

/-- Arhangel'skii–Buzyakova linearly Lindelöf non-Lindelöf space of size `ℵ_ω`
[pearl-2007-open-problems-ii, Ch. 26, Question 18, p. 230; Type A (ZFC)]. Does there exist a
regular `T₁` linearly Lindelöf, non-Lindelöf space of cardinality `ℵ_ω`? -/
def LinearlyLindelofNonLindelofSizeAlephOmega : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ LinearlyLindelofSpace X ∧ ¬ LindelofSpace X ∧
    #X = (Cardinal.aleph Ordinal.omega0 : Cardinal.{0})

/-- Normal linearly Lindelöf non-Lindelöf space of weight `ℵ_ω` [pearl-2007-open-problems-ii,
Ch. 26, Question 19, p. 230; Type A (ZFC)]. Does there exist a normal `T₁` linearly Lindelöf,
non-Lindelöf space of weight `ℵ_ω`? -/
def NormalLinearlyLindelofNonLindelofWeightAlephOmega : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ LinearlyLindelofSpace X ∧ ¬ LindelofSpace X ∧
    topWeight X = (Cardinal.aleph Ordinal.omega0 : Cardinal.{0})

/-- Upper bound on the Lindelöf degree of a product of two Lindelöf spaces
[handbook-set-theoretic-topology, Ch. 2 §4, p. 82; Type A (ZFC)]. Is the Lindelöf degree of the
product of two regular `T₁` Lindelöf spaces always bounded by `2^𝔠`? -/
def LindelofProductDegreeBoundByExpC : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    RegularSpace X → T1Space X → LindelofSpace X →
    RegularSpace Y → T1Space Y → LindelofSpace Y →
    topLindelofDegree (X × Y) ≤ (2 : Cardinal.{0}) ^ 𝔠

/-! ### 2. The Number of Open Sets `o(X)`, Attainment (`sup = max`), and Omitting Cardinals -/

/-- The `o(X)^ω = o(X)` problem for compact Hausdorff spaces [juhasz-1980-cardinal, §4.9, p. 107;
handbook-set-theoretic-topology, Ch. 1 §13, p. 48; encyclopedia-general-topology, a-3 §6, p. 16;
Type A (ZFC)]. Does every infinite compact Hausdorff space satisfy `o(X)^ℵ₀ = o(X)`? -/
def DeGrootOpenSetCountPowerOmegaCompactT2 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → CompactSpace X → T2Space X →
    (openSetCount X) ^ (ℵ₀ : Cardinal.{0}) = openSetCount X

/-- The `o(X)^ω = o(X)` problem for Hausdorff spaces [handbook-set-theoretic-topology,
Ch. 1 §13, p. 48; encyclopedia-general-topology, a-3 §6, p. 16; Type A (ZFC)]. Does every
infinite Hausdorff space satisfy `o(X)^ℵ₀ = o(X)`? -/
def DeGrootOpenSetCountPowerOmegaHausdorff : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → T2Space X →
    (openSetCount X) ^ (ℵ₀ : Cardinal.{0}) = openSetCount X

/-- Spread attainment at singular cardinals of countable cofinality in Hausdorff spaces
[handbook-set-theoretic-topology, Ch. 1 §12, p. 49; Type A (ZFC)]. If a Hausdorff space has
uncountable spread `κ` of countable cofinality, must it contain a discrete subset of size `κ`? -/
def SpreadAttainmentSingularCountableCofHausdorff : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → ℵ₀ < topSpread X → (Cardinal.ord (topSpread X)).cof = ℵ₀ →
    ∃ D : Set X, IsDiscrete D ∧ #D = topSpread X

/-- Spread attainment at singular cardinals in compact Hausdorff spaces
[handbook-set-theoretic-topology, Ch. 1 §12, p. 48 & Ch. 2 §8, p. 108; Type A (ZFC)]. If a
compact Hausdorff space has singular uncountable spread `κ`, must it contain a discrete subset
of size `κ`? -/
def SpreadAttainmentSingularCompactT2 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    ℵ₀ < topSpread X → (Cardinal.ord (topSpread X)).cof < topSpread X →
    ∃ D : Set X, IsDiscrete D ∧ #D = topSpread X

/-- Juhász's singular `π`-weight dense subspace problem [juhasz-1980-cardinal, Ch. 3 §3.14, p. 65;
Type A (ZFC)]. If a compact Hausdorff space has uncountable singular `π`-weight `κ`, must it
contain a dense subspace of density `κ`? -/
def JuhaszDenseSubspaceSingularPiWeight : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    ℵ₀ < topPiWeight X → (Cardinal.ord (topPiWeight X)).cof < topPiWeight X →
    ∃ Y : Set X, Dense Y ∧ topDensity Y = topPiWeight X

/-- Omitting `ℵ₂` by a compact Hausdorff space under GCH [handbook-set-theoretic-topology,
Ch. 1 §13, p. 49; Type C (Axiom-conditional)]. Assuming GCH, can a compact Hausdorff space of
cardinality strictly greater than `ℵ₂` have no closed subset of cardinality `ℵ₂`? -/
def CompactT2OmittingAlephTwoUnderGch : Prop :=
  (∀ κ : Cardinal.{0}, ℵ₀ ≤ κ → (2 : Cardinal.{0}) ^ κ = Order.succ κ) →
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ (Cardinal.aleph 2 : Cardinal.{0}) < #X ∧
    ∀ F : Set X, IsClosed F → #F ≠ (Cardinal.aleph 2 : Cardinal.{0})

/-- Closed subsets of uncountable-cofinality cardinalities under GCH
[handbook-set-theoretic-topology, Ch. 1 §13, p. 49; Type C (Axiom-conditional)]. Assuming GCH,
must every compact Hausdorff space `X` contain a closed subset of cardinality `κ` whenever
`ℵ₁ < κ < |X|` and `cf(κ) > ℵ₀`? -/
def CompactT2ClosedSubsetEveryUncountableCofCardUnderGch : Prop :=
  (∀ κ : Cardinal.{0}, ℵ₀ ≤ κ → (2 : Cardinal.{0}) ^ κ = Order.succ κ) →
  ∀ (X : Type) [TopologicalSpace X] (κ : Cardinal.{0}),
    CompactSpace X → T2Space X →
    (Cardinal.aleph 1 : Cardinal.{0}) < κ → κ < #X → ℵ₀ < (Cardinal.ord κ).cof →
    ∃ F : Set X, IsClosed F ∧ #F = κ

/-- Regular space omitting `ℵ₂` in ZFC [handbook-set-theoretic-topology, Ch. 2 §6, p. 93;
Type A (ZFC)]. Does there exist in ZFC a regular `T₁` space of cardinality strictly greater
than `ℵ₂` that has no closed subset of cardinality `ℵ₂`? -/
def RegularSpaceOmittingAlephTwoZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ (Cardinal.aleph 2 : Cardinal.{0}) < #X ∧
    ∀ F : Set X, IsClosed F → #F ≠ (Cardinal.aleph 2 : Cardinal.{0})

/-- Cardinality dichotomy for compact Hausdorff spaces of weight `ℵ₁`
[handbook-set-theoretic-topology, Ch. 2 §4 (*), p. 84; Type B (Consistency)]. Does every
compact Hausdorff space of weight `ℵ₁` have cardinality either `ℵ₁` or `2^{ℵ₁}`? -/
def CompactT2WeightAlephOneDichotomy : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → topWeight X = (Cardinal.aleph 1 : Cardinal.{0}) →
    #X = (Cardinal.aleph 1 : Cardinal.{0}) ∨
      #X = (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0})

/-- Cardinality dichotomy for compact Hausdorff spaces of weight `ℵ₁` together with `CH` and
`2^{ℵ₁} > ℵ₂` [handbook-set-theoretic-topology, Ch. 2 §4 (*), p. 84; Type C (Consistency)]. Is it
consistent that `𝔠 = ℵ₁`, `2^{ℵ₁} > ℵ₂`, and every compact Hausdorff space of weight `ℵ₁` has
cardinality `ℵ₁` or `2^{ℵ₁}`? Without the cardinal arithmetic the dichotomy holds whenever
`2^{ℵ₁} = ℵ₂` or `𝔠 = 2^{ℵ₁}`, and it fails whenever `ℵ₁ < 𝔠 < 2^{ℵ₁}`. -/
def CompactT2WeightAlephOneDichotomyWithChAndLargePowerAlephOne : Prop :=
  (𝔠 : Cardinal.{0}) = Cardinal.aleph 1 ∧
    (Cardinal.aleph 2 : Cardinal.{0}) < (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) ∧
    ∀ (X : Type) [TopologicalSpace X],
      CompactSpace X → T2Space X → topWeight X = (Cardinal.aleph 1 : Cardinal.{0}) →
      #X = (Cardinal.aleph 1 : Cardinal.{0}) ∨
        #X = (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0})

/-- Monotonicity of subbase-Lindelöfness for discrete spaces [handbook-set-theoretic-topology,
Ch. 2 §6, p. 93; Type A (ZFC)]. Do there exist uncountable cardinals `κ < λ` such that the
discrete space of size `λ` admits a Lindelöf open subbase while the discrete space of size `κ`
does not? -/
def SubbaseLindelofDiscreteMonotonicity : Prop :=
  ∃ (A B : Type) (_ : TopologicalSpace A) (_ : TopologicalSpace B),
    DiscreteTopology A ∧ DiscreteTopology B ∧ ℵ₀ < #A ∧ #A < #B ∧
    (∃ 𝒮 : Set (Set B),
      (∀ U : Set B, IsOpen U → ∀ x ∈ U, ∃ F : Finset (Set B),
        (↑F : Set (Set B)) ⊆ 𝒮 ∧ x ∈ ⋂ S ∈ F, S ∧ (⋂ S ∈ F, S) ⊆ U) ∧
      (∀ 𝒰 ⊆ 𝒮, ⋃₀ 𝒰 = univ → ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ ⋃₀ 𝒱 = univ)) ∧
    ¬ (∃ 𝒮 : Set (Set A),
      (∀ U : Set A, IsOpen U → ∀ x ∈ U, ∃ F : Finset (Set A),
        (↑F : Set (Set A)) ⊆ 𝒮 ∧ x ∈ ⋂ S ∈ F, S ∧ (⋂ S ∈ F, S) ⊆ U) ∧
      (∀ 𝒰 ⊆ 𝒮, ⋃₀ 𝒰 = univ → ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ ⋃₀ 𝒱 = univ))

/-! ### 3. Reflection of Topological Properties to `ℵ₁` -/

/-- Fleissner's reflection problem for collectionwise Hausdorffness
[pearl-2007-open-problems-ii, Ch. 28, Problem 1, p. 241; Type B (Consistency)]. Is every
first-countable regular `T₁` `ℵ₁`-collectionwise Hausdorff space collectionwise Hausdorff? -/
def FleissnerFirstCountableCollectionwiseHausdorffReflection : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → FirstCountableTopology X →
    (∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ (Cardinal.aleph 1 : Cardinal.{0}) →
      ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ x.val ∈ U x) ∧
        Pairwise (fun x y => Disjoint (U x) (U y))) →
    IsCollectionwiseHausdorff X

/-- Normal Moore space metrizability with `2^{ℵ₀} = ℵ₂` [pearl-2007-open-problems-ii, Ch. 28,
Problem 3, p. 241; Type B (Consistency)]. Is `𝔠 = ℵ₂` consistent with every normal Moore space
being metrizable? -/
def ContinuumAlephTwoNormalMooreMetrizable : Prop :=
  𝔠 = (Cardinal.aleph 2 : Cardinal.{0}) ∧
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → IsMooreSpace X → MetrizableSpace X

/-- Point-countable base reflection for first-countable spaces [pearl-2007-open-problems-ii,
Ch. 28, Problem 5, p. 244; Type B (Consistency)]. Is it consistent that every first-countable
regular `T₁` space whose subspaces of size at most `ℵ₁` have a point-countable base itself has
a point-countable base? -/
def FirstCountablePointCountableBaseReflection : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → FirstCountableTopology X →
    (∀ Y : Set X, #Y ≤ (Cardinal.aleph 1 : Cardinal.{0}) → HasPointCountableBase Y) →
    HasPointCountableBase X

/-- Balogh's metrizability reflection for countably tight spaces [pearl-2007-open-problems-ii,
Ch. 28, p. 243; Type B (Consistency)]. Is every countably tight regular `T₁` space whose
subspaces of size at most `ℵ₁` are all metrizable itself metrizable? -/
def CountablyTightMetrizabilityReflection : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → CountablyTightSpace X →
    (∀ Y : Set X, #Y ≤ (Cardinal.aleph 1 : Cardinal.{0}) → MetrizableSpace Y) →
    MetrizableSpace X

/-- Weiss's Question B6 on Lindelöf spaces of size `ℵ₂` [van-mill-reed-1990-open-problems,
Ch. 5, Question B6, p. 81; Type A (ZFC)]. Does every regular `T₁` Lindelöf space of cardinality
`ℵ₂` have a Lindelöf subspace of cardinality `ℵ₁`? -/
def WeissLindelofAlephTwoHasLindelofAlephOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → LindelofSpace X →
    #X = (Cardinal.aleph 2 : Cardinal.{0}) →
    ∃ Y : Set X, #Y = (Cardinal.aleph 1 : Cardinal.{0}) ∧ LindelofSpace Y

/-- Tall's Question F3 on first-countable `ℵ₁`-paracompact non-paracompact spaces
[van-mill-reed-1990-open-problems, Ch. 3F, Question F3, p. 30; Type A (ZFC)]. Does there exist
in ZFC a first-countable regular `T₁` space in which every open cover of size at most `ℵ₁` has
a locally finite open refinement, yet the space is not paracompact? -/
def FirstCountableAlephOneParacompactNotParacompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ FirstCountableTopology X ∧
    (∀ 𝒰 : Set (Set X), #𝒰 ≤ (Cardinal.aleph 1 : Cardinal.{0}) →
      (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ 𝒱 : Set (Set X), (∀ V ∈ 𝒱, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧
        ⋃₀ 𝒱 = univ ∧ LocallyFinite (fun v : 𝒱 => v.val)) ∧
    ¬ ParacompactSpace X

/-- Tall's Question F2 on normal products with `ω₁ + 1` [van-mill-reed-1990-open-problems,
Ch. 3F, Question F2, p. 29; Type A (ZFC)]. Does there exist in ZFC a first-countable regular
`T₁` space `X` such that `X × (ω₁ + 1)` is normal yet `X` is not paracompact? -/
def FirstCountableProductOmegaOnePlusOneNormalNotParacompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ FirstCountableTopology X ∧
    NormalSpace (X × Set.Iic (Ordinal.omega 1 : Ordinal.{0})) ∧
    ¬ ParacompactSpace X

/-! ### 4. Thin-Tall Spaces, Scattered Height/Width, and Cardinal Sequences -/

/-- Weiss's Question B5 on the height of compact scattered spaces of countable width
[van-mill-reed-1990-open-problems, Ch. 5, Question B5, p. 81; pearl-2007-open-problems-ii,
Ch. 11 §5, p. 119; Type A (ZFC)]. Does every compact Hausdorff scattered space whose Cantor–
Bendixson levels are all countable have height strictly less than `ω₃`? -/
def WeissCompactScatteredCountableWidthHeightLtOmegaThree : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → ScatteredSpace X →
    (∀ α : Ordinal.{0},
      #((iteratedDerivedSet (univ : Set X) α \
        iteratedDerivedSet (univ : Set X) (α + 1) : Set X)) ≤ ℵ₀) →
    iteratedDerivedSet (univ : Set X) (Ordinal.omega 3 : Ordinal.{0}) = ∅

/-- Locally compact scattered Hausdorff space of countable width and height `ω₃`
[pearl-2007-open-problems-ii, Ch. 11, Problem 5.2, p. 119; Type B (Consistency)]. Is it
consistent that there exists a locally compact scattered Hausdorff space of countable width and
Cantor–Bendixson height `ω₃`? -/
def LcsSpaceCountableWidthHeightOmegaThree : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧
    (∀ α : Ordinal.{0},
      #((iteratedDerivedSet (univ : Set X) α \
        iteratedDerivedSet (univ : Set X) (α + 1) : Set X)) ≤ ℵ₀) ∧
    iteratedDerivedSet (univ : Set X) (Ordinal.omega 3 : Ordinal.{0}) = ∅ ∧
    ∀ β < (Ordinal.omega 3 : Ordinal.{0}), (iteratedDerivedSet (univ : Set X) β).Nonempty

/-- Locally compact scattered Hausdorff space of width `ℵ₁` and height `ω₃`
[pearl-2007-open-problems-ii, Ch. 11, Problem 5.3, p. 119; encyclopedia-general-topology,
g-8, p. 352; Type B (Consistency)]. Is it consistent that there exists a locally compact
scattered Hausdorff space of width at most `ℵ₁` and Cantor–Bendixson height `ω₃`? -/
def LcsSpaceWidthAlephOneHeightOmegaThree : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧
    (∀ α : Ordinal.{0},
      #((iteratedDerivedSet (univ : Set X) α \
        iteratedDerivedSet (univ : Set X) (α + 1) : Set X)) ≤
        (Cardinal.aleph 1 : Cardinal.{0})) ∧
    iteratedDerivedSet (univ : Set X) (Ordinal.omega 3 : Ordinal.{0}) = ∅ ∧
    ∀ β < (Ordinal.omega 3 : Ordinal.{0}), (iteratedDerivedSet (univ : Set X) β).Nonempty

/-- Locally compact scattered Hausdorff space with `ℵ₂` isolated points and height `ω₃` in ZFC
[pearl-2007-open-problems-ii, Ch. 11, Problem 4.5, p. 119; encyclopedia-general-topology,
g-8, p. 352; Type A (ZFC)]. Does there exist in ZFC a locally compact scattered Hausdorff space
with `ℵ₂` isolated points and Cantor–Bendixson height `ω₃`? -/
def LcsSpaceAlephTwoIsolatedHeightOmegaThreeZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧
    #((univ \ iteratedDerivedSet (univ : Set X) 1 : Set X)) =
      (Cardinal.aleph 2 : Cardinal.{0}) ∧
    iteratedDerivedSet (univ : Set X) (Ordinal.omega 3 : Ordinal.{0}) = ∅ ∧
    ∀ β < (Ordinal.omega 3 : Ordinal.{0}), (iteratedDerivedSet (univ : Set X) β).Nonempty

/-- Locally compact scattered Hausdorff spaces with `ℵ₁` isolated points of every height `< ω₃`
[pearl-2007-open-problems-ii, Ch. 11, Problem 4.4, p. 119; Type A (ZFC)]. Does there exist in
ZFC, for every nonzero ordinal `α < ω₃`, a locally compact scattered Hausdorff space with `ℵ₁`
isolated points and Cantor–Bendixson height `α`? -/
def LcsSpaceAlephOneIsolatedEveryHeightLtOmegaThreeZfc : Prop :=
  ∀ α : Ordinal.{0}, 0 < α → α < (Ordinal.omega 3 : Ordinal.{0}) →
    ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyCompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧
      #((univ \ iteratedDerivedSet (univ : Set X) 1 : Set X)) =
        (Cardinal.aleph 1 : Cardinal.{0}) ∧
      iteratedDerivedSet (univ : Set X) α = ∅ ∧
      ∀ β < α, (iteratedDerivedSet (univ : Set X) β).Nonempty

/-- Unbounded heights of locally compact scattered Hausdorff spaces of countable width
[pearl-2007-open-problems-ii, Ch. 11 §5, p. 119; Type C (Consistency)]. Can locally compact
scattered Hausdorff spaces of countable width attain arbitrarily large ordinal heights? -/
def LcsSpaceCountableWidthUnboundedHeight : Prop :=
  ∀ α : Ordinal.{0},
    ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyCompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧
      (∀ β : Ordinal.{0},
        #((iteratedDerivedSet (univ : Set X) β \
          iteratedDerivedSet (univ : Set X) (β + 1) : Set X)) ≤ ℵ₀) ∧
      (iteratedDerivedSet (univ : Set X) α).Nonempty

/-- Constant `ℵ₁`-valued cardinal sequences below `ω₃` under GCH [pearl-2007-open-problems-ii,
Ch. 70, Problem 3, p. 745; Type B (Consistency)]. Assuming GCH, for every nonzero `δ < ω₃`,
does there exist a locally compact scattered Hausdorff space of height `δ` whose every level
below `δ` has cardinality `ℵ₁`? -/
def LcsSpaceConstantAlephOneSequenceAllLtOmegaThreeUnderGch : Prop :=
  (∀ κ : Cardinal.{0}, ℵ₀ ≤ κ → (2 : Cardinal.{0}) ^ κ = Order.succ κ) →
  ∀ δ : Ordinal.{0}, 0 < δ → δ < (Ordinal.omega 3 : Ordinal.{0}) →
    ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyCompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧
      iteratedDerivedSet (univ : Set X) δ = ∅ ∧
      ∀ β < δ,
        #((iteratedDerivedSet (univ : Set X) β \
          iteratedDerivedSet (univ : Set X) (β + 1) : Set X)) =
          (Cardinal.aleph 1 : Cardinal.{0})

/-- Propagation of constant `ℵ₀`-valued cardinal sequences from `ω₂` to all `δ < ω₃`
[pearl-2007-open-problems-ii, Ch. 70, Problem 7, p. 745; Type A (ZFC)]. If a locally compact
scattered Hausdorff space of height `ω₂` has every level below `ω₂` countably infinite, must
every nonzero `δ < ω₃` also admit such a space? -/
def LcsSpaceConstantOmegaHeightOmegaTwoImpliesAllLtOmegaThree : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧
    iteratedDerivedSet (univ : Set X) (Ordinal.omega 2 : Ordinal.{0}) = ∅ ∧
    ∀ β < (Ordinal.omega 2 : Ordinal.{0}),
      #((iteratedDerivedSet (univ : Set X) β \
        iteratedDerivedSet (univ : Set X) (β + 1) : Set X)) = ℵ₀) →
  ∀ δ : Ordinal.{0}, 0 < δ → δ < (Ordinal.omega 3 : Ordinal.{0}) →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      LocallyCompactSpace Y ∧ T2Space Y ∧ ScatteredSpace Y ∧
      iteratedDerivedSet (univ : Set Y) δ = ∅ ∧
      ∀ β < δ,
        #((iteratedDerivedSet (univ : Set Y) β \
          iteratedDerivedSet (univ : Set Y) (β + 1) : Set Y)) = ℵ₀

/-- Existence of `C_λ(δ)`-universal locally compact scattered Hausdorff spaces
[pearl-2007-open-problems-ii, Ch. 70, Problem 6, p. 745; Type A (ZFC)]. Whenever the class of
LCS spaces of height `δ` and width at most `λ` is nonempty, does there exist a member whose
open subspaces realize every cardinal sequence in that class? -/
def LcsSpaceUniversalForCardinalSequenceClass : Prop :=
  ∀ (μ : Cardinal.{0}) (δ : Ordinal.{0}), ℵ₀ ≤ μ → 0 < δ →
    (∃ (Y : Type) (_ : TopologicalSpace Y),
      LocallyCompactSpace Y ∧ T2Space Y ∧ ScatteredSpace Y ∧
      iteratedDerivedSet (univ : Set Y) δ = ∅ ∧
      (∀ β < δ, (iteratedDerivedSet (univ : Set Y) β).Nonempty) ∧
      ∀ β < δ,
        #((iteratedDerivedSet (univ : Set Y) β \
          iteratedDerivedSet (univ : Set Y) (β + 1) : Set Y)) ≤ μ) →
    ∃ (X : Type) (_ : TopologicalSpace X),
      LocallyCompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧
      iteratedDerivedSet (univ : Set X) δ = ∅ ∧
      (∀ β < δ,
        #((iteratedDerivedSet (univ : Set X) β \
          iteratedDerivedSet (univ : Set X) (β + 1) : Set X)) ≤ μ) ∧
      ∀ (Y : Type) [TopologicalSpace Y],
        LocallyCompactSpace Y → T2Space Y → ScatteredSpace Y →
        iteratedDerivedSet (univ : Set Y) δ = ∅ →
        (∀ β < δ, (iteratedDerivedSet (univ : Set Y) β).Nonempty) →
        (∀ β < δ,
          #((iteratedDerivedSet (univ : Set Y) β \
            iteratedDerivedSet (univ : Set Y) (β + 1) : Set Y)) ≤ μ) →
        ∃ U : Set X, IsOpen U ∧ iteratedDerivedSet (univ : Set U) δ = ∅ ∧
          ∀ β < δ,
            #((iteratedDerivedSet (univ : Set U) β \
              iteratedDerivedSet (univ : Set U) (β + 1) : Set U)) =
            #((iteratedDerivedSet (univ : Set Y) β \
              iteratedDerivedSet (univ : Set Y) (β + 1) : Set Y))

/-! ### 5. Partition Problems in Topology and S/L-Space Descendants -/

/-- Todorčević's Conjecture (M) / Moore's Conjecture 4 [todorcevic-1989-partition, Ch. 3,
Conjecture (M); moore-l-space-problem, Conjecture 4; Type B (Consistency)]. Is it consistent
that every regular `T₁` space whose square has countable spread is both hereditarily separable
and hereditarily Lindelöf? -/
def TodorcevicConjectureMSquareCountableSpread : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → topSpread (X × X) ≤ ℵ₀ →
    HereditarilySeparableSpace X ∧ HereditarilyLindelofSpace X

/-- Cosmic strengthening of Todorčević's Conjecture (M) [todorcevic-1989-partition, Ch. 3,
Conjecture (M); van-mill-reed-1990-open-problems, Ch. 6, Question 3.1(b), p. 91;
Type B (Consistency)]. Is it consistent that every regular `T₁` space whose square has countable
spread is cosmic? -/
def TodorcevicConjectureMCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → topSpread (X × X) ≤ ℵ₀ → IsCosmicSpace X

/-- Todorčević's Question 3.1(a) on cosmicness from `X^ω` [van-mill-reed-1990-open-problems,
Ch. 6, Question 3.1(a), p. 91; Type B (Consistency)]. Is it consistent that every regular `T₁`
space whose countable power is both hereditarily separable and hereditarily Lindelöf is cosmic? -/
def TodorcevicCountablePowerHsHlImpliesCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X →
    HereditarilySeparableSpace (ℕ → X) → HereditarilyLindelofSpace (ℕ → X) →
    IsCosmicSpace X

/-- Todorčević's Question 3.1(c) on Lindelöf semi-metric spaces [van-mill-reed-1990-open-problems,
Ch. 6, Question 3.1(c), p. 91; Type B (Consistency)]. Is it consistent that every regular `T₁`
Lindelöf semi-metric space is cosmic? -/
def TodorcevicLindelofSemimetricCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → LindelofSpace X →
    (∃ b : X → ℕ → Set X,
      (∀ x y n, y ∈ b x n ↔ x ∈ b y n) ∧
      (∀ x n, x ∈ interior (b x n)) ∧
      (∀ x U, IsOpen U → x ∈ U → ∃ n, b x n ⊆ U)) →
    IsCosmicSpace X

/-- Todorčević's Statement (T) / Question 3.1(d) on the pointed ccc [todorcevic-1989-partition,
Ch. 3, (T); van-mill-reed-1990-open-problems, Ch. 6, Question 3.1(d), p. 91;
Type B (Consistency)]. Is it consistent that every regular `T₁` space with the pointed ccc
(equivalently, no uncountable weakly separated subspace) is cosmic? -/
def TodorcevicPointedCccImpliesCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X →
    (∀ (x : Set.Iio (Ordinal.omega 1 : Ordinal.{0}) → X)
      (U : Set.Iio (Ordinal.omega 1 : Ordinal.{0}) → Set X),
      (∀ α, IsOpen (U α) ∧ x α ∈ U α) →
      ∃ α β, α ≠ β ∧ x α ∈ U β ∧ x β ∈ U α) →
    IsCosmicSpace X

/-- Juhász's question on productivity of the pointed ccc [van-mill-reed-1990-open-problems,
Ch. 6 §3, p. 92; Type B (Consistency)]. Is it consistent that the product of any two regular
`T₁` spaces with the pointed ccc again has the pointed ccc? -/
def JuhaszPointedCccProductive : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    RegularSpace X → T1Space X → RegularSpace Y → T1Space Y →
    (∀ (x : Set.Iio (Ordinal.omega 1 : Ordinal.{0}) → X)
      (U : Set.Iio (Ordinal.omega 1 : Ordinal.{0}) → Set X),
      (∀ α, IsOpen (U α) ∧ x α ∈ U α) →
      ∃ α β, α ≠ β ∧ x α ∈ U β ∧ x β ∈ U α) →
    (∀ (y : Set.Iio (Ordinal.omega 1 : Ordinal.{0}) → Y)
      (V : Set.Iio (Ordinal.omega 1 : Ordinal.{0}) → Set Y),
      (∀ α, IsOpen (V α) ∧ y α ∈ V α) →
      ∃ α β, α ≠ β ∧ y α ∈ V β ∧ y β ∈ V α) →
    ∀ (p : Set.Iio (Ordinal.omega 1 : Ordinal.{0}) → X × Y)
      (W : Set.Iio (Ordinal.omega 1 : Ordinal.{0}) → Set (X × Y)),
      (∀ α, IsOpen (W α) ∧ p α ∈ W α) →
      ∃ α β, α ≠ β ∧ p α ∈ W β ∧ p β ∈ W α

/-- Todorčević's conjecture on compact `hd` vs. `hL` in ZFC [todorcevic-1989-partition, Ch. 7,
p. 83; todorcevic-2007-walks-on-ordinals; Type A (ZFC)]. Do there exist in ZFC compact Hausdorff
spaces `X` and `Y` with `hL(X) < hd(X)` and `hd(Y) < hL(Y)`? -/
def TodorcevicCompactHdGtHlAndHlGtHdZfc : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ topHereditaryLindelof X < topHereditaryDensity X) ∧
  (∃ (Y : Type) (_ : TopologicalSpace Y),
    CompactSpace Y ∧ T2Space Y ∧ topHereditaryDensity Y < topHereditaryLindelof Y)

/-- Todorčević's Statement `(γ)` on uncountable submetrizable subspaces
[van-mill-reed-1990-open-problems, Ch. 6 §1, p. 88; Type B (Consistency)]. Is it consistent
that every uncountable regular `T₁` space contains an uncountable submetrizable subspace? -/
def TodorcevicStatementGammaUncountableSubmetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → ¬ Countable X →
    ∃ Y : Set X, ¬ Y.Countable ∧ SubmetrizableSpace Y

/-- Todorčević's question whether `(S)` implies no Luzin spaces [todorcevic-1989-partition,
§6.10, p. 68; Type A (ZFC)]. Does the nonexistence of regular `T₁` S-spaces imply the
nonexistence of regular `T₁` Luzin spaces? -/
def TodorcevicNoSSpacesImpliesNoLuzinSpaces : Prop :=
  (∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → HereditarilySeparableSpace X → HereditarilyLindelofSpace X) →
  ¬ ∃ (Y : Type) (_ : TopologicalSpace Y),
    RegularSpace Y ∧ T1Space Y ∧ ¬ Countable Y ∧
    (∀ y : Y, ¬ IsOpen ({y} : Set Y)) ∧ ∀ D : Set Y, IsNowhereDense D → D.Countable

/-- Kunen–Tall question whether `2^{ℵ₀} < 2^{ℵ₁}` implies an S-space
[van-mill-reed-1990-open-problems, Ch. 3G, Question G1, p. 30;
ongay-valverde-2021-kens-colorful-questions; Type C (Axiom-conditional)]. Does
`2^{ℵ₀} < 2^{ℵ₁}` imply the existence of a regular `T₁` S-space? -/
def KunenCardinalInequalityImpliesSSpace : Prop :=
  (2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) <
    (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) →
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ HereditarilySeparableSpace X ∧ ¬ HereditarilyLindelofSpace X

/-- Weiss's Question C1 on the Cantor-set partition arrow for regular spaces
[van-mill-reed-1990-open-problems, Ch. 5, Question C1, p. 81; Type A (ZFC)]. Does there exist a
regular `T₁` space `X` satisfying `X → ({0,1}^ω)^1_ω`? -/
def WeissPartitionArrowRegularCantorSet : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧
    ∀ c : X → ℕ, ∃ (n : ℕ) (f : (ℕ → Bool) → X), IsEmbedding f ∧ ∀ z, c (f z) = n

/-- Weiss's Question C2 on the Cantor-set partition arrow for metrizable spaces
[van-mill-reed-1990-open-problems, Ch. 5, Question C2, p. 82; Type A (ZFC)]. Does there exist a
metrizable space `X` satisfying `X → ({0,1}^ω)^1_ω`? -/
def WeissPartitionArrowMetrizableCantorSet : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    MetrizableSpace X ∧
    ∀ c : X → ℕ, ∃ (n : ℕ) (f : (ℕ → Bool) → X), IsEmbedding f ∧ ∀ z, c (f z) = n

/-- Weiss's Question C5 on the `ω₁` partition arrow for regular spaces
[van-mill-reed-1990-open-problems, Ch. 5, Question C5, p. 82; Type A (ZFC)]. Does there exist a
regular `T₁` space `X` satisfying `X → (ω₁)^1_ω`? -/
def WeissPartitionArrowRegularOmegaOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧
    ∀ c : X → ℕ, ∃ (n : ℕ) (f : Set.Iio (Ordinal.omega 1 : Ordinal.{0}) → X),
      IsEmbedding f ∧ ∀ z, c (f z) = n

/-- Weiss's Question C6 on the pair partition arrow for a convergent sequence
[van-mill-reed-1990-open-problems, Ch. 5, Question C6, p. 82; Type A (ZFC)]. Does there exist a
regular `T₁` space `X` satisfying `X → (ω + 1)^2_ω`? -/
def WeissPartitionArrowPairsConvergentSeq : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧
    ∀ c : X → X → ℕ, (∀ x y, c x y = c y x) →
      ∃ (f : Set.Iic (Ordinal.omega0 : Ordinal.{0}) → X) (k : ℕ),
        IsEmbedding f ∧ ∀ a b, a ≠ b → c (f a) (f b) = k

/-- Weiss's Question C8 on discrete-monochromatic `n`-subset colorings
[van-mill-reed-1990-open-problems, Ch. 5, Question C8, p. 83; Type A (ZFC)]. Does there exist a
positive integer `n` such that every regular `T₁` space admits a countable coloring of its
`n`-element subsets whose monochromatic subsets are all discrete? -/
def WeissPartitionDiscreteMonochromaticThreshold : Prop :=
  ∃ n : ℕ, 1 ≤ n ∧
    ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X →
      ∃ c : {s : Finset X // s.card = n} → ℕ,
        ∀ (M : Set X) (k : ℕ),
          (∀ s : {s : Finset X // s.card = n}, (↑s.val : Set X) ⊆ M → c s = k) →
          IsDiscrete M

/-! ### 6. Chain Conditions, Precaliber, Perfectly Normal Products, and Pseudoradial Spaces -/

/-- Tall's Question G2 on first-countable Hausdorff spaces with Šanin's condition
[van-mill-reed-1990-open-problems, Ch. 3G, Question G2, p. 30; Type A (ZFC)]. Must every
first-countable Hausdorff space with caliber `κ` for every regular uncountable `κ` be separable? -/
def TallFirstCountablePrecaliberAlephOneSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → FirstCountableTopology X →
    (∀ κ : Cardinal.{0}, ℵ₀ < κ → κ.IsRegular → HasCaliber X κ.ord.ToType) →
    SeparableSpace X

/-- Tall's Question G5 on precaliber `ℵ₁` implying precaliber `ℵ_{ω+1}` under GCH
[van-mill-reed-1990-open-problems, Ch. 3G, Question G5, p. 31; Type B (Consistency)]. Is it
consistent with GCH that every Hausdorff space with precaliber `ℵ₁` has precaliber `ℵ_{ω+1}`? -/
def TallPrecaliberAlephOneImpliesAlephOmegaPlusOneUnderGch : Prop :=
  (∀ κ : Cardinal.{0}, ℵ₀ ≤ κ → (2 : Cardinal.{0}) ^ κ = Order.succ κ) ∧
  ∀ (X : Type) [TopologicalSpace X], T2Space X →
    (∀ U : Set.Iio (Ordinal.omega 1 : Ordinal.{0}) → Set X,
      (∀ α, IsOpen (U α) ∧ (U α).Nonempty) →
      ∃ I : Set (Set.Iio (Ordinal.omega 1 : Ordinal.{0})), ¬ I.Countable ∧
        ∀ F : Finset (Set.Iio (Ordinal.omega 1 : Ordinal.{0})),
          (↑F : Set _) ⊆ I → (⋂ α ∈ F, U α).Nonempty) →
    ∀ (ι : Type) (U : ι → Set X),
      #ι = (Cardinal.aleph (Ordinal.omega0 + 1) : Cardinal.{0}) →
      (∀ α, IsOpen (U α) ∧ (U α).Nonempty) →
      ∃ I : Set ι, #I = (Cardinal.aleph (Ordinal.omega0 + 1) : Cardinal.{0}) ∧
        ∀ F : Finset ι, (↑F : Set ι) ⊆ I → (⋂ α ∈ F, U α).Nonempty

/-- Tall's Question G4 on first-countable `T₅` ccc non-hereditarily-separable spaces
[van-mill-reed-1990-open-problems, Ch. 3G, Question G4, p. 30; Type A (ZFC)]. Does there exist
in ZFC a first-countable, completely normal Hausdorff ccc space that is not hereditarily
separable? -/
def TallFirstCountableT5CccNotHereditarilySeparableZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ CompletelyNormalSpace X ∧ FirstCountableTopology X ∧
    topCellularity X ≤ ℵ₀ ∧ ¬ HereditarilySeparableSpace X

/-- Pseudoradial `C_p(X)` without monolithicity [encyclopedia-general-topology, d-4, p. 167;
Type A (ZFC)]. Does there exist a Tychonoff space `X` such that `C_p(X)` is pseudoradial yet
not monolithic? -/
def CpPseudoradialNotMonolithic : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ IsPseudoradialSpace (CpSpace X) ∧ ¬ IsMonolithicSpace (CpSpace X)

/-! ### 7. Resolvability and Dispersion-Character Problems -/

/-- Comfort–García-Ferreira problem on pseudocompact irresolvable spaces
[pearl-2007-open-problems-ii, Ch. 7, Question 9, p. 53; Type A (ZFC)]. Does there exist an
infinite dense-in-itself Tychonoff pseudocompact irresolvable space? -/
def ComfortTychonoffPseudocompactIrresolvable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ T35Space X ∧ PseudocompactSpace X ∧
    (∀ x : X, ¬ IsOpen ({x} : Set X)) ∧ ¬ IsResolvableSpace X

/-- Comfort's `𝔠`-resolvability problem for countably compact Tychonoff spaces
[pearl-2007-open-problems-ii, Ch. 7, Question 22, p. 55; Type A (ZFC)]. Is every nonempty
dense-in-itself Tychonoff countably compact space `𝔠`-resolvable? -/
def ComfortCountablyCompactTychonoffContinuumResolvable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → T35Space X → CountablyCompactSpace X →
    (∀ x : X, ¬ IsOpen ({x} : Set X)) →
    IsKappaResolvable X (ℕ → Bool)

/-- Limit resolvability at singular cardinals of uncountable cofinality
[pearl-2007-open-problems-ii, Ch. 7, Question 25, p. 55; Type A (ZFC)]. If `λ` is a singular
cardinal of uncountable cofinality and a nonempty regular `T₁` space `X` is `κ`-resolvable for
every `κ < λ`, must `X` be `λ`-resolvable? -/
def PavlovSingularUncountableCofResolvabilityLimit : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (μ : Cardinal.{0}) (L : Type),
    Nonempty X → RegularSpace X → T1Space X →
    ℵ₀ < (Cardinal.ord μ).cof → (Cardinal.ord μ).cof < μ → #L = μ →
    (∀ K : Type, #K < μ → IsKappaResolvable X K) →
    IsKappaResolvable X L

end TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions

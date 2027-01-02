/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Theorems.AlphaTriple.Realization

/-!
# Follow-up Open Problems from the *Topology by Example* Journal

This module records formalizable follow-up open problems raised by articles in the
*Topology by Example* journal (`journal/`), where a resolved problem naturally leaves open a
sharper variant (such as the countable-tightness, countable-spread, countable-group, normal,
Tychonoff, or Urysohn case).

Every open problem is stated purely definitionally as a Lean 4 `Prop` with explicit standing
assumptions, no unfinished proofs, and no custom axioms.

This file was written by Gemini 4 Neon (Google's AI model) working under the direction of
David R. MacIver. The questions on row ideals and transversals were added by Codex
(OpenAI's AI model) under the same direction.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.PearlTopologyProceedings2

namespace TopologyByExample.OpenProblems.JournalFollowUps

/-- Shakhmatov's countable-tightness square problem for countably compact groups
[pearl-2003-topology-proceedings-problems, Contributed Problems L8, p. 40; follow-up to
`TBE-OP-0677` / `TBE-J-00046`; Type A (ZFC)]. If `G` is a countably compact Hausdorff
topological group of countable tightness, must `G × G` also have countable tightness? -/
def CountablyCompactCountablyTightGroupSquare : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G →
    topTightness G ≤ Cardinal.aleph0 → topTightness (G × G) ≤ Cardinal.aleph0

/-- First-countable Tychonoff space not embeddable in any sequential Hausdorff topological group
[qagt-v41n1-p29-hrusak, Question 20(c), p. 41; follow-up to `TBE-OP-0891` / `TBE-J-00042`;
Type A (ZFC)]. Does there exist in ZFC a first-countable Tychonoff space that does not embed
into any sequential Hausdorff topological group? -/
def FirstCountableTychonoffNotEmbedInSeqGroupZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FirstCountableTopology X ∧ T35Space X ∧
    ¬ ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ SequentialSpace G ∧ IsEmbedding e

/-- First-countable normal `T₁` space not embeddable in any sequential Hausdorff topological group
[qagt-v41n1-p29-hrusak, Question 20(c), p. 41; follow-up to `TBE-OP-0891` / `TBE-J-00042`;
Type A (ZFC)]. Does there exist in ZFC a first-countable normal `T₁` space that does not embed
into any sequential Hausdorff topological group? -/
def FirstCountableNormalNotEmbedInSeqGroupZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FirstCountableTopology X ∧ NormalSpace X ∧ T1Space X ∧
    ¬ ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ SequentialSpace G ∧ IsEmbedding e

/-- Countable hereditary Lindelöf degree of `C_p(X) × C_p(X)` in ZFC
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.13, p. 545; follow-up to `TBE-OP-0441` /
`TBE-J-00024`; Type A (ZFC)]. If `X` is a nonempty Tychonoff space and `C_p(X)` is hereditarily
Lindelöf (`hL(C_p(X)) ≤ ℵ₀`), must `C_p(X) × C_p(X)` also be hereditarily Lindelöf? -/
def CpSquareCountableHereditarilyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Nonempty X →
    topHereditaryLindelof (CpSpace X) ≤ Cardinal.aleph0 →
    topHereditaryLindelof (CpSpace X × CpSpace X) ≤ Cardinal.aleph0

/-- Countable spread of `C_p(X) × C_p(X)` in ZFC
[tkachuk-2014-cp-theory-vol2, Vol. 2, Open Problem 4.4.14, p. 545; follow-up to `TBE-OP-0442` /
`TBE-J-00024`; Type A (ZFC)]. If `X` is a nonempty Tychonoff space and `C_p(X)` has countable
spread (`s(C_p(X)) ≤ ℵ₀`), must `C_p(X) × C_p(X)` also have countable spread? -/
def CpSquareCountableSpread : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Nonempty X →
    topSpread (CpSpace X) ≤ Cardinal.aleph0 →
    topSpread (CpSpace X × CpSpace X) ≤ Cardinal.aleph0

/-- Density of a countable discrete MAP group in its Chu quasi-dual
[pearl-2007-open-problems-ii, Ch. 42, Question 3, p. 413; follow-up to `TBE-OP-0464` /
`TBE-J-00045`; Type A (ZFC)]. For every countable discrete maximally almost periodic group `G`,
is the evaluation image of `G` dense in its Chu quasi-dual `G^{xx}`? -/
def CountableDiscreteMAPEvaluationDenseInChuQuasiDual : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    DiscreteTopology G → Countable G → IsMAPGroup G →
    Dense {p : ChuQuasiDual G | ∃ g : G, ∀ (n : ℕ) (π : FinUnitaryRep G n), p.val n π = π.val g}

/-- Countable connected Urysohn space whose nondegenerate connected subsets form a filter
[pearl-2003-topology-proceedings-problems, New Classic Problems (Watson), Problem 10, p. 104;
follow-up to `TBE-OP-0622` / `TBE-J-00054`; Type A (ZFC)]. Does there exist in ZFC a countably
infinite connected Urysohn (`T₂.₅`) space in which the family of nondegenerate connected subsets
is closed under finite intersections and supersets? -/
def CvidCountableConnectedUrysohnFilter : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ Countable X ∧ T25Space X ∧ ConnectedSpace X ∧
    (∀ A B : Set X, IsConnected A → A.Nontrivial → IsConnected B → B.Nontrivial →
      IsConnected (A ∩ B) ∧ (A ∩ B).Nontrivial) ∧
    ∀ A B : Set X, IsConnected A → A.Nontrivial → A ⊆ B → IsConnected B

/-- Infinite normal `T₁` connected irresolvable space in ZFC
[pearl-2007-open-problems-ii, Ch. 7, Question 1, p. 52; follow-up to `TBE-OP-0075` /
`TBE-J-00032`; Type A (ZFC)]. Does there exist in ZFC an infinite normal `T₁` connected
irresolvable topological space? -/
def NormalConnectedIrresolvable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ NormalSpace X ∧ T1Space X ∧ ConnectedSpace X ∧ ¬ IsResolvableSpace X

/-- Product closure of sober-product multiplier dcpos [follow-up to `TBE-OP-0811` /
`TBE-J-00049`; Type A (ZFC)]. If `P₁` and `P₂` are sober dcpos whose Scott-space products
`Σ(P₁ × Q)` and `Σ(P₂ × Q)` are sober for every sober dcpo `Q`, must `Σ((P₁ × P₂) × Q)` also
be sober for every sober dcpo `Q`? -/
def SoberProductMultiplierProductClosed : Prop :=
  ∀ (P₁ P₂ : Type) [PartialOrder P₁] [PartialOrder P₂],
    IsDcpo P₁ → @IsSoberSpace P₁ (scottTop P₁) →
    (∀ (Q : Type) [PartialOrder Q], IsDcpo Q → @IsSoberSpace Q (scottTop Q) →
      @IsSoberSpace (P₁ × Q) (scottTop (P₁ × Q))) →
    IsDcpo P₂ → @IsSoberSpace P₂ (scottTop P₂) →
    (∀ (Q : Type) [PartialOrder Q], IsDcpo Q → @IsSoberSpace Q (scottTop Q) →
      @IsSoberSpace (P₂ × Q) (scottTop (P₂ × Q))) →
    ∀ (Q : Type) [PartialOrder Q], IsDcpo Q → @IsSoberSpace Q (scottTop Q) →
      @IsSoberSpace ((P₁ × P₂) × Q) (scottTop ((P₁ × P₂) × Q))

/-- Top-free non-core-compact sober-product multiplier dcpo [follow-up to `TBE-OP-0811` /
`TBE-J-00049`; Type A (ZFC)]. Does there exist a sober dcpo `P` with no greatest element
whose Scott space `ΣP` is not core-compact, yet `Σ(P × Q)` is sober for every sober dcpo `Q`? -/
def TopFreeNonCoreCompactSoberMultiplier : Prop :=
  ∃ (P : Type) (_ : PartialOrder P),
    IsDcpo P ∧ @IsSoberSpace P (scottTop P) ∧ ¬ @IsCoreCompactSpace P (scottTop P) ∧
    (¬ ∃ t : P, ∀ x : P, x ≤ t) ∧
    ∀ (Q : Type) [PartialOrder Q], IsDcpo Q → @IsSoberSpace Q (scottTop Q) →
      @IsSoberSpace (P × Q) (scottTop (P × Q))

/-- Density of a finitely generated discrete MAP group in its Chu quasi-dual [follow-up to
`TBE-OP-0464` / `TBE-J-00045`; Type A (ZFC)]. For every finitely generated discrete maximally
almost periodic group `G`, is the canonical evaluation image of `G` dense in its Chu
quasi-dual `G^{xx}`? -/
def FinitelyGeneratedMAPEvaluationDenseInChuQuasiDual : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    DiscreteTopology G → Group.FG G → IsMAPGroup G →
    Dense {p : ChuQuasiDual G | ∃ g : G, ∀ (n : ℕ) (π : FinUnitaryRep G n), p.val n π = π.val g}

/-- Non-density of evaluation in `G^{xx}` compatible with `bG ≅ b(G^{xx})` [follow-up to
`TBE-OP-0464` and `TBE-OP-1151` / `TBE-J-00045`; Type A (ZFC)]. Does there exist a locally
compact Hausdorff MAP group `G` whose evaluation image is not dense in `G^{xx}`, yet every
continuous homomorphism from `G^{xx}` into a compact Hausdorff group is uniquely determined by
its restriction to `G` (so `bG ≅ b(G^{xx})`)? -/
def ChuNonDensityWithIsomorphicBohrCompactification : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ LocallyCompactSpace G ∧ IsMAPGroup G ∧
    ¬ Dense {p : ChuQuasiDual G | ∃ g : G, ∀ (n : ℕ) (π : FinUnitaryRep G n), p.val n π = π.val g} ∧
    ∀ (D : Type) [Group D] [TopologicalSpace D] (eD : D ≃ₜ ChuQuasiDual G),
      IsTopologicalGroup D →
      (∀ (n : ℕ) (π : FinUnitaryRep G n), ((eD 1).val n π).val = matId n) →
      (∀ (a b : D) (n : ℕ) (π : FinUnitaryRep G n),
        ((eD (a * b)).val n π).val = matMul ((eD a).val n π).val ((eD b).val n π).val) →
      ∀ (ε : G →* D),
        (∀ (g : G) (n : ℕ) (π : FinUnitaryRep G n), (eD (ε g)).val n π = π.val g) →
        ∀ (K : Type) [Group K] [TopologicalSpace K] (f₁ f₂ : D →* K),
          IsTopologicalGroup K → T2Space K → CompactSpace K →
          Continuous f₁ → Continuous f₂ →
          (∀ g : G, f₁ (ε g) = f₂ (ε g)) → f₁ = f₂

/-- Countable locally connected Hausdorff space whose nondegenerate connected subsets form a
filter [follow-up to `TBE-OP-0622` / `TBE-J-00054`; Type A (ZFC)]. Does there exist in ZFC a
countably infinite locally connected Hausdorff space in which the family of nondegenerate
connected subsets forms a filter? -/
def CountableConnectedHausdorffFilterLocallyConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ Countable X ∧ T2Space X ∧ ConnectedSpace X ∧ LocallyConnectedSpace X ∧
    (∀ A B : Set X, IsConnected A → A.Nontrivial → IsConnected B → B.Nontrivial →
      IsConnected (A ∩ B) ∧ (A ∩ B).Nontrivial) ∧
    ∀ A B : Set X, IsConnected A → A.Nontrivial → A ⊆ B → IsConnected B

/-- Countable homogeneous connected Hausdorff space whose nondegenerate connected subsets form a
filter [follow-up to `TBE-OP-0622` / `TBE-J-00054`; Type A (ZFC)]. Does there exist in ZFC a
countably infinite homogeneous connected Hausdorff space in which the family of nondegenerate
connected subsets forms a filter? -/
def CountableConnectedHausdorffFilterHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ Countable X ∧ T2Space X ∧ ConnectedSpace X ∧ IsHomogeneousSpace X ∧
    (∀ A B : Set X, IsConnected A → A.Nontrivial → IsConnected B → B.Nontrivial →
      IsConnected (A ∩ B) ∧ (A ∩ B).Nontrivial) ∧
    ∀ A B : Set X, IsConnected A → A.Nontrivial → A ⊆ B → IsConnected B

/-- Tightness jump from `ℵ₁` to `≥ ℵ₂` in the square of an `ω`-bounded group in ZFC [follow-up
to `TBE-OP-0677` / `TBE-J-00046`; Type A (ZFC)]. Does there exist in ZFC an `ω`-bounded
Hausdorff topological group `G` with `t(G) ≤ ℵ₁ < t(G × G)`? -/
def OmegaBoundedGroupTightnessJumpAleph1 : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ IsOmegaBounded G ∧
    topTightness G ≤ Cardinal.aleph 1 ∧ Cardinal.aleph 1 < topTightness (G × G)

/-- Higher-power tightness jump `t(G) = t(G²) < t(G³)` for a countably compact group in ZFC
[follow-up to `TBE-OP-0677` / `TBE-J-00046`; Type A (ZFC)]. Does there exist in ZFC a countably
compact Hausdorff topological group `G` such that `t(G × G) = t(G) < t(G × G × G)`? -/
def CountablyCompactGroupTightnessCubeJump : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ CountablyCompactSpace G ∧
    topTightness (G × G) = topTightness G ∧ topTightness G < topTightness (G × G × G)

/-- Preservation of countability by homeomorphisms of third iterated `C_p`-spaces [follow-up to
`TBE-OP-0843` / `TBE-J-00053`; Type A (ZFC)]. If `C_p(C_p(C_p(X)))` is homeomorphic to
`C_p(C_p(C_p(Y)))` for Tychonoff spaces `X` and `Y` and `Y` is countable, must `X` be
countable? -/
def TripleCpHomeoPreservesCountability : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → Countable Y →
    Nonempty (CpSpace (CpSpace (CpSpace X)) ≃ₜ CpSpace (CpSpace (CpSpace Y))) →
    Countable X

/-- Preservation of compactness by homeomorphisms of `C_p(C_p(X))` [follow-up to `TBE-OP-0843` /
`TBE-J-00053`; Type A (ZFC)]. If `C_p(C_p(X))` is homeomorphic to `C_p(C_p(Y))` for Tychonoff
spaces `X` and `Y` and `X` is compact, must `Y` be compact? -/
def DoubleCpHomeoPreservesCompactness : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → CompactSpace X →
    Nonempty (CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) →
    CompactSpace Y

/-- Converse to the circle-pair obstruction for homogeneous indecomposable curves [follow-up to
`TBE-OP-0721` / `TBE-J-00056`; Type A (ZFC)]. Must every cyclic homogeneous indecomposable metric
curve `X` in which any two continuous circle maps satisfy a nontrivial integral relation modulo
continuous real lifts either be a solenoid or admit a continuous decomposition into tree-like
homogeneous continua with quotient space a solenoid? -/
def RankOneHomogeneousIndecomposableCurveSolenoidQuotient : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsIndecomposableContinuum X → IsHomogeneousSpace X →
    CoveringDimLe 1 X → ¬ CoveringDimLe 0 X →
    (∃ g : X → Circle, Continuous g ∧ ¬ IsNullHomotopic g) →
    (∀ g₀ g₁ : X → Circle, Continuous g₀ → Continuous g₁ →
      ∃ (a b : ℤ) (F : X → ℝ), (a ≠ 0 ∨ b ≠ 0) ∧ Continuous F ∧
        ∀ x : X, Circle.exp (F x) = g₀ x ^ a * g₁ x ^ b) →
    (∃ m : ℕ → ℕ, (∀ k, 2 ≤ m k) ∧ Nonempty (X ≃ₜ SolenoidSpace m)) ∨
    ∃ (m : ℕ → ℕ) (π : X → SolenoidSpace m),
      (∀ k, 2 ≤ m k) ∧ IsContinuousDecomposition π ∧
      ∀ s : SolenoidSpace m,
        IsTreeLikeContinuum ↥(π ⁻¹' {s}) ∧ IsHomogeneousSpace ↥(π ⁻¹' {s})

/-- Existence of two non-isomorphic idempotent homogeneous free filters on `ℕ` in ZFC [follow-up
to `TBE-OP-0738` / `TBE-J-00050`; Type A (ZFC)]. Do there exist in ZFC two idempotent
homogeneous free filters on `ℕ` that are not isomorphic via any permutation of `ℕ`? -/
def TwoNonIsomorphicIdempotentHomogeneousFreeFilters : Prop :=
  ∃ ℱ₁ ℱ₂ : Filter ℕ,
    (ℱ₁ ≠ ⊥ ∧ ℱ₁ ≤ cofinite ∧
      (∃ e : ℕ ≃ ℕ × ℕ, ∀ S : Set ℕ,
        S ∈ ℱ₁ ↔ {a : ℕ | {b : ℕ | (a, b) ∈ e '' S} ∈ ℱ₁} ∈ ℱ₁) ∧
      ∀ A : Set ℕ, A ∉ ℱ₁ →
        ∃ e : ℕ ≃ {n : ℕ // n ∉ A}, ∀ S : Set ℕ,
          S ∈ ℱ₁ ↔ (((Subtype.val : {n : ℕ // n ∉ A} → ℕ) '' (e '' S)) ∪ A) ∈ ℱ₁) ∧
    (ℱ₂ ≠ ⊥ ∧ ℱ₂ ≤ cofinite ∧
      (∃ e : ℕ ≃ ℕ × ℕ, ∀ S : Set ℕ,
        S ∈ ℱ₂ ↔ {a : ℕ | {b : ℕ | (a, b) ∈ e '' S} ∈ ℱ₂} ∈ ℱ₂) ∧
      ∀ A : Set ℕ, A ∉ ℱ₂ →
        ∃ e : ℕ ≃ {n : ℕ // n ∉ A}, ∀ S : Set ℕ,
          S ∈ ℱ₂ ↔ (((Subtype.val : {n : ℕ // n ∉ A} → ℕ) '' (e '' S)) ∪ A) ∈ ℱ₂) ∧
    ¬ ∃ σ : ℕ ≃ ℕ, ∀ S : Set ℕ, S ∈ ℱ₁ ↔ σ '' S ∈ ℱ₂

open scoped Cardinal

/-- TBE-J-00122. Is it consistent that 𝔭 < 𝔠 and every nested triple of
row ideals admits an optimal realisation at the unique nonisolated point
of a countable Hausdorff Fréchet–Urysohn space? -/
def OptimalRowIdealsBelowContinuum : Prop :=
  CardinalCharacteristics.pseudoIntersectionNumber < 𝔠 ∧
    ∀ B H T : Set (Set ℕ), Alpha.Triple.Nested B H T →
      ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
        Alpha.Triple.Ground x ∧ Alpha.Triple.Optimal x B H T

/-- TBE-J-00132. Can one consistently have universal optimal realisation
with 𝔭 < 𝔠 and require a strongly Fréchet–Urysohn countable power
whenever the hit ideal is tall? -/
def OptimalRowPowersBelowContinuum : Prop :=
  CardinalCharacteristics.pseudoIntersectionNumber < 𝔠 ∧
    ∀ B H T : Set (Set ℕ), Alpha.Triple.Nested B H T →
      ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
        Alpha.Triple.Ground x ∧ Alpha.Triple.Optimal x B H T ∧
          (TallIdeal.Tall T → StronglyFrechetUrysohn (ℕ → X))

end TopologyByExample.OpenProblems.JournalFollowUps

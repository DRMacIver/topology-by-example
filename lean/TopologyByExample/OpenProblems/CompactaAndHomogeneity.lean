/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.SorgenfreyLine

/-!
# Open Problems on Compacta, Homogeneity, and Banach Spaces `C(K)`

This module formalizes 70 open problems on compact Hausdorff spaces, sequential order, perfectly
normal compacta and basis problems, specialized variants of Efimov's problem, homogeneous and
countably dense homogeneous spaces, compacta with hereditarily normal squares, the interplay
between compacta and Banach spaces `C(K)` (including Corson and Eberlein compacta), and
pseudoradial / radial / weak Whyburn compacta.

Sources include *Open Problems in Topology II* (Pearl, ed., 2007: Chapters 12, 16, 18, 21, 22, 52),
*Open Problems in Topology* (van Mill and Reed, eds., 1990: Chapters 6, 15, 16), the *Encyclopedia
of General Topology* (Hart, Nagata, and Vaughan, eds., 2004: articles d-4 and h-4), and recent
surveys and papers by Carlson (2020), Koszmider (2015), Marciszewski (2021), and
Borodulin-Nadzieja and Sobota (2021).

Flagship Hrušák–Moore statements (`efimov`, `van_douwen_c_le_c`,
`rudin_homogeneous_convergent_sequence`, `husek_small_diagonal`) live in `SetTheoreticFlagship`
and are not duplicated here.

Every open problem is stated as a Lean 4 `Prop` definition with explicit standing hypotheses
and no unfinished proofs or custom postulates.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.CompactaAndHomogeneity

universe u v

/-! ### Local Predicates (Abbreviations) -/

/-- A sequential space `X` has *countable sequential order* (`so(X) < ω₁`) if there is a single
countable well-ordered index type `(ι, <)` such that every subset `A ⊆ X` reaches its closure
within `ι` iterated sequential-closure steps. -/
abbrev HasCountableSequentialOrder (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (ι : Type u) (_ : LinearOrder ι) (_ : WellFoundedLT ι), Countable ι ∧
    ∀ A : Set X, ∃ F : ι → Set X,
      (∀ i : ι, F i ⊆ A ∪ seqClosureStep (⋃ j ∈ Iio i, F j)) ∧
      closure A ⊆ ⋃ i : ι, F i

/-- A space `X` is *premetric of degree at most 2* (Todorčević / Gruenhage–Moore) if it admits a
continuous surjection onto a metrizable space whose fibres each have cardinality at most 2. -/
abbrev IsPremetricOfDegreeTwo (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (M : Type u) (_ : TopologicalSpace M), MetrizableSpace M ∧
    ∃ f : X → M, Continuous f ∧ Surjective f ∧
      ∀ y : M, ∀ a b c : X, f a = y → f b = y → f c = y → a = b ∨ a = c ∨ b = c

/-- A space `X` *maps to a metrizable space with metrizable fibres* if there is a continuous
surjection from `X` onto a metrizable space all of whose point preimages are metrizable. -/
abbrev MapsToMetricWithMetricFibres (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (M : Type u) (_ : TopologicalSpace M), MetrizableSpace M ∧
    ∃ f : X → M, Continuous f ∧ Surjective f ∧ ∀ y : M, MetrizableSpace (f ⁻¹' {y})

/-- A space `X` is *functionally countable* if every continuous real-valued function on `X` has
countable range. -/
abbrev IsFunctionallyCountable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ f : C(X, ℝ), (range (fun x : X => f x)).Countable

/-- A space `X` is *hereditarily functionally countable* if every subspace of `X` is functionally
countable. -/
abbrev IsHereditarilyFunctionallyCountable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ S : Set X, IsFunctionallyCountable S

/-- A subset `Y ⊆ X` is *weakly separated* (Tkachenko / Gruenhage–Moore) if each `y ∈ Y` has an
open neighborhood `U y` such that for distinct `y, z ∈ Y`, either `y ∉ U z` or `z ∉ U y`. -/
abbrev IsWeaklySeparated {X : Type u} [TopologicalSpace X] (Y : Set X) : Prop :=
  ∃ U : Y → Set X, (∀ y : Y, IsOpen (U y) ∧ y.val ∈ U y) ∧
    ∀ y z : Y, y ≠ z → y.val ∉ U z ∨ z.val ∉ U y

/-- A space `X` is *power homogeneous* if some nonempty Cartesian power `κ → X` is homogeneous. -/
abbrev IsPowerHomogeneous (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (κ : Type u), Nonempty κ ∧ IsHomogeneousSpace (κ → X)

/-- A space `X` is *strongly locally homogeneous (SLH)* if it has a topological basis of open sets
`U` such that any two points of `U` are carried to each other by an autohomeomorphism fixing the
complement of `U` pointwise. -/
abbrev IsStronglyLocallyHomogeneous (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ∀ U ∈ B, ∀ x ∈ U, ∀ y ∈ U, ∃ h : X ≃ₜ X, h x = y ∧ ∀ z : X, z ∉ U → h z = z

/-- A space `X` is *2-homogeneous* if any two 2-element subsets are carried onto each other by an
autohomeomorphism of `X`. -/
abbrev IsTwoHomogeneous (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x₁ x₂ y₁ y₂ : X, x₁ ≠ x₂ → y₁ ≠ y₂ →
    ∃ h : X ≃ₜ X, h '' ({x₁, x₂} : Set X) = {y₁, y₂}

/-- A space `X` is a *retract* of `Y` via an embedding `i : X → Y` and continuous `r : Y → X` with
`r ∘ i = id`. -/
abbrev IsRetractOf (X : Type u) [TopologicalSpace X] (Y : Type v) [TopologicalSpace Y] : Prop :=
  ∃ (i : X → Y) (r : Y → X), IsEmbedding i ∧ Continuous r ∧ ∀ x : X, r (i x) = x

/-- A map `T : C(K, ℝ) → C(L, ℝ)` is a *bounded linear operator* with respect to the supremum
norm. -/
abbrev IsBoundedLinearCK {K : Type u} [TopologicalSpace K] {L : Type v} [TopologicalSpace L]
    (T : C(K, ℝ) → C(L, ℝ)) : Prop :=
  (∀ f g : C(K, ℝ), ∀ y : L,
    T ⟨fun x => f x + g x, f.continuous.add g.continuous⟩ y = T f y + T g y) ∧
  (∀ (c : ℝ) (f : C(K, ℝ)) (y : L),
    T ⟨fun x => c * f x, (continuous_const : Continuous fun _ : K => c).mul f.continuous⟩ y =
      c * T f y) ∧
  ∃ M : ℝ, 0 ≤ M ∧ ∀ (f : C(K, ℝ)) (r : ℝ), 0 ≤ r →
    (∀ x : K, |f x| ≤ r) → ∀ y : L, |T f y| ≤ M * r

/-- A map `T : C(K, ℝ) → C(L, ℝ)` is a *bounded linear isomorphic embedding* with respect to the
supremum norm. -/
abbrev IsBoundedLinearEmbeddingCK {K : Type u} [TopologicalSpace K]
    {L : Type v} [TopologicalSpace L] (T : C(K, ℝ) → C(L, ℝ)) : Prop :=
  IsBoundedLinearCK T ∧
    ∃ c : ℝ, 0 < c ∧ ∀ (f : C(K, ℝ)) (r : ℝ), 0 ≤ r →
      (∀ y : L, |T f y| ≤ r) → ∀ x : K, c * |f x| ≤ r

/-- Two spaces `K` and `L` have *Banach-isomorphic* continuous function spaces `C(K)` and `C(L)`
in the supremum norm. -/
abbrev AreBanachIsomorphicCK (K : Type u) [TopologicalSpace K]
    (L : Type v) [TopologicalSpace L] : Prop :=
  ∃ (T : C(K, ℝ) → C(L, ℝ)) (S : C(L, ℝ) → C(K, ℝ)),
    IsBoundedLinearCK T ∧ IsBoundedLinearCK S ∧
    (∀ f : C(K, ℝ), S (T f) = f) ∧ (∀ g : C(L, ℝ), T (S g) = g)

/-- `C(L)` is isomorphic to a *complemented subspace* of `C(K)` in the supremum norm. -/
abbrev IsComplementedInCK (L : Type u) [TopologicalSpace L]
    (K : Type v) [TopologicalSpace K] : Prop :=
  ∃ (i : C(L, ℝ) → C(K, ℝ)) (P : C(K, ℝ) → C(L, ℝ)),
    IsBoundedLinearCK i ∧ IsBoundedLinearCK P ∧ ∀ f : C(L, ℝ), P (i f) = f

/-- A compact Hausdorff space `K` has *Grothendieck `C(K)`* (equivalently, `c₀ ≃ C(OnePoint ℕ)` is
not a Banach-space quotient of `C(K)`). -/
abbrev IsGrothendieckCK (K : Type u) [TopologicalSpace K] : Prop :=
  ¬ ∃ T : C(K, ℝ) → C(OnePoint ℕ, ℝ), IsBoundedLinearCK T ∧ Surjective T

/-- A bounded linear operator `S : C(K, ℝ) → C(K, ℝ)` is *weakly compact* (equivalently, by
Pełczyński's theorem, `S` fixes no isomorphic copy of `c₀ ≃ C(OnePoint ℕ)`). -/
abbrev IsWeaklyCompactOpCK {K : Type u} [TopologicalSpace K] (S : C(K, ℝ) → C(K, ℝ)) : Prop :=
  IsBoundedLinearCK S ∧
    ¬ ∃ j : C(OnePoint ℕ, ℝ) → C(K, ℝ),
      IsBoundedLinearEmbeddingCK j ∧ IsBoundedLinearEmbeddingCK (S ∘ j)

/-- A compact Hausdorff space `K` has *injective `C(K)`* if whenever `C(K)` embeds bounded-linearly
into `C(M)` for compact Hausdorff `M`, the copy is complemented in `C(M)`. -/
abbrev IsInjectiveCK (K : Type) [TopologicalSpace K] : Prop :=
  ∀ (M : Type) [TopologicalSpace M], CompactSpace M → T2Space M →
    ∀ i : C(K, ℝ) → C(M, ℝ), IsBoundedLinearEmbeddingCK i →
      ∃ P : C(M, ℝ) → C(K, ℝ), IsBoundedLinearCK P ∧ ∀ f : C(K, ℝ), P (i f) = f

/-- Minimum weight of an infinite compact Hausdorff space without nontrivial convergent sequences
(the cardinal invariant `ncs`). -/
noncomputable abbrev minNoConvSeqWeight : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ (K : Type) (_ : TopologicalSpace K),
    CompactSpace K ∧ T2Space K ∧ Infinite K ∧
    ¬ HasNontrivialConvergentSequence K ∧ topWeight K = κ}

/-- Minimum weight of an infinite compact Hausdorff space `K` whose Banach space `C(K)` has the
Grothendieck property (the cardinal invariant `gr`). -/
noncomputable abbrev minGrothendieckWeight : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ (K : Type) (_ : TopologicalSpace K),
    CompactSpace K ∧ T2Space K ∧ Infinite K ∧ IsGrothendieckCK K ∧ topWeight K = κ}

/-- A well-ordered subset `S ⊆ X` is a *thin (strict) convergent sequence* to `x` if it converges
to `x` along `atTop` while `x` lies outside the closure of every proper initial segment of `S`. -/
abbrev IsThinConvergent {X : Type u} [TopologicalSpace X] (S : Set X)
    [LinearOrder S] (x : X) : Prop :=
  WellFoundedLT S ∧ Nonempty S ∧ Tendsto (Subtype.val : S → X) atTop (𝓝 x) ∧
    ∀ s : S, x ∉ closure ((Subtype.val : S → X) '' Iio s)

/-- A space `X` is *almost radial* if every non-closed subset `A` contains a thin transfinite
sequence converging to a point of `closure A \ A`. -/
abbrev IsAlmostRadialSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, ¬ IsClosed A →
    ∃ (S : Set X) (_ : LinearOrder S) (x : X),
      S ⊆ A ∧ x ∈ closure A \ A ∧ IsThinConvergent S x

/-- A space `X` has the *weak Whyburn property* if for every non-closed subset `A ⊆ X` there is a
subset `B ⊆ A` with `closure B \ A` a singleton. -/
abbrev IsWeakWhyburn (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, ¬ IsClosed A → ∃ B ⊆ A, ∃! x : X, x ∈ closure B \ A

/-- A subset `A ⊆ X` is *`ℵ₀`-closed* if it contains the closure of every countable subset of
`A`. -/
abbrev IsAleph0Closed {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∀ C ⊆ A, C.Countable → closure C ⊆ A

/-- A space `X` is *`ℵ₀`-pseudoradial* (Shapirovskii) if every `ℵ₀`-closed non-closed subset
contains a well-ordered sequence converging to a point outside it. -/
abbrev IsAleph0Pseudoradial (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, IsAleph0Closed A → ¬ IsClosed A →
    ∃ (S : Set X) (_ : Nonempty S) (_ : LinearOrder S) (_ : WellFoundedLT S) (x : X),
      S ⊆ A ∧ x ∉ A ∧ Tendsto (Subtype.val : S → X) atTop (𝓝 x)

/-! ### 1. Sequential Order of Compact Spaces (OPIT II Ch. 12 — Dow) -/

/-- Is it consistent with `¬CH` that there exists a compact Hausdorff sequential space of
sequential order `ω₁` (i.e., not having countable sequential order)? [pearl-2007-open-problems-ii,
Ch. 12 (Dow), Question 3, p. 126; Consistency with ¬CH]. -/
def DowCompactSequentialOrderOmega1NotCh : Prop :=
  Cardinal.continuum.{0} ≠ ℵ₁ ∧
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧ SequentialSpace X ∧ ¬ HasCountableSequentialOrder X

/-- Is it consistent with `𝔟 = 𝔠 > ℵ₁` that there exists a compact Hausdorff sequential space of
infinite sequential order? [pearl-2007-open-problems-ii, Ch. 12 (Dow), Question 4, p. 126;
Consistency]. -/
def DowCompactSequentialInfiniteOrderBEqC : Prop :=
  (TopologyByExample.OpenProblems.boundingNumber = Cardinal.continuum.{0} ∧
      ℵ₁ < Cardinal.continuum.{0}) ∧
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧ SequentialSpace X ∧
      ∀ n : ℕ, ¬ HasFiniteSequentialOrderLe X n

/-- Does there exist in ZFC a scattered compact Hausdorff sequential space of sequential order
strictly greater than 2? [pearl-2007-open-problems-ii, Ch. 12 (Dow), Question 5, p. 126;
Type A (ZFC)]. -/
def DowScatteredCompactSequentialOrderGtTwo : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧
    SequentialSpace X ∧ ¬ HasFiniteSequentialOrderLe X 2

/-- Does there exist in ZFC a sequentially compact, sequential, regular `T₁` space of infinite
sequential order? [pearl-2007-open-problems-ii, Ch. 12 (Dow), Question 6, p. 127;
Type A (ZFC)]. -/
def DowSeqCompactRegularInfiniteSeqOrder : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ SeqCompactSpace X ∧ SequentialSpace X ∧
    ∀ n : ℕ, ¬ HasFiniteSequentialOrderLe X n

/-! ### 2. Perfect Compacta and Basis Problems (OPIT II Ch. 16 & OPIT I Ch. 6) -/

/-- Fremlin's product question: is every nonempty perfectly normal compact Hausdorff space a
continuous image of `DoubleArrow × [0, 1]`? [pearl-2007-open-problems-ii, Ch. 16
(Gruenhage–Moore), p. 151; Consistency]. -/
def FremlinPerfectCompactumImageDoubleArrowInterval : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → Nonempty X → PerfectlyNormalSpace X →
    ∃ f : TopologyByExample.DoubleArrow × unitInterval → X, Continuous f ∧ Surjective f

/-- Przymusiński's question: if `X` and `Y` are compact Hausdorff spaces whose product `X × Y` is
perfectly normal, must either `X` or `Y` be metrizable? [pearl-2007-open-problems-ii, Ch. 16
(Gruenhage–Moore), Question 3, p. 152; van-mill-reed-1990-open-problems, Ch. 6, Question 2.4,
p. 91; Consistency]. -/
def PrzymusinskiPerfectCompactProductMetrizableFactor : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    PerfectlyNormalSpace (X × Y) → MetrizableSpace X ∨ MetrizableSpace Y

/-- Rudin's question: is every locally connected perfectly normal compact Hausdorff space
metrizable? [pearl-2007-open-problems-ii, Ch. 16 (Gruenhage–Moore), Question 4, p. 152;
van-mill-reed-1990-open-problems, Ch. 6, Question 2.3, p. 90; Consistency]. -/
def RudinLocallyConnectedPerfectCompactumMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → LocallyConnectedSpace X → PerfectlyNormalSpace X →
    MetrizableSpace X

/-- Does every nonmetrizable perfectly normal compact Hausdorff space contain an uncountable
subspace of the Sorgenfrey line? [pearl-2007-open-problems-ii, Ch. 16 (Gruenhage–Moore),
Question 6, p. 153; van-mill-reed-1990-open-problems, Ch. 6, Question 2.2, p. 90; Consistency]. -/
def GruenhageMooreNonmetrizablePerfectCompactumSorgenfrey : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → PerfectlyNormalSpace X → ¬ MetrizableSpace X →
    ∃ A : Set TopologyByExample.SorgenfreyLine, ¬ A.Countable ∧ ∃ e : A → X, IsEmbedding e

/-- Does every perfectly normal compact Hausdorff space admit a continuous surjection onto a
metrizable space with metrizable fibres? [pearl-2007-open-problems-ii, Ch. 16 (Gruenhage–Moore),
Question 7, p. 153; Consistency]. -/
def GruenhageMoorePerfectCompactumMetricFibres : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → PerfectlyNormalSpace X → MapsToMetricWithMetricFibres X

/-- Is every nonempty perfectly normal compact Hausdorff space a continuous image of a
zero-dimensional perfectly normal compact Hausdorff space? [pearl-2007-open-problems-ii, Ch. 16
(Gruenhage–Moore), Question 11, p. 154; Consistency]. -/
def GruenhageMoorePerfectCompactumZeroDimPreimage : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → Nonempty X → PerfectlyNormalSpace X →
    ∃ (Z : Type) (_ : TopologicalSpace Z),
      CompactSpace Z ∧ T2Space Z ∧ PerfectlyNormalSpace Z ∧ ZeroDimensionalSpace Z ∧
      ∃ f : Z → X, Continuous f ∧ Surjective f

/-- Does every nonmetrizable perfectly normal compact Hausdorff space contain a closed subspace
carrying uncountably many clopen subsets? [pearl-2007-open-problems-ii, Ch. 16 (Gruenhage–Moore),
Question 12, p. 154; Consistency]. -/
def GruenhageMooreNonmetrizablePerfectCompactumClopenPiece : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → PerfectlyNormalSpace X → ¬ MetrizableSpace X →
    ∃ F : Set X, IsClosed F ∧ ¬ {U : Set F | IsClopen U}.Countable

/-- Is every first-countable Tychonoff hereditarily functionally countable space countable?
[pearl-2007-open-problems-ii, Ch. 16 (Gruenhage–Moore), Question 13, p. 154; Consistency]. -/
def GruenhageMooreFirstCountableHfcCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompletelyRegularSpace X → T1Space X → FirstCountableTopology X →
    IsHereditarilyFunctionallyCountable X → Countable X

/-- Does every uncountable first-countable regular `T₁` space of countable spread either contain
an uncountable subspace of the Sorgenfrey line or be cosmic (have a countable network)?
[pearl-2007-open-problems-ii, Ch. 16 (Gruenhage–Moore), Question 15, p. 155; Consistency]. -/
def GruenhageMooreCountableSpreadSorgenfreyOrCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → FirstCountableTopology X → ¬ Countable X →
    topSpread X ≤ ℵ₀ →
    (∃ A : Set TopologyByExample.SorgenfreyLine, ¬ A.Countable ∧ ∃ e : A → X, IsEmbedding e) ∨
    IsCosmicSpace X

/-- Must every regular `T₁` space with no uncountable weakly separated subspace be cosmic?
[pearl-2007-open-problems-ii, Ch. 16 (Gruenhage–Moore), Question 16, p. 155; Consistency]. -/
def GruenhageMooreNoUncountableWeaklySeparatedCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X →
    (∀ Y : Set X, IsWeaklySeparated Y → Y.Countable) → IsCosmicSpace X

/-- Must every regular `T₁` space `X` whose square `X × X` has no uncountable discrete subspace
be cosmic? [pearl-2007-open-problems-ii, Ch. 16 (Gruenhage–Moore), Question 17(a), p. 155;
van-mill-reed-1990-open-problems, Ch. 6, Question 3.1(b), p. 91; Consistency]. -/
def GruenhageMooreSquareNoUncountableDiscreteCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X →
    (∀ D : Set (X × X), IsDiscrete D → D.Countable) → IsCosmicSpace X

/-! ### 3. Efimov's Problem Variants and Discrete Closures (OPIT II Ch. 18 & BNS 2021) -/

/-- Does `MA + ¬CH` imply that every infinite compact Hausdorff space without nontrivial convergent
sequences contains a copy of `βℕ` (i.e., no Efimov space exists)? [pearl-2007-open-problems-ii,
Ch. 18 (Hart), Question 1, p. 174; Axiom implication]. -/
def HartEfimovMaNotCh : Prop :=
  (MartinsAxiom ∧ Cardinal.continuum.{0} ≠ ℵ₁) →
    ∀ (X : Type) [TopologicalSpace X],
      CompactSpace X → T2Space X → Infinite X →
      ¬ HasNontrivialConvergentSequence X → ContainsBetaNat X

/-- Does `MA + ¬CH` imply that every infinite compact Hausdorff space without nontrivial convergent
sequences maps continuously onto the cube `[0, 1]^{ω₁}`? [pearl-2007-open-problems-ii, Ch. 18
(Hart), Question 2, p. 174; Axiom implication]. -/
def HartEfimovMaMapsOntoCubeAleph1 : Prop :=
  (MartinsAxiom ∧ Cardinal.continuum.{0} ≠ ℵ₁) →
    ∀ (X : Type) [TopologicalSpace X],
      CompactSpace X → T2Space X → Infinite X → ¬ HasNontrivialConvergentSequence X →
      ∃ (ι : Type), #ι = ℵ₁ ∧ ∃ f : X → (ι → unitInterval), Continuous f ∧ Surjective f

/-- Higher-cardinal Efimov dichotomy: for every uncountable discrete space `κ`, is there a cardinal
threshold `μ` above which every compact Hausdorff space contains either the Alexandroff
one-point compactification `α_κ` or a copy of `βκ`? [pearl-2007-open-problems-ii, Ch. 18 (Hart),
Question 4, p. 175; Type A (ZFC)]. -/
def HartEfimovUncountableKappaDichotomy : Prop :=
  ∀ (κ : Type) [TopologicalSpace κ], DiscreteTopology κ → ¬ Countable κ →
    ∃ μ : Cardinal.{0}, ∀ (X : Type) [TopologicalSpace X],
      CompactSpace X → T2Space X → μ ≤ #X →
      (∃ f : OnePoint κ → X, IsEmbedding f) ∨ (∃ g : Ultrafilter κ → X, IsEmbedding g)

/-- If `X` is an infinite compact Hausdorff space in which every countably infinite discrete subset
has at least two accumulation points, must some countable discrete subset have at least `2^𝔠`
accumulation points? [pearl-2007-open-problems-ii, Ch. 18 (Hart), Question 5, p. 176;
Type A (ZFC)]. -/
def HartCountableDiscreteManyAccumulationPoints : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → Infinite X →
    (∀ D : Set X, D.Countable → D.Infinite → IsDiscrete D → (closure D \ D).Nontrivial) →
    ∃ D : Set X, D.Countable ∧ IsDiscrete D ∧
      (2 : Cardinal.{0}) ^ Cardinal.continuum.{0} ≤ #((closure D \ D : Set X))

/-- Arhangel'skii's question on `g(X)`: for every compact Hausdorff space `X`, is the supremum
`g(X)` of the cardinalities of closures of discrete subsets equal to `|X|`?
[pearl-2007-open-problems-ii, Ch. 18 (Hart), p. 176; Type A (ZFC)]. -/
def ArhangelskiiDiscreteClosureCardinalityGx : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    sSup {κ : Cardinal.{0} | ∃ D : Set X, IsDiscrete D ∧ #(closure D) = κ} = #X

/-- Does every compact Hausdorff space `X` contain a single discrete subset `D` whose closure has
the same cardinality as `X`? [pearl-2007-open-problems-ii, Ch. 18 (Hart), Question 7, p. 176;
Type A (ZFC)]. -/
def HartDiscreteSubsetClosureFullCardinality : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    ∃ D : Set X, IsDiscrete D ∧ #(closure D) = #X

/-- Does there exist in ZFC a zero-dimensional (Stone) Efimov space with the countable chain
condition? [pearl-2007-open-problems-ii, Ch. 18; borodulin-nadzieja-sobota-2021-efimov-measure;
Type A (ZFC)]. -/
def EfimovZeroDimensionalCccZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsEfimovSpace X ∧ ZeroDimensionalSpace X ∧ topCellularity X ≤ ℵ₀

/-- Does there exist in ZFC a separable Efimov space? [pearl-2007-open-problems-ii, Ch. 18;
borodulin-nadzieja-sobota-2021-efimov-measure; Type A (ZFC)]. -/
def EfimovSeparableZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsEfimovSpace X ∧ SeparableSpace X

/-! ### 4. Homogeneous Compacta (OPIT II Ch. 21, OPIT I Ch. 16, Carlson 2020, EGT h-4) -/

/-- Can tightness be replaced by `π`-character in de la Vega's bound `|X| ≤ 2^{t(X)}` for
homogeneous compacta? [pearl-2007-open-problems-ii, Ch. 21 (van Mill), p. 191;
carlson-2020-homogeneous-cardinality-survey; Type A (ZFC)]. -/
def VanMillHomogeneousCompactCardLeTwoPowPichar : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → Infinite X → IsHomogeneousSpace X →
    #X ≤ (2 : Cardinal.{0}) ^ topPiCharacter X

/-- Does the `π`-character bound `|X| ≤ 2^{πχ(X)}` hold for every infinite power-homogeneous
compact Hausdorff space? [carlson-2020-homogeneous-cardinality-survey;
pearl-2007-open-problems-ii, Ch. 21 (van Mill), p. 191; Type A (ZFC)]. -/
def CarlsonPowerHomogeneousCompactCardLeTwoPowPichar : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → Infinite X → IsPowerHomogeneous X →
    #X ≤ (2 : Cardinal.{0}) ^ topPiCharacter X

/-- Arhangel'skii's continuous-image problem (Kunen Class 4): is every nonempty compact Hausdorff
space a continuous image of some homogeneous compact Hausdorff space?
[pearl-2007-open-problems-ii, Ch. 21 (van Mill), Problem 4, p. 192;
van-mill-reed-1990-open-problems, Ch. 16 (Kunen), p. 265;
encyclopedia-general-topology, h-4, p. 376; Type A (ZFC)]. -/
def ArhangelskiiEveryCompactumImageOfHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → Nonempty X →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      CompactSpace Y ∧ T2Space Y ∧ IsHomogeneousSpace Y ∧
      ∃ f : Y → X, Continuous f ∧ Surjective f

/-- Is every nonempty zero-dimensional compact Hausdorff space a retract of some homogeneous
compact Hausdorff space? [pearl-2007-open-problems-ii, Ch. 21 (van Mill), p. 192;
van-mill-reed-1990-open-problems, Ch. 16 (Kunen), p. 265; Type A (ZFC)]. -/
def VanMillEveryZdCompactumRetractOfHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → Nonempty X → ZeroDimensionalSpace X →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      CompactSpace Y ∧ T2Space Y ∧ IsHomogeneousSpace Y ∧ IsRetractOf X Y

/-- Kunen's Class 2 vs. Class 3 question: if a compact Hausdorff space `X` is a retract of a
homogeneous compact Hausdorff space (Class 3), must `X × Y` be homogeneous for some compact
Hausdorff `Y` (Class 2)? [van-mill-reed-1990-open-problems, Ch. 16 (Kunen), p. 265;
Type A (ZFC)]. -/
def KunenClass3SubsetClass2Compacta : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → Nonempty X →
    (∃ (H : Type) (_ : TopologicalSpace H),
      CompactSpace H ∧ T2Space H ∧ IsHomogeneousSpace H ∧ IsRetractOf X H) →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      CompactSpace Y ∧ T2Space Y ∧ Nonempty Y ∧ IsHomogeneousSpace (X × Y)

/-- Kunen's F-space factor question: does there exist an infinite compact Hausdorff F-space `X`
and a compact Hausdorff space `Y` such that `X × Y` is homogeneous (Class 2)?
[van-mill-reed-1990-open-problems, Ch. 16 (Kunen), p. 265; Type A (ZFC)]. -/
def KunenCompactFSpaceFactorOfHomogeneous : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    CompactSpace X ∧ T2Space X ∧ Infinite X ∧ FSpace X ∧
    CompactSpace Y ∧ T2Space Y ∧ Nonempty Y ∧ IsHomogeneousSpace (X × Y)

/-- Does there exist any cardinal upper bound on the cellularity of all homogeneous compact
Hausdorff spaces? [pearl-2007-open-problems-ii, Ch. 21 (van Mill), p. 191;
carlson-2020-homogeneous-cardinality-survey; Type A (ZFC)]. -/
def VanMillHomogeneousCompactCellularityBound : Prop :=
  ∃ κ : Cardinal.{0}, ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → IsHomogeneousSpace X → topCellularity X ≤ κ

/-! ### 5. Countably Dense Homogeneous Spaces (OPIT I Ch. 15 — Fitzpatrick–Zhou) -/

/-- Is every connected countably dense homogeneous (CDH) metrizable space strongly locally
homogeneous (SLH)? [van-mill-reed-1990-open-problems, Ch. 15 (Fitzpatrick–Zhou), Problem 1,
p. 254; Type A (ZFC)]. -/
def FitzpatrickZhouConnectedCdhMetricSlh : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    MetrizableSpace X → ConnectedSpace X → IsCountablyDenseHomogeneous X →
    IsStronglyLocallyHomogeneous X

/-- Is every countably dense homogeneous metric continuum strongly locally homogeneous (SLH)?
[van-mill-reed-1990-open-problems, Ch. 15 (Fitzpatrick–Zhou), Problem 1', p. 255;
Type A (ZFC)]. -/
def FitzpatrickZhouCdhContinuumSlh : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsCountablyDenseHomogeneous X → IsStronglyLocallyHomogeneous X

/-- Kennedy's question: does every 2-homogeneous metric continuum admit a nontrivial
autohomeomorphism that is the identity on some nonempty open subset?
[van-mill-reed-1990-open-problems, Ch. 15 (Fitzpatrick–Zhou), p. 255; Type A (ZFC)]. -/
def KennedyTwoHomogeneousContinuumLocalIdentityHomeo : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsTwoHomogeneous X →
    ∃ (h : X ≃ₜ X) (U : Set X),
      IsOpen U ∧ U.Nonempty ∧ (∀ x ∈ U, h x = x) ∧ ∃ y : X, h y ≠ y

/-- Is every nonempty open subset of a CDH metrizable space also CDH?
[van-mill-reed-1990-open-problems, Ch. 15 (Fitzpatrick–Zhou), Problem 2, p. 255;
Type A (ZFC)]. -/
def FitzpatrickZhouOpenSubsetCdhMetric : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    MetrizableSpace X → IsCountablyDenseHomogeneous X →
    ∀ U : Set X, IsOpen U → U.Nonempty → IsCountablyDenseHomogeneous U

/-- Must every connected, completely metrizable, countably dense homogeneous space be locally
connected? [van-mill-reed-1990-open-problems, Ch. 15 (Fitzpatrick–Zhou), Problem 3, p. 256;
Type A (ZFC)]. -/
def FitzpatrickZhouCompleteMetricCdhLocallyConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsCompletelyMetrizableSpace X → ConnectedSpace X → IsCountablyDenseHomogeneous X →
    LocallyConnectedSpace X

/-- Is the countable power `ℕ → Niemytzki` of the Niemytzki plane homogeneous?
[van-mill-reed-1990-open-problems, Ch. 15 (Fitzpatrick–Zhou), Problem 5, p. 256;
Type A (ZFC)]. -/
def FitzpatrickZhouNiemytzkiOmegaPowerHomogeneous : Prop :=
  IsHomogeneousSpace (ℕ → TopologyByExample.Niemytzki)

/-- Does there exist in ZFC a countably dense homogeneous metrizable space that is not completely
metrizable? [van-mill-reed-1990-open-problems, Ch. 15 (Fitzpatrick–Zhou), Problem 6, p. 257;
Type A (ZFC)]. -/
def FitzpatrickZhouZfcCdhMetricNotPolish : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    MetrizableSpace X ∧ IsCountablyDenseHomogeneous X ∧ ¬ IsCompletelyMetrizableSpace X

/-- Does there exist in ZFC a countably dense homogeneous metrizable space of cardinality `ℵ₁`?
[van-mill-reed-1990-open-problems, Ch. 15 (Fitzpatrick–Zhou), Problem 6', p. 257;
Type A (ZFC)]. -/
def FitzpatrickZhouZfcCdhMetricCardAleph1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    MetrizableSpace X ∧ IsCountablyDenseHomogeneous X ∧ #X = ℵ₁

/-! ### 6. Compact Spaces with Hereditarily Normal Squares (OPIT II Ch. 22) -/

/-- If `X` is a compact Hausdorff space whose square `X × X` is hereditarily normal, must `X` be
separable? [pearl-2007-open-problems-ii, Ch. 22 (Moore), Question 1, p. 198;
Type A (ZFC)]. -/
def KatetovHereditarilyNormalSquareSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → CompletelyNormalSpace (X × X) → SeparableSpace X

/-- If `X` is a compact Hausdorff space whose square `X × X` is hereditarily normal, must `X` be
premetric of degree at most 2? [pearl-2007-open-problems-ii, Ch. 22 (Moore),
Question 2, p. 198; Type A (ZFC)]. -/
def KatetovHereditarilyNormalSquarePremetricTwo : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → CompletelyNormalSpace (X × X) → IsPremetricOfDegreeTwo X

/-- If there exists a nonmetrizable compact Hausdorff space `X` that is premetric of degree at
most 2 with hereditarily normal square `X × X`, must a Q-set or a Luzin set exist?
[pearl-2007-open-problems-ii, Ch. 22 (Moore), Question 3, p. 198; Type A (ZFC)]. -/
def KatetovPremetricNonmetrizableImpliesQsetOrLuzin : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ ¬ MetrizableSpace X ∧
    IsPremetricOfDegreeTwo X ∧ CompletelyNormalSpace (X × X)) →
  (∃ (Y : Type) (_ : TopologicalSpace Y), IsQSet Y) ∨ ExistsLuzinSet

/-- Does the existence of a Luzin set imply the existence of a nonmetrizable compact Hausdorff
space whose square is hereditarily normal? [pearl-2007-open-problems-ii, Ch. 22
(Moore), p. 199; Axiom implication]. The source asks this under the existence of a Luzin
set; the statement here drops that hypothesis, so a proof from it shows the statement consistent. -/
def GruenhageLuzinImpliesHereditarilyNormalSquareNonmetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ ¬ MetrizableSpace X ∧ CompletelyNormalSpace (X × X)

/-- Does the existence of a Luzin set imply the existence of a nonmetrizable compact Hausdorff space
whose square is hereditarily normal? [pearl-2007-open-problems-ii, Ch. 22 (Moore), p. 199; Axiom
implication]. This is the question as the source poses it, under the existence of a Luzin set;
TBE-OP-3444 states the conclusion alone. It is a model question: a model of the existence of a Luzin
set in which the conclusion fails answers it. -/
def GruenhageLuzinImpliesHereditarilyNormalSquareNonmetrizableConditional : Prop :=
  ExistsLuzinSet →
    GruenhageLuzinImpliesHereditarilyNormalSquareNonmetrizable

/-! ### 7. Compacta, Banach Spaces `C(K)`, Corson and Eberlein Compacta (OPIT II Ch. 52) -/

/-- If `K` is a Corson compactum and `L` is a compact Hausdorff space with `C(L)` isomorphic to
`C(K)` as Banach spaces, must `L` be Corson compact? [pearl-2007-open-problems-ii, Ch. 52
(Koszmider), Question 1, p. 568; Type A (ZFC)]. -/
def KoszmiderCorsonPreservedByCkIsomorphism : Prop :=
  ∀ (K L : Type) [TopologicalSpace K] [TopologicalSpace L],
    CorsonCompactSpace K → CompactSpace L → T2Space L →
    AreBanachIsomorphicCK K L → CorsonCompactSpace L

/-- If `K` is a first-countable compact Hausdorff space, is `C(K)` Banach-isomorphic to `C(L)`
for some totally disconnected compact Hausdorff space `L`? [pearl-2007-open-problems-ii, Ch. 52
(Koszmider), Question 2(a), p. 570; Type A (ZFC)]. -/
def KoszmiderFirstCountableCkBoolean : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → FirstCountableTopology K →
    ∃ (L : Type) (_ : TopologicalSpace L),
      CompactSpace L ∧ T2Space L ∧ TotallyDisconnectedSpace L ∧ AreBanachIsomorphicCK K L

/-- If `K` is an Eberlein compact space, is `C(K)` Banach-isomorphic to `C(L)` for some totally
disconnected compact Hausdorff space `L`? [pearl-2007-open-problems-ii, Ch. 52 (Koszmider),
Question 2(c), p. 570; Type A (ZFC)]. -/
def KoszmiderEberleinCkBoolean : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    EberleinCompactSpace K →
    ∃ (L : Type) (_ : TopologicalSpace L),
      CompactSpace L ∧ T2Space L ∧ TotallyDisconnectedSpace L ∧ AreBanachIsomorphicCK K L

/-- Does every nonmetrizable compact Hausdorff space have a Hausdorff continuous image containing
a nonmetrizable totally disconnected compact subspace? [pearl-2007-open-problems-ii, Ch. 52
(Koszmider), Question 4, p. 571; koszmider-2015-compact-td-reflection; Consistency]. -/
def KoszmiderNonmetrizableImageContainsNonmetrizableTd : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → ¬ MetrizableSpace K →
    ∃ (M : Type) (_ : TopologicalSpace M),
      CompactSpace M ∧ T2Space M ∧ (∃ f : K → M, Continuous f ∧ Surjective f) ∧
      ∃ L : Set M, IsClosed L ∧ TotallyDisconnectedSpace L ∧ ¬ MetrizableSpace L

/-- Does there exist in ZFC a nonmetrizable Eberlein compact space containing no nonmetrizable
zero-dimensional closed subspace? [marciszewski-2021-eberlein-problems;
koszmider-2015-compact-td-reflection; Type A (ZFC)]. -/
def MarciszewskiZfcNonmetrizableEberleinNoNonmetrizableZdClosed : Prop :=
  ∃ (K : Type) (_ : TopologicalSpace K),
    EberleinCompactSpace K ∧ ¬ MetrizableSpace K ∧
    ∀ L : Set K, IsClosed L → ZeroDimensionalSpace L → MetrizableSpace L

/-- Does every Eberlein compact space of weight strictly greater than `ℵ₁` contain a
nonmetrizable zero-dimensional closed subspace? [marciszewski-2021-eberlein-problems;
Type A (ZFC)]. -/
def MarciszewskiEberleinWeightGtAleph1ZdClosed : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    EberleinCompactSpace K → ℵ₁ < topWeight K →
    ∃ L : Set K, IsClosed L ∧ ZeroDimensionalSpace L ∧ ¬ MetrizableSpace L

/-- Does there exist in ZFC a compact Hausdorff space `K` of weight at most `𝔠` such that `C(L)`
embeds bounded-linearly into `C(K)` for every compact Hausdorff `L` of weight at most `𝔠`?
[pearl-2007-open-problems-ii, Ch. 52 (Koszmider), Question 6, p. 571; Type A (ZFC)]. -/
def KoszmiderUniversalCompactumWeightC : Prop :=
  ∃ (K : Type) (_ : TopologicalSpace K),
    CompactSpace K ∧ T2Space K ∧ topWeight K ≤ Cardinal.continuum.{0} ∧
    ∀ (L : Type) [TopologicalSpace L],
      CompactSpace L → T2Space L → topWeight L ≤ Cardinal.continuum.{0} →
      ∃ e : C(L, ℝ) → C(K, ℝ), IsBoundedLinearEmbeddingCK e

/-- Does ZFC prove that the least weight `ncs` of an infinite compactum without convergent
sequences equals the least weight `gr` of an infinite compactum with Grothendieck `C(K)`?
[pearl-2007-open-problems-ii, Ch. 52 (Koszmider), Question 10(b), p. 573; Type A (ZFC)]. -/
def KoszmiderNcsEqGr : Prop :=
  minNoConvSeqWeight = minGrothendieckWeight

/-- Does ZFC prove that the Grothendieck cardinal invariant `gr` equals the pseudointersection
number `𝔭`? [pearl-2007-open-problems-ii, Ch. 52 (Koszmider), Question 10(c), p. 573;
Type A (ZFC)]. -/
def KoszmiderGrEqP : Prop :=
  minGrothendieckWeight = pseudoIntersectionNumber

/-- Does there exist in ZFC an infinite compact Hausdorff space `K` such that `C(K)` embeds into
`ℓ_∞ = C(βℕ)` and every bounded linear operator on `C(K)` has the form `g · I + S` with
`g ∈ C(K)` and `S` weakly compact? [pearl-2007-open-problems-ii, Ch. 52 (Koszmider),
Question 13, p. 575; Type A (ZFC)]. -/
def KoszmiderZfcCkInLinftyFewOperators : Prop :=
  ∃ (K : Type) (_ : TopologicalSpace K),
    CompactSpace K ∧ T2Space K ∧ Infinite K ∧
    (∃ e : C(K, ℝ) → C(Ultrafilter ℕ, ℝ), IsBoundedLinearEmbeddingCK e) ∧
    ∀ T : C(K, ℝ) → C(K, ℝ), IsBoundedLinearCK T →
      ∃ (g : C(K, ℝ)) (S : C(K, ℝ) → C(K, ℝ)),
        IsWeaklyCompactOpCK S ∧ ∀ (f : C(K, ℝ)) (x : K), T f x = g x * f x + S f x

/-- Schröder–Bernstein problem for `C(K)`: do there exist compact Hausdorff spaces `K` and `L`
such that `C(K)` and `C(L)` are not Banach-isomorphic, yet each is isomorphic to a complemented
subspace of the other? [pearl-2007-open-problems-ii, Ch. 52 (Koszmider), Question 14, p. 575;
Type A (ZFC)]. -/
def KoszmiderSchroederBernsteinForCk : Prop :=
  ∃ (K L : Type) (_ : TopologicalSpace K) (_ : TopologicalSpace L),
    CompactSpace K ∧ T2Space K ∧ CompactSpace L ∧ T2Space L ∧
    ¬ AreBanachIsomorphicCK K L ∧ IsComplementedInCK K L ∧ IsComplementedInCK L K

/-- Does there exist in ZFC an infinite compact Hausdorff space with no infinite retract of weight
at most `𝔠`? [pearl-2007-open-problems-ii, Ch. 52 (Koszmider), Question 17, p. 576;
Type A (ZFC)]. -/
def KoszmiderZfcCompactumNoInfiniteRetractWeightLeC : Prop :=
  ∃ (K : Type) (_ : TopologicalSpace K),
    CompactSpace K ∧ T2Space K ∧ Infinite K ∧
    ∀ L : Set K, L.Infinite →
      (∃ r : K → L, Continuous r ∧ ∀ x : L, r x.val = x) →
      Cardinal.continuum.{0} < topWeight L

/-- Does there exist in ZFC a nonmetrizable scattered compact Hausdorff space `K` such that every
bounded linear operator on `C(K)` has the form `c · I + S` with `c ∈ ℝ` and `S` taking values in
an isomorphic copy of `c₀`? [pearl-2007-open-problems-ii, Ch. 52 (Koszmider), Question 18,
p. 576; Type A (ZFC)]. -/
def KoszmiderZfcScatteredNonmetrizableFewOperators : Prop :=
  ∃ (K : Type) (_ : TopologicalSpace K),
    CompactSpace K ∧ T2Space K ∧ ScatteredSpace K ∧ ¬ MetrizableSpace K ∧
    ∀ T : C(K, ℝ) → C(K, ℝ), IsBoundedLinearCK T →
      ∃ (c : ℝ) (R : C(K, ℝ) → C(OnePoint ℕ, ℝ)) (j : C(OnePoint ℕ, ℝ) → C(K, ℝ)),
        IsBoundedLinearCK R ∧ IsBoundedLinearEmbeddingCK j ∧
        ∀ (f : C(K, ℝ)) (x : K), T f x = c * f x + j (R f) x

/-- If `K` is a compact Hausdorff space such that `C(K)` is an injective Banach space, must
`C(K)` be Banach-isomorphic to `C(L)` for some extremally disconnected compact Hausdorff `L`?
[pearl-2007-open-problems-ii, Ch. 52 (Koszmider), Question 19, p. 577; Type A (ZFC)]. -/
def KoszmiderInjectiveCkIsomorphicToEd : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → IsInjectiveCK K →
    ∃ (L : Type) (_ : TopologicalSpace L),
      CompactSpace L ∧ T2Space L ∧ ExtremallyDisconnected L ∧ AreBanachIsomorphicCK K L

/-! ### 8. Pseudoradial, Radial, and Weak Whyburn Compacta (EGT d-4) -/

/-- Does there exist in ZFC a compact Hausdorff radial space with countable cellularity that is
not Fréchet–Urysohn? [encyclopedia-general-topology, article d-4 (Bella–Tironi), p. 165;
Type A (ZFC)]. -/
def EgtCompactRadialCccNonFrechetZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ RadialSpace X ∧
    topCellularity X ≤ ℵ₀ ∧ ¬ FrechetUrysohnSpace X

/-- Shapirovskii's conjecture for `I^{ω₂}`: is every compact Hausdorff space that does not map
continuously onto `[0, 1]^{ω₂}` necessarily `ℵ₀`-pseudoradial?
[encyclopedia-general-topology, article d-4 (Bella–Tironi), p. 166; Type A (ZFC)]. -/
def ShapirovskiiNoSurjectionCubeOmega2Aleph0Pseudoradial : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    (∀ (ι : Type), #ι = (Cardinal.aleph 2 : Cardinal.{0}) →
      ¬ ∃ f : X → (ι → unitInterval), Continuous f ∧ Surjective f) →
    IsAleph0Pseudoradial X

/-- Is the class of compact Hausdorff pseudoradial spaces finitely productive in ZFC?
[encyclopedia-general-topology, article d-4 (Bella–Tironi), p. 167; Type A (ZFC)]. -/
def EgtCompactPseudoradialFinitelyProductive : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → IsPseudoradialSpace X →
    CompactSpace Y → T2Space Y → IsPseudoradialSpace Y →
    IsPseudoradialSpace (X × Y)

/-- Is the class of compact Hausdorff weak Whyburn spaces finitely productive in ZFC?
[encyclopedia-general-topology, article d-4 (Bella–Tironi), p. 167; Type A (ZFC)]. -/
def EgtCompactWeakWhyburnFinitelyProductive : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → IsWeakWhyburn X →
    CompactSpace Y → T2Space Y → IsWeakWhyburn Y →
    IsWeakWhyburn (X × Y)

/-- Is it consistent with ZFC that every compact Hausdorff weak Whyburn space is almost radial?
[encyclopedia-general-topology, article d-4 (Bella–Tironi), p. 167; Consistency]. -/
def EgtCompactWeakWhyburnImpliesAlmostRadial : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → IsWeakWhyburn X → IsAlmostRadialSpace X

/-- Is it consistent with ZFC that every non-isolated point of every compact Hausdorff space is
the limit of a thin transfinite sequence outside that point?
[encyclopedia-general-topology, article d-4 (Bella–Tironi), p. 167; Consistency]. -/
def EgtCompactNonisolatedThinSequenceLimit : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    ∀ x : X, ¬ IsOpen ({x} : Set X) →
      ∃ (S : Set X) (_ : LinearOrder S),
        x ∉ S ∧ IsThinConvergent S x

end TopologyByExample.OpenProblems.CompactaAndHomogeneity

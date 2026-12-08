/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Open Problems from Tkachuk's *A `C_p`-Theory Problem Book*, Volume 4

This module exhaustively formalizes the genuinely open propositional problems from Chapter 4
(100 Open Problems, printed pp. 649--664) of V. V. Tkachuk, *A `C_p`-Theory Problem Book:
Functional Equivalencies* (Volume 4, Springer, 2016, `tkachuk-2016-cp-theory-vol4`), covering
Sections 4.1--4.5 and 4.7.

Non-propositional open-ended characterization prompts in Section 4.6 ("Fuzzy questions") and
problems already formalized in the existing 744-problem catalogue (`4.2.2`, `4.2.3`, `4.2.4`,
`4.2.9`, `4.2.14`, `4.4.13`, `4.5.18`) are excluded to prevent duplication.

Standing convention throughout `C_p`-theory: base spaces are Tychonoff (`T35Space`), and
cardinal invariants (`s`, `hd`, `hl`, `l`, `ext`) are floored at `ℵ₀` via `max ℵ₀ (...)` to
match Tkachuk's convention and exclude degenerate finite-space artifacts.

Every local auxiliary predicate is declared as a documented `abbrev`, so every `def` in this
module corresponds one-to-one with a curated open problem.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.TkachukCpVol4

universe u v

/-! ### Local Pure-Topology Helpers (`abbrev`) -/

/-- A map `φ : C_p(X) → C_p(Y)` is *linear* if it preserves pointwise addition and real scalar
multiplication. -/
abbrev IsLinearCpMap {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (φ : CpSpace X → CpSpace Y) : Prop :=
  (∀ f g : CpSpace X, ∀ y : Y,
    (φ ⟨fun x => f.val x + g.val x, f.property.add g.property⟩).val y =
    (φ f).val y + (φ g).val y) ∧
  (∀ (c : ℝ) (f : CpSpace X) (y : Y),
    (φ ⟨fun x => c * f.val x,
      (continuous_const : Continuous fun _ : X => c).mul f.property⟩).val y =
    c * (φ f).val y)

/-- A map `φ : C_p(X) → C_p(Y)` is *pointwise uniformly continuous* with respect to the canonical
uniformity of pointwise convergence on `C_p(X)` and `C_p(Y)`. -/
abbrev IsPointwiseUniformContinuous {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (φ : CpSpace X → CpSpace Y) : Prop :=
  ∀ (F : Finset Y) (ε : ℝ), 0 < ε →
    ∃ (K : Finset X) (δ : ℝ), 0 < δ ∧
      ∀ f g : CpSpace X,
        (∀ x ∈ K, |f.val x - g.val x| < δ) →
        ∀ y ∈ F, |(φ f).val y - (φ g).val y| < ε

/-- Two spaces `X` and `Y` are *`u`-equivalent* if `C_p(X)` and `C_p(Y)` are uniformly homeomorphic
with respect to the uniformity of pointwise convergence. -/
abbrev AreUEquivalent (X : Type u) [TopologicalSpace X]
    (Y : Type v) [TopologicalSpace Y] : Prop :=
  ∃ e : CpSpace X ≃ CpSpace Y,
    IsPointwiseUniformContinuous e ∧ IsPointwiseUniformContinuous e.symm

/-- Two spaces `X` and `Y` are *`at`-equivalent* if there exists a homeomorphism
`φ : ℝ^X ≃ₜ ℝ^Y` mapping `C_p(X)` onto `C_p(Y)`. -/
abbrev AreATEquivalent (X : Type u) [TopologicalSpace X]
    (Y : Type v) [TopologicalSpace Y] : Prop :=
  ∃ φ : (X → ℝ) ≃ₜ (Y → ℝ),
    φ '' {f : X → ℝ | Continuous f} = {g : Y → ℝ | Continuous g}

/-- The dual space `L_p(X)` of continuous linear functionals on `C_p(X)` equipped with the
topology of pointwise convergence on `C_p(X)`. -/
abbrev LpSpace (X : Type u) [TopologicalSpace X] : Type u :=
  {φ : CpSpace (CpSpace X) //
    (∀ f g : CpSpace X,
      φ.val ⟨fun t => f.val t + g.val t, f.property.add g.property⟩ =
      φ.val f + φ.val g) ∧
    (∀ (c : ℝ) (f : CpSpace X),
      φ.val ⟨fun t => c * f.val t,
        (continuous_const : Continuous fun _ : X => c).mul f.property⟩ =
      c * φ.val f)}

/-- A space `X` is *left-separated* if it admits a well-ordering whose initial segments
`{y | y < x}` are closed. -/
abbrev IsLeftSeparated (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (_ : LinearOrder X) (_ : WellFoundedLT X), ∀ x : X, IsClosed {y : X | y < x}

/-- A space `X` is *`k`-separable* (Arhangel'skii) if it contains a dense `σ`-compact
subspace. -/
abbrev IsKSeparable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ Dense (⋃ n, K n)

/-- A space `X` is *`σ`-pseudocompact* if it is a countable union of pseudocompact subspaces. -/
abbrev IsSigmaPseudocompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ A : ℕ → Set X, (⋃ n, A n = univ) ∧ ∀ n, PseudocompactSpace ↥(A n)

/-- A space `X` is *`σ`-countably compact* if it is a countable union of countably compact
subspaces. -/
abbrev IsSigmaCountablyCompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ A : ℕ → Set X, (⋃ n, A n = univ) ∧ ∀ n, CountablyCompactSpace ↥(A n)

/-- A space `X` is *hemicompact* if it admits a sequence of compact subsets covering every
compact subset of `X`. -/
abbrev IsHemicompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧
    ∀ L : Set X, IsCompact L → ∃ n, L ⊆ K n

/-- A space `X` is a *`k_ω`-space* if it is a hemicompact `k`-space. -/
abbrev IsKOmegaSpace (X : Type u) [TopologicalSpace X] : Prop :=
  IsHemicompact X ∧ IsKSpace X

/-- A Tychonoff space `X` is a *`K_{σδ}`-space* if it is a countable intersection of `σ`-compact
subsets of its Stone--Čech compactification. -/
abbrev IsKSigmaDeltaSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∃ K : ℕ → ℕ → Set (StoneCech X),
    (∀ n m, IsCompact (K n m)) ∧
    range (stoneCechUnit : X → StoneCech X) = ⋂ n, ⋃ m, K n m

/-- A Tychonoff space `Y` is *`K`-analytic* if it is a continuous image of some
`K_{σδ}`-space. -/
abbrev IsKAnalyticSpace (Y : Type u) [TopologicalSpace Y] : Prop :=
  T35Space Y ∧ ∃ (Z : Type u) (_ : TopologicalSpace Z) (f : Z → Y),
    IsKSigmaDeltaSpace Z ∧ Continuous f ∧ Surjective f

/-- A Tychonoff space `Y` is *analytic* if it is a continuous image of the space of irrationals
`ℕ → ℕ`. -/
abbrev IsAnalyticSpace (Y : Type) [TopologicalSpace Y] : Prop :=
  T35Space Y ∧ ∃ f : (ℕ → ℕ) → Y, Continuous f ∧ Surjective f

/-- A Tychonoff space `X` is *Čech-complete* if it is a `G_δ` subset of its Stone--Čech
compactification. -/
abbrev IsCechComplete (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ IsGδ (range (stoneCechUnit : X → StoneCech X))

/-- A space `X` is *perfect* (in the covering/descriptive sense) if every closed subset is a
`G_δ` set. -/
abbrev IsPerfectSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → IsGδ F

/-- A space `X` is *`κ`-scattered* (in Tkachuk's `C_p`-theory sense, Problem 4.2.16) if
`#(closure A) ≤ κ` whenever `A ⊆ X` satisfies `#A ≤ κ`. -/
abbrev IsKappaScattered (X : Type u) [TopologicalSpace X] (κ : Cardinal.{u}) : Prop :=
  ∀ A : Set X, #A ≤ κ → #((closure A : Set X)) ≤ κ

/-- A space `X` is *`κ`-pseudocompact* if every continuous image of `X` in a Tychonoff space of
weight at most `κ` is compact. -/
abbrev IsKappaPseudocompact (X : Type) [TopologicalSpace X] (κ : Cardinal.{0}) : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] (f : X → Y),
    T35Space Y → topWeight Y ≤ κ → Continuous f → IsCompact (range f)

/-- A closed subspace `A ⊆ X` is *`l`-embedded* in `X` if there exists a continuous linear
extension operator `C_p(A) → C_p(X)`. -/
abbrev IsLEmbedded {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  IsClosed A ∧ ∃ φ : CpSpace ↥A → CpSpace X,
    Continuous φ ∧ IsLinearCpMap φ ∧
    ∀ (f : CpSpace ↥A) (a : ↥A), (φ f).val a.val = f.val a

/-- There exists an *`l`-embedding* of `Y` into `X`: a closed embedding `j : Y → X` admitting a
continuous linear extension operator `C_p(Y) → C_p(X)`. -/
abbrev HasLEmbedding (Y : Type u) [TopologicalSpace Y]
    (X : Type v) [TopologicalSpace X] : Prop :=
  ∃ (j : Y → X) (φ : CpSpace Y → CpSpace X),
    IsClosedEmbedding j ∧ Continuous φ ∧ IsLinearCpMap φ ∧
    ∀ (f : CpSpace Y) (y : Y), (φ f).val (j y) = f.val y

/-- A space `X` is *`l`-stable* if `X` is `l`-equivalent to `X ⊕ A` for every `l`-embedded
subset `A ⊆ X`. -/
abbrev IsLStable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, IsLEmbedded A → AreLEquivalent X (X ⊕ ↥A)

/-- A space `X` is *`S`-stable* if `X` is `l`-equivalent to `X × (ω + 1)`. -/
abbrev IsSStable (X : Type u) [TopologicalSpace X] : Prop :=
  AreLEquivalent X (X × OnePoint ℕ)

/-- A space `X` *condenses onto* `Y` if there exists a continuous bijection `X → Y`. -/
abbrev CondensesOnto (X : Type u) [TopologicalSpace X]
    (Y : Type v) [TopologicalSpace Y] : Prop :=
  ∃ f : X → Y, Continuous f ∧ Bijective f

/-- There exists a *linear condensation* of `C_p(X)` onto `C_p(Y)`: a continuous linear
bijection `C_p(X) → C_p(Y)`. -/
abbrev LinearCondensesOntoCp (X : Type u) [TopologicalSpace X]
    (Y : Type v) [TopologicalSpace Y] : Prop :=
  ∃ φ : CpSpace X → CpSpace Y, Continuous φ ∧ Bijective φ ∧ IsLinearCpMap φ

/-- `C_p(Y)` *linearly embeds* into `C_p(X)` via a topological embedding that is linear. -/
abbrev LinearlyEmbedsCp (Y : Type u) [TopologicalSpace Y]
    (X : Type v) [TopologicalSpace X] : Prop :=
  ∃ φ : CpSpace Y → CpSpace X, IsEmbedding φ ∧ IsLinearCpMap φ

/-- A sequence of spaces `F : ℕ → Type` realizes the iterated function spaces `C_{p,n}(X)` if
`F 0 ≃ₜ X` and `F (n + 1) ≃ₜ C_p(F n)` for every `n`. -/
abbrev IsCpIterChain (X : Type) [TopologicalSpace X]
    (F : ℕ → Type) [∀ n, TopologicalSpace (F n)] : Prop :=
  Nonempty (F 0 ≃ₜ X) ∧ ∀ n : ℕ, Nonempty (F (n + 1) ≃ₜ CpSpace (F n))

/-- A space `Z` is *submeta-Lindelöf* (`δθ`-refinable) if every open cover admits a sequence of
open refinements covering `Z` such that each point lies in countably many sets of some layer. -/
abbrev IsSubmetaLindelof (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∀ 𝒰 : Set (Set Z), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set Z),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ (𝒱 n) = univ) ∧
      ∀ z : Z, ∃ n : ℕ, {V ∈ 𝒱 n | z ∈ V}.Countable

/-- A space `Z` has a *point-countable `π`-base* if it admits a `π`-base of nonempty open sets
such that every point belongs to only countably many members. -/
abbrev HasPointCountablePiBase (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∃ P : Set (Set Z),
    (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧
    (∀ V : Set Z, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V) ∧
    ∀ z : Z, {U ∈ P | z ∈ U}.Countable

/-- A subset `S ⊆ C_p(X)` is *uniformly dense* in `C_p(X)` if every `f ∈ C_p(X)` is the uniform
limit of a sequence in `S`. -/
abbrev IsUniformlyDenseInCp {X : Type u} [TopologicalSpace X] (S : Set (CpSpace X)) : Prop :=
  ∀ f : CpSpace X, ∃ s : ℕ → CpSpace X, (∀ n, s n ∈ S) ∧
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∀ x : X, |(s n).val x - f.val x| < ε

/-- A family `𝒩` of subsets of `X` is an *external network* for `A ⊆ X` in `X`. -/
abbrev IsExternalNetwork {X : Type u} [TopologicalSpace X]
    (A : Set X) (𝒩 : Set (Set X)) : Prop :=
  ∀ x ∈ A, ∀ U : Set X, IsOpen U → x ∈ U → ∃ N ∈ 𝒩, x ∈ N ∧ N ⊆ U

/-- A space `X` is *monotonically monolithic* (via Gruenhage's finite-subset network
characterization). -/
abbrev IsMonotonicallyMonolithic (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ N : Finset X → Set (Set X),
    (∀ F : Finset X, (N F).Countable) ∧
    ∀ A : Set X,
      IsExternalNetwork (closure A) (⋃ F : {F : Finset X // (F : Set X) ⊆ A}, N F.val)

/-- A space `X` is *monotonically `ω`-monolithic* (Tkachuk). -/
abbrev IsMonotonicallyOmegaMonolithic (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ O : Set X → Set (Set X),
    (∀ A : Set X, A.Countable → (O A).Countable ∧ IsExternalNetwork (closure A) (O A)) ∧
    (∀ A B : Set X, A.Countable → B.Countable → A ⊆ B → O A ⊆ O B) ∧
    (∀ A : ℕ → Set X, Monotone A → (∀ n, (A n).Countable) → O (⋃ n, A n) = ⋃ n, O (A n))

/-! ### Section 4.1: Mappings Which Involve `C_p`-Spaces -/

/-- Open Problem 4.1.1 (Okunev 1997a; Vol. 4, p. 650). If `C_p(Y)` is a continuous image of
`C_p(X)`, must `s(Y) ≤ s(X)` (with spread floored at `ℵ₀`)? -/
def CpSurjectionMonotoneSpread : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y →
    (∃ f : CpSpace X → CpSpace Y, Continuous f ∧ Surjective f) →
    max ℵ₀ (topSpread Y) ≤ max ℵ₀ (topSpread X)

/-- Open Problem 4.1.2 (Okunev 1997a; Vol. 4, p. 650). If `C_p(Y)` is a continuous image of
`C_p(X)`, must `hd(Y) ≤ hd(X)` (with hereditary density floored at `ℵ₀`)? -/
def CpSurjectionMonotoneHereditaryDensity : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y →
    (∃ f : CpSpace X → CpSpace Y, Continuous f ∧ Surjective f) →
    max ℵ₀ (topHereditaryDensity Y) ≤ max ℵ₀ (topHereditaryDensity X)

/-- Open Problem 4.1.3 (Okunev 1997a; Vol. 4, p. 650). If `C_p(Y)` is a continuous image of
`C_p(X)`, must `hl(Y) ≤ hl(X)` (with hereditary Lindelöf degree floored at `ℵ₀`)? -/
def CpSurjectionMonotoneHereditaryLindelof : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y →
    (∃ f : CpSpace X → CpSpace Y, Continuous f ∧ Surjective f) →
    max ℵ₀ (topHereditaryLindelof Y) ≤ max ℵ₀ (topHereditaryLindelof X)

/-- Open Problem 4.1.4 (Tkachenko 1985; Vol. 4, p. 650). If `X` is Eberlein compact, `S` is a
dense subspace of `C_p(X)`, `Y` is a Tychonoff continuous image of `S`, and `B ⊆ Y` is compact,
must `B` have countable tightness? -/
def EberleinDenseCpImageCompactCountablyTight : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (S : Set (CpSpace X)),
    T35Space X → EberleinCompactSpace X → Dense S → T35Space Y →
    (∃ f : ↥S → Y, Continuous f ∧ Surjective f) →
    ∀ B : Set Y, IsCompact B → CountablyTightSpace ↥B

/-- Open Problem 4.1.5 (Tkachenko--Tkachuk 2005; Vol. 4, p. 650). For every compact Hausdorff
space `K` of cardinality at most `𝔠`, must every compact Hausdorff continuous image of `C_p(K)`
be metrizable in ZFC? -/
def CompactCardLeCCpCompactImageMetrizable : Prop :=
  ∀ (K Y : Type) [TopologicalSpace K] [TopologicalSpace Y],
    T35Space K → CompactSpace K → T2Space K → #K ≤ 𝔠 →
    CompactSpace Y → T2Space Y →
    (∃ f : CpSpace K → Y, Continuous f ∧ Surjective f) →
    MetrizableSpace Y

/-- Open Problem 4.1.6 (Tkachenko--Tkachuk 2005; Vol. 4, p. 650). For every first-countable
compact Hausdorff space `K`, must every compact Hausdorff continuous image of `C_p(K)` be
metrizable in ZFC? -/
def FirstCountableCompactCpCompactImageMetrizable : Prop :=
  ∀ (K Y : Type) [TopologicalSpace K] [TopologicalSpace Y],
    T35Space K → CompactSpace K → T2Space K → FirstCountableTopology K →
    CompactSpace Y → T2Space Y →
    (∃ f : CpSpace K → Y, Continuous f ∧ Surjective f) →
    MetrizableSpace Y

/-- Open Problem 4.1.7 (Tkachenko--Tkachuk 2005; Vol. 4, pp. 650--651). For every
Fréchet--Urysohn compact Hausdorff space `K`, must every compact Hausdorff continuous image of
`C_p(K)` be metrizable? -/
def FrechetCompactCpCompactImageMetrizable : Prop :=
  ∀ (K Y : Type) [TopologicalSpace K] [TopologicalSpace Y],
    T35Space K → CompactSpace K → T2Space K → FrechetUrysohnSpace K →
    CompactSpace Y → T2Space Y →
    (∃ f : CpSpace K → Y, Continuous f ∧ Surjective f) →
    MetrizableSpace Y

/-- Open Problem 4.1.8 (Tkachenko--Tkachuk 2005; Vol. 4, p. 651). For every compact Hausdorff
space `K` of countable tightness, must every compact Hausdorff continuous image of `C_p(K)` be
metrizable? -/
def CountablyTightCompactCpCompactImageMetrizable : Prop :=
  ∀ (K Y : Type) [TopologicalSpace K] [TopologicalSpace Y],
    T35Space K → CompactSpace K → T2Space K → CountablyTightSpace K →
    CompactSpace Y → T2Space Y →
    (∃ f : CpSpace K → Y, Continuous f ∧ Surjective f) →
    MetrizableSpace Y

/-- Open Problem 4.1.9 (Tkachenko--Tkachuk 2005; Vol. 4, p. 651). For every hereditarily
separable compact Hausdorff space `K`, must every compact Hausdorff continuous image of `C_p(K)`
be metrizable in ZFC? -/
def HereditarilySeparableCompactCpCompactImageMetrizable : Prop :=
  ∀ (K Y : Type) [TopologicalSpace K] [TopologicalSpace Y],
    T35Space K → CompactSpace K → T2Space K → HereditarilySeparableSpace K →
    CompactSpace Y → T2Space Y →
    (∃ f : CpSpace K → Y, Continuous f ∧ Surjective f) →
    MetrizableSpace Y

/-- Open Problem 4.1.10 (Tkachenko--Tkachuk 2005; Vol. 4, p. 651). If `K` is a compact Hausdorff
space and `C_p(K)` maps continuously onto `[0, 1]^ι` for an uncountable index set `ι`, must `K`
contain a discrete `C*`-embedded subset of cardinality `#ι`? -/
def CompactCpMapsOntoCubeDiscreteCStarEmbedded : Prop :=
  ∀ (K ι : Type) [TopologicalSpace K],
    T35Space K → CompactSpace K → T2Space K → ¬ Countable ι →
    (∃ f : CpSpace K → (ι → Set.Icc (0 : ℝ) 1), Continuous f ∧ Surjective f) →
    ∃ D : Set K, IsDiscrete D ∧ IsCStarEmbedded D ∧ #D = #ι

/-- Open Problem 4.1.11 (scattered case; Tkachenko--Tkachuk 2005; Vol. 4, p. 651). For every
scattered compact Hausdorff space `K`, must every compact Hausdorff continuous image of `C_p(K)`
be metrizable? -/
def ScatteredCompactCpCompactImageMetrizable : Prop :=
  ∀ (K Y : Type) [TopologicalSpace K] [TopologicalSpace Y],
    T35Space K → CompactSpace K → T2Space K → ScatteredSpace K →
    CompactSpace Y → T2Space Y →
    (∃ f : CpSpace K → Y, Continuous f ∧ Surjective f) →
    MetrizableSpace Y

/-- Open Problem 4.1.11 (left-separated case; Tkachenko--Tkachuk 2005; Vol. 4, p. 651). For every
left-separated compact Hausdorff space `K`, must every compact Hausdorff continuous image of
`C_p(K)` be metrizable? -/
def LeftSeparatedCompactCpCompactImageMetrizable : Prop :=
  ∀ (K Y : Type) [TopologicalSpace K] [TopologicalSpace Y],
    T35Space K → CompactSpace K → T2Space K → IsLeftSeparated K →
    CompactSpace Y → T2Space Y →
    (∃ f : CpSpace K → Y, Continuous f ∧ Surjective f) →
    MetrizableSpace Y

/-- Open Problem 4.1.12 (Tkachenko--Tkachuk 2005; Vol. 4, p. 651). If `X` is a Tychonoff space
whose function space `C_p(X)` is Lindelöf, must every compact Hausdorff continuous image of
`C_p(X)` be metrizable? -/
def LindelofCpCompactImageMetrizable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → LindelofSpace (CpSpace X) →
    CompactSpace Y → T2Space Y →
    (∃ f : CpSpace X → Y, Continuous f ∧ Surjective f) →
    MetrizableSpace Y

/-- Open Problem 4.1.13 (Tkachenko--Tkachuk 2005; Vol. 4, p. 651). If `X` is a Lindelöf Tychonoff
`P`-space, must every compact Hausdorff continuous image of `C_p(X)` be metrizable? -/
def LindelofPSpaceCpCompactImageMetrizable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → LindelofSpace X → IsPSpace X →
    CompactSpace Y → T2Space Y →
    (∃ f : CpSpace X → Y, Continuous f ∧ Surjective f) →
    MetrizableSpace Y

/-- Open Problem 4.1.14 (Tkachuk 2009b; Vol. 4, p. 651). If `K` is an Eberlein compact space and
`C_p(K)` maps continuously onto a `σ`-compact Tychonoff space `Y`, must `Y` be cosmic? -/
def EberleinCpSigmaCompactImageCosmic : Prop :=
  ∀ (K Y : Type) [TopologicalSpace K] [TopologicalSpace Y],
    T35Space K → EberleinCompactSpace K →
    T35Space Y → SigmaCompactSpace Y →
    (∃ φ : CpSpace K → Y, Continuous φ ∧ Surjective φ) →
    IsCosmicSpace Y

/-- Open Problem 4.1.15 (Tkachuk 2009b; Vol. 4, p. 651). If `K` is a Corson compact space and
`C_p(K)` maps continuously onto a `σ`-compact Tychonoff space `Y`, must `Y` be cosmic? -/
def CorsonCpSigmaCompactImageCosmic : Prop :=
  ∀ (K Y : Type) [TopologicalSpace K] [TopologicalSpace Y],
    T35Space K → CorsonCompactSpace K →
    T35Space Y → SigmaCompactSpace Y →
    (∃ φ : CpSpace K → Y, Continuous φ ∧ Surjective φ) →
    IsCosmicSpace Y

/-! ### Section 4.2: Properties Preserved by `t`-Equivalence -/

/-- Open Problem 4.2.1 (Arhangel'skii 1992b; Vol. 4, p. 652). If `X` and `Y` are compact
Hausdorff scattered `t`-equivalent spaces, must `X` and `Y` be `u`-equivalent? -/
def CompactScatteredTEquivImpliesUEquiv : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y →
    CompactSpace X → T2Space X → ScatteredSpace X →
    CompactSpace Y → T2Space Y → ScatteredSpace Y →
    AreTEquivalent X Y → AreUEquivalent X Y

/-- Open Problem 4.2.5 (Arhangel'skii 1992b; Vol. 4, p. 652). If `X` and `Y` are `at`-equivalent
Tychonoff spaces (a homeomorphism `ℝ^X ≃ₜ ℝ^Y` carries `C_p(X)` onto `C_p(Y)`), must
`dim X = dim Y` (in the Katětov--Smirnov cozero covering dimension)? -/
def ATEquivPreservesCoveringDim : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreATEquivalent X Y →
    ∀ n : ℕ, CozeroCoveringDimLe n X ↔ CozeroCoveringDimLe n Y

/-- Open Problem 4.2.6 (Arhangel'skii 1992b; Vol. 4, p. 652). If `X` and `Y` are `t`-equivalent
Tychonoff spaces, must their Lindelöf degrees coincide (`l(X) = l(Y)`, floored at `ℵ₀`)? -/
def TEquivPreservesLindelofDegree : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreTEquivalent X Y →
    max ℵ₀ (topLindelofDegree X) = max ℵ₀ (topLindelofDegree Y)

/-- Open Problem 4.2.7 (Arhangel'skii 1989a; Vol. 4, p. 652). If `X` is `t`-equivalent to `Y` and
`X` is `k`-separable (contains a dense `σ`-compact subspace), must `Y` be `k`-separable? -/
def TEquivPreservesKSeparable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreTEquivalent X Y →
    IsKSeparable X → IsKSeparable Y

/-- Open Problem 4.2.8 (Arhangel'skii 1992b; Vol. 4, p. 653). For every metrizable `σ`-compact
space `X`, does there exist a compact Hausdorff space `Y` that is `t`-equivalent to `X`? -/
def MetrizableSigmaCompactTEquivToCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → MetrizableSpace X → SigmaCompactSpace X →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      T35Space Y ∧ CompactSpace Y ∧ T2Space Y ∧ AreTEquivalent X Y

/-- Open Problem 4.2.10 (Arhangel'skii 1989a; Vol. 4, p. 653). If `X` is `t`-equivalent to `Y`
and `Y` is `σ`-pseudocompact, must `X` be `σ`-pseudocompact? -/
def TEquivPreservesSigmaPseudocompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreTEquivalent X Y →
    IsSigmaPseudocompact Y → IsSigmaPseudocompact X

/-- Open Problem 4.2.11 (Arhangel'skii 1992b; Vol. 4, p. 653). If `X` is `t`-equivalent to `Y`
and `Y` is `σ`-countably compact, must `X` be `σ`-countably compact? -/
def TEquivPreservesSigmaCountablyCompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreTEquivalent X Y →
    IsSigmaCountablyCompact Y → IsSigmaCountablyCompact X

/-- Open Problem 4.2.12 (Arhangel'skii 1989a; Vol. 4, p. 653). If `X` is `t`-equivalent to `Y`
and `Y` is a Hurewicz space, must `X` be a Hurewicz space? -/
def TEquivPreservesHurewicz : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreTEquivalent X Y →
    IsHurewiczSpace Y → IsHurewiczSpace X

/-- Open Problem 4.2.13 (compactness rigidity; Arhangel'skii 1992b; Vol. 4, p. 653). Does there
exist an infinite compact Hausdorff space `X` such that every Tychonoff space `t`-equivalent to
`X` is compact? -/
def ExistsInfiniteCompactAllTEquivCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ Infinite X ∧ CompactSpace X ∧ T2Space X ∧
    ∀ (Y : Type) [TopologicalSpace Y],
      T35Space Y → AreTEquivalent X Y → CompactSpace Y

/-- Open Problem 4.2.13 (homeomorphism rigidity; Arhangel'skii 1992b; Vol. 4, p. 653). Does there
exist an infinite compact Hausdorff space `X` such that every Tychonoff space `t`-equivalent to
`X` is homeomorphic to `X`? -/
def ExistsInfiniteCompactTRigid : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ Infinite X ∧ CompactSpace X ∧ T2Space X ∧
    ∀ (Y : Type) [TopologicalSpace Y],
      T35Space Y → AreTEquivalent X Y → Nonempty (X ≃ₜ Y)

/-- Open Problem 4.2.15 (Arhangel'skii 1983a; Vol. 4, p. 653). If `X` is `t`-equivalent to `Y`
and every countable subset of `X` is closed, must every countable subset of `Y` be closed? -/
def TEquivPreservesCountableSubsetsClosed : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreTEquivalent X Y →
    (∀ A : Set X, A.Countable → IsClosed A) →
    ∀ B : Set Y, B.Countable → IsClosed B

/-- Open Problem 4.2.16 (Arhangel'skii 1989a; Vol. 4, p. 654). If `X` is `κ`-scattered (for an
infinite cardinal `κ`) and `C_p(C_p(X))` is homeomorphic to `C_p(C_p(Y))`, must `Y` be
`κ`-scattered? -/
def CpCpHomeoPreservesKappaScattered : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (κ : Cardinal.{0}),
    T35Space X → T35Space Y → ℵ₀ ≤ κ →
    IsKappaScattered X κ →
    Nonempty (CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) →
    IsKappaScattered Y κ

/-- Open Problem 4.2.17 (Arhangel'skii 1988a; Vol. 4, p. 654). Is the `k_ω`-property (being a
hemicompact `k`-space) preserved by `t`-equivalence? -/
def TEquivPreservesKOmega : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreTEquivalent X Y →
    IsKOmegaSpace X → IsKOmegaSpace Y

/-- Open Problem 4.2.18 (`k_ω` case; Arhangel'skii 1988a; Vol. 4, p. 654). If a Tychonoff space
`X` is `t`-equivalent to a compact Hausdorff space `K`, must `X` be a `k_ω`-space? -/
def TEquivToCompactIsKOmega : Prop :=
  ∀ (X K : Type) [TopologicalSpace X] [TopologicalSpace K],
    T35Space X → T35Space K → CompactSpace K → T2Space K →
    AreTEquivalent X K → IsKOmegaSpace X

/-- Open Problem 4.2.18 (`k`-space case; Arhangel'skii 1988a; Vol. 4, p. 654). If a Tychonoff
space `X` is `t`-equivalent to a compact Hausdorff space `K`, must `X` be a `k`-space? -/
def TEquivToCompactIsKSpace : Prop :=
  ∀ (X K : Type) [TopologicalSpace X] [TopologicalSpace K],
    T35Space X → T35Space K → CompactSpace K → T2Space K →
    AreTEquivalent X K → IsKSpace X

/-- Open Problem 4.2.18 (hemicompact case; Arhangel'skii 1988a; Vol. 4, p. 654). If a Tychonoff
space `X` is `t`-equivalent to a compact Hausdorff space `K`, must `X` be hemicompact? -/
def TEquivToCompactIsHemicompact : Prop :=
  ∀ (X K : Type) [TopologicalSpace X] [TopologicalSpace K],
    T35Space X → T35Space K → CompactSpace K → T2Space K →
    AreTEquivalent X K → IsHemicompact X

/-- Open Problem 4.2.19 (Arhangel'skii 1988a; Vol. 4, p. 654). If a Tychonoff space `X` is
`t`-equivalent to `ℝ`, must `X` be a `k_ω`-space? -/
def TEquivToRealIsKOmega : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → AreTEquivalent X ℝ → IsKOmegaSpace X

/-- Open Problem 4.2.20 (Arhangel'skii 1988a; Vol. 4, p. 654). If `X` is `t`-equivalent to a
`K_{σδ}`-space `Y`, must `X` be a `K_{σδ}`-space? -/
def TEquivPreservesKSigmaDelta : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreTEquivalent X Y →
    IsKSigmaDeltaSpace Y → IsKSigmaDeltaSpace X

/-- Open Problem 4.2.21 (Okunev 1995b; Vol. 4, p. 654). If `X` and `Y` are `t`-equivalent
Tychonoff spaces and `Z` is any compact Hausdorff space, must `X × Z` be `t`-equivalent to
`Y × Z`? -/
def TEquivPreservedByCompactProduct : Prop :=
  ∀ (X Y Z : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z],
    T35Space X → T35Space Y → T35Space Z → CompactSpace Z → T2Space Z →
    AreTEquivalent X Y → AreTEquivalent (X × Z) (Y × Z)

/-- Open Problem 4.2.22 (Arhangel'skii--Choban 1989; Vol. 4, p. 654). If `C_p(X)` is homeomorphic
to `C_p(Y)`, must `L_p(X)` be homeomorphic to `L_p(Y)`? -/
def CpHomeoImpliesLpHomeo : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreTEquivalent X Y →
    Nonempty (LpSpace X ≃ₜ LpSpace Y)

/-- Open Problem 4.2.23 (Arhangel'skii--Choban 1989; Vol. 4, p. 654). If `L_p(X)` is homeomorphic
to `L_p(Y)`, must `C_p(X)` be homeomorphic to `C_p(Y)`? -/
def LpHomeoImpliesCpHomeo : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y →
    Nonempty (LpSpace X ≃ₜ LpSpace Y) → AreTEquivalent X Y

/-! ### Section 4.3: Properties Preserved by `u`-Equivalence -/

/-- Open Problem 4.3.1 (Arhangel'skii 1992b; Vol. 4, p. 655). Is the `k_ω`-property (being a
hemicompact `k`-space) preserved by `u`-equivalence? -/
def UEquivPreservesKOmega : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreUEquivalent X Y →
    IsKOmegaSpace X → IsKOmegaSpace Y

/-- Open Problem 4.3.2 (Arhangel'skii 1988a; Vol. 4, p. 655). If a Tychonoff space `X` is
`u`-equivalent to `ℝ`, must `X` be a `k_ω`-space? -/
def UEquivToRealIsKOmega : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → AreUEquivalent X ℝ → IsKOmegaSpace X

/-- Open Problem 4.3.3 (Arhangel'skii 1992b; Vol. 4, p. 655). Is the class of `ℵ₀`-spaces
preserved by `u`-equivalence? -/
def UEquivPreservesAlephZeroSpace : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreUEquivalent X Y →
    IsAlephZeroSpace X → IsAlephZeroSpace Y

/-- Open Problem 4.3.4 (Arhangel'skii 1992b; Vol. 4, p. 655). Is the class of perfect spaces
(every closed subset is `G_δ`) preserved by `u`-equivalence? -/
def UEquivPreservesPerfectSpace : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreUEquivalent X Y →
    IsPerfectSpace X → IsPerfectSpace Y

/-- Open Problem 4.3.5 (Arhangel'skii 1992b; Vol. 4, p. 655). If `X` and `Y` are `at`-equivalent
Tychonoff spaces (a homeomorphism `ℝ^X ≃ₜ ℝ^Y` carries `C_p(X)` onto `C_p(Y)`), must `X` and `Y`
be `u`-equivalent? -/
def ATEquivImpliesUEquiv : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreATEquivalent X Y → AreUEquivalent X Y

/-- Open Problem 4.3.6 (Marciszewski--Pelant 1997; Vol. 4, p. 655). If `X` and `Y` are
`u`-equivalent metrizable spaces, must `X` be Čech-complete if and only if `Y` is
Čech-complete? -/
def UEquivMetrizablePreservesCechComplete : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → MetrizableSpace X → MetrizableSpace Y →
    AreUEquivalent X Y → (IsCechComplete X ↔ IsCechComplete Y)

/-! ### Section 4.4: Properties Preserved by `l`-Equivalence -/

/-- Open Problem 4.4.1 (Arhangel'skii 1988a; Vol. 4, p. 656). If `X` is countably compact and
`l`-equivalent to `Y`, must `Y` be countably compact? -/
def LEquivPreservesCountablyCompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → CountablyCompactSpace X →
    AreLEquivalent X Y → CountablyCompactSpace Y

/-- Open Problem 4.4.2 (Arhangel'skii 1998a; Vol. 4, p. 656). For every infinite cardinal `κ`,
is `κ`-pseudocompactness preserved by `l`-equivalence? -/
def LEquivPreservesKappaPseudocompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (κ : Cardinal.{0}),
    T35Space X → T35Space Y → ℵ₀ ≤ κ →
    AreLEquivalent X Y → IsKappaPseudocompact X κ → IsKappaPseudocompact Y κ

/-- Open Problem 4.4.3 (Arhangel'skii 1988a; Vol. 4, p. 656). If `X` is `k`-separable (contains
a dense `σ`-compact subspace) and `l`-equivalent to `Y`, must `Y` be `k`-separable? -/
def LEquivPreservesKSeparable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreLEquivalent X Y →
    IsKSeparable X → IsKSeparable Y

/-- Open Problem 4.4.4 (Arhangel'skii 1992b; Vol. 4, p. 656). Is the class of perfect spaces
(every closed subset is `G_δ`) preserved by `l`-equivalence? -/
def LEquivPreservesPerfectSpace : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreLEquivalent X Y →
    IsPerfectSpace X → IsPerfectSpace Y

/-- Open Problem 4.4.5 (Arhangel'skii 1992b; Vol. 4, p. 656). If `X` and `Y` are metrizable
spaces and each embeds into the other as a closed subspace, must `X` and `Y` be
`l`-equivalent? -/
def MetrizableMutualClosedEmbedImpliesLEquiv : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → MetrizableSpace X → MetrizableSpace Y →
    (∃ e : X → Y, IsClosedEmbedding e) → (∃ e : Y → X, IsClosedEmbedding e) →
    AreLEquivalent X Y

/-- Open Problem 4.4.6 (general case; Arhangel'skii 1991; Vol. 4, p. 656). If `X` and `Y` are
Tychonoff spaces and each admits an `l`-embedding into the other, must `X` and `Y` be
`l`-equivalent? -/
def MutualLEmbeddingImpliesLEquiv : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y →
    HasLEmbedding X Y → HasLEmbedding Y X → AreLEquivalent X Y

/-- Open Problem 4.4.6 (compact metrizable case; Arhangel'skii 1991; Vol. 4, p. 656). If `X` and
`Y` are compact metrizable spaces and each admits an `l`-embedding into the other, must `X` and
`Y` be `l`-equivalent? -/
def CompactMetrizableMutualLEmbeddingImpliesLEquiv : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y →
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    HasLEmbedding X Y → HasLEmbedding Y X → AreLEquivalent X Y

/-- Open Problem 4.4.7 (`l`-stability case; Arhangel'skii 1991; Vol. 4, p. 657). Is every
infinite compact metrizable space `l`-stable? -/
def InfiniteCompactMetrizableIsLStable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → CompactSpace X → MetrizableSpace X → IsLStable X

/-- Open Problem 4.4.7 (`S`-stability case; Arhangel'skii 1991; Vol. 4, p. 657). Is every
infinite compact metrizable space `S`-stable (`X × (ω + 1) ~_l X`)? -/
def InfiniteCompactMetrizableIsSStable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → CompactSpace X → MetrizableSpace X → IsSStable X

/-- Open Problem 4.4.8 (`l`-stability case; Arhangel'skii 1991; Vol. 4, p. 657). Is every
infinite metrizable space `l`-stable? -/
def InfiniteMetrizableIsLStable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → MetrizableSpace X → IsLStable X

/-- Open Problem 4.4.8 (`S`-stability case; Arhangel'skii 1991; Vol. 4, p. 657). Is every
infinite metrizable space `S`-stable (`X × (ω + 1) ~_l X`)? -/
def InfiniteMetrizableIsSStable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → MetrizableSpace X → IsSStable X

/-- Open Problem 4.4.9 (Arhangel'skii 1991; Vol. 4, p. 657). Is every infinite `l`-stable
Tychonoff space `S`-stable? -/
def InfiniteLStableIsSStable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → IsLStable X → IsSStable X

/-- Open Problem 4.4.10 (Arhangel'skii 1991; Vol. 4, p. 657). If `Y` is a nonempty Tychonoff
space with `Y ⊕ Y ~_l Y`, must `C_p(Y)` be linearly homeomorphic to `C_p(Y) × ℝ` (equivalently,
`Y ~_l Y ⊕ Unit`)? -/
def SumSelfLEquivImpliesPlusPointLEquiv : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    T35Space Y → Nonempty Y → AreLEquivalent (Y ⊕ Y) Y →
    AreLEquivalent Y (Y ⊕ Unit)

/-- Open Problem 4.4.11 (Arhangel'skii 1988a; Vol. 4, p. 657). If `X` is a `K_{σδ}`-space
`l`-equivalent to `Y`, must `Y` be a `K_{σδ}`-space? -/
def LEquivPreservesKSigmaDelta : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreLEquivalent X Y →
    IsKSigmaDeltaSpace X → IsKSigmaDeltaSpace Y

/-- Open Problem 4.4.12 (Arhangel'skii 1990a; Vol. 4, p. 657). Is every infinite compact
Hausdorff space `l`-equivalent to a compact Hausdorff space containing a nontrivial convergent
sequence? -/
def CompactLEquivToCompactWithConvergentSeq : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → CompactSpace X → T2Space X →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      T35Space Y ∧ CompactSpace Y ∧ T2Space Y ∧
      HasNontrivialConvergentSequence Y ∧ AreLEquivalent X Y

/-- Open Problem 4.4.14 (Baars--Gladdines 1996; Vol. 4, p. 657). If `X` and `Y` are normal
`l`-equivalent Tychonoff spaces, must their extents coincide (`ext(X) = ext(Y)`, floored at
`ℵ₀`)? -/
def NormalLEquivPreservesExtent : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → NormalSpace X → NormalSpace Y →
    AreLEquivalent X Y →
    max ℵ₀ (topExtent X) = max ℵ₀ (topExtent Y)

/-! ### Section 4.5: Generalizations of Functional Equivalences -/

/-- Open Problem 4.5.1 (Arhangel'skii 1992b; Vol. 4, p. 658). If `X` is compact Hausdorff and
there exist linear condensations `C_p(X) → C_p(Y)` and `C_p(Y) → C_p(X)`, must `Y` be
compact? -/
def LinearBiCondensationCpPreservesCompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → CompactSpace X → T2Space X →
    LinearCondensesOntoCp X Y → LinearCondensesOntoCp Y X →
    CompactSpace Y

/-- Open Problem 4.5.2 (Arhangel'skii 1992b; Vol. 4, p. 658). If `X` is Lindelöf and there exist
linear condensations `C_p(X) → C_p(Y)` and `C_p(Y) → C_p(X)`, must `Y` be Lindelöf? -/
def LinearBiCondensationCpPreservesLindelof : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → LindelofSpace X →
    LinearCondensesOntoCp X Y → LinearCondensesOntoCp Y X →
    LindelofSpace Y

/-- Open Problem 4.5.3 (Arhangel'skii 1992b; Vol. 4, p. 658). If `X` is `σ`-compact and there
exist condensations `C_p(X) → C_p(Y)` and `C_p(Y) → C_p(X)`, must `Y` be `σ`-compact? -/
def BiCondensationCpPreservesSigmaCompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → SigmaCompactSpace X →
    CondensesOnto (CpSpace X) (CpSpace Y) → CondensesOnto (CpSpace Y) (CpSpace X) →
    SigmaCompactSpace Y

/-- Open Problem 4.5.4 (Arhangel'skii 1992b; Vol. 4, p. 658). If `X` is a Lindelöf `Σ`-space
and there exist condensations `C_p(X) → C_p(Y)` and `C_p(Y) → C_p(X)`, must `Y` be a Lindelöf
`Σ`-space? -/
def BiCondensationCpPreservesLindelofSigma : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → IsLindelofSigmaSpace X →
    CondensesOnto (CpSpace X) (CpSpace Y) → CondensesOnto (CpSpace Y) (CpSpace X) →
    IsLindelofSigmaSpace Y

/-- Open Problem 4.5.5 (Arhangel'skii 1992b; Vol. 4, p. 658). If `X` is analytic and there exist
linear condensations `C_p(X) → C_p(Y)` and `C_p(Y) → C_p(X)`, must `Y` be analytic? -/
def LinearBiCondensationCpPreservesAnalytic : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → IsAnalyticSpace X →
    LinearCondensesOntoCp X Y → LinearCondensesOntoCp Y X →
    IsAnalyticSpace Y

/-- Open Problem 4.5.6 (Arhangel'skii 1992b; Vol. 4, p. 658). If `X` is Lindelöf and `C_p(Y)`
linearly embeds in `C_p(X)`, must `Y` be Lindelöf? -/
def LinearEmbedCpPreservesLindelof : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → LindelofSpace X →
    LinearlyEmbedsCp Y X → LindelofSpace Y

/-- Open Problem 4.5.7 (Arhangel'skii 1992b; Vol. 4, p. 659). If `X` is Lindelöf and each of
`C_p(X)` and `C_p(Y)` linearly embeds in the other, must `Y` be Lindelöf? -/
def MutualLinearEmbedCpPreservesLindelof : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → LindelofSpace X →
    LinearlyEmbedsCp X Y → LinearlyEmbedsCp Y X → LindelofSpace Y

/-- Open Problem 4.5.8 (Arhangel'skii 1988a, 1989a; Vol. 4, p. 659). If `C_p(C_p(X))` is
homeomorphic to `C_p(C_p(Y))` and `Y` is `σ`-compact, must `X` be `σ`-compact? -/
def CpCpHomeoPreservesSigmaCompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → SigmaCompactSpace Y →
    Nonempty (CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) →
    SigmaCompactSpace X

/-- Open Problem 4.5.9 (Arhangel'skii 1988a; Vol. 4, p. 659). If `C_p(C_p(X))` is homeomorphic
to `C_p(C_p(Y))` and `Y` is a Lindelöf `Σ`-space, must `X` be a Lindelöf `Σ`-space? -/
def CpCpHomeoPreservesLindelofSigma : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → IsLindelofSigmaSpace Y →
    Nonempty (CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) →
    IsLindelofSigmaSpace X

/-- Open Problem 4.5.10 (Arhangel'skii 1989a; Vol. 4, p. 659). If `C_p(C_p(X))` is homeomorphic
to `C_p(C_p(Y))` and `Y` is discrete, must `X` be discrete? -/
def CpCpHomeoPreservesDiscrete : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → DiscreteTopology Y →
    Nonempty (CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) →
    DiscreteTopology X

/-- Open Problem 4.5.11 (countable case; Arhangel'skii 1988a; Vol. 4, p. 659). If `C_p(C_p(X))`
is homeomorphic to `C_p(C_p(Y))` and `Y` is countable, must `X` be countable? -/
def CpCpHomeoPreservesCountable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → Countable Y →
    Nonempty (CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) →
    Countable X

/-- Open Problem 4.5.11 (general infinite cardinal case; Arhangel'skii 1988a; Vol. 4, p. 659).
If `C_p(C_p(X))` is homeomorphic to `C_p(C_p(Y))` and `Y` has infinite cardinality `κ`, must `X`
have cardinality `κ`? -/
def CpCpHomeoPreservesCardinality : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (κ : Cardinal.{0}),
    T35Space X → T35Space Y → ℵ₀ ≤ κ →
    Nonempty (CpSpace (CpSpace X) ≃ₜ CpSpace (CpSpace Y)) →
    #Y = κ → #X = κ

/-- Open Problem 4.5.12 (Arhangel'skii 1988a; Vol. 4, p. 659). If `X` is finite and
`C_p(C_p(C_p(X)))` is homeomorphic to `C_p(C_p(C_p(Y)))`, must `Y` be finite? -/
def CpCpCpHomeoPreservesFinite : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → Finite X →
    Nonempty (CpSpace (CpSpace (CpSpace X)) ≃ₜ CpSpace (CpSpace (CpSpace Y))) →
    Finite Y

/-- Open Problem 4.5.13 (Arhangel'skii 1992b; Vol. 4, p. 659). If `X` is a dyadic compact
Hausdorff space such that `C_p(X)` embeds in `C_p(Y)` for some Eberlein compact `Y`, must `X` be
metrizable? -/
def DyadicCpEmbedsInEberleinCpMetrizable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → CompactSpace X → T2Space X → DyadicSpace X →
    T35Space Y → EberleinCompactSpace Y →
    (∃ e : CpSpace X → CpSpace Y, IsEmbedding e) →
    MetrizableSpace X

/-- Open Problem 4.5.14 (Arhangel'skii 1992b; Vol. 4, p. 659). If `X` is a compact Hausdorff
space such that `C_p(X)` embeds in `C_p(Y)` for some Eberlein compact `Y`, must `X` be Eberlein
compact? -/
def CompactCpEmbedsInEberleinCpIsEberlein : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → CompactSpace X → T2Space X →
    T35Space Y → EberleinCompactSpace Y →
    (∃ e : CpSpace X → CpSpace Y, IsEmbedding e) →
    EberleinCompactSpace X

/-- Open Problem 4.5.15 (Arhangel'skii 1992b; Vol. 4, p. 660). If `X` is a compact Hausdorff
space such that `C_p(X)` embeds in `C_p(Y)` for some Corson compact `Y`, must `X` be Corson
compact? -/
def CompactCpEmbedsInCorsonCpIsCorson : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → CompactSpace X → T2Space X →
    T35Space Y → CorsonCompactSpace Y →
    (∃ e : CpSpace X → CpSpace Y, IsEmbedding e) →
    CorsonCompactSpace X

/-- Open Problem 4.5.16 (Arhangel'skii 1988a; Vol. 4, p. 660). If `X` and `Y` are compact
Hausdorff spaces with `C_{p,n}(X) ≃ₜ C_{p,n}(Y)` for some `n ≥ 1`, must `C_p(X)` be `K`-analytic
if and only if `C_p(Y)` is `K`-analytic? -/
def IteratedCpHomeoCompactPreservesCpKAnalytic : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    (F G : ℕ → Type) [∀ k, TopologicalSpace (F k)] [∀ k, TopologicalSpace (G k)] (n : ℕ),
    T35Space X → T35Space Y → CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    IsCpIterChain X F → IsCpIterChain Y G →
    Nonempty (F (n + 1) ≃ₜ G (n + 1)) →
    (IsKAnalyticSpace (CpSpace X) ↔ IsKAnalyticSpace (CpSpace Y))

/-- Open Problem 4.5.17 (Arhangel'skii 1992b; Vol. 4, p. 660). If `X` and `Y` are `at`-equivalent
Tychonoff spaces and `X` is an `ℵ₀`-space, must `Y` be an `ℵ₀`-space? -/
def ATEquivPreservesAlephZeroSpace : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreATEquivalent X Y →
    IsAlephZeroSpace X → IsAlephZeroSpace Y

/-! ### Section 4.7: Raznoie (Unclassified Questions) -/

/-- Open Problem 4.7.1 (Arhangel'skii 1998b; Vol. 4, p. 663). For every perfectly normal compact
Hausdorff space `X`, must `C_p(X)` be meta-Lindelöf in ZFC? -/
def PerfectlyNormalCompactCpMetaLindelofZfc : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X → PerfectlyNormalSpace X →
    IsMetaLindelof (CpSpace X)

/-- Open Problem 4.7.2 (Arhangel'skii 1997; Vol. 4, p. 663). For every compact Hausdorff space
`X`, must `C_p(X)` be submeta-Lindelöf? -/
def CompactCpSubmetaLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X → IsSubmetaLindelof (CpSpace X)

/-- Open Problem 4.7.3 (Tkachuk 2005d; Vol. 4, p. 663). For every scattered compact Hausdorff
space `X`, must `C_p(X)` have a point-countable `π`-base? -/
def ScatteredCompactCpPointCountablePiBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X → ScatteredSpace X →
    HasPointCountablePiBase (CpSpace X)

/-- Open Problem 4.7.4 (V. V. Tkachuk; Vol. 4, p. 663). Is `C_p(βω)` homeomorphic to
`C_p(βω) × ℝ^ω`? -/
def CpBetaNatHomeoProdRealOmega : Prop :=
  Nonempty (CpSpace (StoneCech ℕ) ≃ₜ (CpSpace (StoneCech ℕ) × (ℕ → ℝ)))

/-- Open Problem 4.7.5 (V. V. Tkachuk; Vol. 4, p. 663). If `C_p(X)` has a uniformly dense
monotonically `ω`-monolithic subspace, must `C_p(X)` be monotonically `ω`-monolithic? -/
def UniformlyDenseMonotonicallyOmegaMonolithicCp : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (S : Set (CpSpace X)),
    T35Space X → IsUniformlyDenseInCp S → IsMonotonicallyOmegaMonolithic ↥S →
    IsMonotonicallyOmegaMonolithic (CpSpace X)

/-- Open Problem 4.7.6 (Tkachuk 2013b; Vol. 4, p. 663). Must every monotonically monolithic
compact Hausdorff space `X` have a dense metrizable subspace? -/
def MonotonicallyMonolithicCompactDenseMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X → IsMonotonicallyMonolithic X →
    ∃ D : Set X, Dense D ∧ MetrizableSpace ↥D

/-- Open Problem 4.7.7 (Tkachuk 2013b; Vol. 4, p. 663). Must every monotonically monolithic
compact Hausdorff space `X` with the countable chain condition (`c(X) ≤ ω`) be metrizable? -/
def MonotonicallyMonolithicCompactCccMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X → IsMonotonicallyMonolithic X →
    topCellularity X ≤ ℵ₀ → MetrizableSpace X

/-- Open Problem 4.7.8 (Arhangel'skii 1998b; Vol. 4, p. 664). For every compact Hausdorff space
`X`, can `C_p(X)` be embedded in `C_p(Y)` for some Tychonoff space `Y` with `C_p(Y)`
Lindelöf? -/
def CompactCpEmbedsInLindelofCp : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CompactSpace X → T2Space X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : CpSpace X → CpSpace Y),
      T35Space Y ∧ LindelofSpace (CpSpace Y) ∧ IsEmbedding e

/-- Open Problem 4.7.9 (Arhangel'skii 1998b; Vol. 4, p. 664). If `X` is a compact Hausdorff
space such that `C_p(X)` embeds in a Lindelöf `C_p(Y)`, must `X` have countable tightness? -/
def CompactCpInLindelofCpCountablyTight : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → CompactSpace X → T2Space X →
    T35Space Y → LindelofSpace (CpSpace Y) →
    (∃ e : CpSpace X → CpSpace Y, IsEmbedding e) →
    CountablyTightSpace X

/-- Open Problem 4.7.10 (Tkachuk 2015a; Vol. 4, p. 664). If `closure D` has countable
pseudocharacter for every discrete subspace `D ⊆ C_p(X)`, must `X` be separable (equivalently,
`ψ(C_p(X)) ≤ ω`)? -/
def DiscretelyCountablePseudocharacterCpImpliesSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ D : Set (CpSpace X), IsDiscrete D → topPseudocharacter ↥(closure D) ≤ ℵ₀) →
    SeparableSpace X

/-- Open Problem 4.7.11 (Tkachuk 2015a; Vol. 4, p. 664). If `closure D` is Lindelöf for every
discrete subspace `D ⊆ C_p(X) × C_p(X)`, must `C_p(X)` be Lindelöf? -/
def DiscretelyLindelofCpSquareImpliesCpLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ D : Set (CpSpace X × CpSpace X), IsDiscrete D → LindelofSpace ↥(closure D)) →
    LindelofSpace (CpSpace X)

/-- Open Problem 4.7.12 (Tkachuk 2015a; Vol. 4, p. 664). If `closure D` is Fréchet--Urysohn for
every discrete subspace `D ⊆ C_p(X)`, must `C_p(X)` be Fréchet--Urysohn? -/
def DiscretelyFrechetCpImpliesCpFrechet : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ D : Set (CpSpace X), IsDiscrete D → FrechetUrysohnSpace ↥(closure D)) →
    FrechetUrysohnSpace (CpSpace X)

/-- Open Problem 4.7.13 (Tkachuk 2015a; Vol. 4, p. 664). If `closure D` is realcompact for every
discrete subspace `D ⊆ C_p(X)`, must `C_p(X)` be realcompact? -/
def DiscretelyRealcompactCpImpliesCpRealcompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ D : Set (CpSpace X), IsDiscrete D → IsRealcompactSpace ↥(closure D)) →
    IsRealcompactSpace (CpSpace X)

end TopologyByExample.OpenProblems.TkachukCpVol4

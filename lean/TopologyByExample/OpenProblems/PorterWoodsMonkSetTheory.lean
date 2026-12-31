/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
public import Mathlib.Probability.Distributions.Gaussian.Real
public import TopologyByExample.Forcing.Forces.Basic
public import TopologyByExample.Forcing.Names.Check
public import TopologyByExample.Forcing.Sentences.Blocks
public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Theorems.IdealForcing.Basic

/-!
# Open Problems from Porter–Woods, Monk, Todorčević, Kunen, Halbeisen, Miller, Blass, and Zapletal

This module formalizes 126 questions and variants associated with ten major reference works in
general topology, Boolean algebras, descriptive set theory, combinatorial set theory, cardinal
characteristics of the continuum, and idealized forcing:

* **Porter–Woods (1988)** *Extensions and Absolutes of Hausdorff Spaces*: compactification
  lattices, remote points for separable, first-countable, realcompact, and Lindelöf spaces,
  variants about weak P-points in Stone–Čech remainders, cardinality bounds for H-closed spaces,
  and projectivity of quasi-F-spaces.
* **Monk (1989)** *Handbook of Boolean Algebras, Vol. 1*: Dobbertin's semigroup embedding
  conjecture for countable Boolean algebras / compact zero-dimensional metrizable spaces,
  Fremlin's lifting problems for incomplete probability spaces and Borel/Baire measure algebras,
  and weakly `(ω, ∞)`-distributive complete Boolean algebras with the `σ`-bounded chain condition.
* **Todorčević (1989)** *Partition Problems in Topology*: compact L-space consequences, statement
  `(W)`, Knaster's property `(K)` vs. cardinal arithmetic and productive ccc, Ramsey Forcing Axiom,
  consistency of `(S)` and `OCA` with large continuum, and coherent-sequence ultrafilters on `ω₁`.
* **Todorčević (1997)** *Topics in Topology*: embeddings of `σ`-compact topological groups into
  compactly generated groups, exponentially complete compact metric spaces and Vietoris
  hyperspaces, and cellularity/spread problems for Rosenthal compacta.
* **Todorčević (2007)** *Walks on Ordinals and Their Characteristics*: special walk trees,
  unconditional basic subsequences in Banach spaces, homogeneous polynomials on `ℓ₁(𝔠)`, tightness
  of the square of the `ℵ₂`-sequential fan, `GCH` with special `ω₂`-Aronszajn trees, weak
  compactness characterizations, bipartite/multipartite monochromatic thresholds `Θ_n` and `Σ_n`,
  and `CH` characterizations via colorings of `[ω₂]²`.
* **Kunen (2011)** *Set Theory*: `ω₂`-Suslin Hypothesis with `GCH`, Shelah's power-of-`ℵ_ω` bound,
  Baumgartner's Axiom with large continuum, and `ω₁`-random-like Boolean algebras.
* **Halbeisen (2025)** *Combinatorial Set Theory*: generalized cardinal characteristics `𝔱(κ)`,
  `𝔭(κ)`, `𝔡(κ)`, `𝔯(κ)`, completely doughnut null sets `v₀`, strongly MAD families and Ramsey
  coideals, partition distributivity `𝔥_part`, exact counts of P-points and Ramsey ultrafilters
  with `𝔠 ≥ ℵ₃`, `K`-Lusin sets, projective Ramsey properties, and partition reaping numbers.
* **Miller (1995)** *Descriptive Set Theory and Forcing*: stabilization of abstract Borel rings,
  spectra of Borel orders of separable metrizable spaces, hereditary Borel order, random/Sierpiński
  models, and Mauldin–Miller universal sets for non-Borel `Π¹₁` and true `Σ⁰_α` classes.
* **Blass (2003)** *Combinatorial Cardinal Characteristics of the Continuum*: `𝔲 < 𝔞`, Near
  Coherence of Filters vs. `𝔲 < 𝔤` and Filter Dichotomy, P-points and Q-points under large `𝔟` or
  `𝔠 ≥ ℵ₃`, real-valued reaping `𝔯_ℝ`, Hindman and Galvin–Prikry partition cardinals, countable
  cofinality of `𝔯`, `𝔲`, and `𝔦`, and evasion/prediction invariants.
* **Zapletal (2008)** *Forcing Idealized*: `AD` vs. `AD⁺`, products and unions of proper idealized
  forcings, projective complexity of properness, decreasing intersections, 2-dimensional Hausdorff
  measure forcing, Borel vs. universally Baire orthogonality, polar ideals, product Solovay ideal,
  ccc closed-set reflection, `AD` Borel-class dichotomies, porosity ideals, Newtonian capacity
  Ramseyness and inner regularity, pavement submeasures, Gauss null forcing, ill-founded
  iterations, and the CPA game.

Every entry is stated as a pure Lean 4 `Prop` definition with explicit standing hypotheses.
Solved problems (such as `𝔭 = 𝔱`, Talagrand's Maharam counterexample, Moore's ZFC L-space,
Shelah's `cf(cov(𝒩)) = ω`, and Cichoń's Maximum) and problems already catalogued elsewhere in
`TopologyByExample.OpenProblems` are excluded.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

universe u v

/-! ### Helper Abbreviations -/

/-- A nontrivial complete lattice that is distributive and complemented (a complete Boolean
algebra, with `⊥ ≠ ⊤`). -/
abbrev IsCompleteBoolAlg (B : Type u) [CompleteLattice B] : Prop :=
  (⊥ : B) ≠ ⊤ ∧
  (∀ a b c : B, a ⊓ (b ⊔ c) = (a ⊓ b) ⊔ (a ⊓ c)) ∧
  (∀ a : B, ∃ b : B, a ⊓ b = ⊥ ∧ a ⊔ b = ⊤)

/-- The Borel sets of a topological space `X`, defined using all σ-algebras
containing the open subsets. -/
abbrev IsBorelSet {X : Type u} [TopologicalSpace X] (B : Set X) : Prop :=
  IdealForcing.IsBorelSet B

/-- A subset of `ℝ` is Lebesgue null if it can be covered by open intervals of arbitrarily small
total length. -/
abbrev IsLebesgueNullReal (N : Set ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ a b : ℕ → ℝ, (∀ n, a n ≤ b n) ∧ N ⊆ ⋃ n, Ioo (a n) (b n) ∧
    ∀ k : ℕ, (Finset.range k).sum (fun n => b n - a n) < ε

/-- The covering number `cov(𝒩)` of the Lebesgue null ideal on `ℝ`. -/
noncomputable abbrev covNull : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
    (∀ N ∈ ℱ, IsLebesgueNullReal N) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}

/-- The uniformity number `non(𝒩)` of the Lebesgue null ideal on `ℝ`. -/
noncomputable abbrev nonNull : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ A : Set ℝ, ¬ IsLebesgueNullReal A ∧ #A = κ}

/-- A proper σ-ideal contains the empty set, omits the whole space, and is closed
under taking subsets and countable unions. Containing every singleton is a
separate hypothesis. -/
abbrev IsSigmaIdealOn {X : Type u} (I : Set (Set X)) : Prop :=
  IdealForcing.IsSigmaIdealOn I

/-- A Borel-generated σ-ideal on a topological space `X`. -/
abbrev IsBorelSigmaIdeal {X : Type u} [TopologicalSpace X] (I : Set (Set X)) : Prop :=
  IdealForcing.IsBorelSigmaIdeal I

/-- An analytic (`Σ¹₁`) subset of a topological space `X`: empty or a continuous image of Baire
space `ℕ → ℕ`. -/
abbrev IsAnalyticSet {X : Type} [TopologicalSpace X] (A : Set X) : Prop :=
  A = ∅ ∨ ∃ f : (ℕ → ℕ) → X, Continuous f ∧ range f = A

/-- A coanalytic (`Π¹₁`) subset of a topological space `X`: the complement of an analytic set. -/
abbrev IsCoanalyticSet {X : Type} [TopologicalSpace X] (A : Set X) : Prop :=
  IsAnalyticSet Aᶜ

/-- A projective subset of a topological space `X`: belongs to the smallest hierarchy over
topological spaces containing all Borel sets and closed under complements and continuous
projections from `X × (ℕ → ℕ)`. -/
abbrev IsProjectiveSet {X : Type} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ n : ℕ, ∀ ℋ : ℕ → ∀ (Y : Type) [TopologicalSpace Y], Set (Set Y),
    (∀ (Y : Type) [TopologicalSpace Y] (B : Set Y), IsBorelSet B → B ∈ ℋ 0 Y) →
    (∀ k (Y : Type) [TopologicalSpace Y] (S : Set Y), S ∈ ℋ k Y → Sᶜ ∈ ℋ (k + 1) Y) →
    (∀ k (Y : Type) [TopologicalSpace Y] (S : Set (Y × (ℕ → ℕ))),
      S ∈ ℋ k (Y × (ℕ → ℕ)) → (Prod.fst '' S) ∈ ℋ (k + 1) Y) →
    A ∈ ℋ n X

/-- A universally Baire subset `A ⊆ X`: for every compact Hausdorff space `K` and continuous map
`f : K → X`, the preimage `f ⁻¹' A` has the property of Baire in `K`. -/
abbrev IsUniversallyBaire {X : Type} [TopologicalSpace X] (A : Set X) : Prop :=
  ∀ (K : Type) [TopologicalSpace K], CompactSpace K → T2Space K →
    ∀ f : K → X, Continuous f → ∃ U : Set K, IsOpen U ∧ IsMeagre (symmDiff (f ⁻¹' A) U)

/-- A Polish topological space: second-countable and admitting a compatible complete metric. -/
abbrev IsPolishSpace (X : Type) [TopologicalSpace X] : Prop :=
  SecondCountableTopology X ∧
  ∃ d : X → X → ℝ,
    (∀ x y, 0 ≤ d x y) ∧ (∀ x y, d x y = 0 ↔ x = y) ∧
    (∀ x y, d x y = d y x) ∧ (∀ x y z, d x z ≤ d x y + d y z) ∧
    (∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ r : ℝ, 0 < r ∧ ∀ y, d x y < r → y ∈ U) ∧
    (∀ u : ℕ → X, (∀ ε : ℝ, 0 < ε → ∃ N, ∀ m ≥ N, ∀ n ≥ N, d (u m) (u n) < ε) →
      ∃ x : X, ∀ ε : ℝ, 0 < ε → ∃ N, ∀ n ≥ N, d (u n) x < ε)

/-- Knaster's property `K₂` for a forcing preorder `P`: every uncountable subset contains an
uncountable pairwise compatible subset. -/
abbrev HasPropertyK (P : Type) [Preorder P] : Prop :=
  ∀ A : Set P, ¬ A.Countable →
    ∃ B ⊆ A, ¬ B.Countable ∧ ∀ p ∈ B, ∀ q ∈ B, SetTheory.Compatible p q

/-- A subset `Y ⊆ X` is weakly separated if each point `y ∈ Y` has an open neighborhood `U y` such
that for distinct `y, z ∈ Y`, either `y ∉ U z` or `z ∉ U y`. -/
abbrev IsWeaklySeparated {X : Type} [TopologicalSpace X] (Y : Set X) : Prop :=
  ∃ U : Y → Set X, (∀ y : Y, IsOpen (U y) ∧ y.val ∈ U y) ∧
    ∀ y z : Y, y ≠ z → y.val ∉ U z ∨ z.val ∉ U y

/-- A topological group `G` is compactly generated if some compact subset generates `G` as a
group. -/
abbrev IsCompactlyGeneratedGroup (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∃ K : Set G, IsCompact K ∧
    ∀ H : Set G, (1 : G) ∈ H → (∀ a ∈ H, ∀ b ∈ H, a * b ∈ H) →
      (∀ a ∈ H, a⁻¹ ∈ H) → K ⊆ H → H = univ

/-- The groupwise density number `𝔤`: least cardinality of a family of groupwise dense subsets of
`[ℕ]^ω` with empty intersection. -/
noncomputable abbrev groupwiseDensityNumber : Cardinal.{0} :=
  let isGroupwiseDense (𝒢 : Set (Set ℕ)) : Prop :=
    (∀ A ∈ 𝒢, A.Infinite) ∧
    (∀ A ∈ 𝒢, ∀ B : Set ℕ, B.Infinite → (B \ A).Finite → B ∈ 𝒢) ∧
    (∀ f : ℕ → ℕ, StrictMono f →
      ∃ J : Set ℕ, J.Infinite ∧ (⋃ n ∈ J, Ico (f n) (f (n + 1))) ∈ 𝒢)
  sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set (Set ℕ)),
    (∀ 𝒢 ∈ ℱ, isGroupwiseDense 𝒢) ∧ ⋂₀ ℱ = ∅ ∧ #ℱ = κ}

/-- The conditions of the idealized forcing are the positive Borel sets.
A condition is represented by a particular subset of the space, so two
different representatives can be equivalent under the preorder. -/
abbrev IdealPoset (X : Type) [TopologicalSpace X] (I : Set (Set X)) : Type :=
  IdealForcing.IdealPoset X I

/-- The smaller condition is the stronger one. It suffices to have inclusion
modulo the ideal. For Borel sets, incompatibility then means exactly that
the intersection belongs to the ideal. A positive intersection would itself
be a common extension. -/
abbrev IdealLe {X : Type} [TopologicalSpace X] {I : Set (Set X)}
    (B₁ B₂ : IdealPoset X I) : Prop :=
  IdealForcing.IdealLe B₁ B₂

/-- Properness expressed by a finitary closure operation on conditions and
sets of conditions. For each collection of dense open families, choose
an operation such that every countable set closed under it admits master
conditions below its own conditions. Given such a master condition, each
dense family in the collection belonging to the countable set has its
members from that set predense below the master condition. -/
abbrev IsProperIdealForcing (X : Type) [TopologicalSpace X] (I : Set (Set X)) : Prop :=
  IdealForcing.IsProperIdealForcing X I

/-- The bounding test for idealized forcing. For each map into Baire space
with Borel coordinate tests, every positive Borel set has a positive Borel
subset on which the map is bounded pointwise by one function. Pointwise
bounds and eventual bounds give the same test, since after finding an eventual
bound we can restrict to one of countably many finite initial segments. -/
abbrev IsBoundingIdealForcing (X : Type) [TopologicalSpace X] (I : Set (Set X)) : Prop :=
  IdealForcing.IsBoundingIdealForcing X I

/-- Preservation of outer Lebesgue measure by `P_I` (Zapletal §3.6): for every `I`-positive Borel
set `B` and every Borel family of Lebesgue null subsets of `[0, 1]` indexed by `x ∈ B`, there
exists `y ∈ [0, 1]` such that `{x ∈ B : y ∉ N_x}` is `I`-positive. -/
abbrev PreservesLebesgueMeasureIdeal (X : Type) [TopologicalSpace X] (I : Set (Set X)) : Prop :=
  ∀ (B : Set X), IsBorelSet B → B ∉ I →
    ∀ H : Set (X × ℝ), IsBorelSet H →
      (∀ x ∈ B, IsLebesgueNullReal {y : ℝ | (x, y) ∈ H}) →
      ∃ y ∈ Icc (0 : ℝ) 1, {x : X | x ∈ B ∧ (x, y) ∉ H} ∉ I

/-- The continuum hypothesis `CH` (`𝔠 = ℵ₁`). -/
abbrev CHProp : Prop :=
  𝔠 = (Cardinal.aleph 1 : Cardinal.{0})

/-- The generalized continuum hypothesis `GCH` (`∀ κ ≥ ℵ₀, 2^κ = κ⁺`). -/
abbrev GCHProp : Prop :=
  ∀ κ : Cardinal.{0}, ℵ₀ ≤ κ → (2 : Cardinal.{0}) ^ κ = Order.succ κ

/-- Near Coherence of Filters (`NCF`): any two free ultrafilters on `ℕ` have a common
finite-to-one image. -/
abbrev NCFProp : Prop :=
  ∀ U V : Ultrafilter ℕ, SetTheory.IsFreeUltrafilter U → SetTheory.IsFreeUltrafilter V →
    ∃ f : ℕ → ℕ, (∀ n, (f ⁻¹' {n}).Finite) ∧
      ∀ A : Set ℕ, (f ⁻¹' A ∈ U ↔ f ⁻¹' A ∈ V)

/-- The Filter Dichotomy: every non-meagre filter on `ℕ` has a finite-to-one image that is an
ultrafilter. -/
abbrev FilterDichotomyProp : Prop :=
  ∀ ℱ : Filter ℕ, ℱ ≠ ⊥ → (∀ A : Set ℕ, A.Finite → Aᶜ ∈ ℱ) →
    (¬ IsMeagre {s : ℕ → Bool | {n | s n = true} ∈ ℱ}) →
    ∃ f : ℕ → ℕ, (∀ n, (f ⁻¹' {n}).Finite) ∧
      ∀ A : Set ℕ, f ⁻¹' A ∈ ℱ ∨ f ⁻¹' Aᶜ ∈ ℱ

/-- Open Coloring Axiom `OCA[T]` (Todorčević): for every separable metrizable space `X` and open
symmetric partition `[X]² = K₀ ∪ K₁`, either `X` is a countable union of `K₁`-homogeneous sets or
`X` contains an uncountable `K₀`-homogeneous subset. -/
abbrev OCATodorcevicProp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], SecondCountableTopology X → MetrizableSpace X →
    ∀ K : Set (X × X), IsOpen K → (∀ x y, (x, y) ∈ K → (y, x) ∈ K) →
      (∃ C : ℕ → Set X, (⋃ n, C n) = univ ∧
        ∀ n, ∀ x ∈ C n, ∀ y ∈ C n, x ≠ y → (x, y) ∉ K) ∨
      (∃ H : Set X, ¬ H.Countable ∧ ∀ x ∈ H, ∀ y ∈ H, x ≠ y → (x, y) ∈ K)

/-- Finite Borel hierarchy step on a space `X`: level `0` is open sets, and level `n + 1` consists
of countable unions of complements of sets from level `n`. -/
abbrev BorelLevelNat {X : Type} [TopologicalSpace X] : ℕ → Set (Set X)
  | 0 => {U : Set X | IsOpen U}
  | n + 1 => {A : Set X | ∃ f : ℕ → Set X, (∀ k, (f k)ᶜ ∈ BorelLevelNat n) ∧ A = ⋃ k, f k}

/-- Exact finite Borel order `n ≥ 1` of a topological space `X` (Miller's `ord(X)`, the least
`n` with every Borel set in `Σ⁰_n`): since `BorelLevelNat k` is `Σ⁰_(k+1)`, every Borel set
belongs to `BorelLevelNat (n - 1)`, and for `m < n - 1` some Borel set omits
`BorelLevelNat m`. -/
abbrev HasExactFiniteBorelOrder (X : Type) [TopologicalSpace X] (n : ℕ) : Prop :=
  1 ≤ n ∧ (∀ B : Set X, IsBorelSet B → B ∈ BorelLevelNat (n - 1)) ∧
  (∀ m < n - 1, ∃ B : Set X, IsBorelSet B ∧ B ∉ BorelLevelNat m)

/-! ### 1. Porter–Woods (1988): Extensions and Absolutes of Hausdorff Spaces -/

/-- Compactification lattice implies compact non-locally-compact residue (Porter–Woods)
[porter-woods-1988-extensions-absolutes, Ch. 4 Notes, p. 767; Type A (ZFC)].
If `X` is a Tychonoff space whose poset `K(X)` of Hausdorff compactifications is a lattice
(every pair of compactifications has a greatest lower bound), must the non-locally-compact
residue `R(X) = {x ∈ X : x has no compact neighborhood}` be compact? -/
def LatticeCompactificationsImpliesCompactNonLocallyCompactResidue : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∀ (Y₁ Y₂ : Type) [TopologicalSpace Y₁] [TopologicalSpace Y₂]
        (e₁ : X → Y₁) (e₂ : X → Y₂),
      CompactSpace Y₁ → T2Space Y₁ → IsEmbedding e₁ → DenseRange e₁ →
      CompactSpace Y₂ → T2Space Y₂ → IsEmbedding e₂ → DenseRange e₂ →
      ∃ (Z : Type) (_ : TopologicalSpace Z) (e : X → Z) (q₁ : Y₁ → Z) (q₂ : Y₂ → Z),
        CompactSpace Z ∧ T2Space Z ∧ IsEmbedding e ∧ DenseRange e ∧
        Continuous q₁ ∧ Continuous q₂ ∧ q₁ ∘ e₁ = e ∧ q₂ ∘ e₂ = e ∧
        ∀ (W : Type) [TopologicalSpace W] (eW : X → W) (r₁ : Y₁ → W) (r₂ : Y₂ → W),
          CompactSpace W → T2Space W → IsEmbedding eW → DenseRange eW →
          Continuous r₁ → Continuous r₂ → r₁ ∘ e₁ = eW → r₂ ∘ e₂ = eW →
          ∃ h : Z → W, Continuous h ∧ h ∘ e = eW) →
    IsCompact {x : X | ¬ ∃ K : Set X, IsCompact K ∧ K ∈ 𝓝 x}

/-- Lattice of all compactifications implies lattice of zero-dimensional compactifications
[porter-woods-1988-extensions-absolutes, Ch. 4 Notes, p. 767; Type A (ZFC)].
For a zero-dimensional Tychonoff space `X`, if `K(X)` is a lattice, must the subposet `K₀(X)`
of zero-dimensional Hausdorff compactifications of `X` also be a lattice? -/
def ZeroDimLatticeCompactificationsImpliesLatticeZeroDimCompactifications : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → ZeroDimensionalSpace X →
    (∀ (Y₁ Y₂ : Type) [TopologicalSpace Y₁] [TopologicalSpace Y₂]
        (e₁ : X → Y₁) (e₂ : X → Y₂),
      CompactSpace Y₁ → T2Space Y₁ → IsEmbedding e₁ → DenseRange e₁ →
      CompactSpace Y₂ → T2Space Y₂ → IsEmbedding e₂ → DenseRange e₂ →
      ∃ (Z : Type) (_ : TopologicalSpace Z) (e : X → Z) (q₁ : Y₁ → Z) (q₂ : Y₂ → Z),
        CompactSpace Z ∧ T2Space Z ∧ IsEmbedding e ∧ DenseRange e ∧
        Continuous q₁ ∧ Continuous q₂ ∧ q₁ ∘ e₁ = e ∧ q₂ ∘ e₂ = e ∧
        ∀ (W : Type) [TopologicalSpace W] (eW : X → W) (r₁ : Y₁ → W) (r₂ : Y₂ → W),
          CompactSpace W → T2Space W → IsEmbedding eW → DenseRange eW →
          Continuous r₁ → Continuous r₂ → r₁ ∘ e₁ = eW → r₂ ∘ e₂ = eW →
          ∃ h : Z → W, Continuous h ∧ h ∘ e = eW) →
    ∀ (Y₁ Y₂ : Type) [TopologicalSpace Y₁] [TopologicalSpace Y₂]
      (e₁ : X → Y₁) (e₂ : X → Y₂),
      CompactSpace Y₁ → T2Space Y₁ → ZeroDimensionalSpace Y₁ → IsEmbedding e₁ → DenseRange e₁ →
      CompactSpace Y₂ → T2Space Y₂ → ZeroDimensionalSpace Y₂ → IsEmbedding e₂ → DenseRange e₂ →
      ∃ (Z : Type) (_ : TopologicalSpace Z) (e : X → Z) (q₁ : Y₁ → Z) (q₂ : Y₂ → Z),
        CompactSpace Z ∧ T2Space Z ∧ ZeroDimensionalSpace Z ∧ IsEmbedding e ∧ DenseRange e ∧
        Continuous q₁ ∧ Continuous q₂ ∧ q₁ ∘ e₁ = e ∧ q₂ ∘ e₂ = e ∧
        ∀ (W : Type) [TopologicalSpace W] (eW : X → W) (r₁ : Y₁ → W) (r₂ : Y₂ → W),
          CompactSpace W → T2Space W → ZeroDimensionalSpace W → IsEmbedding eW → DenseRange eW →
          Continuous r₁ → Continuous r₂ → r₁ ∘ e₁ = eW → r₂ ∘ e₂ = eW →
          ∃ h : Z → W, Continuous h ∧ h ∘ e = eW

/-- Remote points for separable non-pseudocompact Tychonoff spaces
[porter-woods-1988-extensions-absolutes, §4AH, p. 339; Notes, p. 769; Type A (ZFC)].
Does every separable non-pseudocompact Tychonoff space have a remote point in `βX`? -/
def SeparableNonPseudocompactHasRemotePoint : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → SeparableSpace X →
    ¬ PseudocompactSpace X → ∃ p : StoneCech X, IsRemotePoint p

/-- Remote points for first-countable non-pseudocompact Tychonoff spaces
[porter-woods-1988-extensions-absolutes, §4AH, p. 339; Notes, p. 769; Type A (ZFC)].
Does every first-countable non-pseudocompact Tychonoff space have a remote point in `βX`? -/
def FirstCountableNonPseudocompactHasRemotePoint : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → FirstCountableTopology X →
    ¬ PseudocompactSpace X → ∃ p : StoneCech X, IsRemotePoint p

/-- Remote points for separable realcompact non-compact Tychonoff spaces
[porter-woods-1988-extensions-absolutes, §4AH, p. 339; Notes, p. 769; Type A (ZFC)].
Does every separable realcompact non-compact Tychonoff space have a remote point in `βX`? -/
def SeparableRealcompactNonCompactHasRemotePoint : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → SeparableSpace X →
    IsRealcompactSpace X → ¬ CompactSpace X → ∃ p : StoneCech X, IsRemotePoint p

/-- Remote points for Lindelöf non-compact Tychonoff spaces
[porter-woods-1988-extensions-absolutes, §4AH, p. 339; Notes, p. 769; Type A (ZFC)].
Does every Lindelöf non-compact Tychonoff space have a remote point in `βX`? -/
def LindelofNonCompactHasRemotePoint : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → LindelofSpace X →
    ¬ CompactSpace X → ∃ p : StoneCech X, IsRemotePoint p

/-- Weak P-points in Stone–Čech remainders of locally compact non-compact spaces
(ZFC variant of the ordinary P-point questions in Porter–Woods, 6AC–6AD, notes p. 773).
For every locally compact non-compact Tychonoff space `X`, does the remainder `βX \ X` contain
a weak P-point? -/
def LocallyCompactNonCompactRemainderHasWeakPPoint : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → LocallyCompactSpace X →
    ¬ CompactSpace X →
    ∃ p : {q : StoneCech X // q ∉ range (stoneCechUnit : X → StoneCech X)}, IsWeakPPoint p

/-- Weak P-points in remainders of locally compact `σ`-compact spaces of arbitrary weight
(ZFC variant of the ordinary P-point questions in Porter–Woods, 6AC–6AD, notes p. 773).
For every locally compact `σ`-compact non-compact Tychonoff space `X`, does `βX \ X` contain a
weak P-point? -/
def LocallyCompactSigmaCompactRemainderHasWeakPPoint : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → LocallyCompactSpace X →
    SigmaCompactSpace X → ¬ CompactSpace X →
    ∃ p : {q : StoneCech X // q ∉ range (stoneCechUnit : X → StoneCech X)}, IsWeakPPoint p

/-- Weak P-points in remainders of locally compact ccc non-compact spaces
(ZFC variant of the ordinary P-point questions in Porter–Woods, 6AC–6AD, notes p. 773).
For every locally compact non-compact Tychonoff space `X` with countable cellularity, does
`βX \ X` contain a weak P-point? -/
def CccLocallyCompactNonCompactRemainderHasWeakPPoint : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → LocallyCompactSpace X →
    topCellularity X ≤ ℵ₀ → ¬ CompactSpace X →
    ∃ p : {q : StoneCech X // q ∉ range (stoneCechUnit : X → StoneCech X)}, IsWeakPPoint p

/-- Cardinality of Urysohn H-closed spaces of countable pseudocharacter (Dow–Porter)
[porter-woods-1988-extensions-absolutes, §7.5 Notes, p. 775; Type A (ZFC)].
Does every Urysohn (`T₂.₅`) H-closed space with countable pseudocharacter have cardinality at
most `𝔠`? -/
def UrysohnHClosedCountablePseudocharacterCardLeContinuum : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T25Space X → IsHClosedSpace X →
    topPseudocharacter X ≤ ℵ₀ → #X ≤ 𝔠

/-- Cardinality of H-closed spaces with countable closed pseudocharacter (Dow–Porter)
[porter-woods-1988-extensions-absolutes, §7.5 Notes, p. 775; Type A (ZFC)].
Does every Hausdorff H-closed space in which each point is a countable intersection of closed
neighborhoods have cardinality at most `𝔠`? -/
def HClosedCountableClosedPseudocharacterCardLeContinuum : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → IsHClosedSpace X →
    (∀ x : X, ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ x ∈ U n) ∧
      (⋂ n, closure (U n)) = {x}) →
    #X ≤ 𝔠

/-- Projectivity of Tychonoff quasi-F-spaces for `z`-irreducible perfect surjections
[porter-woods-1988-extensions-absolutes, §8.4, p. 660; Ch. 9 Problem 9K(4) Notes, p. 761;
Type A (ZFC)]. Is every Tychonoff quasi-F-space (every dense cozero set is `C*`-embedded)
projective with respect to `z`-irreducible perfect continuous surjections between Tychonoff
spaces? -/
def QuasiFSpaceProjectiveForZIrreduciblePerfectMaps : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∀ U : Set X, IsCozeroSet U → Dense U → IsCStarEmbedded U) →
    ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z],
      T35Space Y → T35Space Z →
      ∀ (f : Y → Z) (g : X → Z),
        IsPerfectMap f → Surjective f →
        (∀ A : Set Y, IsZeroSet A → A ≠ univ → f '' A ≠ univ) →
        Continuous g →
        ∃ h : X → Y, Continuous h ∧ f ∘ h = g

/-! ### 2. Monk (1989): Handbook of Boolean Algebras, Vol. 1 -/

/-- Dobbertin's Conjecture on embedding finite commutative semigroups into compact zero-dimensional
metrizable spaces [monk-1989-handbook-boolean-algebras-vol1, Ch. 21 (Pierce), Notes §3.17,
p. 875; Type A (ZFC)]. Does every finite commutative semigroup `(S, ·)` satisfying `x^(n+1) = x^n`
for some `n ≥ 1` embed into the semigroup of homeomorphism types of compact zero-dimensional
metrizable spaces under Cartesian product (dually, countable Boolean algebras under coproduct)? -/
def DobbertinFiniteSemigroupZeroDimCompactMetricEmbedding : Prop :=
  ∀ (S : Type) [Finite S] (mul : S → S → S),
    (∀ x y z, mul (mul x y) z = mul x (mul y z)) →
    (∀ x y, mul x y = mul y x) →
    (∃ n : ℕ, 1 ≤ n ∧ ∀ x : S,
      ((mul x)^[n]) x = ((mul x)^[n - 1]) x) →
    ∃ (X : S → Type) (t : ∀ s : S, TopologicalSpace (X s)),
      (∀ s : S, @CompactSpace (X s) (t s) ∧ @T2Space (X s) (t s) ∧
        @SecondCountableTopology (X s) (t s) ∧ @ZeroDimensionalSpace (X s) (t s)) ∧
      (∀ a b : S, Nonempty (@Homeomorph (X (mul a b)) (X a × X b) (t (mul a b))
        (@instTopologicalSpaceProd (X a) (X b) (t a) (t b)))) ∧
      (∀ a b : S, Nonempty (@Homeomorph (X a) (X b) (t a) (t b)) → a = b)

/-- Consistency that every probability space (not necessarily complete) has a lifting (Fremlin)
[monk-1989-handbook-boolean-algebras-vol1, Ch. 22 (Fremlin), §4.5(b), pp. 933–934;
Type C (Consistency)]. Is it consistent with ZFC that every probability space `(X, Σ, μ)`
(without assuming completeness) admits a multiplicative Boolean lifting `θ : Σ → Σ`? -/
def EveryProbabilitySpaceHasLiftingConsistent : Prop :=
  ∀ (X : Type) (S : Set (Set X)) (μ : Set X → ℝ),
    ∅ ∈ S → univ ∈ S → (∀ A ∈ S, Aᶜ ∈ S) →
    (∀ f : ℕ → Set X, (∀ n, f n ∈ S) → (⋃ n, f n) ∈ S) →
    (∀ A ∈ S, 0 ≤ μ A) → μ ∅ = 0 → μ univ = 1 →
    (∀ f : ℕ → Set X, (∀ n, f n ∈ S) → (∀ i j, i ≠ j → Disjoint (f i) (f j)) →
      Tendsto (fun k => (Finset.range k).sum (fun n => μ (f n))) atTop (𝓝 (μ (⋃ n, f n)))) →
    ∃ θ : Set X → Set X,
      (∀ A ∈ S, θ A ∈ S ∧ μ (symmDiff (θ A) A) = 0) ∧
      θ ∅ = ∅ ∧ θ univ = univ ∧
      (∀ A ∈ S, ∀ B ∈ S, μ (symmDiff A B) = 0 → θ A = θ B) ∧
      (∀ A ∈ S, ∀ B ∈ S, θ (A ∩ B) = θ A ∩ θ B) ∧
      (∀ A ∈ S, θ Aᶜ = (θ A)ᶜ)

/-- Borel lifting of `[0, 1]` with `𝔠 ≥ ℵ₃` (Fremlin)
[monk-1989-handbook-boolean-algebras-vol1, Ch. 22 (Fremlin), §4.8(c)(i), p. 935;
Type C (Consistency)]. Is it consistent with ZFC and `𝔠 ≥ ℵ₃` that the Borel sets of `[0, 1]`
admit a multiplicative Borel lifting modulo Lebesgue null sets? -/
def BorelLiftingUnitIntervalWithContinuumAtLeastAlephThree : Prop :=
  (Cardinal.aleph 3 : Cardinal.{0}) ≤ 𝔠 ∧
  ∃ θ : Set ℝ → Set ℝ,
    (∀ A : Set ℝ, IsBorelSet A → IsBorelSet (θ A) ∧
      IsLebesgueNullReal (symmDiff (θ A ∩ Icc 0 1) (A ∩ Icc 0 1))) ∧
    θ ∅ = ∅ ∧ θ (Icc 0 1) = Icc 0 1 ∧
    (∀ A B : Set ℝ, IsBorelSet A → IsBorelSet B →
      IsLebesgueNullReal (symmDiff (A ∩ Icc 0 1) (B ∩ Icc 0 1)) → θ A = θ B) ∧
    (∀ A B : Set ℝ, IsBorelSet A → IsBorelSet B → θ (A ∩ B) = θ A ∩ θ B) ∧
    (∀ A : Set ℝ, IsBorelSet A → θ (Icc 0 1 \ A) = Icc 0 1 \ θ A)

/-- Martin's Axiom and `¬CH` imply a Borel lifting of `[0, 1]` (Fremlin)
[monk-1989-handbook-boolean-algebras-vol1, Ch. 22 (Fremlin), §4.8(c)(ii), p. 935;
Type C (Consistency)]. Does `MA + ¬CH` imply that `([0, 1], Borel, μ)` admits a Borel lifting? The
source asks this under MA + ¬CH; the statement here drops that hypothesis, so a proof from it shows
the statement consistent. -/
def MartinsAxiomNotCHImpliesUnitIntervalBorelLifting : Prop :=
  ∃ θ : Set ℝ → Set ℝ,
    (∀ A : Set ℝ, IsBorelSet A → IsBorelSet (θ A) ∧
      IsLebesgueNullReal (symmDiff (θ A ∩ Icc 0 1) (A ∩ Icc 0 1))) ∧
    θ ∅ = ∅ ∧ θ (Icc 0 1) = Icc 0 1 ∧
    (∀ A B : Set ℝ, IsBorelSet A → IsBorelSet B →
      IsLebesgueNullReal (symmDiff (A ∩ Icc 0 1) (B ∩ Icc 0 1)) → θ A = θ B) ∧
    (∀ A B : Set ℝ, IsBorelSet A → IsBorelSet B → θ (A ∩ B) = θ A ∩ θ B) ∧
    (∀ A : Set ℝ, IsBorelSet A → θ (Icc 0 1 \ A) = Icc 0 1 \ θ A)

/-- Martin's Axiom and `¬CH` imply a Borel lifting of `[0, 1]` (Fremlin)
[monk-1989-handbook-boolean-algebras-vol1, Ch. 22 (Fremlin), §4.8(c)(ii), p. 935; Type B
(Conditional)]. Does `MA + ¬CH` imply that `([0, 1], Borel, μ)` admits a Borel lifting? This is the
question as the source poses it, under MA + ¬CH; TBE-OP-1985 states the conclusion alone. It is a
model question: a model of MA + ¬CH in which the conclusion fails answers it. -/
def MartinsAxiomNotCHImpliesUnitIntervalBorelLiftingConditional : Prop :=
  SetTheory.MartinsAxiom → ¬ CHProp →
    MartinsAxiomNotCHImpliesUnitIntervalBorelLifting

/-- Borel lifting of `[0, 1]` under random-real cardinal invariants (Fremlin)
[monk-1989-handbook-boolean-algebras-vol1, Ch. 22 (Fremlin), §4.8(c)(iii), p. 935;
Type C (Consistency)]. Is the existence of a Borel lifting of `([0, 1], Borel, μ)` consistent
with `𝔡 = ℵ₁ < cov(𝒩) = 𝔠`? -/
def RandomModelInvariantsImplyUnitIntervalBorelLifting : Prop :=
  dominatingNumber = ℵ₁ ∧ covNull = 𝔠 ∧ (ℵ₁ : Cardinal.{0}) < (𝔠 : Cardinal.{0}) ∧
  ∃ θ : Set ℝ → Set ℝ,
    (∀ A : Set ℝ, IsBorelSet A → IsBorelSet (θ A) ∧
      IsLebesgueNullReal (symmDiff (θ A ∩ Icc 0 1) (A ∩ Icc 0 1))) ∧
    θ ∅ = ∅ ∧ θ (Icc 0 1) = Icc 0 1 ∧
    (∀ A B : Set ℝ, IsBorelSet A → IsBorelSet B →
      IsLebesgueNullReal (symmDiff (A ∩ Icc 0 1) (B ∩ Icc 0 1)) → θ A = θ B) ∧
    (∀ A B : Set ℝ, IsBorelSet A → IsBorelSet B → θ (A ∩ B) = θ A ∩ θ B) ∧
    (∀ A : Set ℝ, IsBorelSet A → θ (Icc 0 1 \ A) = Icc 0 1 \ θ A)

/-- Bounded Borel-class lifting of `[0, 1]` (A. H. Stone / Fremlin)
[monk-1989-handbook-boolean-algebras-vol1, Ch. 22 (Fremlin), §4.8(c)(iv), pp. 935–936;
Type C (Consistency)]. Is it consistent with ZFC that `([0, 1], Borel, μ)` admits a Borel
lifting whose range is contained in a single countable Borel level `Σ⁰_α` (`α < ω₁`)? The levels
are indexed by a countable well-order `ι`: `L i` consists of the open sets and the countable
unions of complements of members of earlier levels. -/
def BoundedBorelClassLiftingUnitIntervalConsistent : Prop :=
  ∃ (ι : Type) (_ : LinearOrder ι) (_ : WellFoundedLT ι), #ι ≤ ℵ₀ ∧
    ∃ (L : ι → Set (Set ℝ)),
      (∀ i, ∀ A : Set ℝ, A ∈ L i ↔
        IsOpen A ∨ ∃ f : ℕ → Set ℝ, (∀ k, ∃ j < i, (f k)ᶜ ∈ L j) ∧ A = ⋃ k, f k) ∧
      ∃ i₀ : ι, ∃ θ : Set ℝ → Set ℝ,
        (∀ A : Set ℝ, IsBorelSet A → θ A ∈ L i₀ ∧
          IsLebesgueNullReal (symmDiff (θ A ∩ Icc 0 1) (A ∩ Icc 0 1))) ∧
        θ ∅ = ∅ ∧ θ (Icc 0 1) = Icc 0 1 ∧
        (∀ A B : Set ℝ, IsBorelSet A → IsBorelSet B →
          IsLebesgueNullReal (symmDiff (A ∩ Icc 0 1) (B ∩ Icc 0 1)) → θ A = θ B) ∧
        (∀ A B : Set ℝ, IsBorelSet A → IsBorelSet B → θ (A ∩ B) = θ A ∩ θ B) ∧
        (∀ A : Set ℝ, IsBorelSet A → θ (Icc 0 1 \ A) = Icc 0 1 \ θ A)

/-- Baire lifting on the Cantor cube `2^{ω₃}` (Fremlin)
[monk-1989-handbook-boolean-algebras-vol1, Ch. 22 (Fremlin), §4.10, p. 936;
Type C (Consistency)]. Is it consistent with ZFC that the Haar/product probability space on
`2^{ω₃}` admits a multiplicative Baire lifting? -/
def CantorCubeAlephThreeBaireLiftingConsistent : Prop :=
  ∃ (I : Type), #I = (Cardinal.aleph 3 : Cardinal.{0}) ∧
    let X := I → Bool
    let isBaire (A : Set X) : Prop :=
      ∀ 𝒮 : Set (Set X), (∀ U : Set X, IsCozeroSet U → U ∈ 𝒮) →
        (∀ S ∈ 𝒮, Sᶜ ∈ 𝒮) → (∀ f : ℕ → Set X, (∀ n, f n ∈ 𝒮) → (⋃ n, f n) ∈ 𝒮) → A ∈ 𝒮
    ∃ (μ : Set X → ℝ),
      (∀ A, isBaire A → 0 ≤ μ A) ∧ μ ∅ = 0 ∧ μ univ = 1 ∧
      (∀ F : Finset I, ∀ v : I → Bool,
        μ {x : X | ∀ i ∈ F, x i = v i} = ((2 : ℝ) ^ F.card)⁻¹) ∧
      (∀ f : ℕ → Set X, (∀ n, isBaire (f n)) → (∀ i j, i ≠ j → Disjoint (f i) (f j)) →
        Tendsto (fun k => (Finset.range k).sum (fun n => μ (f n))) atTop (𝓝 (μ (⋃ n, f n)))) ∧
      ∃ θ : Set X → Set X,
        (∀ A, isBaire A → isBaire (θ A) ∧ μ (symmDiff (θ A) A) = 0) ∧
        θ ∅ = ∅ ∧ θ univ = univ ∧
        (∀ A B, isBaire A → isBaire B → μ (symmDiff A B) = 0 → θ A = θ B) ∧
        (∀ A B, isBaire A → isBaire B → θ (A ∩ B) = θ A ∩ θ B) ∧
        (∀ A, isBaire A → θ Aᶜ = (θ A)ᶜ)

/-- Weakly `(ω, ∞)`-distributive complete Boolean algebras with `σ`-bounded cc are measurable
[monk-1989-handbook-boolean-algebras-vol1, Ch. 22 (Fremlin), §5.15(c), p. 956; Type A (ZFC)].
Is every complete weakly `(ω, ∞)`-distributive Boolean algebra satisfying the `σ`-bounded chain
condition a measurable algebra (carrying a strictly positive countably additive finite measure)? -/
def WeaklyDistributiveSigmaBoundedCCIsMeasurable : Prop :=
  ∀ (B : Type) [CompleteLattice B], IsCompleteBoolAlg B →
    (∀ f : ℕ → ℕ → B, (∀ n, (⨆ k, f n k) = ⊤) → (∀ n k, f n k ≤ f n (k + 1)) →
      ⨆ g : ℕ → ℕ, ⨅ n : ℕ, f n (g n) = ⊤) →
    (∃ (A : ℕ → Set B) (m : ℕ → ℕ),
      (⋃ n, A n) = {b : B | b ≠ ⊥} ∧
      ∀ n, ∀ F : Finset B, (↑F : Set B) ⊆ A n →
        (∀ a ∈ F, ∀ b ∈ F, a ≠ b → a ⊓ b = ⊥) → F.card ≤ m n) →
    ∃ μ : B → ℝ, (∀ b, 0 ≤ μ b) ∧ μ ⊥ = 0 ∧ μ ⊤ = 1 ∧
      (∀ b, μ b = 0 → b = ⊥) ∧
      ∀ f : ℕ → B, (∀ i j, i ≠ j → f i ⊓ f j = ⊥) →
        Tendsto (fun k => (Finset.range k).sum (fun n => μ (f n))) atTop (𝓝 (μ (⨆ n, f n)))

/-- Strong Baire lifting on `2^{ω₁}` in ZFC without CH (Fremlin)
[monk-1989-handbook-boolean-algebras-vol1, Ch. 22 (Fremlin), §4.11, p. 937; Type A (ZFC)].
Does the Haar/product probability space on the Cantor cube `2^{ω₁}` admit a strong Baire lifting
(mapping every basic clopen set `U` to a superset `U ⊆ θ U`) in ZFC? -/
def CantorCubeOmegaOneStrongBaireLiftingZFC : Prop :=
  ∀ (I : Type), #I = ℵ₁ →
    let X := I → Bool
    let isBaire (A : Set X) : Prop :=
      ∀ 𝒮 : Set (Set X), (∀ U : Set X, IsCozeroSet U → U ∈ 𝒮) →
        (∀ S ∈ 𝒮, Sᶜ ∈ 𝒮) → (∀ f : ℕ → Set X, (∀ n, f n ∈ 𝒮) → (⋃ n, f n) ∈ 𝒮) → A ∈ 𝒮
    ∀ (μ : Set X → ℝ),
      (∀ A, isBaire A → 0 ≤ μ A) → μ ∅ = 0 → μ univ = 1 →
      (∀ F : Finset I, ∀ v : I → Bool,
        μ {x : X | ∀ i ∈ F, x i = v i} = ((2 : ℝ) ^ F.card)⁻¹) →
      (∀ f : ℕ → Set X, (∀ n, isBaire (f n)) → (∀ i j, i ≠ j → Disjoint (f i) (f j)) →
        Tendsto (fun k => (Finset.range k).sum (fun n => μ (f n))) atTop (𝓝 (μ (⋃ n, f n)))) →
      ∃ θ : Set X → Set X,
        (∀ A, isBaire A → isBaire (θ A) ∧ μ (symmDiff (θ A) A) = 0) ∧
        θ ∅ = ∅ ∧ θ univ = univ ∧
        (∀ A B, isBaire A → isBaire B → μ (symmDiff A B) = 0 → θ A = θ B) ∧
        (∀ A B, isBaire A → isBaire B → θ (A ∩ B) = θ A ∩ θ B) ∧
        (∀ A, isBaire A → θ Aᶜ = (θ A)ᶜ) ∧
        (∀ U : Set X, IsClopen U → U ⊆ θ U)

/-! ### 3. Todorčević (1989): Partition Problems in Topology -/

/-- Compact L-space principle implies `𝔟 > ℵ₁` (Todorčević)
[todorcevic-1989-partition, Ch. 2, p. 37; Type B (Conditional)].
Does the assumption that every perfectly normal compact Hausdorff space is separable imply
`𝔟 > ℵ₁`? -/
def CompactPerfectlyNormalSeparableImpliesBoundingGtAlephOne : Prop :=
  (∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    PerfectlyNormalSpace X → SeparableSpace X) →
  ℵ₁ < boundingNumber

/-- Statement `(W)`: spaces with no uncountable weakly separated subspace in finite powers are
cosmic [todorcevic-1989-partition, Ch. 3, p. 44; Type A (ZFC)].
Does every regular `T₁` space `X` such that no finite power `X^n` contains an uncountable weakly
separated subspace have a countable network (is cosmic)? -/
def NoUncountableWeaklySeparatedFinitePowersImpliesCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T3Space X →
    (∀ (n : ℕ) (Y : Set (Fin n → X)), IsWeaklySeparated Y → Y.Countable) →
    IsCosmicSpace X

/-- Property `(K)` implies `2^{ℵ₀} = 2^{ℵ₁}` (Todorčević)
[todorcevic-1989-partition, Ch. 7, §7.16, p. 82; Type B (Conditional)].
Does statement `(K)` (every ccc poset has Knaster's property `K₂`) imply `2^{ℵ₀} = 2^{ℵ₁}`? -/
def PropertyKImpliesTwoPowAlephZeroEqTwoPowAlephOne : Prop :=
  (∀ (P : Type) [Preorder P], SetTheory.CCC P → HasPropertyK P) →
  (2 : Cardinal.{0}) ^ ℵ₀ = (2 : Cardinal.{0}) ^ ℵ₁

/-- Productive ccc implies property `(K)` (Todorčević)
[todorcevic-1989-partition, Ch. 7, §7.16, p. 82; Type B (Conditional)].
If the product of any two ccc posets is ccc, must every ccc poset satisfy Knaster's property
`K₂`? -/
def ProductiveCCCImpliesPropertyK : Prop :=
  (∀ (P Q : Type) [Preorder P] [Preorder Q],
    SetTheory.CCC P → SetTheory.CCC Q → SetTheory.CCC (P × Q)) →
  ∀ (P : Type) [Preorder P], SetTheory.CCC P → HasPropertyK P

/-- Property `(K)` implies `𝔭 > ℵ₁` (Todorčević)
[todorcevic-1989-partition, Ch. 7, §7.16, p. 82; Type B (Conditional)].
Does statement `(K)` (every ccc poset has property `K₂`) imply `𝔭 > ℵ₁`? -/
def PropertyKImpliesPseudoIntersectionGtAlephOne : Prop :=
  (∀ (P : Type) [Preorder P], SetTheory.CCC P → HasPropertyK P) →
  ℵ₁ < CardinalCharacteristics.pseudoIntersectionNumber

/-- Property `(K)` implies `𝔟 > ℵ₁` (Todorčević)
[todorcevic-1989-partition, Ch. 7, §7.16, p. 82; Type B (Conditional)].
Does statement `(K)` (every ccc poset has property `K₂`) imply `𝔟 > ℵ₁`? -/
def PropertyKImpliesBoundingGtAlephOne : Prop :=
  (∀ (P : Type) [Preorder P], SetTheory.CCC P → HasPropertyK P) →
  ℵ₁ < boundingNumber

open TopologyByExample.Forcing in
open ZFFormula in
/-- Existence of an uncountable homogeneous subset. The free variables are the set,
the relation giving color one on distinct pairs, and `ω`, in that order. -/
def rfaWitness : ZFFormula :=
  let edge := ZFFormula.mem 0 5
  let homogeneous (color : Bool) :=
    ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp
      (.ex ((isPair 2 1 0).and (if color then edge else .not edge)))))
  .ex ((subset 0 1).and ((ZFFormula.not (hasInjectionF 0 3)).and
    ((homogeneous true).or (homogeneous false))))

open TopologyByExample.Forcing in
/-- The principle whose consistency Todorčević asks about (Chapter 7, pp. 58–59).
An uncountable homogeneous set for a ground-model partition of pairs already exists
whenever a set forcing can add one. The forcing premise allows either color. -/
def RamseyForcingAxiomConsistent : Prop :=
  let V : Set ZFSet.{0} := univ
  ∀ (X E : ZFSet.{0}),
    ¬ IsCountableIn V X →
    (∀ x ∈ X, ∀ y ∈ X, ZFSet.pair x y ∈ E ↔ ZFSet.pair y x ∈ E) →
    (∃ (P : ForcingPoset V) (p : ZFSet.{0}),
      Forces P rfaWitness p
        (envOfList [check P.one X, check P.one E, check P.one ZFSet.omega])) →
    Realize V rfaWitness (envOfList [X, E, ZFSet.omega])

/-- Consistency of no S-spaces `(S)` with `𝔠 > ℵ₂` (Todorčević)
[todorcevic-1989-partition, Ch. 7–8, pp. 82–83; Type C (Consistency)].
Is it consistent with ZFC and `𝔠 > ℵ₂` that every regular `T₁` hereditarily separable space is
hereditarily Lindelöf? -/
def NoSSpacesConsistentWithContinuumGtAlephTwo : Prop :=
  (Cardinal.aleph 2 : Cardinal.{0}) < 𝔠 ∧
  ∀ (X : Type) [TopologicalSpace X], T3Space X →
    topHereditaryDensity X ≤ ℵ₀ → topHereditaryLindelof X ≤ ℵ₀

/-- Consistency of a uniform ultrafilter on `ω₁` deciding every coherent sequence (Todorčević)
[todorcevic-1989-partition, Ch. 8, §8.13, p. 95; Type C (Consistency)].
Is it consistent with ZFC that there exists a uniform ultrafilter `U` on `ω₁` such that for
every coherent sequence `⟨A_α : α < ω₁⟩` of subsets of `ω₁` (`A_β ∩ α =* A_α` for `α < β`),
some `X ∈ U` satisfies either `X ∩ α ⊆* A_α` for all `α` or `X ∩ A_α` is finite for all `α`? -/
def CoherentSequenceDecidingUniformUltrafilterOnOmegaOneZFC : Prop :=
  ∃ (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I),
    #I = ℵ₁ ∧ (∀ α : I, #(Iio α) ≤ ℵ₀) ∧
    ∃ U : Ultrafilter I, (∀ X ∈ U, #X = ℵ₁) ∧
      ∀ A : I → Set I,
        (∀ α β : I, α < β → (symmDiff (A β ∩ Iio α) (A α)).Finite) →
        ∃ X ∈ U,
          (∀ α : I, ((X ∩ Iio α) \ A α).Finite) ∨
          (∀ α : I, (X ∩ A α).Finite)

/-- Does `OCA[T]` alone imply `𝔠 = ℵ₂` (Todorčević / Moore)
[todorcevic-1989-partition, Ch. 8, pp. 90–95; Type B (Conditional)].
Does Todorčević's Open Coloring Axiom `OCA[T]` (without Martin's Axiom) imply `𝔠 = ℵ₂`? -/
def OpenColoringAxiomImpliesContinuumEqAlephTwo : Prop :=
  OCATodorcevicProp → 𝔠 = (Cardinal.aleph 2 : Cardinal.{0})

/-! ### 4. Todorčević (1997): Topics in Topology -/

/-- Embedding locally compact `σ`-compact groups in locally compact compactly generated groups
[todorcevic-1997-topics-in-topology, Ch. III, §23, Ex. 1, p. 120; Type A (ZFC)].
Can every locally compact `σ`-compact Hausdorff topological group be embedded as a closed
topological subgroup of a locally compact, compactly generated Hausdorff topological group? -/
def LocallyCompactSigmaCompactGroupEmbedsInCompactlyGenerated : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → LocallyCompactSpace G → SigmaCompactSpace G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (f : G →* H),
      IsTopologicalGroup H ∧ T2Space H ∧ LocallyCompactSpace H ∧
      IsCompactlyGeneratedGroup H ∧ IsClosedEmbedding f

/-- Embedding abelian `σ`-compact groups in abelian compactly generated groups
[todorcevic-1997-topics-in-topology, Ch. III, §23, Ex. 3, p. 120; Type A (ZFC)].
Can every abelian `σ`-compact Hausdorff topological group be embedded as a topological subgroup
of an abelian compactly generated Hausdorff topological group? -/
def AbelianSigmaCompactGroupEmbedsInCompactlyGeneratedAbelian : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → SigmaCompactSpace G →
    ∃ (H : Type) (_ : CommGroup H) (_ : TopologicalSpace H) (f : G →* H),
      IsTopologicalGroup H ∧ T2Space H ∧ IsCompactlyGeneratedGroup H ∧ IsEmbedding f

/-- Embedding `σ`-compact Hausdorff groups in compactly generated Hausdorff groups
[todorcevic-1997-topics-in-topology, Ch. III, §23, p. 120; Type A (ZFC)].
Can every `σ`-compact Hausdorff topological group be embedded as a topological subgroup of a
compactly generated Hausdorff topological group? -/
def SigmaCompactGroupEmbedsInCompactlyGenerated : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → SigmaCompactSpace G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (f : G →* H),
      IsTopologicalGroup H ∧ T2Space H ∧ IsCompactlyGeneratedGroup H ∧ IsEmbedding f

/-- Metric continua whose Vietoris hyperspace is homeomorphic to `X^ℕ` (Marjanović–Todorčević)
[todorcevic-1997-topics-in-topology, Ch. IV, §27, Ex. 9(1), p. 134; Type A (ZFC)].
Must every nondegenerate metric continuum `X` satisfying `exp(X) ≃ₜ X^ℕ` be a Peano continuum
(and hence homeomorphic to the Hilbert cube)? -/
def HyperspaceHomeomorphicToCountablePowerIsPeano : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → Nontrivial X →
    Nonempty (VietorisHyperspace X ≃ₜ (ℕ → X)) → IsPeanoContinuum X

/-- Exponentially complete metric continua are homeomorphic to the Hilbert cube
[todorcevic-1997-topics-in-topology, Ch. IV, §27, Ex. 9(2), p. 134; Type A (ZFC)].
Is every nondegenerate exponentially complete metric continuum (`exp(X) ≃ₜ X`) homeomorphic to
the Hilbert cube `[0, 1]^ℕ`? -/
def ExponentiallyCompleteMetricContinuumIsHilbertCube : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → Nontrivial X →
    Nonempty (VietorisHyperspace X ≃ₜ X) →
    Nonempty (X ≃ₜ (ℕ → Icc (0 : ℝ) 1))

/-- Every ccc Rosenthal compactum is separable (Pol / Todorčević)
[todorcevic-1997-topics-in-topology, Ch. I–II, pp. 1–40; Type A (ZFC)].
Does every Rosenthal compactum of countable cellularity have to be separable? -/
def CccRosenthalCompactumIsSeparable : Prop :=
  ∀ (K : Type) [TopologicalSpace K], IsRosenthalCompact K →
    topCellularity K ≤ ℵ₀ → SeparableSpace K

/-- Every Rosenthal compactum of countable spread is hereditarily separable (Todorčević)
[todorcevic-1997-topics-in-topology, Ch. I–II, pp. 1–40; Type A (ZFC)].
Does every Rosenthal compactum with countable spread have countable hereditary density? -/
def CountableSpreadRosenthalCompactumIsHereditarilySeparable : Prop :=
  ∀ (K : Type) [TopologicalSpace K], IsRosenthalCompact K →
    topSpread K ≤ ℵ₀ → topHereditaryDensity K ≤ ℵ₀

/-! ### 5. Todorčević (2007): Walks on Ordinals and Their Characteristics -/

/-- Existence of a ladder/C-sequence on `ω₁` whose walk tree `T(ρ₁)` is special (Todorčević)
[todorcevic-2007-walks-on-ordinals, Question 2.2.18, p. 47; Type A (ZFC)].
Does there exist in ZFC a ladder/C-sequence `⟨C_α : α < ω₁⟩` (with `C_{α+1} = {α}` and `C_β` a
cofinal `ω`-sequence in `β` for limit `β`) whose associated walk characteristic tree `T(ρ₁)` is
special (a countable union of antichains)? -/
def CoherentCSequenceWithSpecialWalkTree : Prop :=
  ∃ (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I),
    #I = ℵ₁ ∧ (∀ α : I, #(Iio α) ≤ ℵ₀) ∧
    ∃ (C : I → Set I) (ρ₁ : I → I → ℕ),
      (∀ α : I, C α ⊆ Iio α) ∧
      (∀ α β : I, α ⋖ β → C β = {α}) ∧
      (∀ β : I, (Iio β).Nonempty → (∀ α < β, ∃ γ, α < γ ∧ γ < β) →
        ∃ e : ℕ → I, StrictMono e ∧ range e = C β ∧ ∀ α < β, ∃ n : ℕ, α < e n) ∧
      (∀ α : I, ρ₁ α α = 0) ∧
      (∀ α β : I, α < β →
        ∀ γ : I, γ ∈ C β → α ≤ γ → (∀ δ ∈ C β, α ≤ δ → γ ≤ δ) →
          ∃ k : ℕ, #{δ : I // δ ∈ C β ∧ δ ≤ α} = (k : Cardinal.{0}) ∧
            ρ₁ α β = max k (ρ₁ α γ)) ∧
      ∃ col : (Σ γ : I, Iio γ → ℕ) → ℕ,
        ∀ γ₁ γ₂ δ₁ δ₂ : I, γ₁ < γ₂ → γ₁ ≤ δ₁ → γ₂ ≤ δ₂ →
          (∀ α < γ₁, ρ₁ α δ₁ = ρ₁ α δ₂) →
          col ⟨γ₁, fun α => ρ₁ α.val δ₁⟩ ≠ col ⟨γ₂, fun α => ρ₁ α.val δ₂⟩

/-- Unconditional basic subsequence threshold `θ_u ≤ ℵ₂` for weakly null sequences in Banach
spaces [todorcevic-2007-walks-on-ordinals, Question 3.5.40, p. 96; Type A (ZFC)].
Does every weakly null transfinite sequence of length `ℵ₂` in a real Banach space admit an
infinite unconditional basic subsequence? -/
def BanachWeaklyNullUnconditionalSubsequenceThresholdAlephTwo : Prop :=
  ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (I : Type) [LinearOrder I] [WellFoundedLT I],
    #I = (Cardinal.aleph 2 : Cardinal.{0}) →
    (∀ α : I, #(Iio α) < (Cardinal.aleph 2 : Cardinal.{0})) →
    ∀ x : I → E, (∀ i, x i ≠ 0) →
      (∀ φ : E →L[ℝ] ℝ, ∀ ε : ℝ, 0 < ε → ∃ α : I, ∀ β : I, α ≤ β → |φ (x β)| < ε) →
      ∃ (s : ℕ → I) (C : ℝ), StrictMono s ∧ 0 < C ∧
        ∀ (n : ℕ) (a : Fin n → ℝ) (ε : Fin n → ℝ), (∀ i, |ε i| ≤ 1) →
          ‖(Finset.univ : Finset (Fin n)).sum (fun i => (ε i * a i) • x (s i.val))‖ ≤
            C * ‖(Finset.univ : Finset (Fin n)).sum (fun i => a i • x (s i.val))‖

/-- Existence of a ZFC upper bound `θ_u ≤ 𝔠⁺` for unconditional subsequences of weakly null
sequences [todorcevic-2007-walks-on-ordinals, Question 3.5.40, p. 96; Type A (ZFC)].
Does every weakly null sequence of length `𝔠⁺` in a real Banach space contain an infinite
unconditional basic subsequence? -/
def BanachWeaklyNullUnconditionalSubsequenceThresholdLeSuccContinuum : Prop :=
  ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (I : Type) [LinearOrder I] [WellFoundedLT I],
    #I = Order.succ 𝔠 → (∀ α : I, #(Iio α) ≤ 𝔠) →
    ∀ x : I → E, (∀ i, x i ≠ 0) →
      (∀ φ : E →L[ℝ] ℝ, ∀ ε : ℝ, 0 < ε → ∃ α : I, ∀ β : I, α ≤ β → |φ (x β)| < ε) →
      ∃ (s : ℕ → I) (C : ℝ), StrictMono s ∧ 0 < C ∧
        ∀ (n : ℕ) (a : Fin n → ℝ) (ε : Fin n → ℝ), (∀ i, |ε i| ≤ 1) →
          ‖(Finset.univ : Finset (Fin n)).sum (fun i => (ε i * a i) • x (s i.val))‖ ≤
            C * ‖(Finset.univ : Finset (Fin n)).sum (fun i => a i • x (s i.val))‖

/-- Continuous homogeneous polynomial on complex `ℓ₁(𝔠)` with no non-separable closed linear
subspace in its zero set [todorcevic-2007-walks-on-ordinals, Question 5.3.8, p. 155;
Type A (ZFC)]. For a set `Γ` of cardinality `𝔠`, does there exist a continuous homogeneous
polynomial of some positive degree `d ≥ 1` on complex `ℓ₁(Γ)` whose zero set contains no
non-separable closed linear subspace? -/
def HomogeneousPolynomialOnEllOneContinuumZeroSetSeparable : Prop :=
  ∀ Γ : Type, #Γ = 𝔠 →
    let L1 := {f : Γ → ℂ // ∃ M : ℝ, ∀ F : Finset Γ, F.sum (fun i => ‖f i‖) ≤ M}
    ∃ (d : ℕ) (A : (Fin d → L1) → ℂ), 1 ≤ d ∧
      (∀ (σ : Equiv.Perm (Fin d)) (v : Fin d → L1), A (v ∘ σ) = A v) ∧
      (∀ (k : Fin d) (v : Fin d → L1) (a b : ℂ) (f g h : L1),
        (∀ i, h.val i = a * f.val i + b * g.val i) →
        A (Function.update v k h) =
          a * A (Function.update v k f) + b * A (Function.update v k g)) ∧
      let P : L1 → ℂ := fun f => A (fun _ => f)
      (∀ f : L1, ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
        ∀ g : L1, (∀ F : Finset Γ, F.sum (fun i => ‖f.val i - g.val i‖) < δ) →
          ‖P f - P g‖ < ε) ∧
      ∀ S : Set L1,
        (∀ f ∈ S, P f = 0) →
        (∀ f ∈ S, ∀ g ∈ S, ∀ h : L1, (∀ i, h.val i = f.val i + g.val i) → h ∈ S) →
        (∀ (c : ℂ), ∀ f ∈ S, ∀ cf : L1, (∀ i, cf.val i = c * f.val i) → cf ∈ S) →
        ∃ D ⊆ S, D.Countable ∧
          ∀ f ∈ S, ∀ ε : ℝ, 0 < ε → ∃ g ∈ D, ∃ r : ℝ, r < ε ∧
            ∀ F : Finset Γ, F.sum (fun i => ‖f.val i - g.val i‖) ≤ r

/-- Tightness of the square of the `ℵ₂`-sequential fan below `ℵ₂` (Todorčević)
[todorcevic-2007-walks-on-ordinals, Question 7.1.21, p. 198; Type C (Consistency)].
Is it consistent with ZFC that the square `S_{ω₂} × S_{ω₂}` of the sequential fan with `ℵ₂`
spines has tightness strictly smaller than `ℵ₂` (i.e., `t(S_{ω₂}²) ≤ ℵ₁`)? -/
def TightnessSquareSequentialFanOmegaTwoLessThanAlephTwo : Prop :=
  ∃ I : Type, #I = (Cardinal.aleph 2 : Cardinal.{0}) ∧
    let tFan : TopologicalSpace (Option (I × ℕ)) :=
      { IsOpen := fun U => none ∈ U → ∀ i : I, {n : ℕ | some (i, n) ∉ U}.Finite
        isOpen_univ := fun _ _ => by simp
        isOpen_inter := fun U V hU hV h => fun i => by
          have h1 := hU h.1 i
          have h2 := hV h.2 i
          refine (h1.union h2).subset (fun n hn => ?_)
          by_contra hnot
          exact hn ⟨by_contra fun hu => hnot (Or.inl hu), by_contra fun hv => hnot (Or.inr hv)⟩
        isOpen_sUnion := fun 𝒮 h𝒮 ⟨U, hU𝒮, hU⟩ i =>
          (h𝒮 U hU𝒮 hU i).subset (fun n hn hmem => hn ⟨U, hU𝒮, hmem⟩) }
    @topTightness (Option (I × ℕ) × Option (I × ℕ))
      (@instTopologicalSpaceProd _ _ tFan tFan) < (Cardinal.aleph 2 : Cardinal.{0})

/-- P-Ideal Dichotomy implies tightness `ℵ₁` for the square of the `ℵ₂`-sequential fan
[todorcevic-2007-walks-on-ordinals, Remark 7.1.25, p. 199; Type C (Consistency)].
Does the P-Ideal Dichotomy (`PID`) imply that the square `S_{ω₂}²` of the sequential fan with
`ℵ₂` spines has tightness `ℵ₁`? The source asks this under the P-ideal dichotomy; the statement here
drops that hypothesis, so a proof from it shows the statement consistent. -/
def PIdealDichotomyImpliesTightnessSquareSequentialFanAlephOne : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 2 : Cardinal.{0}) →
    let tFan : TopologicalSpace (Option (I × ℕ)) :=
      { IsOpen := fun U => none ∈ U → ∀ i : I, {n : ℕ | some (i, n) ∉ U}.Finite
        isOpen_univ := fun _ _ => by simp
        isOpen_inter := fun U V hU hV h => fun i => by
          have h1 := hU h.1 i
          have h2 := hV h.2 i
          refine (h1.union h2).subset (fun n hn => ?_)
          by_contra hnot
          exact hn ⟨by_contra fun hu => hnot (Or.inl hu), by_contra fun hv => hnot (Or.inr hv)⟩
        isOpen_sUnion := fun 𝒮 h𝒮 ⟨U, hU𝒮, hU⟩ i =>
          (h𝒮 U hU𝒮 hU i).subset (fun n hn hmem => hn ⟨U, hU𝒮, hmem⟩) }
    @topTightness (Option (I × ℕ) × Option (I × ℕ))
      (@instTopologicalSpaceProd _ _ tFan tFan) = ℵ₁

/-- P-Ideal Dichotomy implies tightness `ℵ₁` for the square of the `ℵ₂`-sequential fan
[todorcevic-2007-walks-on-ordinals, Remark 7.1.25, p. 199; Type B (Conditional)]. Does the P-Ideal
Dichotomy (`PID`) imply that the square `S_{ω₂}²` of the sequential fan with `ℵ₂` spines has
tightness `ℵ₁`? This is the question as the source poses it, under the P-ideal dichotomy;
TBE-OP-2134 states the conclusion alone. It is a model question: a model of the P-ideal dichotomy in
which the conclusion fails answers it. -/
def PIdealDichotomyImpliesTightnessSquareSequentialFanAlephOneConditional : Prop :=
  (∀ (S : Type) (ℐ : Set (Set S)),
    (∀ A ∈ ℐ, A.Countable) → (∀ A B : Set S, B ∈ ℐ → A ⊆ B → A ∈ ℐ) →
    (∀ A ∈ ℐ, ∀ B ∈ ℐ, A ∪ B ∈ ℐ) →
    (∀ f : ℕ → Set S, (∀ n, f n ∈ ℐ) → ∃ B ∈ ℐ, ∀ n, (f n \ B).Finite) →
    (∃ Y : Set S, ¬ Y.Countable ∧ ∀ A ⊆ Y, A.Countable → A ∈ ℐ) ∨
    (∃ C : ℕ → Set S, (⋃ n, C n) = univ ∧ ∀ n, ∀ A ∈ ℐ, (C n ∩ A).Finite)) →
    PIdealDichotomyImpliesTightnessSquareSequentialFanAlephOne

/-- Consistency of `GCH` with every `ω₂`-Aronszajn tree being special (Todorčević)
[todorcevic-2007-walks-on-ordinals, Remark 7.2.16, p. 207; Type C (Consistency)].
Is `GCH` consistent with every `ω₂`-Aronszajn tree being special (decomposable into `ℵ₁`
antichains)? -/
def GCHWithEveryOmegaTwoAronszajnTreeSpecial : Prop :=
  GCHProp ∧
  ∀ (T : Type) [PartialOrder T] (ht : T → Ordinal.{0}),
    (∀ x : T, ∀ y z : T, y < x → z < x → y ≤ z ∨ z ≤ y) →
    (∀ x y : T, x < y → ht x < ht y) →
    (∀ x : T, ∀ β : Ordinal.{0}, β < ht x → ∃ y : T, y < x ∧ ht y = β) →
    (∀ α : Ordinal.{0}, α < (Cardinal.aleph 2 : Cardinal.{0}).ord →
      ∃ x : T, ht x = α) →
    (∀ α : Ordinal.{0}, #{x : T // ht x = α} < (Cardinal.aleph 2 : Cardinal.{0})) →
    (∀ B : Set T, (∀ x ∈ B, ∀ y ∈ B, x ≤ y ∨ y ≤ x) → #B < (Cardinal.aleph 2 : Cardinal.{0})) →
    ∃ (I : Type) (f : T → I), #I ≤ ℵ₁ ∧
      ∀ x y : T, x < y → f x ≠ f y

/-- Weak compactness characterization via non-surjective pair colorings (Todorčević)
[todorcevic-2007-walks-on-ordinals, Question 8.1.14, p. 243; Type A (ZFC)].
If `θ` is a regular strong limit cardinal such that every coloring `f : [θ]² → ℕ` omits at least
one color on `[Γ]²` for some unbounded `Γ ⊆ θ`, must `θ` be weakly compact (satisfy the tree
property `θ → (θ)²₂`)? -/
def RegularStrongLimitNonSurjectivePairColoringIsWeaklyCompact : Prop :=
  ∀ (I : Type) [LinearOrder I] [WellFoundedLT I],
    let θ := #I
    ℵ₀ < θ → Cardinal.IsRegular θ →
    (∀ κ : Cardinal.{0}, κ < θ → (2 : Cardinal.{0}) ^ κ < θ) →
    (∀ α : I, #(Iio α) < θ) →
    (∀ f : I → I → ℕ, ∃ Γ : Set I, (∀ α : I, ∃ β ∈ Γ, α ≤ β) ∧
      ∃ n : ℕ, ∀ x ∈ Γ, ∀ y ∈ Γ, x < y → f x y ≠ n) →
    ∀ c : I → I → Bool, ∃ H : Set I, #H = θ ∧
      ∃ b : Bool, ∀ x ∈ H, ∀ y ∈ H, x < y → c x y = b

/-- Weak compactness characterization via productive `θ`-chain condition (Todorčević)
[todorcevic-2007-walks-on-ordinals, Question 8.4.27, p. 273; Type A (ZFC)].
If `θ` is an uncountable regular strong limit cardinal such that the product of any two `θ`-cc
posets is `θ`-cc, must `θ` be weakly compact? -/
def RegularStrongLimitProductiveThetaCCIsWeaklyCompact : Prop :=
  ∀ (I : Type) [LinearOrder I] [WellFoundedLT I],
    let θ := #I
    let hasThetaCC (P : Type) [Preorder P] : Prop :=
      ∀ A : Set P, SetTheory.IsForcingAntichain A → #A < θ
    ℵ₀ < θ → Cardinal.IsRegular θ →
    (∀ κ : Cardinal.{0}, κ < θ → (2 : Cardinal.{0}) ^ κ < θ) →
    (∀ α : I, #(Iio α) < θ) →
    (∀ (P Q : Type) [Preorder P] [Preorder Q],
      hasThetaCC P → hasThetaCC Q → hasThetaCC (P × Q)) →
    ∀ c : I → I → Bool, ∃ H : Set I, #H = θ ∧
      ∃ b : Bool, ∀ x ∈ H, ∀ y ∈ H, x < y → c x y = b

/-- Bipartite infinite monochromatic threshold `Θ₂ ≤ ℵ₃` in ZFC (Todorčević)
[todorcevic-2007-walks-on-ordinals, Question 9.3.2, p. 282; Type A (ZFC)].
Does every coloring `f : I × I → ℕ` on a set `I` of cardinality `ℵ₃` admit infinite subsets
`A, B ⊆ I` such that `f` is constant on `A × B` (i.e., `Θ₂ ≤ ℵ₃`)? -/
def BipartiteInfiniteMonochromaticThresholdThetaTwoLeAlephThree : Prop :=
  ∀ (I : Type), #I = (Cardinal.aleph 3 : Cardinal.{0}) →
    ∀ f : I → I → ℕ, ∃ (A B : Set I) (n : ℕ),
      A.Infinite ∧ B.Infinite ∧ ∀ x ∈ A, ∀ y ∈ B, f x y = n

/-- Multipartite infinite monochromatic threshold `Θ_n ≤ ℵ_{n+1}` in ZFC (Todorčević)
[todorcevic-2007-walks-on-ordinals, Question 9.3.4, p. 283; Type A (ZFC)].
For every `n ≥ 2`, does every coloring `f : (Fin n → I) → ℕ` on a set `I` of cardinality
`ℵ_{n+1}` admit infinite subsets `A : Fin n → Set I` such that `f` is constant on
`∏ i, A i` (i.e., `Θ_n ≤ ℵ_{n+1}`)? -/
def MultipartiteInfiniteMonochromaticThresholdThetaNLeAlephNPlusOne : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    ∀ (I : Type), #I = (Cardinal.aleph ((n + 1 : ℕ) : Ordinal.{0}) : Cardinal.{0}) →
      ∀ f : (Fin n → I) → ℕ,
        ∃ (A : Fin n → Set I) (c : ℕ), (∀ i, (A i).Infinite) ∧
          ∀ x : Fin n → I, (∀ i, x i ∈ A i) → f x = c

/-- Lower bound `Θ_n ≥ ℵ_n` in ZFC for multipartite monochromatic rectangles (Todorčević)
[todorcevic-2007-walks-on-ordinals, Question 9.3.4, p. 283; Type A (ZFC)].
For every `n ≥ 2`, does there exist a coloring `f : (Fin n → I) → ℕ` on a set `I` of
cardinality `ℵ_{n-1}` admitting no infinite monochromatic product `∏ i, A i` (i.e., `Θ_n ≥ ℵ_n`)? -/
def MultipartiteInfiniteMonochromaticThresholdThetaNGeAlephN : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    ∀ (I : Type), #I = (Cardinal.aleph ((n - 1 : ℕ) : Ordinal.{0}) : Cardinal.{0}) →
      ∃ f : (Fin n → I) → ℕ,
        ∀ (A : Fin n → Set I) (c : ℕ), (∀ i, (A i).Infinite) →
          ∃ x : Fin n → I, (∀ i, x i ∈ A i) ∧ f x ≠ c

/-- Does `Σ₂ > 𝔠` imply `Θ₂ = ℵ₂` (Todorčević)
[todorcevic-2007-walks-on-ordinals, Question 9.4.8, p. 291; Type A (ZFC)].
If every ccc graph of cardinality at most `𝔠` can be partitioned into `ℵ₁` independent sets
(`Σ₂ > 𝔠`), must every coloring `f : I × I → ℕ` on a set `I` of size `ℵ₂` have an infinite
monochromatic rectangle `A × B` (`Θ₂ = ℵ₂`)? -/
def SigmaTwoGtContinuumImpliesThetaTwoEqAlephTwo : Prop :=
  (∀ (V : Type) (E : V → V → Prop), #V ≤ 𝔠 →
    (∀ x y, E x y → E y x) → (∀ x, ¬ E x x) →
    (∀ A : Set (Finset V), (∀ F ∈ A, ∀ x ∈ F, ∀ y ∈ F, ¬ E x y) →
      (∀ F ∈ A, ∀ G ∈ A, F ≠ G → ∃ x ∈ F, ∃ y ∈ G, E x y) → A.Countable) →
    ∃ (C : Type) (χ : V → C), #C ≤ ℵ₁ ∧ ∀ x y, E x y → χ x ≠ χ y) →
  ∀ (I : Type), #I = (Cardinal.aleph 2 : Cardinal.{0}) →
    ∀ f : I → I → ℕ, ∃ (A B : Set I) (n : ℕ),
      A.Infinite ∧ B.Infinite ∧ ∀ x ∈ A, ∀ y ∈ B, f x y = n

/-- Equivalence of `Σ₂ > 𝔠` and the Continuum Hypothesis (Todorčević)
[todorcevic-2007-walks-on-ordinals, Question 9.4.9, p. 291; Type A (ZFC)].
Is `Σ₂ > 𝔠` (every ccc graph of cardinality at most `𝔠` has chromatic number at most `ℵ₁`)
equivalent to `CH`? -/
def SigmaTwoGtContinuumEquivCH : Prop :=
  (∀ (V : Type) (E : V → V → Prop), #V ≤ 𝔠 →
    (∀ x y, E x y → E y x) → (∀ x, ¬ E x x) →
    (∀ A : Set (Finset V), (∀ F ∈ A, ∀ x ∈ F, ∀ y ∈ F, ¬ E x y) →
      (∀ F ∈ A, ∀ G ∈ A, F ≠ G → ∃ x ∈ F, ∃ y ∈ G, E x y) → A.Countable) →
    ∃ (C : Type) (χ : V → C), #C ≤ ℵ₁ ∧ ∀ x y, E x y → χ x ≠ χ y) ↔ CHProp

/-- Equivalence of `∀ n ≥ 2, Σ_n > 𝔠` and the Continuum Hypothesis (Todorčević)
[todorcevic-2007-walks-on-ordinals, Question 9.4.9, p. 291; Type A (ZFC)].
Is the statement that for every `n ≥ 2`, every ccc `n`-uniform hypergraph of cardinality at
most `𝔠` can be partitioned into `ℵ₁` independent sets equivalent to `CH`? -/
def AllSigmaNGtContinuumEquivCH : Prop :=
  (∀ (n : ℕ), 2 ≤ n →
    ∀ (V : Type) (E : Set (Finset V)), #V ≤ 𝔠 →
      (∀ e ∈ E, e.card = n) →
      (∀ A : Set (Finset V), (∀ F ∈ A, ∀ e ∈ E, ¬ (e ⊆ F)) →
        (∀ F ∈ A, ∀ G ∈ A, F ≠ G → ∃ e ∈ E, ∀ x ∈ e, x ∈ F ∨ x ∈ G) → A.Countable) →
      ∃ (C : Type) (χ : V → C), #C ≤ ℵ₁ ∧
        ∀ e ∈ E, ∃ x ∈ e, ∃ y ∈ e, χ x ≠ χ y) ↔ CHProp

/-- Characterization of `CH` via colorings of `[ω₂]²` omitting a color on an uncountable set
[todorcevic-2007-walks-on-ordinals, Question 10.3.9, p. 307; Type A (ZFC)].
Is the Continuum Hypothesis equivalent to the statement that every coloring `f : [ω₂]² → ℕ`
omits at least one value on `[Γ]²` for some uncountable `Γ ⊆ ω₂`? -/
def OmegaTwoPairColoringOmitsColorOnUncountableEquivCH : Prop :=
  (∀ (I : Type), #I = (Cardinal.aleph 2 : Cardinal.{0}) →
    ∀ f : I → I → ℕ, ∃ Γ : Set I, ¬ Γ.Countable ∧
      ∃ n : ℕ, ∀ x ∈ Γ, ∀ y ∈ Γ, x ≠ y → f x y ≠ n) ↔ CHProp

/-! ### 6. Kunen (2011): Set Theory -/

/-- Consistency of the `ω₂`-Suslin Hypothesis with `GCH` (Kunen)
[kunen-2011-set-theory, Ch. IV, §7, p. 298; Type C (Consistency)].
Is `GCH` consistent with the nonexistence of an `ω₂`-Suslin tree (an `ω₂`-tree with no chains
or antichains of cardinality `ℵ₂`)? -/
def OmegaTwoSuslinHypothesisConsistentWithGCH : Prop :=
  GCHProp ∧
  ∀ (T : Type) [PartialOrder T] (ht : T → Ordinal.{0}),
    (∀ x : T, ∀ y z : T, y < x → z < x → y ≤ z ∨ z ≤ y) →
    (∀ x y : T, x < y → ht x < ht y) →
    (∀ α : Ordinal.{0}, α < (Cardinal.aleph 2 : Cardinal.{0}).ord →
      ∃ x : T, ht x = α) →
    (∀ α : Ordinal.{0}, #{x : T // ht x = α} < (Cardinal.aleph 2 : Cardinal.{0})) →
    (∃ B : Set T, (∀ x ∈ B, ∀ y ∈ B, x ≤ y ∨ y ≤ x) ∧
      #B = (Cardinal.aleph 2 : Cardinal.{0})) ∨
    (∃ A : Set T, (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ (x ≤ y) ∧ ¬ (y ≤ x)) ∧
      #A = (Cardinal.aleph 2 : Cardinal.{0}))

/-- Power of a strong limit `ℵ_ω` bounded below `ℵ_{ω₁}` (Silver–Shelah / Kunen)
[kunen-2011-set-theory, Ch. I & Ch. IV §7, p. 295; Type A (ZFC)].
If `ℵ_ω` is a strong limit cardinal (`2^{ℵ_n} < ℵ_ω` for all `n < ω`), must
`2^{ℵ_ω} < ℵ_{ω₁}` hold in ZFC? -/
def StrongLimitAlephOmegaPowerLessThanAlephOmegaOne : Prop :=
  (∀ n : ℕ, (2 : Cardinal.{0}) ^ (Cardinal.aleph (n : Ordinal.{0}) : Cardinal.{0}) <
    (Cardinal.aleph Ordinal.omega0 : Cardinal.{0})) →
  (2 : Cardinal.{0}) ^ (Cardinal.aleph Ordinal.omega0 : Cardinal.{0}) <
    (Cardinal.aleph (Cardinal.aleph 1 : Cardinal.{0}).ord : Cardinal.{0})

/-- Consistency of Baumgartner's Axiom with `𝔠 ≥ ℵ₃` (Kunen)
[kunen-2011-set-theory, Ch. V, §6, p. 376; Type C (Consistency)].
Is Baumgartner's Axiom (every two `ℵ₁`-dense subsets of `ℝ` are order-isomorphic) consistent
with `𝔠 ≥ ℵ₃`? -/
def BaumgartnerAxiomConsistentWithContinuumAtLeastAlephThree : Prop :=
  (Cardinal.aleph 3 : Cardinal.{0}) ≤ 𝔠 ∧
  ∀ A B : Set ℝ,
    (∀ x y : ℝ, x < y → #((A ∩ Ioo x y : Set ℝ)) = ℵ₁) →
    (∀ x y : ℝ, x < y → #((B ∩ Ioo x y : Set ℝ)) = ℵ₁) →
    ∃ f : A → B, Bijective f ∧ ∀ x y : A, x.val < y.val ↔ (f x).val < (f y).val

/-- Existence of an `ω₁`-random-like Boolean algebra (Kunen)
[kunen-2011-set-theory, Ch. V, §5, p. 362; Type C (Consistency)].
Is it consistent with ZFC that there exists an atomless complete Boolean algebra `B` of
cardinality strictly greater than `ℵ₁` that is `(ω, ∞)`-distributive, satisfies the
`ℵ₂`-chain condition, and is `ω₁`-bounding (for every family of `ω₁` maximal antichains indexed
by `ω₁`, every nonzero condition has a nonzero refinement bounding the indices)? -/
def OmegaOneRandomLikeForcingAlgebraExists : Prop :=
  ∃ (B : Type) (_ : CompleteLattice B) (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I),
    IsCompleteBoolAlg B ∧ #I = ℵ₁ ∧ (∀ α : I, #(Iio α) ≤ ℵ₀) ∧ ℵ₁ < #B ∧
    (∀ b : B, b ≠ ⊥ → ∃ a : B, a ≠ ⊥ ∧ a < b) ∧
    (∀ A : Set B, (∀ a ∈ A, a ≠ ⊥) → (∀ a ∈ A, ∀ b ∈ A, a ≠ b → a ⊓ b = ⊥) →
      #A < (Cardinal.aleph 2 : Cardinal.{0})) ∧
    (∀ f : ℕ → I → B, (∀ n, (⨆ α : I, f n α) = ⊤) →
      ⨆ g : ℕ → I, ⨅ n : ℕ, f n (g n) = ⊤) ∧
    (∀ f : I → I → B, (∀ α, (⨆ β : I, f α β) = ⊤) →
      ∀ b : B, b ≠ ⊥ → ∃ a : B, a ≠ ⊥ ∧ a ≤ b ∧
        ∃ g : I → I, ∀ α : I, a ≤ ⨆ β ∈ Iic (g α), f α β)

/-! ### 7. Halbeisen (2025): Combinatorial Set Theory -/

/-- Generalized tower number equals pseudo-intersection number at `ℵ₁` (Halbeisen)
[halbeisen-2025-combinatorial-set-theory, Ch. 9, Related Result 72, p. 256; Type A (ZFC)].
Does `𝔱(ℵ₁) = 𝔭(ℵ₁)` hold in ZFC for the generalized tower and pseudo-intersection numbers on
`ℵ₁`? Both the families and the towers have the strong intersection property: every subfamily of
size `< ℵ₁` has intersection of size `ℵ₁`. -/
def GeneralizedTowerEqualsPseudoIntersectionAtAlephOne : Prop :=
  ∀ I : Type, #I = ℵ₁ →
    let pKappa : Cardinal.{0} :=
      sInf {μ : Cardinal.{0} | ∃ ℱ : Set (Set I),
        (∀ 𝒢 ⊆ ℱ, #𝒢 < ℵ₁ → #(⋂₀ 𝒢) = ℵ₁) ∧
        (¬ ∃ X : Set I, #X = ℵ₁ ∧ ∀ A ∈ ℱ, #((X \ A : Set I)) < ℵ₁) ∧
        #ℱ = μ}
    let tKappa : Cardinal.{0} :=
      sInf {μ : Cardinal.{0} | ∃ (J : Type) (_ : LinearOrder J) (_ : WellFoundedLT J)
        (T : J → Set I), #J = μ ∧ (∀ j : J, #(T j) = ℵ₁) ∧
        (∀ S : Set J, #S < ℵ₁ → #(⋂ j ∈ S, T j) = ℵ₁) ∧
        (∀ i j : J, i < j → #((T j \ T i : Set I)) < ℵ₁) ∧
        (¬ ∃ X : Set I, #X = ℵ₁ ∧ ∀ j : J, #((X \ T j : Set I)) < ℵ₁)}
    tKappa = pKappa

/-- Generalized tower number equals pseudo-intersection number for all regular uncountable `κ`
[halbeisen-2025-combinatorial-set-theory, Ch. 9, Related Result 72, p. 256; Type A (ZFC)].
Does `𝔱(κ) = 𝔭(κ)` hold in ZFC for every regular uncountable cardinal `κ`? Both the families and
the towers have the strong intersection property: every subfamily of size `< κ` has intersection
of size `κ`. -/
def GeneralizedTowerEqualsPseudoIntersectionAllRegular : Prop :=
  ∀ I : Type, let κ := #I
    ℵ₀ < κ → Cardinal.IsRegular κ →
    let pKappa : Cardinal.{0} :=
      sInf {μ : Cardinal.{0} | ∃ ℱ : Set (Set I),
        (∀ 𝒢 ⊆ ℱ, #𝒢 < κ → #(⋂₀ 𝒢) = κ) ∧
        (¬ ∃ X : Set I, #X = κ ∧ ∀ A ∈ ℱ, #((X \ A : Set I)) < κ) ∧
        #ℱ = μ}
    let tKappa : Cardinal.{0} :=
      sInf {μ : Cardinal.{0} | ∃ (J : Type) (_ : LinearOrder J) (_ : WellFoundedLT J)
        (T : J → Set I), #J = μ ∧ (∀ j : J, #(T j) = κ) ∧
        (∀ S : Set J, #S < κ → #(⋂ j ∈ S, T j) = κ) ∧
        (∀ i j : J, i < j → #((T j \ T i : Set I)) < κ) ∧
        (¬ ∃ X : Set I, #X = κ ∧ ∀ j : J, #((X \ T j : Set I)) < κ)}
    tKappa = pKappa

/-- Generalized dominating number bounded by reaping number at `ℵ₁` (Halbeisen)
[halbeisen-2025-combinatorial-set-theory, Ch. 9, Related Result 72, p. 256; Type A (ZFC)].
Does `𝔡(ℵ₁) ≤ 𝔯(ℵ₁)` hold in ZFC? -/
def GeneralizedDominatingLeReapingAtAlephOne : Prop :=
  ∀ (I : Type) [LinearOrder I] [WellFoundedLT I],
    #I = ℵ₁ → (∀ α : I, #(Iio α) < ℵ₁) →
    let dKappa : Cardinal.{0} :=
      sInf {μ : Cardinal.{0} | ∃ 𝒟 : Set (I → I), #𝒟 = μ ∧
        ∀ f : I → I, ∃ g ∈ 𝒟, #{α : I | g α < f α} < ℵ₁}
    let rKappa : Cardinal.{0} :=
      sInf {μ : Cardinal.{0} | ∃ ℛ : Set (Set I), #ℛ = μ ∧ (∀ A ∈ ℛ, #A = ℵ₁) ∧
        ∀ B : Set I, ∃ A ∈ ℛ, #((A ∩ B : Set I)) < ℵ₁ ∨ #((A \ B : Set I)) < ℵ₁}
    dKappa ≤ rKappa

/-- Generalized dominating number bounded by reaping number below `ℵ_ω` (Halbeisen)
[halbeisen-2025-combinatorial-set-theory, Ch. 9, Related Result 72, p. 256; Type A (ZFC)].
Does `𝔡(ℵ_n) ≤ 𝔯(ℵ_n)` hold in ZFC for every positive integer `n ≥ 1`? -/
def GeneralizedDominatingLeReapingBelowAlephOmega : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    let κ : Cardinal.{0} := (Cardinal.aleph (n : Ordinal.{0}) : Cardinal.{0})
    ∀ (I : Type) [LinearOrder I] [WellFoundedLT I],
      #I = κ → (∀ α : I, #(Iio α) < κ) →
      let dKappa : Cardinal.{0} :=
        sInf {μ : Cardinal.{0} | ∃ 𝒟 : Set (I → I), #𝒟 = μ ∧
          ∀ f : I → I, ∃ g ∈ 𝒟, #{α : I | g α < f α} < κ}
      let rKappa : Cardinal.{0} :=
        sInf {μ : Cardinal.{0} | ∃ ℛ : Set (Set I), #ℛ = μ ∧ (∀ A ∈ ℛ, #A = κ) ∧
          ∀ B : Set I, ∃ A ∈ ℛ, #((A ∩ B : Set I)) < κ ∨ #((A \ B : Set I)) < κ}
      dKappa ≤ rKappa

/-- Generalized reaping number equals `σ`-reaping number at `ℵ₁` (Halbeisen)
[halbeisen-2025-combinatorial-set-theory, Ch. 9, Related Result 72, p. 256; Type A (ZFC)].
Does `𝔯(ℵ₁) = 𝔯_σ(ℵ₁)` hold in ZFC (unreaped against single sets vs. against countable
families of subsets of `ℵ₁`)? -/
def GeneralizedReapingEqualsSigmaReapingAtAlephOne : Prop :=
  ∀ I : Type, #I = ℵ₁ →
    let rKappa : Cardinal.{0} :=
      sInf {μ : Cardinal.{0} | ∃ ℛ : Set (Set I), #ℛ = μ ∧ (∀ A ∈ ℛ, #A = ℵ₁) ∧
        ∀ B : Set I, ∃ A ∈ ℛ, #((A ∩ B : Set I)) < ℵ₁ ∨ #((A \ B : Set I)) < ℵ₁}
    let rSigmaKappa : Cardinal.{0} :=
      sInf {μ : Cardinal.{0} | ∃ ℛ : Set (Set I), #ℛ = μ ∧ (∀ A ∈ ℛ, #A = ℵ₁) ∧
        ∀ B : ℕ → Set I, ∃ A ∈ ℛ, ∀ n : ℕ,
          #((A ∩ B n : Set I)) < ℵ₁ ∨ #((A \ B n : Set I)) < ℵ₁}
    rKappa = rSigmaKappa

/-- Additivity equals covering number for the doughnut null ideal `v₀` (Halbeisen)
[halbeisen-2025-combinatorial-set-theory, Ch. 10, Related Result 74, p. 271; Type A (ZFC)].
For the `σ`-ideal `v₀` of completely doughnut null subsets of `[ℕ]^ω` (where a doughnut `[a, b]`
is `{X ∈ [ℕ]^ω : a ⊆ X ⊆ b}` for arbitrary `a ⊆ b ⊆ ℕ` with `b \ a` infinite, and a set is
completely doughnut null if every doughnut contains a doughnut disjoint from it), does
`add(v₀) = cov(v₀)` hold in ZFC? -/
def DoughnutNullAdditivityEqualsCovering : Prop :=
  let InfNat := {X : Set ℕ // X.Infinite}
  let inDoughnut (a b : Set ℕ) (X : InfNat) : Prop := a ⊆ X.val ∧ X.val ⊆ b
  let isV0 (Z : Set InfNat) : Prop :=
    ∀ a b : Set ℕ, (b \ a).Infinite → a ⊆ b →
      ∃ a' b' : Set ℕ, a ⊆ a' ∧ a' ⊆ b' ∧ b' ⊆ b ∧
        (b' \ a').Infinite ∧ ∀ X : InfNat, inDoughnut a' b' X → X ∉ Z
  let addV0 : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set InfNat),
      (∀ Z ∈ ℱ, isV0 Z) ∧ ¬ isV0 (⋃₀ ℱ) ∧ #ℱ = κ}
  let covV0 : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set InfNat),
      (∀ Z ∈ ℱ, isV0 Z) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}
  addV0 = covV0

/-- Additivity of the doughnut null ideal `v₀` equals `ℵ₁` in ZFC (Halbeisen)
[halbeisen-2025-combinatorial-set-theory, Ch. 10, Related Result 74, p. 271; Type A (ZFC)].
Does `add(v₀) = ℵ₁` hold in ZFC for the `σ`-ideal `v₀` of completely doughnut null subsets of
`[ℕ]^ω` (doughnuts `[a, b]` with arbitrary lower set `a`, as in
`DoughnutNullAdditivityEqualsCovering`)? -/
def DoughnutNullAdditivityEqualsAlephOne : Prop :=
  let InfNat := {X : Set ℕ // X.Infinite}
  let inDoughnut (a b : Set ℕ) (X : InfNat) : Prop := a ⊆ X.val ∧ X.val ⊆ b
  let isV0 (Z : Set InfNat) : Prop :=
    ∀ a b : Set ℕ, (b \ a).Infinite → a ⊆ b →
      ∃ a' b' : Set ℕ, a ⊆ a' ∧ a' ⊆ b' ∧ b' ⊆ b ∧
        (b' \ a').Infinite ∧ ∀ X : InfNat, inDoughnut a' b' X → X ∉ Z
  let addV0 : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set InfNat),
      (∀ Z ∈ ℱ, isV0 Z) ∧ ¬ isV0 (⋃₀ ℱ) ∧ #ℱ = κ}
  addV0 = ℵ₁

/-- Covering number bounded by uniformity for the doughnut null ideal `v₀` (Halbeisen)
[halbeisen-2025-combinatorial-set-theory, Ch. 10, Related Result 74, p. 271; Type A (ZFC)].
Does `cov(v₀) ≤ non(v₀)` hold in ZFC? A doughnut `[a, b]` is the set of infinite `X` with
`a ⊆ X ⊆ b`, where `a ⊆ b` and `b \ a` is infinite; the lower part `a` may be infinite. A set is
completely doughnut null if every doughnut contains a subdoughnut disjoint from it. -/
def DoughnutNullCoveringLeUniformity : Prop :=
  let InfNat := {X : Set ℕ // X.Infinite}
  let inDoughnut (s : Set ℕ) (A : Set ℕ) (X : InfNat) : Prop :=
    s ⊆ X.val ∧ X.val ⊆ A
  let isV0 (Z : Set InfNat) : Prop :=
    ∀ (s : Set ℕ) (A : Set ℕ), (A \ s).Infinite → s ⊆ A →
      ∃ (t : Set ℕ) (B : Set ℕ), s ⊆ t ∧ t ⊆ B ∧ B ⊆ A ∧
        (B \ t).Infinite ∧ ∀ X : InfNat, inDoughnut t B X → X ∉ Z
  let covV0 : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set InfNat),
      (∀ Z ∈ ℱ, isV0 Z) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}
  let nonV0 : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∃ Z : Set InfNat, ¬ isV0 Z ∧ #Z = κ}
  covV0 ≤ nonV0

/-- Characterization of Ramsey MAD coideals via strongly MAD families (Halbeisen)
[halbeisen-2025-combinatorial-set-theory, Ch. 11, Related Result 92, p. 310; Type A (ZFC)].
For every MAD family `𝒜` on `ℕ`, is the coideal `ℱ_𝒜⁺` (sets not covered mod finite by
finitely many members of `𝒜`) a Ramsey (happy/selective) coideal if and only if `𝒜` is
strongly MAD (every countable subset of `ℱ_𝒜⁺` is hit infinitely often by a single `a ∈ 𝒜`)? -/
def MADCoidealRamseyIffStronglyMAD : Prop :=
  ∀ 𝒜 : Set (Set ℕ), CardinalCharacteristics.IsMADFamily 𝒜 →
    let inCoideal (X : Set ℕ) : Prop :=
      ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (X \ ⋃ a ∈ F, a).Infinite
    (∀ f : ℕ → Set ℕ, (∀ n, inCoideal (f n)) → (∀ n, f (n + 1) ⊆ f n) →
      ∃ X : Set ℕ, inCoideal X ∧ ∀ n, (X \ f n).Finite) ↔
    (∀ f : ℕ → Set ℕ, (∀ n, inCoideal (f n)) →
      ∃ a ∈ 𝒜, ∀ n, (a ∩ f n).Infinite)

/-- Existence of a strongly MAD family in ZFC (Halbeisen)
[halbeisen-2025-combinatorial-set-theory, Ch. 11, Related Result 92, p. 310; Type A (ZFC)].
Does there exist in ZFC a strongly MAD family `𝒜` on `ℕ`? -/
def StronglyMADFamilyExistsInZFC : Prop :=
  ∃ 𝒜 : Set (Set ℕ), CardinalCharacteristics.IsMADFamily 𝒜 ∧
    let inCoideal (X : Set ℕ) : Prop :=
      ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (X \ ⋃ a ∈ F, a).Infinite
    ∀ f : ℕ → Set ℕ, (∀ n, inCoideal (f n)) →
      ∃ a ∈ 𝒜, ∀ n, (a ∩ f n).Infinite

/-- Partition distributivity number equals the classical distributivity number `𝔥`
[halbeisen-2025-combinatorial-set-theory, Ch. 26, Related Result 189, p. 565; Type A (ZFC)].
Does the dual (Carlson–Simpson partition) distributivity number `𝔥_part` of infinite
partitions of `ℕ` ordered by coarsening modulo finite equal the classical distributivity number
`𝔥` of `([ℕ]^ω, ⊆*)`? Here `Q` is almost coarser than `P` when all but finitely many blocks of
`Q` are unions of blocks of `P`. -/
def DualMathiasDistributivityEqualsDistributivity : Prop :=
  let hClassical : Cardinal.{0} :=
    let isDenseOpen (D : Set (Set ℕ)) : Prop :=
      (∀ A : Set ℕ, A.Infinite → ∃ B ∈ D, B.Infinite ∧ (B \ A).Finite) ∧
      (∀ A ∈ D, ∀ B : Set ℕ, B.Infinite → (B \ A).Finite → B ∈ D)
    sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set (Set ℕ)),
      (∀ D ∈ ℱ, isDenseOpen D) ∧ (¬ ∃ X : Set ℕ, X.Infinite ∧ ∀ D ∈ ℱ, X ∈ D) ∧ #ℱ = κ}
  let Part := {P : Set (Set ℕ) // P.Infinite ∧ (∀ B ∈ P, B.Nonempty) ∧
    (∀ B ∈ P, ∀ C ∈ P, B ≠ C → Disjoint B C) ∧ ⋃₀ P = univ}
  let coarser (Q P : Part) : Prop :=
    ∃ F : Finset (Set ℕ), ∀ B ∈ Q.val, B ∉ F → ∀ C ∈ P.val, (C ∩ B).Nonempty → C ⊆ B
  let hPart : Cardinal.{0} :=
    let isDenseOpenP (D : Set Part) : Prop :=
      (∀ P : Part, ∃ Q ∈ D, coarser Q P) ∧
      (∀ P ∈ D, ∀ Q : Part, coarser Q P → Q ∈ D)
    sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set Part),
      (∀ D ∈ ℱ, isDenseOpenP D) ∧ (¬ ∃ Q : Part, ∀ D ∈ ℱ, Q ∈ D) ∧ #ℱ = κ}
  hPart = hClassical

/-- Unique P-point up to permutation consistent with `𝔠 ≥ ℵ₃` (Halbeisen)
[halbeisen-2025-combinatorial-set-theory, Ch. 28, pp. 586–597; Type C (Consistency)].
Is it consistent with ZFC and `𝔠 ≥ ℵ₃` that there exists a P-point ultrafilter on `ℕ` and any
two P-point ultrafilters on `ℕ` are Rudin–Keisler isomorphic (via a permutation of `ℕ`)? -/
def UniquePPointConsistentWithContinuumAtLeastAlephThree : Prop :=
  (Cardinal.aleph 3 : Cardinal.{0}) ≤ 𝔠 ∧
  (∃ U : Ultrafilter ℕ, SetTheory.IsPPointUltrafilter U) ∧
  (∀ U V : Ultrafilter ℕ, SetTheory.IsPPointUltrafilter U → SetTheory.IsPPointUltrafilter V →
    ∃ σ : Equiv.Perm ℕ, ∀ A : Set ℕ, A ∈ U ↔ σ '' A ∈ V)

/-- Exactly `ℵ₀` pairwise non-isomorphic Ramsey ultrafilters consistent with `𝔠 ≥ ℵ₃`
[halbeisen-2025-combinatorial-set-theory, Ch. 28, pp. 586–597; Type C (Consistency)].
Is it consistent with ZFC and `𝔠 ≥ ℵ₃` that there are countably infinitely many pairwise
non-isomorphic Ramsey (selective) ultrafilters on `ℕ`? -/
def CountablyManyNonIsoRamseyUltrafiltersWithContinuumAtLeastAlephThree : Prop :=
  (Cardinal.aleph 3 : Cardinal.{0}) ≤ 𝔠 ∧
  ∃ U : ℕ → Ultrafilter ℕ,
    (∀ n, IsSelectiveUltrafilter (U n)) ∧
    (∀ m n, m ≠ n → ¬ ∃ σ : Equiv.Perm ℕ, ∀ A : Set ℕ, A ∈ U m ↔ σ '' A ∈ U n) ∧
    (∀ V : Ultrafilter ℕ, IsSelectiveUltrafilter V →
      ∃ n, ∃ σ : Equiv.Perm ℕ, ∀ A : Set ℕ, A ∈ U n ↔ σ '' A ∈ V)

/-- `non(ℳ) = 𝔠` and `𝔡 = 𝔠` imply a `K`-Lusin set of size `𝔠` (Bartoszyński–Halbeisen)
[halbeisen-2025-combinatorial-set-theory, Ch. 29, pp. 598–604; Type B (Conditional)].
Do `non(ℳ) = 𝔠` and `𝔡 = 𝔠` imply the existence of a `K`-Lusin set of cardinality `𝔠` in
Baire space `ℕ → ℕ` (a set `X` of size `𝔠` meeting every `σ`-compact subset in a countable
set)? -/
def NonMeagreAndDominatingEqContinuumImpliesKLusinSet : Prop :=
  nonMeagre = 𝔠 → dominatingNumber = 𝔠 →
    ∃ X : Set (ℕ → ℕ), #X = 𝔠 ∧
      ∀ K : ℕ → Set (ℕ → ℕ), (∀ n, IsCompact (K n)) →
        (X ∩ ⋃ n, K n).Countable

/-- `Δ¹₂`-Ramsey implies `Σ¹₂`-Ramsey (Halbeisen)
[halbeisen-2025-combinatorial-set-theory, Ch. 26, Related Result 184, p. 564; Type B (Conditional)].
Does the assumption that every `Δ¹₂` subset of `[ℕ]^ω` is completely Ramsey imply that every
`Σ¹₂` subset of `[ℕ]^ω` is completely Ramsey? -/
def DeltaOneTwoRamseyImpliesSigmaOneTwoRamsey : Prop :=
  let InfNat := {s : ℕ → Bool // {n : ℕ | s n = true}.Infinite}
  let toSet (X : InfNat) : Set ℕ := {n : ℕ | X.val n = true}
  let inEllentuck (s : Finset ℕ) (A : Set ℕ) (X : InfNat) : Prop :=
    (↑s : Set ℕ) ⊆ toSet X ∧ toSet X ⊆ (↑s : Set ℕ) ∪ A ∧
      ∀ a ∈ s, ∀ b ∈ toSet X \ ↑s, a < b
  let isCompletelyRamsey (Z : Set InfNat) : Prop :=
    ∀ (s : Finset ℕ) (A : Set ℕ), A.Infinite →
      ∃ B : Set ℕ, B ⊆ A ∧ B.Infinite ∧
        ((∀ X : InfNat, inEllentuck s B X → X ∈ Z) ∨
         (∀ X : InfNat, inEllentuck s B X → X ∉ Z))
  let isSigma12 (Z : Set InfNat) : Prop :=
    ∃ C : Set (InfNat × (ℕ → ℕ)), IsCoanalyticSet C ∧ Z = Prod.fst '' C
  (∀ Z : Set InfNat, isSigma12 Z → isSigma12 Zᶜ → isCompletelyRamsey Z) →
  (∀ Z : Set InfNat, isSigma12 Z → isCompletelyRamsey Z)

/-- Partition reaping number for pairs equals `max(𝔯, 𝔡)` (Halbeisen / Blass)
[halbeisen-2025-combinatorial-set-theory, Ch. 18, p. 436; Type A (ZFC)].
Does the least cardinality `𝔯₂` of a family `ℋ ⊆ [ℕ]^ω` containing an almost homogeneous set
for every 2-coloring of `[ℕ]²` equal `max(𝔯, 𝔡)`? -/
def PartitionReapingNumberEqualsMaxReapingDominating : Prop :=
  let r2 : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∃ ℋ : Set (Set ℕ), #ℋ = κ ∧ (∀ A ∈ ℋ, A.Infinite) ∧
      ∀ c : ℕ → ℕ → Bool, ∃ A ∈ ℋ, ∃ (b : Bool) (F : Finset ℕ),
        ∀ x ∈ A, ∀ y ∈ A, x ∉ F → y ∉ F → x < y → c x y = b}
  r2 = max CardinalCharacteristics.reapingNumber dominatingNumber

/-! ### 8. Miller (1995): Descriptive Set Theory and Forcing -/

/-- Stabilization of abstract Borel rings at a finite level (Miller)
[miller-1995-descriptive-set-theory-forcing, Question 4.4, p. 21; Type A (ZFC)].
Let `R ⊆ P(X)` be a ring of subsets of a set `X` (closed under finite unions and finite
intersections), and define `R₀ = R`, with `R_{n+1}` the countable unions of sets in `R_n` for even
`n` and the countable intersections of sets in `R_n` for odd `n`. If `⋃_{n < ω} R_n` is closed
under countable unions and countable intersections (so equals the `σ`-ring generated by `R`), must
there exist `n < ω` such that `⋃_{k < ω} R_k = R_n`? -/
def AbstractBorelRingUnionStabilizesAtFiniteLevel : Prop :=
  ∀ (X : Type) (R : Set (Set X)),
    (∀ A ∈ R, ∀ B ∈ R, A ∪ B ∈ R) → (∀ A ∈ R, ∀ B ∈ R, A ∩ B ∈ R) →
    let unions (ℱ : Set (Set X)) : Set (Set X) :=
      {A : Set X | ∃ f : ℕ → Set X, (∀ k, f k ∈ ℱ) ∧ A = ⋃ k, f k}
    let inters (ℱ : Set (Set X)) : Set (Set X) :=
      {A : Set X | ∃ f : ℕ → Set X, (∀ k, f k ∈ ℱ) ∧ A = ⋂ k, f k}
    let Rn (n : ℕ) : Set (Set X) :=
      Nat.rec (motive := fun _ => Set (Set X)) R
        (fun k ℱ => if k % 2 = 0 then unions ℱ else inters ℱ) n
    let Romega : Set (Set X) := ⋃ n : ℕ, Rn n
    (∀ f : ℕ → Set X, (∀ k, f k ∈ Romega) → (⋃ k, f k) ∈ Romega ∧ (⋂ k, f k) ∈ Romega) →
    ∃ n : ℕ, Romega = Rn n

/-- Spectrum of countable Borel orders of separable metrizable spaces omitting an intermediate
ordinal (Miller) [miller-1995-descriptive-set-theory-forcing, Question 10.5, p. 39;
Type C (Consistency)]. Is it consistent with ZFC that there exist countable ordinals
`2 < α < β < ω₁` such that some separable metrizable space has Borel order `β`, while no
separable metrizable space has Borel order `α`? -/
def BorelOrderSpectrumOmitsIntermediateCountableOrdinal : Prop :=
  ∃ (ι : Type) (_ : LinearOrder ι) (_ : WellFoundedLT ι) (α β : ι),
    #ι ≤ ℵ₀ ∧ α < β ∧
    (∃ a₀ a₁ : ι, a₀ < a₁ ∧ a₁ < α) ∧
    (∃ (X : Type) (_ : TopologicalSpace X) (L : ι → Set (Set X)),
      SecondCountableTopology X ∧ MetrizableSpace X ∧
      (∀ U : Set X, IsOpen U → ∀ i, U ∈ L i) ∧
      (∀ i, ∀ A : Set X, A ∈ L i ↔
        IsOpen A ∨ ∃ f : ℕ → Set X, (∀ k, ∃ j < i, (f k)ᶜ ∈ L j) ∧ A = ⋃ k, f k) ∧
      (∀ B : Set X, IsBorelSet B → B ∈ L β) ∧
      (∀ j < β, ∃ B : Set X, IsBorelSet B ∧ B ∉ L j)) ∧
    (∀ (Y : Type) [TopologicalSpace Y], SecondCountableTopology Y → MetrizableSpace Y →
      ∀ L : ι → Set (Set Y),
        (∀ i, ∀ A : Set Y, A ∈ L i ↔
          IsOpen A ∨ ∃ f : ℕ → Set Y, (∀ k, ∃ j < i, (f k)ᶜ ∈ L j) ∧ A = ⋃ k, f k) →
        ¬ ((∀ B : Set Y, IsBorelSet B → B ∈ L α) ∧
           (∀ j < α, ∃ B : Set Y, IsBorelSet B ∧ B ∉ L j)))

/-- Spectrum of Borel orders omitting `3` while attaining `4` (Miller)
[miller-1995-descriptive-set-theory-forcing, Question 10.5, p. 39; Type C (Consistency)].
Is it consistent with ZFC that there exists a separable metrizable space of exact Borel order
`4`, while no separable metrizable space has exact Borel order `3`? -/
def BorelOrderSpectrumOmitsThreeWhileAttainingFour : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    SecondCountableTopology X ∧ MetrizableSpace X ∧ HasExactFiniteBorelOrder X 4) ∧
  (∀ (Y : Type) [TopologicalSpace Y],
    SecondCountableTopology Y → MetrizableSpace Y → ¬ HasExactFiniteBorelOrder Y 3)

/-- Finite Borel order spectrum with maximum `3` (Miller)
[miller-1995-descriptive-set-theory-forcing, Question 10.5, p. 39; Type C (Consistency)].
Is it consistent with ZFC that some separable metrizable space has exact Borel order `3`, while
no separable metrizable space has exact finite Borel order `n ≥ 4`? -/
def BorelOrderSpectrumFiniteWithMaxThree : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    SecondCountableTopology X ∧ MetrizableSpace X ∧ HasExactFiniteBorelOrder X 3) ∧
  (∀ (Y : Type) [TopologicalSpace Y] (n : ℕ), 4 ≤ n →
    SecondCountableTopology Y → MetrizableSpace Y → ¬ HasExactFiniteBorelOrder Y n)

/-- Hereditary Borel order `3` space of size `𝔠` implies a Luzin set (Miller)
[miller-1995-descriptive-set-theory-forcing, Ch. 14, p. 58; Type A (ZFC)].
Does the existence of a separable metrizable space of cardinality `𝔠` of hereditary Borel order
`3` (every uncountable subspace has exact Borel order `3`) imply the existence of a Luzin set in
`ℝ`? -/
def HereditaryBorelOrderThreeImpliesLuzinSet : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    SecondCountableTopology X ∧ MetrizableSpace X ∧ #X = 𝔠 ∧
    HasExactFiniteBorelOrder X 3 ∧
    ∀ Y : Set X, ¬ Y.Countable → HasExactFiniteBorelOrder Y 3) →
  SetTheory.ExistsLuzinSet

/-- Existence of a separable metrizable space of Borel order `3` in the random-real constellation
[miller-1995-descriptive-set-theory-forcing, Ch. 15, pp. 63–67; Type C (Consistency)].
Is the existence of a separable metrizable space of exact Borel order `3` consistent with
`cov(𝒩) = ℵ₁`, `non(𝒩) = 𝔠`, `𝔡 = ℵ₁`, and `ℵ₁ < 𝔠`? -/
def RandomModelHasSeparableMetricOfBorelOrderThree : Prop :=
  covNull = ℵ₁ ∧ nonNull = 𝔠 ∧ dominatingNumber = ℵ₁ ∧
  (ℵ₁ : Cardinal.{0}) < (𝔠 : Cardinal.{0}) ∧
  ∃ (X : Type) (_ : TopologicalSpace X),
    SecondCountableTopology X ∧ MetrizableSpace X ∧ HasExactFiniteBorelOrder X 3

/-- Sierpiński set of cardinality `𝔠` implies a separable metrizable space of Borel order `3`
[miller-1995-descriptive-set-theory-forcing, Ch. 15, pp. 63–67; Type C (Consistency)].
Does the existence of a Sierpiński set in `ℝ` of cardinality `𝔠` (meeting every Lebesgue null
set in a countable set) imply the existence of a separable metrizable space of exact Borel
order `3`? The source asks this under the existence of a Sierpiński set; the statement here drops
that hypothesis, so a proof from it shows the statement consistent. -/
def SierpinskiSetImpliesSeparableMetricOfBorelOrderThree : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SecondCountableTopology X ∧ MetrizableSpace X ∧ HasExactFiniteBorelOrder X 3

/-- Sierpiński set of cardinality `𝔠` implies a separable metrizable space of Borel order `3`
[miller-1995-descriptive-set-theory-forcing, Ch. 15, pp. 63–67; Type B (Conditional)]. Does the
existence of a Sierpiński set in `ℝ` of cardinality `𝔠` (meeting every Lebesgue null set in a
countable set) imply the existence of a separable metrizable space of exact Borel order `3`? This is
the question as the source poses it, under the existence of a Sierpiński set; TBE-OP-2612 states the
conclusion alone. It is a model question: a model of the existence of a Sierpiński set in which the
conclusion fails answers it. -/
def SierpinskiSetImpliesSeparableMetricOfBorelOrderThreeConditional : Prop :=
  (∃ S : Set ℝ, #S = 𝔠 ∧ ∀ N : Set ℝ, IsLebesgueNullReal N → (S ∩ N).Countable) →
    SierpinskiSetImpliesSeparableMetricOfBorelOrderThree

/-- Universal `Π¹₁` set for non-Borel `Π¹₁` subsets of Baire space (Mauldin / Miller)
[miller-1995-descriptive-set-theory-forcing, Question 33.8, p. 122; Type A (ZFC)].
Does there exist a coanalytic (`Π¹₁`) set `U ⊆ (ℕ → ℕ) × (ℕ → ℕ)` whose vertical sections are
precisely the non-Borel `Π¹₁` subsets of `ℕ → ℕ`? -/
def UniversalPiOneOneSetForNonBorelPiOneOneSets : Prop :=
  ∃ U : Set ((ℕ → ℕ) × (ℕ → ℕ)), IsCoanalyticSet U ∧
    (∀ x : ℕ → ℕ, IsCoanalyticSet {y | (x, y) ∈ U} ∧ ¬ IsBorelSet {y | (x, y) ∈ U}) ∧
    (∀ A : Set (ℕ → ℕ), IsCoanalyticSet A → ¬ IsBorelSet A →
      ∃ x : ℕ → ℕ, {y | (x, y) ∈ U} = A)

/-- Universal `Π¹₁` set for true `Σ⁰₂` subsets of Baire space (Miller)
[miller-1995-descriptive-set-theory-forcing, Question 33.8, p. 122; Type A (ZFC)].
Does there exist a coanalytic (`Π¹₁`) set `U ⊆ (ℕ → ℕ) × (ℕ → ℕ)` whose vertical sections are
precisely the true `F_σ` (`Σ⁰₂ \ Π⁰₂`) subsets of `ℕ → ℕ`? -/
def UniversalPiOneOneSetForTrueSigmaZeroTwoSets : Prop :=
  let isTrueSigma02 (A : Set (ℕ → ℕ)) : Prop :=
    A ∈ BorelLevelNat 1 ∧ Aᶜ ∉ BorelLevelNat 1
  ∃ U : Set ((ℕ → ℕ) × (ℕ → ℕ)), IsCoanalyticSet U ∧
    (∀ x : ℕ → ℕ, isTrueSigma02 {y | (x, y) ∈ U}) ∧
    (∀ A : Set (ℕ → ℕ), isTrueSigma02 A → ∃ x : ℕ → ℕ, {y | (x, y) ∈ U} = A)

/-- Universal Borel set for true `Σ⁰₂` subsets of Baire space (Miller)
[miller-1995-descriptive-set-theory-forcing, Question 33.8, p. 122; Type A (ZFC)].
Does there exist a Borel set `U ⊆ (ℕ → ℕ) × (ℕ → ℕ)` whose vertical sections are precisely the
true `F_σ` (`Σ⁰₂ \ Π⁰₂`) subsets of `ℕ → ℕ`? -/
def UniversalBorelSetForTrueSigmaZeroTwoSets : Prop :=
  let isTrueSigma02 (A : Set (ℕ → ℕ)) : Prop :=
    A ∈ BorelLevelNat 1 ∧ Aᶜ ∉ BorelLevelNat 1
  ∃ U : Set ((ℕ → ℕ) × (ℕ → ℕ)), IsBorelSet U ∧
    (∀ x : ℕ → ℕ, isTrueSigma02 {y | (x, y) ∈ U}) ∧
    (∀ A : Set (ℕ → ℕ), isTrueSigma02 A → ∃ x : ℕ → ℕ, {y | (x, y) ∈ U} = A)

/-! ### 9. Blass (2003): Combinatorial Cardinal Characteristics of the Continuum -/

/-- Consistency of `𝔲 < 𝔞` in general (Blass)
[blass-2003-combinatorial-cardinal, Sec. 9 & 11, p. 82; Type C (Consistency)].
Is it consistent with ZFC (without restricting `𝔲 = ℵ₁`) that the ultrafilter number `𝔲` is
strictly smaller than the almost disjointness number `𝔞`? -/
def UltrafilterNumberLessThanAlmostDisjointNumber : Prop :=
  ultrafilterNumber < CardinalCharacteristics.almostDisjointNumber

/-- Near Coherence of Filters implies `𝔲 < 𝔤` (Blass)
[blass-2003-combinatorial-cardinal, Sec. 9, Remark after Theorem 9.18, p. 62;
Type B (Conditional)]. Does Near Coherence of Filters (`NCF`) imply `𝔲 < 𝔤`? -/
def NearCoherenceOfFiltersImpliesUltrafilterLessThanGroupwiseDensity : Prop :=
  NCFProp → ultrafilterNumber < groupwiseDensityNumber

/-- Near Coherence of Filters implies the Filter Dichotomy (Blass)
[blass-2003-combinatorial-cardinal, Sec. 9, Remark after Theorem 9.18, p. 62;
Type B (Conditional)]. Does Near Coherence of Filters (`NCF`) imply the Filter Dichotomy? -/
def NearCoherenceOfFiltersImpliesFilterDichotomy : Prop :=
  NCFProp → FilterDichotomyProp

/-- Consistency of the Filter Dichotomy with `𝔠 ≥ ℵ₃` (Blass)
[blass-2003-combinatorial-cardinal, Sec. 9 & 11, pp. 62, 82; Type C (Consistency)].
Is the Filter Dichotomy consistent with ZFC and `𝔠 ≥ ℵ₃`? -/
def FilterDichotomyConsistentWithContinuumAtLeastAlephThree : Prop :=
  (Cardinal.aleph 3 : Cardinal.{0}) ≤ 𝔠 ∧ FilterDichotomyProp

/-- `𝔟 > ℵ₁` implies the existence of a P-point ultrafilter (Blass)
[blass-2003-combinatorial-cardinal, Sec. 9 & 11, pp. 65, 82; Type B (Conditional)].
Does `𝔟 > ℵ₁` imply that there exists a P-point ultrafilter on `ℕ`? -/
def BoundingGtAlephOneImpliesExistsPPoint : Prop :=
  ℵ₁ < boundingNumber → SetTheory.ExistsPPointUltrafilter

/-- `𝔟 = 𝔠` implies the existence of a P-point ultrafilter (Blass)
[blass-2003-combinatorial-cardinal, Sec. 9 & 11, pp. 65, 82; Type B (Conditional)].
Does `𝔟 = 𝔠` imply that there exists a P-point ultrafilter on `ℕ`? -/
def BoundingEqContinuumImpliesExistsPPoint : Prop :=
  boundingNumber = 𝔠 → SetTheory.ExistsPPointUltrafilter

/-- Nonexistence of P-points consistent with `𝔠 ≥ ℵ₃` (Blass)
[blass-2003-combinatorial-cardinal, Sec. 9 & 11, pp. 65, 82; Type C (Consistency)].
Is it consistent with ZFC and `𝔠 ≥ ℵ₃` that there is no P-point ultrafilter on `ℕ`? -/
def NoPPointConsistentWithContinuumAtLeastAlephThree : Prop :=
  (Cardinal.aleph 3 : Cardinal.{0}) ≤ 𝔠 ∧ ¬ SetTheory.ExistsPPointUltrafilter

/-- Existence of a Q-point without any P-point (Blass)
[blass-2003-combinatorial-cardinal, Sec. 9 & 11, pp. 65, 82; Type C (Consistency)].
Is it consistent with ZFC that there exists a Q-point ultrafilter on `ℕ` while no P-point
ultrafilter exists on `ℕ`? -/
def QPointWithoutPPointConsistent : Prop :=
  (∃ U : Ultrafilter ℕ, IsQPointUltrafilter U) ∧ ¬ SetTheory.ExistsPPointUltrafilter

/-- Real-valued reaping number equals the reaping number `𝔯` (Blass)
[blass-2003-combinatorial-cardinal, Sec. 3, p. 13; Type A (ZFC)].
Does `𝔯 = 𝔯_ℝ` hold in ZFC, where `𝔯_ℝ` is the least cardinality of a family `ℱ ⊆ [ℕ]^ω` such
that every bounded real sequence `f : ℕ → ℝ` converges along some member `A ∈ ℱ`? -/
def RealReapingNumberEqualsReapingNumber : Prop :=
  let rReal : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℕ), #ℱ = κ ∧ (∀ A ∈ ℱ, A.Infinite) ∧
      ∀ f : ℕ → ℝ, (∃ M : ℝ, ∀ n, |f n| ≤ M) →
        ∃ A ∈ ℱ, ∃ L : ℝ, ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ∈ A, N ≤ n → |f n - L| < ε}
  rReal = CardinalCharacteristics.reapingNumber

/-- Hindman partition number equals `min(𝔟, 𝔰)` (Blass)
[blass-2003-combinatorial-cardinal, Sec. 3, pp. 11–12; Type A (ZFC)].
Does the Hindman partition cardinal `𝔥𝔦𝔫𝔡` (least cardinality of a family of 2-colorings of `ℕ`
admitting no common infinite set whose finite nonempty subset sums are almost monochromatic)
equal `min(𝔟, 𝔰)`? -/
def HindmanNumberEqualsMinBoundingSplitting : Prop :=
  let finiteSums (A : Set ℕ) : Set ℕ :=
    {m : ℕ | ∃ F : Finset ℕ, F.Nonempty ∧ (↑F : Set ℕ) ⊆ A ∧ F.sum id = m}
  let hindNumber : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∃ 𝒞 : Set (ℕ → Bool), #𝒞 = κ ∧
      ¬ ∃ A : Set ℕ, A.Infinite ∧ ∀ c ∈ 𝒞, ∃ (b : Bool) (N : ℕ),
        ∀ m ∈ finiteSums (A \ Iio N), c m = b}
  hindNumber = min boundingNumber splittingNumber

/-- Consistency of `𝔭 < 𝔥𝔦𝔫𝔡` (Blass)
[blass-2003-combinatorial-cardinal, Sec. 3, p. 12; Type C (Consistency)].
Is it consistent with ZFC that the Hindman partition cardinal `𝔥𝔦𝔫𝔡` is strictly larger than the
pseudo-intersection number `𝔭`? -/
def HindmanNumberStrictlyGtPseudoIntersectionConsistent : Prop :=
  let finiteSums (A : Set ℕ) : Set ℕ :=
    {m : ℕ | ∃ F : Finset ℕ, F.Nonempty ∧ (↑F : Set ℕ) ⊆ A ∧ F.sum id = m}
  let hindNumber : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∃ 𝒞 : Set (ℕ → Bool), #𝒞 = κ ∧
      ¬ ∃ A : Set ℕ, A.Infinite ∧ ∀ c ∈ 𝒞, ∃ (b : Bool) (N : ℕ),
        ∀ m ∈ finiteSums (A \ Iio N), c m = b}
  CardinalCharacteristics.pseudoIntersectionNumber < hindNumber

/-- Galvin–Prikry / Silver partition number equals `min(𝔟, 𝔰)` (Blass)
[blass-2003-combinatorial-cardinal, Sec. 3, pp. 11–12; Type A (ZFC)].
Does the least cardinality `𝔭𝔞𝔯_GP` of a family of clopen 2-colorings of `[ℕ]^ω` admitting no
common infinite set `A` whose infinite subsets are eventually monochromatic equal `min(𝔟, 𝔰)`? -/
def GalvinPrikryNumberEqualsMinBoundingSplitting : Prop :=
  let InfNat := {s : ℕ → Bool // {n : ℕ | s n = true}.Infinite}
  let toSet (X : InfNat) : Set ℕ := {n : ℕ | X.val n = true}
  let parGP : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∃ 𝒞 : Set (Set InfNat), #𝒞 = κ ∧ (∀ U ∈ 𝒞, IsClopen U) ∧
      ¬ ∃ A : Set ℕ, A.Infinite ∧ ∀ U ∈ 𝒞, ∃ N : ℕ,
        (∀ X : InfNat, toSet X ⊆ A \ Iio N → X ∈ U) ∨
        (∀ X : InfNat, toSet X ⊆ A \ Iio N → X ∉ U)}
  parGP = min boundingNumber splittingNumber

/-- Countable cofinality of the reaping number `𝔯` (Blass)
[blass-2003-combinatorial-cardinal, Sec. 3 & 11; Type C (Consistency)].
Is it consistent with ZFC that the reaping number `𝔯` has countable cofinality (`cf(𝔯) = ℵ₀`)? -/
def CofReapingNumberCountableConsistent : Prop :=
  CardinalCharacteristics.reapingNumber.ord.cof = ℵ₀

/-- Countable cofinality of the ultrafilter number `𝔲` (Blass)
[blass-2003-combinatorial-cardinal, Sec. 9 & 11; Type C (Consistency)].
Is it consistent with ZFC that the ultrafilter number `𝔲` has countable cofinality
(`cf(𝔲) = ℵ₀`)? -/
def CofUltrafilterNumberCountableConsistent : Prop :=
  ultrafilterNumber.ord.cof = ℵ₀

/-- Countable cofinality of the independence number `𝔦` (Blass)
[blass-2003-combinatorial-cardinal, Sec. 8 & 11; Type C (Consistency)].
Is it consistent with ZFC that the independence number `𝔦` has countable cofinality
(`cf(𝔦) = ℵ₀`)? -/
def CofIndependenceNumberCountableConsistent : Prop :=
  independenceNumber.ord.cof = ℵ₀

/-- Prediction number equals the dominating number `𝔡` (Blass)
[blass-2003-combinatorial-cardinal, Sec. 10, p. 79; Type A (ZFC)].
Does the prediction number `𝔳` (least cardinality of a family of predictors such that every
function `ℕ → ℕ` is predicted infinitely often by some predictor in the family) equal `𝔡`? -/
def PredictionNumberEqualsDominatingNumber : Prop :=
  let predicts (π : List ℕ → ℕ) (f : ℕ → ℕ) : Prop :=
    ∀ N : ℕ, ∃ n ≥ N, π ((List.range n).map f) = f n
  let predNumber : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∃ P : Set (List ℕ → ℕ), #P = κ ∧
      ∀ f : ℕ → ℕ, ∃ π ∈ P, predicts π f}
  predNumber = dominatingNumber

/-- Binary prediction number equals the full prediction number `𝔳` (Blass)
[blass-2003-combinatorial-cardinal, Sec. 10, p. 79; Type A (ZFC)].
Does the binary prediction number `𝔳₂` (for predictors on `ℕ → Bool`) equal the full prediction
number `𝔳` (for predictors on `ℕ → ℕ`)? A predictor is a pair `(D, π)` with `D ⊆ ℕ` infinite; it
predicts `f` when `π (f ↾ n) = f n` for all but finitely many `n ∈ D`. -/
def BinaryPredictionNumberEqualsPredictionNumber : Prop :=
  let predNumber : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∃ P : Set (Set ℕ × (List ℕ → ℕ)), #P = κ ∧
      (∀ p ∈ P, p.1.Infinite) ∧
      ∀ f : ℕ → ℕ, ∃ p ∈ P, ∀ᶠ n in atTop, n ∈ p.1 → p.2 ((List.range n).map f) = f n}
  let predTwo : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∃ P : Set (Set ℕ × (List Bool → Bool)), #P = κ ∧
      (∀ p ∈ P, p.1.Infinite) ∧
      ∀ f : ℕ → Bool, ∃ p ∈ P, ∀ᶠ n in atTop, n ∈ p.1 → p.2 ((List.range n).map f) = f n}
  predTwo = predNumber

/-- Finite-set evasion number equals `non(ℳ)` (Blass)
[blass-2003-combinatorial-cardinal, Sec. 10, pp. 72–79; Type A (ZFC)].
Does the finite-set evasion number `𝔢_fin` (least cardinality of a family `ℱ ⊆ ℕ → ℕ` such that
no finite-valued predictor `π : List ℕ → Finset ℕ` predicts every `f ∈ ℱ` infinitely often)
equal `non(ℳ)`? -/
def FiniteEvasionNumberEqualsNonMeagre : Prop :=
  let eFin : Cardinal.{0} :=
    sInf {κ : Cardinal.{0} | ∃ ℱ : Set (ℕ → ℕ), #ℱ = κ ∧
      ∀ π : List ℕ → Finset ℕ, ∃ f ∈ ℱ, ∃ N : ℕ, ∀ n ≥ N, f n ∉ π ((List.range n).map f)}
  eFin = nonMeagre

/-! ### 10. Zapletal (2008): Forcing Idealized -/

/-- Product of two proper Borel-generated idealized forcings is proper (Zapletal)
[zapletal-2008-forcing-idealized, Question 5.2.1, p. 246; Type A (ZFC)].
If `I` and `J` are Borel-generated `σ`-ideals on Polish spaces `X, Y` whose quotient forcings
`P_I` and `P_J` are proper, must the product forcing `P_I × P_J` be proper? -/
def ProductOfTwoProperBorelIdealForcingsIsProper : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    (I : Set (Set X)) (J : Set (Set Y)),
    IsPolishSpace X → IsPolishSpace Y →
    IsBorelSigmaIdeal I → IsBorelSigmaIdeal J →
    IsProperIdealForcing X I → IsProperIdealForcing Y J →
    let P := IdealPoset X I × IdealPoset Y J
    let le (p q : P) : Prop := IdealLe p.1 q.1 ∧ IdealLe p.2 q.2
    ∀ 𝒟 : Set (Set P),
      (∀ D ∈ 𝒟, (∀ p : P, ∃ d ∈ D, le d p) ∧ (∀ d ∈ D, ∀ q : P, le q d → q ∈ D)) →
      ∃ F : List (P ⊕ Set P) → P ⊕ Set P,
        ∀ M : Set (P ⊕ Set P), M.Countable →
          (∀ l : List (P ⊕ Set P), (∀ x ∈ l, x ∈ M) → F l ∈ M) →
          ∀ p : P, Sum.inl p ∈ M →
            ∃ q : P, le q p ∧ ∀ D ∈ 𝒟, Sum.inr D ∈ M →
              ∀ r : P, le r q → ∃ d ∈ D, Sum.inl d ∈ M ∧ ∃ w : P, le w r ∧ le w d

/-- A specific candidate for Zapletal's side-by-side product problem (Question 5.2.2,
p. 240). Are positive rectangles dense modulo the ideal from Definition 5.2.4? -/
def ProductIdealCrossProductEqualsFubiniForProperIdeals : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    (I : Set (Set X)) (J : Set (Set Y)),
    IsPolishSpace X → IsPolishSpace Y →
    IsBorelSigmaIdeal I → IsBorelSigmaIdeal J →
    IsProperIdealForcing X I → IsProperIdealForcing Y J →
    let K : Set (Set (X × Y)) :=
      {S | ∃ D : ℕ → Set (X × Y),
        (∀ n, IsBorelSet (D n) ∧ ((∀ x, {y | (x, y) ∈ D n} ∈ J) ∨
          (∀ y, {x | (x, y) ∈ D n} ∈ I))) ∧ S ⊆ ⋃ n, D n}
    ∀ C : Set (X × Y), IsBorelSet C → C ∉ K →
      ∃ (B₁ : Set X) (B₂ : Set Y), IsBorelSet B₁ ∧ B₁ ∉ I ∧ IsBorelSet B₂ ∧ B₂ ∉ J ∧
        (B₁ ×ˢ B₂) \ C ∈ K

/-- Projective complexity of the set of proper idealized forcings (Zapletal)
[zapletal-2008-forcing-idealized, Question 7.1.1, p. 309; Type A (ZFC)].
For an analytic set `A ⊆ (ℕ → Bool) × (ℕ → Bool) × (ℕ → Bool)`, where each `x` generates the
`σ`-ideal `I_x` on `ℕ → Bool` generated by `{z | (x, y, z) ∈ A}` as `y` varies, must the set
`{x : P_{I_x} is proper}` be projective? -/
def ProperIdealForcingSetIsProjective : Prop :=
  let C := ℕ → Bool
  ∀ A : Set (C × C × C), IsAnalyticSet A →
    let Ix (x : C) : Set (Set C) :=
      {S | ∃ y : ℕ → C, S ⊆ ⋃ n, {z : C | (x, y n, z) ∈ A}}
    IsProjectiveSet {x : C | IsSigmaIdealOn (Ix x) ∧ IsProperIdealForcing C (Ix x)}

/-- Strictly decreasing nonstabilizing intersection of Borel-generated `σ`-ideals
[zapletal-2008-forcing-idealized, Question 7.1.2, p. 309; Type A (ZFC)].
If `I_0 ⊇ I_1 ⊇ ⋯` is a decreasing sequence of Borel-generated `σ`-ideals on a Polish space `X`
with `I = ⋂_n I_n` never stabilizing (for every `I`-positive Borel `B` and every `n : ℕ` there
exists an `I`-positive Borel `C ⊆ B` with `C ∈ I_n`), must `P_I` fail to be proper (in particular
collapse `𝔠` to `ℵ₀`)? -/
def DecreasingNonstabilizingIntersectionProperIdealsCollapsesOmegaOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Is : ℕ → Set (Set X)),
    IsPolishSpace X →
    (∀ n, IsBorelSigmaIdeal (Is n)) →
    (∀ n, Is (n + 1) ⊆ Is n) →
    let I : Set (Set X) := ⋂ n, Is n
    (∀ B : Set X, IsBorelSet B → B ∉ I →
      ∀ n : ℕ, ∃ C : Set X, IsBorelSet C ∧ C ⊆ B ∧ C ∈ Is n ∧ C ∉ I) →
    ¬ IsProperIdealForcing X I

/-- Inhomogeneity of 2-dimensional Hausdorff measure idealized forcing in `ℝ³` (Zapletal)
[zapletal-2008-forcing-idealized, Question 7.1.3, p. 309; Type A (ZFC)].
Let `I` be the `σ`-ideal on `ℝ³` generated by subsets of finite 2-dimensional Hausdorff measure.
Is the quotient forcing `P_I` not weakly homogeneous (there exist two `I`-positive Borel sets
`B₁, B₂` with no compatible automorphism of `P_I` sending `B₁` to meet `B₂`)? -/
def TwoDimHausdorffMeasureIdealForcingInhomogeneous : Prop :=
  let R3 := Fin 3 → ℝ
  let finiteH2 (A : Set R3) : Prop :=
    ∃ M : ℝ, ∀ δ : ℝ, 0 < δ → ∃ (c : ℕ → R3) (r : ℕ → ℝ),
      (∀ n, 0 < r n ∧ r n < δ) ∧ A ⊆ ⋃ n, Metric.ball (c n) (r n) ∧
      ∀ k : ℕ, (Finset.range k).sum (fun n => (r n) ^ 2) ≤ M
  let I : Set (Set R3) :=
    {S | ∃ f : ℕ → Set R3, (∀ n, finiteH2 (f n)) ∧ S ⊆ ⋃ n, f n}
  ∃ B₁ B₂ : IdealPoset R3 I,
    ∀ φ : IdealPoset R3 I → IdealPoset R3 I,
      Bijective φ → (∀ p q, IdealLe p q ↔ IdealLe (φ p) (φ q)) →
      ¬ ∃ w : IdealPoset R3 I, IdealLe w (φ B₁) ∧ IdealLe w B₂

/-- Orthogonality witnessed by rectangles and separating sets in a given class
(Zapletal, Definition 3.2.3). -/
abbrev HasIdealOrthogonality {X Y : Type} (I : Set (Set X)) (J : Set (Set Y))
    (leftClass : Set X → Prop) (rightClass : Set Y → Prop)
    (productClass : Set (X × Y) → Prop) : Prop :=
  ∃ (B : Set X) (C : Set Y) (D : Set (X × Y)), B ∉ I ∧ C ∉ J ∧
    leftClass B ∧ rightClass C ∧ productClass D ∧ D ⊆ B ×ˢ C ∧
    (∀ x ∈ B, {y ∈ C | (x, y) ∈ D} ∈ J) ∧
    ∀ y ∈ C, {x ∈ B | (x, y) ∉ D} ∈ I

/-- Zapletal, Question 7.2.1 (p. 303). Can Borel and universally Baire orthogonality differ
for two ideals whose associated forcing notions are proper? -/
def OrthogonalityEquivUniversallyBaireOrthogonalityForProperIdeals : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y)
    (I : Set (Set X)) (J : Set (Set Y)),
    IsPolishSpace X ∧ IsPolishSpace Y ∧ IsBorelSigmaIdeal I ∧ IsBorelSigmaIdeal J ∧
    IsProperIdealForcing X I ∧ IsProperIdealForcing Y J ∧
    HasIdealOrthogonality I J IsUniversallyBaire IsUniversallyBaire IsUniversallyBaire ∧
    ¬ HasIdealOrthogonality I J IsBorelSet IsBorelSet IsBorelSet

/-- Zapletal, Question 7.2.1 (p. 303), for the special case of the `E₀`-ideal. -/
def OrthogonalityToEZeroEquivUniversallyBaireOrthogonality : Prop :=
  let Y := ℕ → Bool
  let E0 (x y : Y) : Prop := {n : ℕ | x n ≠ y n}.Finite
  let isSmoothBorel (B : Set Y) : Prop :=
    IsBorelSet B ∧ ∃ f : Y → Y, (∀ U : Set Y, IsOpen U → IsBorelSet (f ⁻¹' U)) ∧
      ∀ x ∈ B, ∀ y ∈ B, E0 x y ↔ f x = f y
  let IE0 : Set (Set Y) :=
    {S | ∃ f : ℕ → Set Y, (∀ n, isSmoothBorel (f n)) ∧ S ⊆ ⋃ n, f n}
  ∃ (X : Type) (_ : TopologicalSpace X) (I : Set (Set X)),
    IsPolishSpace X ∧ IsBorelSigmaIdeal I ∧ IsProperIdealForcing X I ∧
    HasIdealOrthogonality I IE0 IsUniversallyBaire IsUniversallyBaire IsUniversallyBaire ∧
    ¬ HasIdealOrthogonality I IE0 IsBorelSet IsBorelSet IsBorelSet

/-- Under `CH`, existence of a proper definable ideal preserving Ramsey ultrafilters but not all
P-points (Zapletal) [zapletal-2008-forcing-idealized, Question 7.2.2, p. 310;
Type B (Conditional)]. Under `CH`, does there exist a Borel-generated `σ`-ideal `I` on `2^ℕ`
such that `P_I` is proper, preserves every Ramsey ultrafilter (for every `I`-positive Borel `B`
and Borel map `f : B → P(ℕ)` into sets in `U`, some `I`-positive Borel `C ⊆ B` has a single
pseudo-intersection in `U`), yet fails this preservation property for some P-point ultrafilter? -/
def CHDefinableProperIdealPreservesRamseyNotAllPPoints : Prop :=
  let C := ℕ → Bool
  CHProp →
    ∃ I : Set (Set C), IsBorelSigmaIdeal I ∧ IsProperIdealForcing C I ∧
      (∀ U : Ultrafilter ℕ, IsSelectiveUltrafilter U →
        ∀ (B : Set C), IsBorelSet B → B ∉ I →
          ∀ f : C → Set ℕ, (∀ n, IsBorelSet {x : C | n ∈ f x}) → (∀ x ∈ B, f x ∈ U) →
            ∃ A ∈ U, {x : C | x ∈ B ∧ (A \ f x).Finite} ∉ I) ∧
      (∃ U : Ultrafilter ℕ, SetTheory.IsPPointUltrafilter U ∧
        ∃ (B : Set C), IsBorelSet B ∧ B ∉ I ∧
          ∃ f : C → Set ℕ, (∀ n, IsBorelSet {x : C | n ∈ f x}) ∧ (∀ x ∈ B, f x ∈ U) ∧
            ∀ A ∈ U, {x : C | x ∈ B ∧ (A \ f x).Finite} ∈ I)

/-- Every proper `ω^ω`-bounding Lebesgue-preserving ideal agrees on Borel sets with a polar ideal
[zapletal-2008-forcing-idealized, Question 7.2.3, p. 310; §3.5 p. 61; §3.6 p. 65; Type A (ZFC)].
If `I` is a Borel-generated `σ`-ideal on a Polish space `X` such that `P_I` is proper,
`ω^ω`-bounding, and preserves outer Lebesgue measure, must there exist a polar `σ`-ideal `J`
(generated by a family of finite Borel probability measures `μ` assigning `μ(A) = 0`, or
equivalently a `σ`-ideal whose positive Borel sets carry probability measures vanishing on `J`)
with the exact same Borel sets as `I`? -/
def BoundingLebesguePreservingProperIdealIsPolar : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (I : Set (Set X)),
    IsPolishSpace X → IsBorelSigmaIdeal I →
    IsProperIdealForcing X I → IsBoundingIdealForcing X I →
    PreservesLebesgueMeasureIdeal X I →
    ∀ B : Set X, IsBorelSet B → B ∉ I →
      ∃ μ : Set X → ℝ,
        (∀ A, IsBorelSet A → 0 ≤ μ A) ∧ μ ∅ = 0 ∧ μ B = 1 ∧ μ Bᶜ = 0 ∧
        (∀ A ∈ I, IsBorelSet A → μ A = 0) ∧
        (∀ f : ℕ → Set X, (∀ n, IsBorelSet (f n)) → (∀ i j, i ≠ j → Disjoint (f i) (f j)) →
          Tendsto (fun k => (Finset.range k).sum (fun n => μ (f n))) atTop (𝓝 (μ (⋃ n, f n))))

/-- Product of Solovay random forcing with itself has a `Π¹₁`-on-`Σ¹₁` `σ`-ideal (Zapletal)
[zapletal-2008-forcing-idealized, Question 7.2.4, p. 310; Type A (ZFC)].
Let `I` be the Borel-generated `σ`-ideal on `[0, 1] × [0, 1]` associated with the side-by-side
product of Solovay random forcing with itself (characterized via the unique `σ`-homomorphism from
the Borel algebra of `ℝ × ℝ` into the regular-open complete Boolean algebra of `P_Random × P_Random`
sending open rectangles `U₁ × U₂` to the regular-open cut of conditions contained mod null in
`U₁ × U₂`). For every analytic set `A ⊆ (ℕ → ℕ) × (ℝ × ℝ)`, is
`{x : ℕ → ℕ | {p | (x, p) ∈ A} ∈ I}` coanalytic (`Π¹₁`)? -/
def ProductSolovayForcingIdealIsPiOneOneOnSigmaOneOne : Prop :=
  let PosBorel := {B : Set ℝ // IsBorelSet B ∧ B ⊆ Icc 0 1 ∧ ¬ IsLebesgueNullReal B}
  let Q := PosBorel × PosBorel
  let leQ (p q : Q) : Prop :=
    IsLebesgueNullReal (p.1.val \ q.1.val) ∧ IsLebesgueNullReal (p.2.val \ q.2.val)
  let regClos (S : Set Q) : Set Q :=
    {p : Q | ∀ q : Q, leQ q p → ∃ r : Q, leQ r q ∧ r ∈ S}
  let regCompl (U : Set Q) : Set Q :=
    {p : Q | ∀ q : Q, leQ q p → q ∉ U}
  let isBorelHom (h : Set (ℝ × ℝ) → Set Q) : Prop :=
    (∀ B, IsBorelSet B → h B = regClos (h B)) ∧
    (∀ U₁ U₂ : Set ℝ, IsOpen U₁ → IsOpen U₂ →
      h (U₁ ×ˢ U₂) = regClos {p : Q |
        IsLebesgueNullReal (p.1.val \ U₁) ∧ IsLebesgueNullReal (p.2.val \ U₂)}) ∧
    (∀ B, IsBorelSet B → h Bᶜ = regCompl (h B)) ∧
    (∀ f : ℕ → Set (ℝ × ℝ), (∀ n, IsBorelSet (f n)) →
      h (⋃ n, f n) = regClos (⋃ n, h (f n)))
  let I : Set (Set (ℝ × ℝ)) :=
    {S | ∃ B : Set (ℝ × ℝ), IsBorelSet B ∧ S ⊆ B ∧ ∀ h, isBorelHom h → h B = ∅}
  ∀ A : Set ((ℕ → ℕ) × (ℝ × ℝ)), IsAnalyticSet A →
    IsCoanalyticSet {x : ℕ → ℕ | {p : ℝ × ℝ | (x, p) ∈ A} ∈ I}

/-- Every positive Borel set for a ccc `σ`-ideal contains a positive closed set modulo the ideal
[zapletal-2008-forcing-idealized, Question 7.2.6, p. 310; Type A (ZFC)].
If `I` is a Borel-generated `σ`-ideal on a Polish space `X` such that `P_I` satisfies the
countable chain condition, must every `I`-positive Borel set `B` admit a closed set `F ∉ I`
such that `F \ B ∈ I`? -/
def CccSigmaIdealPositiveBorelContainsPositiveClosedModIdeal : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (I : Set (Set X)),
    IsPolishSpace X → IsBorelSigmaIdeal I →
    (∀ A : Set (IdealPoset X I),
      (∀ p ∈ A, ∀ q ∈ A, p ≠ q → p.val ∩ q.val ∈ I) → A.Countable) →
    ∀ B : Set X, IsBorelSet B → B ∉ I →
      ∃ F : Set X, IsClosed F ∧ F ∉ I ∧ F \ B ∈ I

/-- Universally Baire porosity `σ`-ideal is generated by a universally Baire porosity (Zapletal)
[zapletal-2008-forcing-idealized, Question 7.3.1, p. 310; Type A (ZFC)].
If `I` is a `σ`-ideal on a Polish space `X` generated by an abstract porosity relation (where a
set `A` is porous iff every open `U` meeting `A` contains a nonempty open `V ⊆ U \ A` paired by
the porosity) and the code of `I`-small compact sets is universally Baire, must `I` be generated
by a universally Baire porosity? -/
def UniversallyBairePorosityIdealHasUniversallyBairePorosity : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (I : Set (Set X)),
    IsPolishSpace X → IsBorelSigmaIdeal I →
    (∃ P : Set X → Set X → Prop,
      (∀ U V, P U V → IsOpen U ∧ IsOpen V ∧ V.Nonempty ∧ V ⊆ U) ∧
      (∀ S : Set X, S ∈ I ↔ ∃ f : ℕ → Set X, S ⊆ ⋃ n, f n ∧
        ∀ n, ∀ U : Set X, IsOpen U → (U ∩ f n).Nonempty →
          ∃ V : Set X, P U V ∧ Disjoint V (f n))) →
    (∀ K : Set X, IsUniversallyBaire K →
      ∃ B : Set X, IsBorelSet B ∧ symmDiff K B ∈ I) →
    ∃ (base : ℕ → Set X), (∀ n, IsOpen (base n) ∧ (base n).Nonempty) ∧
      (∀ U : Set X, IsOpen U → U = ⋃ n ∈ {k | base k ⊆ U}, base n) ∧
      ∃ P : ℕ → ℕ → Prop,
        (∀ m n, P m n → base n ⊆ base m) ∧
        ∀ S : Set X, S ∈ I ↔ ∃ f : ℕ → Set X, S ⊆ ⋃ k, f k ∧
          ∀ k, ∀ m, (base m ∩ f k).Nonempty → ∃ n, P m n ∧ Disjoint (base n) (f k)

/-- Metric porosity `σ`-ideal on `[0, 1]` preserves outer Lebesgue measure (Zapletal)
[zapletal-2008-forcing-idealized, Question 7.3.3, p. 311; §3.6 Ex. 3.6.9, p. 67; Type A (ZFC)].
Let `I` be the `σ`-ideal of metrically `σ`-porous subsets of `[0, 1]` (countable unions of sets
`A` where every `x ∈ A` has a constant `c > 0` and arbitrarily small `r > 0` with an open ball
of radius `c · r` inside `(x - r, x + r) \ A`). Does `P_I` preserve outer Lebesgue measure? -/
def MetricPorosityIdealOnUnitIntervalPreservesLebesgueMeasure : Prop :=
  let isPorous (A : Set ℝ) : Prop :=
    ∀ x ∈ A, ∃ c : ℝ, 0 < c ∧ ∀ ε : ℝ, 0 < ε →
      ∃ r : ℝ, 0 < r ∧ r < ε ∧ ∃ y : ℝ, Ioo (y - c * r) (y + c * r) ⊆ Ioo (x - r) (x + r) \ A
  let I : Set (Set (Icc (0 : ℝ) 1)) :=
    {S | ∃ f : ℕ → Set ℝ, (∀ n, isPorous (f n)) ∧ Subtype.val '' S ⊆ ⋃ n, f n}
  PreservesLebesgueMeasureIdeal (Icc (0 : ℝ) 1) I

/-- The *Newtonian capacity* of a compact subset `K ⊆ ℝ³` (in `ℝ≥0∞`): the supremum of total mass
`μ(ℝ³)` over all Borel measures `μ` supported on `K` (`μ Kᶜ = 0`) whose Newtonian energy
`∬ |x - y|⁻¹ dμ(y) dμ(x)` is at most `1`. Note that `(edist x x)⁻¹ = ⊤` in `ENNReal`, so any
measure with an atom has infinite energy. -/
noncomputable def newtonianCompactCapacity (K : Set (Fin 3 → ℝ)) : ENNReal :=
  ⨆ (μ : MeasureTheory.Measure (Fin 3 → ℝ)) (_ : μ Kᶜ = 0)
    (_ : ∫⁻ x, ∫⁻ y, (edist x y)⁻¹ ∂μ ∂μ ≤ 1), μ univ

/-- The *inner Newtonian capacity* of a subset `A ⊆ ℝ³`: the supremum of `newtonianCompactCapacity`
over compact subsets `K ⊆ A`. -/
noncomputable def newtonianInnerCapacity (A : Set (Fin 3 → ℝ)) : ENNReal :=
  ⨆ (K : Set (Fin 3 → ℝ)) (_ : IsCompact K) (_ : K ⊆ A), newtonianCompactCapacity K

/-- The *outer (Choquet) Newtonian capacity* of a subset `A ⊆ ℝ³`: the infimum of
`newtonianInnerCapacity` over open supersets `U ⊇ A`. -/
noncomputable def newtonianOuterCapacity (A : Set (Fin 3 → ℝ)) : ENNReal :=
  ⨅ (U : Set (Fin 3 → ℝ)) (_ : IsOpen U) (_ : A ⊆ U), newtonianInnerCapacity U

/-- Newtonian capacity on the closed unit ball of `ℝ³` is Ramsey (Zapletal)
[zapletal-2008-forcing-idealized, Question 7.3.5, p. 311; §4.3, p. 153; Type A (ZFC)].
Is the Newtonian capacity `c` restricted to the closed unit ball of `ℝ³` a Ramsey capacity: for
all `ε, δ > 0` and every sequence `A : ℕ → Set B` of subsets of the unit ball with `c(A n) < ε`,
do there exist `m ≠ n` such that `c(A m ∪ A n) < ε + δ`? -/
def NewtonianCapacityOnUnitBallIsRamsey : Prop :=
  ∀ (ε δ : ℝ), 0 < ε → 0 < δ →
    ∀ A : ℕ → Set (Fin 3 → ℝ),
      (∀ n, A n ⊆ {p : Fin 3 → ℝ | dist p 0 ≤ 1}) →
      (∀ n, newtonianOuterCapacity (A n) < ENNReal.ofReal ε) →
      ∃ m n : ℕ, m ≠ n ∧ newtonianOuterCapacity (A m ∪ A n) < ENNReal.ofReal (ε + δ)

/-- Borel inner regularity of Newtonian capacity on `ℝ³` (Zapletal)
[zapletal-2008-forcing-idealized, Question 7.3.6, p. 311; Type C (Consistency)].
Is it consistent (without large cardinals, in `ZF + DC`) that every subset `A ⊆ ℝ³` contains a
Borel subset `B ⊆ A` of the same Newtonian capacity? -/
def NewtonianCapacityBorelInnerRegularityEquiconsistentWithZFC : Prop :=
  ∀ A : Set (Fin 3 → ℝ),
    ∃ B : Set (Fin 3 → ℝ),
      IsBorelSet B ∧ B ⊆ A ∧ newtonianOuterCapacity B = newtonianOuterCapacity A

/-- Pavement submeasure forcing adds no Cohen real (Zapletal)
[zapletal-2008-forcing-idealized, Question 7.3.7, p. 311; Type A (ZFC)].
For every lower semicontinuous submeasure `φ` on open subsets of a Polish space `X` inducing
the pavement `σ`-ideal `I_φ` (countable unions of sets of `φ`-outer submeasure `0`), does the
quotient forcing `P_{I_φ}` fail to add a Cohen real (i.e., there is no `I_φ`-positive Borel set
`B` and Borel map `f : B → (ℕ → Bool)` whose preimage of every meagre set lies in `I_φ`)? -/
def PavementSubmeasureForcingAddsNoCohenReal : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (φ : Set X → ℝ),
    IsPolishSpace X →
    (∀ U, 0 ≤ φ U) → φ ∅ = 0 →
    (∀ U V, U ⊆ V → φ U ≤ φ V) →
    (∀ U V, φ (U ∪ V) ≤ φ U + φ V) →
    (∀ f : ℕ → Set X, (∀ n, IsOpen (f n)) → (∀ n, f n ⊆ f (n + 1)) →
      ∀ r : ℝ, r < φ (⋃ n, f n) → ∃ n, r < φ (f n)) →
    let Iφ : Set (Set X) :=
      {S | ∃ A : ℕ → Set X, S ⊆ ⋃ n, A n ∧
        ∀ n, ∀ ε : ℝ, 0 < ε → ∃ U : Set X, IsOpen U ∧ A n ⊆ U ∧ φ U < ε}
    IsSigmaIdealOn Iφ →
    ∀ B : Set X, IsBorelSet B → B ∉ Iφ →
      ∀ f : X → (ℕ → Bool), (∀ U : Set (ℕ → Bool), IsOpen U → IsBorelSet (f ⁻¹' U)) →
        ∃ M : Set (ℕ → Bool), IsMeagre M ∧ (B ∩ f ⁻¹' M) ∉ Iφ

/-- Gauss null ideal forcing on every separable Banach space is proper (Zapletal)
[zapletal-2008-forcing-idealized, Question 7.3.8, p. 311; §3.6 Ex. 3.6.8, p. 67; Type A (ZFC)].
For every separable real Banach space `E` and the `σ`-ideal `I` of Gauss null Borel subsets of
`E` (subsets of measure `0` under every nondegenerate centered Gaussian probability measure on
`E`), is the quotient forcing `P_I` proper? -/
def GaussNullIdealForcingOnSeparableBanachSpaceProper : Prop :=
  ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E],
    SeparableSpace E →
    letI : MeasurableSpace E := borel E
    let isGaussMeasure (μ : MeasureTheory.Measure E) : Prop :=
      MeasureTheory.IsProbabilityMeasure μ ∧
      ∀ φ : E →L[ℝ] ℝ, φ ≠ 0 →
        ∃ v : NNReal, 0 < v ∧ μ.map φ = ProbabilityTheory.gaussianReal 0 v
    let IGauss : Set (Set E) :=
      {S | ∃ B : Set E, IsBorelSet B ∧ S ⊆ B ∧ ∀ μ, isGaussMeasure μ → μ B = 0}
    IsProperIdealForcing E IGauss

/-- Nontriviality of an ill-founded `ω*`-iteration related to eventually different real forcing
(after Zapletal) [zapletal-2008-forcing-idealized, Question 7.4.2, p. 306, a variant; Type A (ZFC)].
Let `I` be the `σ`-ideal on `ℕ → ℕ` generated by the sets `{x | ∃ᶠ n, x n = g n}` of functions
agreeing infinitely often with `g`, as `g` ranges over `ℕ → ℕ`. Is the ill-founded
`ω*`-iteration ideal `I^{ω*}` nontrivial (does `univ ∉ I^{ω*}`)? The ideal of the forcing itself
is larger; see `SourceVariants.EventuallyDifferentForcingIdealOmegaStarNontrivial`. -/
def EventuallyDifferentForcingIllfoundedIterationNontrivial : Prop :=
  let X := ℕ → ℕ
  let I : Set (Set X) :=
    {S | ∃ g : ℕ → X, S ⊆ ⋃ k, {x : X | ∀ N : ℕ, ∃ n ≥ N, x n = g k n}}
  ¬ ∃ H : ℕ → Set (ℕ → X),
    (∀ l, IsBorelSet (H l)) ∧
    (∀ l (x x' : ℕ → X), (∀ u, l < u → x' u = x u) → x' l = x l →
      (x' ∈ H l ↔ x ∈ H l)) ∧
    (∀ l (x : ℕ → X),
      {y : X | ∃ z : ℕ → X, z l = y ∧ (∀ u, u ≠ l → z u = x u) ∧ z ∈ H l} ∈ I) ∧
    (⋃ l, H l) = univ

/-- Existence of a `σ`-ideal with nontrivial `ω*`-iteration and trivial `ℚ`-iteration (Zapletal)
[zapletal-2008-forcing-idealized, Question 7.4.3, p. 312; Type A (ZFC)].
Does there exist a Borel-generated `σ`-ideal `I` on a Polish space `X` whose ill-founded
`ω*`-iteration `I^{ω*}` is nontrivial while its `ℚ`-iteration `I^ℚ` is trivial? -/
def IllfoundedIterationOmegaStarNontrivialRationalsTrivial : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (I : Set (Set X)),
    IsPolishSpace X ∧ IsBorelSigmaIdeal I ∧
    (¬ ∃ H : ℕ → Set (ℕ → X),
      (∀ l, IsBorelSet (H l)) ∧
      (∀ l (x x' : ℕ → X), (∀ u, l < u → x' u = x u) → x' l = x l →
        (x' ∈ H l ↔ x ∈ H l)) ∧
      (∀ l (x : ℕ → X),
        {y : X | ∃ z : ℕ → X, z l = y ∧ (∀ u, u ≠ l → z u = x u) ∧ z ∈ H l} ∈ I) ∧
      (⋃ l, H l) = univ) ∧
    (∃ H : ℚ → Set (ℚ → X),
      (∀ l, IsBorelSet (H l)) ∧
      (∀ l (x x' : ℚ → X), (∀ u, u < l → x' u = x u) → x' l = x l →
        (x' ∈ H l ↔ x ∈ H l)) ∧
      (∀ l (x : ℚ → X),
        {y : X | ∃ z : ℚ → X, z l = y ∧ (∀ u, u ≠ l → z u = x u) ∧ z ∈ H l} ∈ I) ∧
      (⋃ l, H l) = univ)

/-- Properness of the ill-founded `ω*`-iteration of the Lebesgue null ideal (Zapletal)
[zapletal-2008-forcing-idealized, Question 7.4.4, p. 312; Type A (ZFC)].
Let `𝒩` be the `σ`-ideal of Lebesgue null subsets of `[0, 1]`. Is the ill-founded `ω*`-iteration
forcing `P_{𝒩^{ω*}}` proper? -/
def LebesgueNullIllfoundedIterationOmegaStarProper : Prop :=
  let X := Icc (0 : ℝ) 1
  let INull : Set (Set X) := {S | IsLebesgueNullReal (Subtype.val '' S)}
  let IOmegaStar : Set (Set (ℕ → X)) :=
    {A | ∃ H : ℕ → Set (ℕ → X),
      (∀ l, IsBorelSet (H l)) ∧
      (∀ l (x x' : ℕ → X), (∀ u, l < u → x' u = x u) → x' l = x l →
        (x' ∈ H l ↔ x ∈ H l)) ∧
      (∀ l (x : ℕ → X),
        {y : X | ∃ z : ℕ → X, z l = y ∧ (∀ u, u ≠ l → z u = x u) ∧ z ∈ H l} ∈ INull) ∧
      A ⊆ ⋃ l, H l}
  IsSigmaIdealOn IOmegaStar ∧ IsProperIdealForcing (ℕ → X) IOmegaStar

/-- `σ`-ideal generated by the union of two proper ideals yields a proper forcing (Zapletal)
[zapletal-2008-forcing-idealized, Question 7.4.5(a), p. 312; Type A (ZFC)].
If `I` and `J` are Borel-generated `σ`-ideals on a Polish space `X` whose quotient forcings
`P_I` and `P_J` are proper, and `K = {A ∪ B : A ∈ I, B ∈ J}` is nontrivial, must `P_K` be
proper? -/
def UnionOfTwoProperIdealsGeneratesProperForcing : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (I J : Set (Set X)),
    IsPolishSpace X → IsBorelSigmaIdeal I → IsBorelSigmaIdeal J →
    IsProperIdealForcing X I → IsProperIdealForcing X J →
    let K : Set (Set X) := {S | ∃ A ∈ I, ∃ B ∈ J, S ⊆ A ∪ B}
    univ ∉ K → IsProperIdealForcing X K

/-- `σ`-ideal generated by the union of two bounding proper ideals yields a bounding forcing
[zapletal-2008-forcing-idealized, Question 7.4.5(b), p. 312; Type A (ZFC)].
If `I` and `J` are Borel-generated `σ`-ideals on a Polish space `X` whose quotient forcings
`P_I` and `P_J` are proper and `ω^ω`-bounding, and `K = {A ∪ B : A ∈ I, B ∈ J}` is nontrivial,
must `P_K` be `ω^ω`-bounding? -/
def UnionOfTwoBoundingIdealsGeneratesBoundingForcing : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (I J : Set (Set X)),
    IsPolishSpace X → IsBorelSigmaIdeal I → IsBorelSigmaIdeal J →
    IsProperIdealForcing X I → IsProperIdealForcing X J →
    IsBoundingIdealForcing X I → IsBoundingIdealForcing X J →
    let K : Set (Set X) := {S | ∃ A ∈ I, ∃ B ∈ J, S ⊆ A ∪ B}
    univ ∉ K → IsBoundingIdealForcing X K

/-- `σ`-ideal generated by two non-splitting bounding ideals adds no splitting real (Zapletal)
[zapletal-2008-forcing-idealized, Question 7.4.5(c), p. 312; Type A (ZFC)].
If `I` and `J` are Borel-generated `σ`-ideals on a Polish space `X` such that `P_I` and `P_J`
are proper, `ω^ω`-bounding, and add no splitting real, and `K = {A ∪ B : A ∈ I, B ∈ J}` is
nontrivial, must `P_K` add no splitting real? -/
def UnionOfTwoNonSplittingBoundingIdealsAddsNoSplittingReal : Prop :=
  let addsNoSplitting (X : Type) [TopologicalSpace X] (I : Set (Set X)) : Prop :=
    ∀ B : Set X, IsBorelSet B → B ∉ I →
      ∀ f : X → Set ℕ, (∀ n, IsBorelSet {x : X | n ∈ f x}) →
        ∃ A : Set ℕ, A.Infinite ∧
          ∃ C : Set X, IsBorelSet C ∧ C ⊆ B ∧ C ∉ I ∧
            (∀ x ∈ C, (A ∩ f x).Finite ∨ (A \ f x).Finite)
  ∀ (X : Type) [TopologicalSpace X] (I J : Set (Set X)),
    IsPolishSpace X → IsBorelSigmaIdeal I → IsBorelSigmaIdeal J →
    IsProperIdealForcing X I → IsProperIdealForcing X J →
    IsBoundingIdealForcing X I → IsBoundingIdealForcing X J →
    addsNoSplitting X I → addsNoSplitting X J →
    let K : Set (Set X) := {S | ∃ A ∈ I, ∃ B ∈ J, S ⊆ A ∪ B}
    univ ∉ K → addsNoSplitting X K

/-- A countable well-order on a subset of `ℕ`, representing a countable ordinal `< ω₁` for
transfinite Fubini iterations and the CPA game. -/
structure CountableWellOrder where
  /-- The underlying subset of `ℕ`. -/
  carrier : Set ℕ
  /-- The linear order on `carrier`. -/
  lo : LinearOrder carrier
  /-- Well-foundedness of the strict order on `carrier`. -/
  wf : @WellFoundedLT carrier lo.toLT

/-- Membership in the transfinite Fubini iteration `I_β` of the countable `σ`-ideal on Cantor space
`2^ℕ` along a countable well-order `w` (Zapletal, *Forcing Idealized*, Def. 5.1.1): Player I has a
winning strategy playing countable sets `B_γ ⊆ 2^ℕ` to keep Player II's sequence outside `A`. -/
def InCountableFubiniIter (w : CountableWellOrder) (A : Set (w.carrier → ℕ → Bool)) : Prop :=
  letI := w.lo
  ∃ σ : ∀ γ : w.carrier, (Iio γ → ℕ → Bool) → Set (ℕ → Bool),
    (∀ γ h, (σ γ h).Countable) ∧
    ∀ x : w.carrier → ℕ → Bool,
      (∀ γ : w.carrier, x γ ∉ σ γ (fun δ => x δ.val)) → x ∉ A

/-- Winning strategy for Player I in the CPA game for the countable ideal is equivalent to `CH`
[zapletal-2008-forcing-idealized, Def. 6.1.1, p. 270 & Question 7.5.1, p. 312; Type A (ZFC)].
In the `CPA(ctble)` game of length `ω₁`, at each round `α < ω₁` Player I plays a countable ordinal
`β_α`, a Borel `I_{β_α}`-positive set `p_α ⊆ (2^ℕ)^{β_α}`, and a Borel function
`f_α : (2^ℕ)^{β_α} → 2^ℕ`; Player II responds with a Borel `I_{β_α}`-positive subset `q_α ⊆ p_α`;
and Player I wins iff `⋃_{α < ω₁} f_α '' q_α = 2^ℕ`. Is the existence of a winning strategy for
Player I equivalent to `CH`? -/
def CPAGameForCountableIdealPlayerIWinEquivCH : Prop :=
  let C := ℕ → Bool
  let Move := Σ w : CountableWellOrder, Set (w.carrier → C) × ((w.carrier → C) → C)
  let Resp := Σ w : CountableWellOrder, Set (w.carrier → C)
  (∃ (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I),
    #I = ℵ₁ ∧ (∀ α : I, #(Iio α) ≤ ℵ₀) ∧
    ∃ σ : (∀ α : I, (Iio α → Resp) → Move),
      (∀ α h,
        let m := σ α h
        IsBorelSet m.2.1 ∧ ¬ InCountableFubiniIter m.1 m.2.1 ∧
        ∀ U : Set C, IsOpen U → IsBorelSet (m.2.2 ⁻¹' U)) ∧
      ∀ play : I → Resp,
        (∀ α : I,
          let m := σ α (fun β => play β.val)
          ∃ hEq : (play α).1 = m.1,
            let q : Set (m.1.carrier → C) := hEq ▸ (play α).2
            IsBorelSet q ∧ ¬ InCountableFubiniIter m.1 q ∧ q ⊆ m.2.1) →
        ∀ c : C, ∃ α : I,
          let m := σ α (fun β => play β.val)
          ∃ (hEq : (play α).1 = m.1) (x : m.1.carrier → C),
            x ∈ (hEq ▸ (play α).2 : Set (m.1.carrier → C)) ∧ m.2.2 x = c) ↔ CHProp

end TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
